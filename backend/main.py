from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import Optional, List
import psycopg2
from psycopg2.extras import RealDictCursor
import os

app = FastAPI(title="Our Garage API")

import logging
from fastapi import Request
from fastapi.responses import JSONResponse

os.makedirs("/app/logs", exist_ok=True)
logging.basicConfig(filename="/app/logs/api.log", level=logging.INFO, format="%(asctime)s [%(levelname)s] %(message)s", datefmt="%Y-%m-%d %H:%M:%S")

@app.middleware("http")
async def log_req(request: Request, call_next):
    try:
        res = await call_next(request)
        logging.info(f"{request.method} {request.url.path} -> {res.status_code}")
        return res
    except Exception as e:
        logging.error(f"ERROR {request.method} {request.url.path}: {e}")
        return JSONResponse(status_code=500, content={"detail": "Server Error Logged"})


app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

DB_HOST = os.getenv("DB_HOST", "100.88.48.28")
DB_NAME = os.getenv("DB_NAME", "avto_tuning")
DB_USER = os.getenv("DB_USER", "tuning_user")
DB_PASS = os.getenv("DB_PASS", "GucluSifre123")

def get_db():
    return psycopg2.connect(
        host=DB_HOST, database=DB_NAME, user=DB_USER, password=DB_PASS, cursor_factory=RealDictCursor
    )

class OrderCreate(BaseModel):
    product_id: Optional[int] = None
    item: Optional[str] = None
    customer_name: str
    phone: str
    quantity: int = 1
    car_model: str = "Qeyd olunmayıb"

class BulkOrderItem(BaseModel):
    product_id: int
    quantity: int = 1

class BulkOrderCreate(BaseModel):
    customer_name: str
    phone: str
    car_model: str = "Qeyd olunmayıb"
    items: List[BulkOrderItem]

class ProductCreate(BaseModel):
    category: str
    name: str
    price: float
    image: str = "img/products/turbo-01.png"
    stock: int = 10

class StockUpdate(BaseModel):
    stock: int
    mode: str = "set"  # "set" (dəqiq say təyin et) və ya "add" (üstünə gəl)

class BookingCreate(BaseModel):
    customer_name: str
    phone: str
    car_model: str
    service_type: str
    preferred_date: str
    notes: Optional[str] = ""

@app.get("/api/health")
def health():
    conn = get_db()
    conn.close()
    return {"status": "ok", "database": "connected"}

@app.get("/api/products")
def list_products():
    conn = get_db()
    cur = conn.cursor()
    cur.execute("SELECT id, category, name, price::float, image, stock FROM products ORDER BY id;")
    rows = cur.fetchall()
    cur.close()
    conn.close()
    return rows

@app.post("/api/products")
def create_product(prod: ProductCreate):
    if prod.stock < 0 or prod.price < 0:
        raise HTTPException(status_code=400, detail="Qiymət və stok mənfi ola bilməz")
    conn = get_db()
    cur = conn.cursor()
    cur.execute(
        """INSERT INTO products (category, name, price, image, stock)
           VALUES (%s, %s, %s, %s, %s) RETURNING id, category, name, price::float, image, stock;""",
        (prod.category.lower().strip(), prod.name.strip(), prod.price, prod.image.strip(), prod.stock)
    )
    new_prod = cur.fetchone()
    conn.commit()
    cur.close()
    conn.close()
    return new_prod

@app.patch("/api/products/{product_id}/stock")
def update_product_stock(product_id: int, data: StockUpdate):
    conn = get_db()
    cur = conn.cursor()
    cur.execute("SELECT id, name, stock FROM products WHERE id = %s FOR UPDATE;", (product_id,))
    prod = cur.fetchone()
    if not prod:
        cur.close()
        conn.close()
        raise HTTPException(status_code=404, detail="Məhsul tapılmadı")

    new_stock = (prod["stock"] + data.stock) if data.mode == "add" else data.stock
    if new_stock < 0:
        cur.close()
        conn.close()
        raise HTTPException(status_code=400, detail="Stok sayı 0-dan az ola bilməz")

    cur.execute(
        "UPDATE products SET stock = %s WHERE id = %s RETURNING id, category, name, price::float, image, stock;",
        (new_stock, product_id)
    )
    updated = cur.fetchone()
    conn.commit()
    cur.close()
    conn.close()
    return updated

@app.delete("/api/products/{product_id}")
def delete_product(product_id: int):
    conn = get_db()
    cur = conn.cursor()
    cur.execute("DELETE FROM products WHERE id = %s RETURNING id;", (product_id,))
    deleted = cur.fetchone()
    if not deleted:
        cur.close()
        conn.close()
        raise HTTPException(status_code=404, detail="Məhsul tapılmadı")
    conn.commit()
    cur.close()
    conn.close()
    return {"deleted": True, "id": product_id}

