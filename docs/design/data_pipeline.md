# FoodLink Rwanda – Data Pipeline

This diagram summarizes how FoodLink data moves from source files into the Oracle database and how the interactive dashboard reads the operational data.

```mermaid
flowchart TD
    A["Source CSV data"] --> B["Raw data / staging area"]
    B --> C["Data validation and cleaning"]
    C --> D["Normalization and data mapping"]
    D --> E["Oracle Database 21c operational tables"]

    E --> F["PL/SQL rules, constraints and triggers"]
    E --> G["Database views and reporting queries"]
    F --> H["Auditing and access control"]
    G --> I["Python oracledb connection"]
    H --> I
    I --> J["Streamlit FoodLink Dashboard"]
    J --> K["Dashboard users"]

    K --> L["View records, analytics and expiry alerts"]
    L --> J
```

## Pipeline stages

1. **Source CSV data:** The project uses a demonstration dataset as its source. The dataset is synthetic and should not be described as actual donations collected from Rwandan organizations.
2. **Staging:** Raw source data is loaded into the database staging area before operational use.
3. **Validation and cleaning:** Data is checked and cleaned before it is transferred to the operational structure.
4. **Normalization and mapping:** Source fields are mapped to the FoodLink relational design to reduce duplication and maintain consistent relationships.
5. **Operational database:** Validated information is stored in the Oracle tables, including DONOR, COMMUNITY_ORGANIZATION, FOOD_ITEM, DONATION, FOOD_REQUEST and REQUEST_DONATION.
6. **Database controls:** Constraints, PL/SQL rules, triggers, auditing and role-based privileges help protect the operational data.
7. **Application access:** Python connects to Oracle using the oracledb driver. Streamlit presents database information and dashboard features to users.

## Important distinction

The dashboard reads live information from the connected Oracle PDB. It does not use a separate hard-coded dataset for its analytics and expiry alerts. Write operations remain subject to the database rules and privileges.
