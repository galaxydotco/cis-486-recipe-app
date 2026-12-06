# cis-486-recipe-app

# Meal Planner

> A customizable weekly meal-planning application designed to simplify recipe discovery, nutritional planning, and meal preparation for individuals and families.

---

## Table of Contents

- [Author](#author)
- [User Story](#user-story)
- [Narrative](#narrative)
- [Project Objectives](#project-objectives)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Database Architecture](#database-architecture)
- [Attribution](#attribution)
- [Code Snippet](#code-snippet)
- [Project Structure](#project-structure)
- [Wireframe](#wireframe)
- [Installation and Setup](#installation-and-setup)
- [Development Workflow](#development-workflow)
- [Testing and Verification](#testing-and-verification)
- [Project Roadmap](#project-roadmap)
- [Known Issues and Limitations](#known-issues-and-limitations)
- [Version History](#version-history)
- [License](#license)

---

## Author

**Jasmine Morgan**  
GitHub: https://github.com/galaxydotco

---

## User Story

### Primary User Story

- *As a user*
- *I want* to discover recipes and organize them into a customizable seven-day meal plan
- *So that* I can simplify meal preparation, accommodate my dietary preferences, and manage my nutritional goals.

### Recipe Discovery

- *As a user with dietary preferences*
- *I want* to search and filter recipes using categorized tags
- *So that* I can easily discover meals that accommodate my lifestyle and ingredient preferences.

### Nutritional Planning

- *As a health-conscious user*
- *I want* to sort recipes by calories and macronutrients
- *So that* I can make informed decisions about my weekly meals.

### Serving Customization

- *As an individual or someone preparing meals for a household*
- *I want* to dynamically adjust recipe serving sizes
- *So that* I can prepare the appropriate quantity of food without manually recalculating ingredient measurements.

### Grocery Planning

- *As a user preparing meals for the upcoming week*
- *I want* to generate a consolidated grocery list from my selected recipes
- *So that* I can purchase the necessary ingredients efficiently and reduce unnecessary food waste.

---

## Narrative

Meal Planner is a web-based application designed to simplify the process of discovering recipes, organizing weekly meals, and accommodating individual nutritional and dietary requirements.

I chose this project because meal planning can be a time-consuming process, particularly when balancing dietary restrictions, nutritional goals, ingredient preferences, and household size. Many recipe websites provide extensive recipe collections but require users to manually organize their meals, calculate serving adjustments, and determine which ingredients they need to purchase.

My objective is to bring these functionalities together within a single, intuitive application. Users will be able to organize recipes across a seven-day calendar, discover meals through categorized tags, compare nutritional information, and adjust ingredient quantities according to their desired number of servings.

The application is intended to accommodate a variety of users, ranging from individuals preparing high-protein meals for fitness goals to families planning meals for an entire household.

During the initial development phase, I focused on establishing the relational database architecture before implementing the website itself. This involved designing interconnected tables for recipes, ingredients, nutritional information, categorized tags, and future meal-planning functionality.

One of the primary technical considerations during this phase was determining how to store ingredients and their quantities in a way that would support dynamic recipe scaling without requiring multiple versions of the same recipe. Another consideration was developing a consistent classification system that would allow recipes to be associated with multiple dietary, cultural, ingredient-based, and nutritional tags.

Future development will focus on integrating the database with the application backend, developing an accessible user interface, implementing search and filtering functionality, and constructing the interactive weekly meal-planning system.

---

## Project Objectives

- Develop a normalized and scalable relational database.
- Provide an intuitive seven-day meal-planning experience.
- Simplify recipe discovery through categorized search filters.
- Support nutritional comparison and informed meal selection.
- Implement dynamic recipe scaling for different household sizes.
- Reduce unnecessary food waste through consolidated grocery planning.
- Implement secure database connectivity and application development practices.
- Maintain comprehensive technical documentation and version control.

---

## Features

### Current Features

- Normalized MySQL relational database.
- Structured recipe storage.
- Reusable ingredient library.
- Numerical ingredient quantities and standardized measurement units.
- Nutritional information storage.
- Categorized recipe tags with configurable colors.
- Many-to-many relationships between recipes, ingredients, and tags.
- Preliminary database structure for calendar-based meal planning.
- Git-based database development workflow.

### Planned Features

- Interactive seven-day meal-planning calendar.
- Recipe search by name.
- Multi-tag recipe filtering.
- Color-coded recipe classifications.
- Calorie and macronutrient sorting.
- Dynamic serving-size customization.
- Automatic grocery list generation.
- Ingredient exclusion filters.
- Favorite recipes.
- Saved weekly meal plans.
- Administrative recipe management.
- User authentication.
- Responsive and accessible interface.

### Recipe Tag Categories

| Category | Color | Example Tags |
|---|---|---|
| Dietary | `#369653` | Vegan, Vegetarian, Gluten-Free |
| Protein Source | `#C64D4D` | Chicken, Beef, Tofu |
| Cuisine | `#3979CF` | Japanese, Italian, Mexican |
| Ingredient | `#9363C7` | Chickpeas, Rice, Garlic |
| Nutrition | `#C28A26` | High-Protein, Low-Carb |

Tag categories are stored independently within the database, allowing their visual appearance to be modified without altering individual recipe records.

---

## Technology Stack

| Technology | Purpose | Status |
|---|---|---|
| MySQL | Relational database management | Implemented |
| SQL | Database creation and manipulation | Implemented |
| MySQL Workbench | Database administration and testing | Implemented |
| Visual Studio Code | Development environment | Implemented |
| Git | Version control | Implemented |
| GitHub | Repository hosting and collaboration | Implemented |
| HTML | Frontend structure | Planned |
| CSS | Frontend styling | Planned |
| JavaScript | Frontend interactivity | Planned |
| Backend Framework | Application logic and API | To be determined |
| Docker | Application containerization | Proposed |
| GitHub Actions | Automated testing and deployment | Proposed |

The technology stack is subject to modification as development progresses and additional project requirements are established.

---

## Database Architecture

The application utilizes a normalized MySQL relational database named `MealPlannerDB`.

The database consists of seven primary tables designed to reduce data redundancy, maintain referential integrity, and support future application functionality.

### Database Tables

| Table | Purpose |
|---|---|
| `recipes` | Stores recipe names, descriptions, instructions, serving sizes, and nutritional information. |
| `ingredients` | Maintains a reusable library of unique ingredients. |
| `recipe_ingredients` | Associates ingredients, quantities, measurement units, and preparation notes with recipes. |
| `tag_categories` | Defines recipe classification categories and their associated colors. |
| `tags` | Stores individual dietary, nutritional, cultural, and ingredient classifications. |
| `recipe_tags` | Establishes relationships between recipes and their associated tags. |
| `meal_plans` | Stores recipe assignments, calendar dates, meal types, and customized serving sizes. |

### Database Design Principles

- Relational database normalization.
- Referential integrity through primary and foreign keys.
- Reduced data redundancy.
- Reusable ingredients and recipe classifications.
- Consistent ingredient measurement units.
- Separation of database structure and seed data.
- Support for future application expansion.

### Entity Relationship Diagram

*To be added*

### Database Files

| File | Description |
|---|---|
| `database/schema.sql` | Establishes the database structure, tables, relationships, indexes, and constraints. |
| `database/seed.sql` | Populates the database with recipes, ingredients, tags, and associated relationships. |

---

## Attribution

### Libraries / Tools

- MySQL  
  https://www.mysql.com/

- MySQL Workbench  
  https://www.mysql.com/products/workbench/

- Visual Studio Code  
  https://code.visualstudio.com/

- Git  
  https://git-scm.com/

- GitHub  
  https://github.com/


### Tutorials / References

- MySQL Reference Manual  
  https://dev.mysql.com/doc/

- MySQL Workbench Documentation  
  https://dev.mysql.com/doc/workbench/en/

- GitHub Documentation  
  https://docs.github.com/

- Git Documentation  
  https://git-scm.com/doc

*Additional tutorials and references will be documented as they are utilized throughout development.*

### Recipe Data Sources

Individual recipe sources will be documented through the `source_url` field within the database where applicable.

Recipe instructions, ingredient measurements, serving sizes, and nutritional information will be reviewed for consistency and accuracy.

Third-party recipe content will be incorporated in accordance with applicable licensing and attribution requirements.

### AI Usage

- OpenAI ChatGPT was used to assist with initial database architecture planning, relational database design, SQL statement generation, and technical documentation.

AI-assisted code and documentation are subject to review, testing, and modification throughout development.

### Assets

- Original interface wireframes and additional visual assets will be documented as they are created.
- Third-party recipe images will be attributed to their respective sources where applicable.

---

## Code Snippet

### Dynamic Recipe Serving-Size Calculation

```sql
SELECT
    i.ingredient_name,
    ri.quantity AS original_quantity,
    ri.quantity * (4.0 / r.base_servings)
        AS scaled_quantity,
    ri.unit
FROM recipe_ingredients ri
JOIN ingredients i
    ON ri.ingredient_id = i.ingredient_id
JOIN recipes r
    ON ri.recipe_id = r.recipe_id
WHERE r.recipe_id = 1;
```
v0.1.0 Snippet: This SQL query demonstrates how the application can dynamically calculate ingredient quantities based on a user's desired number of servings.

**Why It Matters**

Recipe scaling is a central component of the Meal Planner application. Users may be preparing meals for themselves, multiple individuals, or an entire household.

Rather than storing duplicate recipes for different serving sizes, the database maintains a single original recipe and calculates adjusted ingredient quantities dynamically.

**How It Works**

The query joins the recipe, ingredient, and recipe-ingredient tables to retrieve the original ingredient quantities and serving size.

The desired serving size is divided by the original serving size to determine a scaling multiplier. Each ingredient quantity is then multiplied by this value.

For example, if a recipe originally serves two people and the user wishes to prepare four servings, each ingredient quantity is multiplied by two.

This query serves as a preliminary demonstration of the calculation that will eventually be integrated into the application's backend.

---

## Project Structure

```text
.
├── database/
│   ├── schema.sql
│   └── seed.sql
└── README.md
```

### Planned Project Structure

```text
.
├── .github/
│   ├── ISSUE_TEMPLATE/
│   ├── workflows/
│   ├── RELEASE_TEMPLATE.md
│   └── PULL_REQUEST_TEMPLATE.md
├── database/
│   ├── schema.sql
│   ├── seed.sql
├── docs/
│   ├── DATABASE.md
│   ├── REQUIREMENTS.md
│   ├── ROADMAP.md
│   ├── TESTING.md
│   ├── ERD.png
│   └── wireframe.png
├── backend/
├── frontend/
├── assets/
├── CHANGELOG.md
├── CONTRIBUTING.md
└── README.md
```

Additional files and directories will be introduced as application development progresses.

---

## Wireframe

*The application wireframe is currently in development.*

The planned interface will consist of a weekly meal-planning calendar, a recipe discovery panel, categorized recipe filters, and a detailed recipe view.

### Planned Interface Components

- Seven-day meal-planning calendar.
- Interactive meal selection.
- Recipe search bar.
- Categorized and color-coded recipe tags.
- Nutritional sorting controls.
- Recipe preview cards.
- Detailed recipe information.
- Serving-size adjustment controls.
- Dynamically calculated ingredient quantities.
- Weekly grocery list interface.

---

## Installation and Setup

### Prerequisites

- MySQL Server 8 or a compatible newer version.
- MySQL Workbench or another compatible SQL client.
- Git.
- Visual Studio Code or another development environment.

## Development Workflow

The project utilizes Git and GitHub to maintain a version-controlled development environment.

Database structure and recipe data are maintained separately to simplify incremental development and improve maintainability.

### Release Management

Significant development milestones will be documented through GitHub Releases.

Release documentation will include:

- Release overview.
- New features.
- Technical improvements.
- Modified files.
- Database changes.
- Bug fixes.
- Testing and verification.
- Known issues and limitations.
- Installation or upgrade requirements.
- Planned improvements.

---

## Testing and Verification

Testing will be conducted throughout development to ensure database integrity, functionality, security, and usability.

### Database Testing

| Test | Expected Result | Status |
|---|---|---|
| Database initialization | Database and associated tables are created | Initial setup complete |
| Recipe insertion | Recipe records are successfully stored | Requires documented verification |
| Ingredient relationships | Ingredients are correctly associated with recipes | Pending documented verification |
| Tag relationships | Recipes display applicable classifications | Pending |
| Duplicate ingredient prevention | Existing ingredient names are not duplicated | Pending |
| Recipe scaling | Ingredient quantities adjust proportionally | Pending |
| Nutritional sorting | Recipes are ordered by nutritional values | Pending |
| Multi-tag filtering | Recipes match selected classification criteria | Pending |
| Referential integrity | Invalid foreign key relationships are rejected | Pending |


## Project Roadmap

### Phase 1 — Database Foundation

- [x] Establish GitHub repository.
- [x] Design relational database architecture.
- [x] Create initial database schema.
- [x] Establish initial seed data.
- [x] Establish incremental database development workflow.
- [ ] Create entity relationship diagram.
- [ ] Complete database documentation.

### Phase 2 — Recipe Collection and Validation

- [ ] Expand recipe collection.
- [ ] Standardize ingredient measurements.
- [ ] Establish nutritional classification criteria.
- [ ] Verify nutritional information.
- [ ] Document recipe sources.
- [ ] Validate database relationships.

### Phase 3 — Backend Development

- [ ] Select backend framework.
- [ ] Establish secure database connectivity.
- [ ] Implement recipe search endpoints.
- [ ] Implement recipe filtering.
- [ ] Implement nutritional sorting.
- [ ] Implement serving-size calculations.
- [ ] Implement meal-planning functionality.

### Phase 4 — Frontend Development

- [ ] Create application wireframe.
- [ ] Establish visual design.
- [ ] Develop recipe discovery interface.
- [ ] Develop interactive weekly calendar.
- [ ] Implement categorized recipe tags.
- [ ] Implement nutritional filters.
- [ ] Implement serving-size controls.
- [ ] Develop grocery list interface.

### Phase 5 — Security and Administration

- [ ] Implement user authentication.
- [ ] Implement authorization controls.
- [ ] Develop administrative recipe management.
- [ ] Implement secure input handling.
- [ ] Conduct application security testing.

### Phase 6 — Testing and Deployment

- [ ] Conduct comprehensive functionality testing.
- [ ] Conduct accessibility testing.
- [ ] Validate responsive design.
- [ ] Resolve identified issues.
- [ ] Prepare deployment environment.
- [ ] Publish final project release.

---

## Known Issues and Limitations

The project is currently in pre-alpha development and is not intended for production use.

Current limitations include:

- The recipe collection remains limited.
- Some nutritional information may be unavailable or require verification.
- Recipe information is currently entered through SQL statements.
- Repeated execution of the seed file may cause duplicate record errors.
- Backend application functionality has not yet been implemented.
- The frontend interface has not yet been developed.
- User authentication and persistent user-specific meal plans are not yet available.

Additional issues will be documented through GitHub Issues as they are identified.

---

## Version History

| Version | Release Title | Status |
|---|---|---|
| v0.1.0 | Database Foundation & Initial Development | Initial development |

Detailed release notes will be maintained in the GitHub Releases section.

---

**Author:** Jasmine Morgan  
**Project Status:** Active Development — Pre-Alpha  
**Current Development Phase:** Database Foundation
