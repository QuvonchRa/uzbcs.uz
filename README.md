# UZBCS — Uzbekistan Blockchain Credit System

«Эконометрик моделлар ва сунъий интеллект асосида мижозларнинг кредитга лаёқатлилигини баҳолаш ҳамда блокчейн технологиялари ва смарт-контрактлар орқали онлайн кредитлашнинг интеллектуал тизими».

*Intelligent Credit. Transparent Blockchain. Digital Future.*
*Интеллектуал кредитлаш. Шаффоф блокчейн. Рақамли келажак.*

| Номланиши | Номи | Ҳолати |
|---|---|---|
| Кредит скоринг тизими | UZBCS Scoring | эксперт скоринг картаси ишлайди; статистик ва ML моделлар кейинги босқичда |
| Онлайн кредитлаш | UZBCS Lending | кредит калькулятори ва тўлов сўрови ишлайди |
| Блокчейн тармоғи | UZBCS Chain | ички (бир тугунли) занжир ишлайди; EVM тармоғи кейинги босқичда |
| Транзакциялар мониторинги | UZBCS Explorer | ишлайди |
| Рақамли токен | UzbCScoin (UZBCS) | кейинги босқичда |
| Рақамли ҳамён | UZBCS Wallet | кейинги босқичда |
| Смарт-контракт тизими | UZBCS Smart Contracts | кейинги босқичда |
| Сунъий интеллект модули | UZBCS AI | кейинги босқичда |

Ушбу нусха — 1-босқич натижаси: мавжуд лойиҳа аудит қилинган, хатолари тузатилган ва хостингга жойлашга тайёрланган. Тафсилотлар: [docs/AUDIT_REPORT.md](docs/AUDIT_REPORT.md), [CHANGELOG.md](CHANGELOG.md).

## Талаблар

- Python 3.11, 3.12 ёки 3.13
- Пакетлар: `requirements.txt` (Django 5.2 LTS, Pillow, WhiteNoise, gunicorn)

## Компьютерда ишга тушириш

**Windows:** `ishga_tushirish.bat` файлини икки марта босинг. У виртуал муҳит яратади, пакетларни ўрнатади, базани янгилайди ва сайтни <http://127.0.0.1:8000> манзилида очади.

**Қўлда (Windows, Linux, macOS):**

```bash
python -m venv venv
venv\Scripts\activate          # Linux/macOS: source venv/bin/activate
pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```

Созламалар `.env` файлидан ўқилади. Архивдаги `.env` маҳаллий ишга тушириш учун тайёр (`DJANGO_DEBUG=True`).

Админ панел: <http://127.0.0.1:8000/admin/>. Мавжуд `admin` фойдаланувчиси сақланган. Паролни янгилаш:

```bash
python manage.py changepassword admin
```

## Тестлар

```bash
python manage.py test
```

32 та автоматик тест: кредит ҳисоб-китоблари, скоринг картаси, блокчейн занжири ва сайтнинг асосий сценарийлари.

## Хостингга жойлаш

1. Лойиҳа файлларини серверга юкланг (`venv`, `staticfiles`, `backup` папкалари керак эмас).
2. Серверда виртуал муҳит яратиб, пакетларни ўрнатинг: `pip install -r requirements.txt`.
3. `.env.production.example` файлидан нусха олиб, `.env` деб номланг ва тўлдиринг:
   - `DJANGO_DEBUG=False`
   - `DJANGO_SECRET_KEY` — янги калит: `python -c "import secrets; print(secrets.token_urlsafe(50))"`
   - `DJANGO_ALLOWED_HOSTS` ва `DJANGO_CSRF_TRUSTED_ORIGINS` — сайт домени
4. Базани ва статик файлларни тайёрланг:
   ```bash
   python manage.py migrate
   python manage.py collectstatic --noinput
   ```
5. WSGI кириш нуқтаси: `config.wsgi:application`. Масалан:
   ```bash
   gunicorn config.wsgi:application --bind 0.0.0.0:8000 --workers 2
   ```
6. Текшириш: `python manage.py check --deploy`.

Эслатмалар:

- Статик файлларни WhiteNoise беради, алоҳида созлаш шарт эмас.
- Юкланган файллар (`media/`: банк логотиплари, профил расмлари) Django орқали берилади. Юклама катта бўлса, `/media/` манзилини веб-сервер (nginx) орқали беринг.
- HTTPS сертификати ўрнатилгач, `.env` да `DJANGO_SSL_REDIRECT=True` ва `DJANGO_HSTS_SECONDS` ни ёқинг. HTTPS бўлмаса, `DJANGO_SECURE_COOKIES=False` қилинмагунча тизимга кириш ишламайди.
- Маълумотлар базаси — SQLite (`db.sqlite3`). Уни мунтазам захиралаб туринг.

## GitHub

`.gitignore` энди `venv`, `.vs`, `.idea`, `.env` ва `db.sqlite3` ни ҳисобга олмайди. Улар аввал репозиторийга қўшилган, шунинг учун бир марта олиб ташлаш керак:

```bash
git rm -r --cached venv .vs .idea db.sqlite3
git add .
git commit -m "UZBCS 1-bosqich: xatolar tuzatildi"
```

База репозиторийда бўлмагани учун янги серверда банклар рўйхатини шундай юкланг:

```bash
python manage.py loaddata banks
```

Эски `SECRET_KEY` ва `db.sqlite3` репозиторий тарихида қолган. Репозиторий очиқ бўлса, `admin` паролини алмаштиринг; эски калит энди ишлатилмайди.

## Тузилма

```
config/                созламалар, асосий URL'лар, WSGI/ASGI
blockchain/
  models.py            маълумотлар модели
  forms.py             формалар ва валидация
  views.py             саҳифалар
  chain.py             ички блокчейн: хешлаш, proof-of-work, занжирни текшириш
  scoring.py           эксперт скоринг картаси ва рейтинг шкаласи
  loans.py             аннуитет ва дифференциал тўлов жадваллари (Decimal)
  tests.py             автоматик тестлар
  fixtures/banks.json  банклар ва кредитор ташкилотлар рўйхати
templates/, static/    шаблонлар ва статик файллар
media/                 юкланган файллар
docs/                  ҳисоботлар
backup/                1-босқичгача бўлган базанинг нусхаси
```

## Асосий манзиллар

| Манзил | Вазифаси |
|---|---|
| `/` | бош саҳифа |
| `/credits/`, `/personal/` | кредит маҳсулотлари |
| `/banks/` | банклар ва кредитор ташкилотлар |
| `/scoring/`, `/balance/` | UZBCS Scoring: анкета ва натижа |
| `/calculator/`, `/check/` | кредит калькулятори, тўлов сўрови ва чек (кириш талаб этилади) |
| `/allHash/` | UZBCS Explorer |
| `/lab/` | UzBCSLab: хеш, Меркл дарахти, proof-of-work намойишлари |
| `/choice/`, `/borrower/`, `/lender/` | рўйхатдан ўтиш |
| `/login/`, `/profile/` | кириш ва шахсий кабинет |
| `/api/chain/`, `/api/chain/valid/` | занжир ва унинг текшируви (JSON, шахсий маълумотларсиз) |
