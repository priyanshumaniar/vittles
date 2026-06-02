# Vittles

> **Generative-AI food recipe recommender — Django + LLaMA-3 on the server, Flutter on the phone.**

Vittles takes the ingredients you have on hand and recommends recipes you can actually cook. The backend pairs a deterministic similarity engine (TF/cosine over an ~7K-recipe corpus) with a LLaMA-3 8B agent on Groq to rank and explain top picks. The mobile app is a Flutter client that turns those recommendations into a tap-friendly cookbook experience.

---

## Tech stack

![Python](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)
![Django](https://img.shields.io/badge/Django-5.0-092E20?logo=django&logoColor=white)
![CrewAI](https://img.shields.io/badge/CrewAI-Agent_Framework-FF6B6B)
![Groq](https://img.shields.io/badge/Groq-LLaMA--3_8B-F55036)
![scikit--learn](https://img.shields.io/badge/scikit--learn-Recipe_Matching-F7931E?logo=scikitlearn&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.4+-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.4+-0175C2?logo=dart&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)

---

## What it does

- **Pick your pantry** — choose from a curated ingredient set in the mobile app or Django form.
- **Get matched recipes** — a deterministic cosine-similarity engine scores every recipe in the dataset against your selection.
- **LLM re-rank & summary** — a CrewAI agent backed by LLaMA-3 8B (Groq) extracts the top-rated recipes and returns a clean structured list (id, name, image).
- **Browse & cook** — open a recipe to see ingredients, instructions, prep time, cook time, and the source image.

---

## Repo layout

```
vittles/
├── backend/                  Django 5 + CrewAI
│   ├── djangofront_vittles/  Project (settings, urls, wsgi/asgi)
│   ├── testapp/              The recipe app
│   │   ├── backend_compare.py    Cosine-similarity recipe matcher
│   │   ├── backend_recommend.py  CrewAI agent that picks Rating-10 recipes
│   │   ├── data/                 Recipe dataset (CSV + JSON) and ingredient lookup
│   │   ├── templates/            Django HTML templates
│   │   ├── models.py / forms.py / views.py / urls.py
│   │   └── migrations/
│   ├── manage.py
│   ├── requirements.txt
│   ├── .env.example          Copy to .env and fill in secrets
│   └── Pipfile               Optional Pipenv alternative
│
└── mobile/                   Flutter app (Android, iOS, Web, Desktop)
    ├── lib/
    │   ├── main.dart
    │   ├── screens/          Onboarding, auth, home, cart, checkout, payment…
    │   ├── classes/          Domain objects (item, cart, user, address, …)
    │   └── widgets/
    ├── assets/images/        UI icons + mock product art
    ├── pubspec.yaml
    └── README.md
```

---

## Features

- Ingredient-based recipe lookup over a 7,000+ recipe dataset.
- Deterministic cosine-similarity ranking for repeatable suggestions.
- LLM-powered top-pick extraction (LLaMA-3 8B via Groq's OpenAI-compatible API).
- Django admin to manage the recipe corpus and ingredient catalogue.
- Cross-platform Flutter UI: Android, iOS, Web, Linux, macOS, Windows.
- Mobile flows for onboarding, auth, favourites, cart, checkout, payment, orders.
- Clean environment-variable-driven config — no secrets in source code.

---

## Run locally

### 1. Backend (Django + CrewAI)

```bash
cd backend

# Create + activate a virtual env (Python 3.10+ recommended)
python -m venv venv
# Windows:
venv\Scripts\activate
# macOS / Linux:
# source venv/bin/activate

# Install deps
pip install -r requirements.txt

# Configure environment
copy .env.example .env       # Windows
# cp .env.example .env       # macOS / Linux
# then edit .env and set GROQ_API_KEY + DJANGO_SECRET_KEY

# Apply migrations
python manage.py migrate

# Run the dev server
python manage.py runserver
```

Open http://127.0.0.1:8000/ in your browser.

You'll need a free Groq API key from https://console.groq.com to enable the LLM-powered recipe ranker.

### 2. Mobile (Flutter)

```bash
cd mobile

# Install Flutter SDK ≥ 3.4 (see https://flutter.dev)
flutter pub get

# Run on a connected device / emulator
flutter run

# Or build a specific target
flutter build apk          # Android
flutter build ios          # iOS
flutter build web          # Web
```

The mobile app currently talks to the local Django server at `http://127.0.0.1:8000`. Point it at a hosted backend by updating the API base URL in `mobile/lib/`.

---

## Environment variables

All secrets live in `backend/.env` (gitignored). The template is `backend/.env.example`.

| Variable | Purpose | Required |
|---|---|---|
| `DJANGO_SECRET_KEY` | Django cryptographic signing key | yes |
| `DJANGO_DEBUG` | `True` / `False` | no (defaults `True`) |
| `DJANGO_ALLOWED_HOSTS` | Comma-separated hostnames | no |
| `OPENAI_API_BASE` | LLM endpoint (defaults to Groq) | no |
| `OPENAI_MODEL_NAME` | Model id (defaults to `llama3-8b-8192`) | no |
| `GROQ_API_KEY` | Groq API key (used as the OpenAI-compatible key) | yes (for the LLM ranker) |

---

## Screenshots

_Screenshots will be added here._

---

## License

MIT — see [LICENSE](LICENSE).

---

## Author

**Priyanshu Ashish Maniar** — [github.com/priyanshumaniar](https://github.com/priyanshumaniar)
