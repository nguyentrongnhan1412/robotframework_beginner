# DemoQA Test Automation Framework

A Robot Framework test automation project targeting the [DemoQA](https://demoqa.com/) web application. It covers UI testing with Selenium and API-backed test setup using REST calls.

---

## Table of Contents

- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Configuration](#configuration)
- [Test Data](#test-data)
- [Running Tests](#running-tests)
- [Test Suites](#test-suites)
- [Results](#results)

---

## Project Structure

```
Assignment/
├── config/
│   └── config.resource               # Loads environment variables into suite variables
├── constants/
│   └── constants.py                  # Shared constant strings (success messages, etc.)
├── data/
│   ├── credentials.json              # User credentials and IDs for API auth
│   ├── delete_book_data.json         # Book ISBN and title used in delete test
│   └── search_book_data.json         # Search keywords used in search test
├── generators/
│   └── dynamic_value_generator.resource  # Faker-based random data generator
├── page_components/
│   ├── alert.resource                # Alert dialog interactions
│   ├── calendar.resource             # Date picker interactions
│   ├── confirm_popup.resource        # Confirmation popup interactions
│   ├── navigation_bar.resource       # Top navigation bar actions
│   └── search_table.resource         # Book search table interactions
├── page_objects/
│   ├── bookstore_page.resource       # Book Store page keywords
│   ├── home_page.resource            # Home page keywords
│   ├── landing_page.resource         # Landing/main menu page keywords
│   ├── login_page.resource           # Login page keywords
│   ├── practice_form_page.resource   # Student Registration form keywords
│   ├── practice_form_popup.resource  # Registration success popup keywords
│   └── profile_page.resource         # User profile/collection page keywords
├── resources/
│   └── common.robot                  # Global setup/teardown and browser lifecycle
├── services/
│   ├── book_service.robot            # REST API keywords: Add Book, Delete Book
│   └── user_service.robot            # REST API keywords: Get Token
├── tests/
│   ├── delete_book_test.robot        # Test: delete a book from user collection
│   ├── register_student_test.robot   # Test: student registration form
│   └── search_book_test.robot        # Test: search books by title
├── results/                          # Auto-generated test output (logs, reports, screenshots)
├── .env                              # Local environment configuration (not committed)
├── requirements.txt                  # Python/Robot Framework dependencies
└── run_tests.bat                     # Windows batch script to execute all tests
```

---

## Prerequisites

- **Python** 3.8 or higher
- **pip** (comes with Python)
- **Microsoft Edge** browser (default) or Chrome/Firefox
- **EdgeDriver** (or appropriate WebDriver) matching your browser version, available on `PATH`

---

## Installation

1. Clone the repository:

   ```bash
   git clone <repository-url>
   cd Assignment
   ```

2. Install dependencies:

   ```bash
   pip install -r requirements.txt
   ```

---

## Configuration

Environment settings are loaded from the `.env` file in the project root. Create or edit it before running tests:

```env
BROWSER=Edge          # Browser to use: Edge, Chrome, Firefox
WEB_URL=https://demoqa.com/
API_URL=https://demoqa.com/
SCREENSHOT_DIR=results
TIMEOUT=10            # Implicit wait timeout in seconds
```

All values have sensible defaults, so the `.env` file is optional but recommended.

---

## Test Data

| File | Purpose |
|------|---------|
| `data/credentials.json` | Username, password, and user ID for the DemoQA Book Store account used in API setup |
| `data/delete_book_data.json` | ISBN and title of the book used in the delete test |
| `data/search_book_data.json` | Search keyword(s) used in the search book test |

> **Note:** `credentials.json` contains real account credentials for the DemoQA demo site. Do not use real personal credentials here.

---

## Running Tests

### Option 1 — Batch script (Windows)

Double-click `run_tests.bat` or run it from a terminal:

```bat
run_tests.bat
```

This cleans the `results/` folder, then executes all tests under `tests/`.

### Option 2 — Robot Framework CLI

Run all tests:

```bash
robot -d results tests/
```

Run a single suite:

```bash
robot -d results tests/search_book_test.robot
robot -d results tests/register_student_test.robot
robot -d results tests/delete_book_test.robot
```

Run with a specific browser:

```bash
robot -v BROWSER:Chrome -d results tests/
```

---

## Test Suites

### `register_student_test.robot` — Student Registration Form

Tests the **Practice Form** page on DemoQA. Student data is generated dynamically using `FakerLibrary`.

| Test Case | Description |
|-----------|-------------|
| Register Student With All Fields Test | Fills every field (name, email, gender, phone, DOB, subject, hobbies, photo, address, state, city) and verifies the success popup |
| Register Student With Required Fields Test | Fills only required fields (name, gender, phone) and verifies the success popup |

### `search_book_test.robot` — Search Book by Title

Tests the **Book Store** search functionality.

| Test Case | Description |
|-----------|-------------|
| Search Book By Title Test | Searches for each keyword in `search_book_data.json` and asserts all results contain the keyword |

### `delete_book_test.robot` — Delete Book from Collection

Tests the **Profile** page book deletion flow. Uses the REST API to pre-populate the user's collection before the UI test runs.

| Test Case | Description |
|-----------|-------------|
| Delete Book Test | Logs in, navigates to the profile, deletes a book, confirms the deletion dialog, and verifies the book is removed |

---

## Results

After execution, the `results/` folder contains:

| File | Description |
|------|-------------|
| `log.html` | Detailed step-by-step execution log |
| `report.html` | High-level pass/fail summary report |
| `output.xml` | Machine-readable results (for CI integration) |
| `<suite>/<test>.png` | Screenshot captured on test teardown |

Open `results/report.html` in a browser to view the test report.
