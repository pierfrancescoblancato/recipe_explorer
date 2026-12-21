# Recipe Explorer

🇬🇧 [English](#-english) · 🇮🇹 [Italiano](#-italiano)

---

## 🇬🇧 English

### Description

A **Flutter** project that lets you browse a list of recipes and open each one to see how to prepare it. All data and images are fetched from the [DummyJSON](https://dummyjson.com/docs/recipes) API.

### Features

- **Home** with logo, short introduction and access to the recipe list
- **Recipe list** with image, name, cuisine and preparation time
- **Recipe details** with difficulty, servings, rating, ingredients and instructions
- **Loading, error and success states** handled with `FutureBuilder`
- **Centralized routing** with `onGenerateRoute`, passing the recipe ID through `RecipeArgs`

### Tech stack

- [Flutter](https://flutter.dev) and [Dart](https://dart.dev)
- Material Design
- [http](https://pub.dev/packages/http) for REST calls
- `dart:convert` for JSON parsing

### Project structure

```text
lib/
├── main.dart                        # Entry point
├── custom_widget/
│   ├── custom_appbar.dart           # Reusable AppBar
│   └── customs_list_tile.dart       # Recipe list item
├── model/
│   ├── recipe_args.dart             # Detail route arguments
│   └── recipe_model.dart            # Model and JSON deserialization
├── pages/
│   ├── home_page.dart               # Home
│   ├── recipes.dart                 # Recipe list
│   └── details.dart                 # Recipe details
├── request/
│   └── request_http_recipe.dart     # HTTP service
└── routing/
    ├── app_route.dart               # Route definitions
    └── open_page.dart               # Navigation helper
```

### Requirements

[Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart 3.13.4 or newer, Chrome or a device, and an Internet connection.

### Installation and usage

```bash
git clone https://github.com/pierfrancescoblancato/recipe_explorer.git
cd recipe_explorer
flutter pub get
flutter run -d chrome
```

The repository includes only the web platform. To run on Android or iOS, first run `flutter create .`.

### How it works

#### Routes

| Route            | Screen       | Arguments        |
| ---------------- | ------------ | ---------------- |
| `/`              | `HomePage`   | none             |
| `/recipes`       | `RecipePage` | none             |
| `/recipe-detail` | `DetailPage` | `RecipeArgs(id)` |

#### API

| Method | Endpoint                                 | Description        |
| ------ | ---------------------------------------- | ------------------ |
| `GET`  | `https://dummyjson.com/recipes?limit=15` | List of 15 recipes |
| `GET`  | `https://dummyjson.com/recipes/{id}`     | Recipe by ID       |

### Notes and known issues

- The list is limited to 15 recipes.
- The detail page requests the recipe again every time the widget is rebuilt.
- The app interface is in Italian; recipe content from the API is in English.

### License

Educational project.

---

## 🇮🇹 Italiano

### Descrizione

Un progetto **Flutter** che permette di sfogliare un elenco di ricette e aprire ciascuna per scoprire come prepararla. Tutti i dati e le immagini arrivano dalle API di [DummyJSON](https://dummyjson.com/docs/recipes).

### Funzionalità

- **Home** con logo, breve introduzione e accesso all'elenco delle ricette
- **Lista ricette** con immagine, nome, cucina e tempo di preparazione
- **Dettaglio ricetta** con difficoltà, porzioni, valutazione, ingredienti e istruzioni
- **Stati di caricamento, errore e successo** gestiti con `FutureBuilder`
- **Routing centralizzato** con `onGenerateRoute` e passaggio dell'ID tramite `RecipeArgs`

### Tecnologie

- [Flutter](https://flutter.dev) e [Dart](https://dart.dev)
- Material Design
- [http](https://pub.dev/packages/http) per le chiamate REST
- `dart:convert` per il parsing JSON

### Struttura del progetto

```text
lib/
├── main.dart                        # Entry point
├── custom_widget/
│   ├── custom_appbar.dart           # AppBar riutilizzabile
│   └── customs_list_tile.dart       # Elemento della lista ricette
├── model/
│   ├── recipe_args.dart             # Argomenti della rotta di dettaglio
│   └── recipe_model.dart            # Modello e deserializzazione JSON
├── pages/
│   ├── home_page.dart               # Home
│   ├── recipes.dart                 # Lista ricette
│   └── details.dart                 # Dettaglio ricetta
├── request/
│   └── request_http_recipe.dart     # Servizio HTTP
└── routing/
    ├── app_route.dart               # Definizione delle rotte
    └── open_page.dart               # Helper di navigazione
```

### Requisiti

[Flutter SDK](https://docs.flutter.dev/get-started/install) con Dart 3.13.4 o successivo, Chrome o un dispositivo, e una connessione a Internet.

### Installazione e avvio

```bash
git clone https://github.com/pierfrancescoblancato/recipe_explorer.git
cd recipe_explorer
flutter pub get
flutter run -d chrome
```

Il repository include solo la piattaforma web. Per Android o iOS esegui prima `flutter create .`.

### Come funziona

#### Rotte

| Rotta            | Schermata    | Argomenti        |
| ---------------- | ------------ | ---------------- |
| `/`              | `HomePage`   | nessuno          |
| `/recipes`       | `RecipePage` | nessuno          |
| `/recipe-detail` | `DetailPage` | `RecipeArgs(id)` |

#### API

| Metodo | Endpoint                                 | Descrizione          |
| ------ | ---------------------------------------- | -------------------- |
| `GET`  | `https://dummyjson.com/recipes?limit=15` | Elenco di 15 ricette |
| `GET`  | `https://dummyjson.com/recipes/{id}`     | Dettaglio per ID     |

### Note e problemi noti

- L'elenco è limitato a 15 ricette.
- La pagina di dettaglio richiede di nuovo la ricetta a ogni ricostruzione del widget.
- L'interfaccia è in italiano; i contenuti delle ricette arrivano in inglese.

### Licenza

Progetto didattico.

---

## Contacts · Contatti

**Pierfrancesco Blancato**

- 📧 Email: [pierfrancescoblancato@gmail.com](mailto:pierfrancescoblancato@gmail.com)
- 💼 LinkedIn: [pierfrancesco-blancato](https://www.linkedin.com/in/pierfrancesco-blancato/)
- 🐙 GitHub: [pierfrancescoblancato](https://github.com/pierfrancescoblancato)
