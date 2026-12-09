# FoodLink Rwanda — Phase IV Physical ERD

This crow's-foot ERD matches the eight Oracle tables created for FoodLink. It shows the columns, Oracle data types and sizes, primary/foreign/unique keys, nullability, defaults, CHECK constraints and delete actions. The Mermaid diagram is also kept in `erd.mmd` so I can edit it later.

```mermaid
erDiagram
    DONOR ||--o{ DONATION : "offers; delete NO ACTION"
    FOOD_CATEGORY ||--o{ FOOD_ITEM : "classifies; delete NO ACTION"
    FOOD_ITEM ||--o{ DONATION : "identifies; delete NO ACTION"
    COMMUNITY_ORGANIZATION ||--o{ FOOD_REQUEST : "submits; delete NO ACTION"
    ADMINISTRATOR o|--o{ FOOD_REQUEST : "reviews; delete SET NULL"
    FOOD_REQUEST ||--o{ REQUEST_DONATION : "matched_by; delete CASCADE"
    DONATION ||--o{ REQUEST_DONATION : "associated_with; delete NO ACTION"

    DONOR {
        varchar2(10) Donor_ID PK "NOT NULL"
        varchar2(100) Donor_Name "NOT NULL"
        varchar2(30) Donor_Type "NULL; CK ck_donor_type"
        varchar2(100) Donor_Email "NULL"
        varchar2(25) Donor_Phone "NULL"
    }
    COMMUNITY_ORGANIZATION {
        varchar2(10) Org_ID PK "NOT NULL"
        varchar2(100) Org_Name "NOT NULL"
        varchar2(40) Org_Type "NULL"
        varchar2(100) Contact_Person "NULL"
        varchar2(25) Org_Phone "NULL"
    }
    ADMINISTRATOR {
        varchar2(10) Admin_ID PK "NOT NULL"
        varchar2(100) Admin_Name "NOT NULL"
        varchar2(100) Admin_Email UK "NULL; uq_admin_email"
    }
    FOOD_CATEGORY {
        number Category_ID PK "IDENTITY; NOT NULL"
        varchar2(50) Category_Name UK "NOT NULL; uq_category_name"
    }
    FOOD_ITEM {
        number Food_Item_ID PK "IDENTITY; NOT NULL"
        varchar2(100) Food_Item_Name UK "NOT NULL; uq_food_item"
        number Category_ID FK "NOT NULL; fk_item_category"
    }
    DONATION {
        varchar2(10) Donation_ID PK "NOT NULL"
        varchar2(10) Donor_ID FK "NOT NULL; fk_donation_donor"
        number Food_Item_ID FK "NOT NULL; fk_donation_item"
        number(10,2) Quantity "NOT NULL; CK > 0"
        varchar2(20) Unit "NULL; DEFAULT kg; CK ck_donation_unit"
        date Expiry_Date "NULL"
        varchar2(20) Availability_Status "NULL; DEFAULT Available; CK ck_availability"
        varchar2(20) Record_Status "NULL; DEFAULT Active; CK ck_record_status"
    }
    FOOD_REQUEST {
        varchar2(10) Request_ID PK "NOT NULL"
        varchar2(10) Org_ID FK "NOT NULL; fk_request_org"
        varchar2(10) Admin_ID FK "NULL; fk_request_admin; ON DELETE SET NULL"
        date Request_Date "NOT NULL"
        varchar2(20) Request_Status "NULL; DEFAULT Pending; CK ck_request_status"
        date Decision_Date "NULL"
        varchar2(300) Rejection_Reason "NULL"
        varchar2(500) Feedback_Message "NULL"
    }
    REQUEST_DONATION {
        varchar2(10) Request_ID PK, FK "NOT NULL; fk_rd_request; ON DELETE CASCADE"
        varchar2(10) Donation_ID PK, FK "NOT NULL; fk_rd_donation; NO ACTION"
        date Pickup_Date "NULL"
        varchar2(20) Collection_Status "NULL; DEFAULT Not Collected; CK ck_collection_status"
    }
```

- `REQUEST_DONATION` is the junction table. Its composite primary key is `(Request_ID, Donation_ID)`.
- Delete actions: `FOOD_REQUEST → REQUEST_DONATION` is CASCADE; `ADMINISTRATOR → FOOD_REQUEST` is SET NULL; all other foreign keys use the default NO ACTION.
- Columns with DEFAULT values remain nullable unless separately declared NOT NULL.
- For complete column purposes and constraint definitions, see [data_dictionary.md](data_dictionary.md). Editable Mermaid source: [erd.mmd](erd.mmd).
