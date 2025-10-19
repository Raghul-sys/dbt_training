# DBT Training Project

A comprehensive dbt (data build tool) project for learning and practicing data transformation workflows using Snowflake as the data warehouse.

## Project Overview

This project demonstrates modern data engineering practices using dbt to transform raw data into analytics-ready datasets. The project follows dbt best practices with a layered approach:

- **Staging Layer (`stg`)**: Raw data cleaning and standardization
- **Intermediate Layer (`int`)**: Business logic and data joining
- **Core Layer (`core`)**: Final analytics-ready models

## Prerequisites

- Python 3.7 or higher
- Access to a Snowflake account
- Basic understanding of SQL and data modeling concepts

## Installation & Setup

### 1. Environment Setup

Create and activate a Python virtual environment:

```bash
python3 -m venv dbt-env
source dbt-env/bin/activate  # On macOS/Linux
# dbt-env\Scripts\activate   # On Windows
```

### 2. Install dbt with Snowflake Adapter

```bash
pip install dbt-snowflake
```

### 3. Project Configuration

Navigate to the project directory and set up environment variables:

```bash
cd training_project
export DBT_PROFILES_DIR=$(pwd)
export DBT_PROJECT_DIR=$(pwd)
```

### 4. Verify Connection

Test your Snowflake connection:

```bash
dbt debug
```

## Project Structure

```
training_project/
├── analyses/          # Analytical SQL files
├── macros/           # Reusable SQL macros
│   └── get_custom_schema.sql
├── models/           # dbt models
│   ├── stg/         # Staging models
│   ├── int/         # Intermediate models
│   └── core/        # Core business logic models
├── seeds/           # CSV files for reference data
├── snapshots/       # SCD Type 2 snapshots
├── tests/           # Custom data tests
├── dbt_project.yml  # Project configuration
└── profiles.yml     # Connection profiles
```

## Configuration Details

### Database Connection
- **Data Warehouse**: Snowflake
- **Database**: `staging`
- **Default Schema**: `stg`
- **Warehouse**: `COMPUTE_WH`

### Model Materialization Strategy
- **Staging models**: Materialized as tables in `stg` schema
- **Intermediate models**: Materialized as tables in `int` schema
- **Seeds**: Loaded into `stg` schema

## Common dbt Commands

### Development Workflow

```bash
# Test connection and configuration
dbt debug

# Run all models
dbt run

# Run specific model
dbt run -s model_name

# Run models with dependencies
dbt run -s +model_name+

# Test data quality
dbt test

# Run specific test
dbt test -s model_name
```

### Documentation

```bash
# Generate documentation
dbt docs generate

# Serve documentation locally
dbt docs serve
```

### Data Loading

```bash
# Load seed files
dbt seed

# Load specific seed file
dbt seed -s seed_name
```

### Snapshots

```bash
# Run all snapshots
dbt snapshot

# Run specific snapshot
dbt snapshot -s snapshot_name
```

## Development Best Practices

1. **Model Naming**: Use clear, descriptive names with prefixes (`stg_`, `int_`, `fct_`, `dim_`)
2. **Documentation**: Document all models and columns in `.yml` files
3. **Testing**: Add data quality tests for critical business logic
4. **Version Control**: Commit changes regularly with meaningful messages
5. **Incremental Models**: Use for large datasets to improve performance

## Troubleshooting

### Logs and Artifacts

- **Logs**: Check `logs/dbt.log` for detailed execution logs
- **Compiled SQL**: Find generated SQL in `target/compiled/`
- **Run Artifacts**: View execution metadata in `target/run_results.json`

### Common Issues

1. **Connection Errors**: Verify Snowflake credentials in `profiles.yml`
2. **Schema Permissions**: Ensure your user has appropriate database permissions
3. **Model Dependencies**: Check for circular dependencies using `dbt deps`

## Resources

- [dbt Documentation](https://docs.getdbt.com/)
- [dbt Snowflake Adapter](https://docs.getdbt.com/reference/warehouse-profiles/snowflake-profile)
- [dbt Best Practices](https://docs.getdbt.com/guides/best-practices)
- [Snowflake Documentation](https://docs.snowflake.com/)

---

**Note**: This is a training project. Ensure you're using appropriate development credentials and not production data.