@app.post("/api/orders")
def create_order(order: OrderCreate):
    conn = get_db()
    cur = conn.cursor()
    prod_name = order.item
    if order.product_id is not None:
        cur.execute("SELECT stock, name FROM products WHERE id = %s FOR UPDATE;", (order.product_id,))
        prod = cur.fetchone()
        if not prod:
            cur.close()
            conn.close()
            raise HTTPException(status_code=404, detail="Məhsul tapılmadı")
        if prod["stock"] < order.quantity:
            cur.close()
            conn.close()
            raise HTTPException(status_code=400, detail=f"Anbarda kifayət qədər məhsul yoxdur (Qalıq: {prod['stock']})")
        prod_name = prod["name"]
        cur.execute("UPDATE products SET stock = stock - %s WHERE id = %s;", (order.quantity, order.product_id))

    cur.execute(
        """INSERT INTO orders (product_id, product_name, customer_name, phone, quantity, car_model)
           VALUES (%s, %s, %s, %s, %s, %s) RETURNING *;""",
        (order.product_id, prod_name, order.customer_name, order.phone, order.quantity, order.car_model)
    )
    new_order = cur.fetchone()
    conn.commit()
    cur.close()
    conn.close()
    return new_order

@app.post("/api/orders/bulk")
def create_bulk_order(payload: BulkOrderCreate):
    if not payload.items:
        raise HTTPException(status_code=400, detail="Səbət boşdur")
    conn = get_db()
    cur = conn.cursor()
    created_orders = []
    try:
        for item in payload.items:
            if item.quantity <= 0:
                continue
            cur.execute("SELECT id, name, stock FROM products WHERE id = %s FOR UPDATE;", (item.product_id,))
            prod = cur.fetchone()
            if not prod:
                raise HTTPException(status_code=404, detail=f"Məhsul tapılmadı (ID: {item.product_id})")
            if prod["stock"] < item.quantity:
                raise HTTPException(
                    status_code=400,
                    detail=f"'{prod['name']}' üçün kifayət qədər stok yoxdur (Qalıq: {prod['stock']})"
                )
            cur.execute("UPDATE products SET stock = stock - %s WHERE id = %s;", (item.quantity, item.product_id))
            cur.execute(
                """INSERT INTO orders (product_id, product_name, customer_name, phone, quantity, car_model)
                   VALUES (%s, %s, %s, %s, %s, %s) RETURNING *;""",
                (item.product_id, prod["name"], payload.customer_name, payload.phone, item.quantity, payload.car_model)
            )
            created_orders.append(cur.fetchone())
        conn.commit()
    except HTTPException:
        conn.rollback()
        raise
    except Exception as e:
        conn.rollback()
        raise HTTPException(status_code=500, detail=str(e))
    finally:
        cur.close()
        conn.close()
    return {"message": "Toplu sifariş qəbul edildi", "count": len(created_orders), "orders": created_orders}

@app.get("/api/orders")
def list_orders():
    conn = get_db()
    cur = conn.cursor()
    cur.execute("""
        SELECT o.*, COALESCE(p.name, o.product_name) AS final_product_name, p.price::float, p.stock AS remaining_stock
        FROM orders o LEFT JOIN products p ON o.product_id = p.id
        ORDER BY o.id DESC;
    """)
    rows = cur.fetchall()
    cur.close()
    conn.close()
    return rows

@app.delete("/api/orders/{order_id}")
def delete_order(order_id: int):
    conn = get_db()
    cur = conn.cursor()
    cur.execute("DELETE FROM orders WHERE id = %s RETURNING id;", (order_id,))
    deleted = cur.fetchone()
    if not deleted:
        cur.close()
        conn.close()
        raise HTTPException(status_code=404, detail="Sifariş tapılmadı")
    conn.commit()
    cur.close()
    conn.close()
    return {"deleted": True, "id": order_id}

@app.post("/api/bookings")
def create_booking(booking: BookingCreate):
    conn = get_db()
    cur = conn.cursor()
    cur.execute(
        """INSERT INTO bookings (customer_name, phone, car_model, service_type, preferred_date, notes)
           VALUES (%s, %s, %s, %s, %s, %s) RETURNING *;""",
        (booking.customer_name, booking.phone, booking.car_model, booking.service_type, booking.preferred_date, booking.notes)
    )
    new_booking = cur.fetchone()
    conn.commit()
    cur.close()
    conn.close()
    return new_booking

@app.get("/api/bookings")
def list_bookings():
    conn = get_db()
    cur = conn.cursor()
    cur.execute("SELECT * FROM bookings ORDER BY id DESC;")
    rows = cur.fetchall()
    cur.close()
    conn.close()
    return rows
backend farid
