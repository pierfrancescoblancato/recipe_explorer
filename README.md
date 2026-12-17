# 🍝 Recipe Explorer

[🇬🇧 English](#-english) | [🇮🇹 Italiano](#-italiano)

---

## 🇬🇧 English

A **Flutter** project that lets you browse a list of recipes and open each one to see how to prepare it. All data and images are fetched from the [DummyJSON](https://dummyjson.com/docs/recipes) API.

### ✨ Features

- **Home** with logo, short introduction and access to the recipe list
- **Recipe list** with image, name, cuisine and preparation time
- **Recipe details** with difficulty, servings, rating, ingredients and instructions
- **Loading, error and success states** handled with `FutureBuilder`
- **Centralized routing** with `onGenerateRoute`, passing the recipe ID through `RecipeArgs`

### 🛠️ Tech stack

- [Flutter](https://flutter.dev) and [Dart](https://dart.dev)
- Material Design
- [http](https://pub.dev/packages/http) for REST calls
- `dart:convert` for JSON parsing

### 📂 Project structure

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

### 🧭 Routes

| Route            | Screen       | Arguments        |
| ---------------- | ------------ | ---------------- |
| `/`              | `HomePage`   | none             |
| `/recipes`       | `RecipePage` | none             |
| `/recipe-detail` | `DetailPage` | `RecipeArgs(id)` |

### 🌐 API

| Method | Endpoint                                 | Description        |
| ------ | ---------------------------------------- | ------------------ |
| `GET`  | `https://dummyjson.com/recipes?limit=15` | List of 15 recipes |
| `GET`  | `https://dummyjson.com/recipes/{id}`     | Recipe by ID       |

### 🚀 Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install), an emulator or physical device, and an Internet connection.

1. Clone the repository and enter the project folder:
   ```bash
   git clone <REPOSITORY_URL>
   cd <FOLDER_NAME>
   ```
2. Install the dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

### 👤 Author

**Pierfrancesco Blancato**

_Built as a practical Flutter development test._

---

## 🇮🇹 Italiano

Un progetto **Flutter** che permette di sfogliare un elenco di ricette e aprire ciascuna per scoprire come prepararla. Tutti i dati e le immagini arrivano dalle API di [DummyJSON](https://dummyjson.com/docs/recipes).

### ✨ Funzionalità

- **Home** con logo, breve introduzione e accesso all'elenco delle ricette
- **Lista ricette** con immagine, nome, cucina e tempo di preparazione
- **Dettaglio ricetta** con difficoltà, porzioni, valutazione, ingredienti e istruzioni
- **Stati di caricamento, errore e successo** gestiti con `FutureBuilder`
- **Routing centralizzato** con `onGenerateRoute` e passaggio dell'ID tramite `RecipeArgs`

### 🛠️ Tecnologie

- [Flutter](https://flutter.dev) e [Dart](https://dart.dev)
- Material Design
- [http](https://pub.dev/packages/http) per le chiamate REST
- `dart:convert` per il parsing JSON

### 📂 Struttura del progetto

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

### 🧭 Rotte

| Rotta            | Schermata    | Argomenti        |
| ---------------- | ------------ | ---------------- |
| `/`              | `HomePage`   | nessuno          |
| `/recipes`       | `RecipePage` | nessuno          |
| `/recipe-detail` | `DetailPage` | `RecipeArgs(id)` |

### 🌐 API

| Metodo | Endpoint                                 | Descrizione          |
| ------ | ---------------------------------------- | -------------------- |
| `GET`  | `https://dummyjson.com/recipes?limit=15` | Elenco di 15 ricette |
| `GET`  | `https://dummyjson.com/recipes/{id}`     | Dettaglio per ID     |

### 🚀 Avvio

Ti servono il [Flutter SDK](https://docs.flutter.dev/get-started/install), un emulatore o dispositivo fisico e una connessione a Internet.

1. Clona la repository ed entra nella cartella del progetto:
   ```bash
   git clone <URL_REPOSITORY>
   cd <NOME_CARTELLA>
   ```
2. Installa le dipendenze:
   ```bash
   flutter pub get
   ```
3. Avvia l'app:
   ```bash
   flutter run
   ```

### 👤 Autore

**Pierfrancesco Blancato**

_Progetto realizzato come prova pratica di sviluppo Flutter._
