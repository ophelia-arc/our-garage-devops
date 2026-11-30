# Our Garage — Avto-Tuning E-Ticarət Platforması

Avtomobil həvəskarları üçün real vaxtda sifariş, elektron qəbz və Admin Panel (`/admin.html`) idarəetmə platforması.

## Texnologiyalar və Request Növləri
- **Frontend:** HTML5, CSS3, JavaScript (Fetch API, MutationObserver), Nginx
- **Backend:** Python 3.11, FastAPI, Psycopg2 (`logs/api.log` + Exception Handling)
- **Database:** PostgreSQL (`tuning-db` VM, Port `5432`)
- **DevOps:** 2 Ubuntu VM, Docker, Docker Compose, Cloudflare / DNS (A, CNAME)
- **HTTP Request-lər:** `GET` (məhsul/sifariş oxuma), `POST` (yeni sifariş/məhsul), `PUT` (stok/qiymət yeniləmə), `DELETE` (silmə)

## İşə Salma və Diaqnostika
1. `git clone <REPO_LINK> && cd auto-tuning-app`
2. `docker compose up -d --build`
3. Diaqnostika və loglama: `./scripts/health_check.sh` -> `logs/system_health.log`

## Komanda Üzvləri
- **Üzv 1:** Backend API, PostgreSQL və Loglama/Exception Handling
- **Üzv 2:** Frontend UI/UX, Elektron Qəbz və Admin Panel
- **Üzv 3:** 2 VM Arxitekturası, Docker Compose, Nginx, DNS/Cloudflare və Diaqnostika skriptləri
