# FoodLink Logical ERD

The diagram below is the logical crow's-foot ERD for Phase II. GitHub renders this Mermaid diagram when viewing this Markdown file.

```mermaid
erDiagram
    DONOR ||--o{ DONATION : offers
    FOOD_CATEGORY ||--o{ FOOD_ITEM : classifies
    FOOD_ITEM ||--o{ DONATION : identifies
    COMMUNITY_ORGANIZATION ||--o{ FOOD_REQUEST : submits
    ADMINISTRATOR o|--o{ FOOD_REQUEST : reviews
    FOOD_REQUEST ||--o{ REQUEST_DONATION : matched_by
    DONATION ||--o{ REQUEST_DONATION : allocated_to
    DONATION ||--o{ DONATION_DIETARY_TAG : has
    DIETARY_TAG ||--o{ DONATION_DIETARY_TAG : labels

    DONOR {
        string Donor_ID PK
        string Donor_Name
        string Donor_Type
        string Donor_Email
        string Donor_Phone
        string Donor_Address
        string Donor_District
    }
    COMMUNITY_ORGANIZATION {
        string Org_ID PK
        string Org_Name
        string Org_Type
        string Contact_Person
        string Org_Email
        string Org_Phone
        string Org_Address
        string Org_District
    }
    ADMINISTRATOR {
        string Admin_ID PK
        string Admin_Name
        string Admin_Email
    }
    FOOD_CATEGORY {
        int Category_ID PK
        string Category_Name UK
    }
    FOOD_ITEM {
        int Food_Item_ID PK
        string Food_Item_Name UK
        int Category_ID FK
    }
    DONATION {
        string Donation_ID PK
        string Donor_ID FK
        int Food_Item_ID FK
        decimal Quantity
        string Unit
        date Expiry_Date
        string Availability_Status\n        string Record_Status
    }
    FOOD_REQUEST {
        string Request_ID PK
        string Org_ID FK
        string Admin_ID FK
        date Request_Date
        string Request_Status
        date Decision_Date
        string Rejection_Reason
        string Feedback_Message
    }
    REQUEST_DONATION {
        string Request_ID PK, FK
        string Donation_ID PK, FK
        date Pickup_Date
        string Collection_Status
        string Record_Status
    }
    DIETARY_TAG {
        int Tag_ID PK
        string Tag_Name UK
    }
    DONATION_DIETARY_TAG {
        string Donation_ID PK, FK
        int Tag_ID PK, FK
    }
```

For the full column meanings, keys, required/optional rules and cardinalities, see [data_dictionary.md](data_dictionary.md). The editable Mermaid source is [erd.mmd](erd.mmd).
