# FoodLink Rwanda – Food Waste Reduction and Redistribution Management System

**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Academic year:** 2026–2027

## 1. Problem Statement

Food businesses may have surplus food that is still safe to eat, while community organizations may need food assistance. When donations, requests, expiry information and collections are handled separately, it can be difficult to know what food is available, which requests have been approved and whether a donation has been collected. FoodLink Rwanda addresses this coordination and record-keeping problem.

## 2. Proposed Solution

FoodLink Rwanda is an Oracle Database 21c system for recording food donors, community organizations, food items, donations, requests and request-to-donation matches. Donors can have donation records entered, community organizations can submit requests, and administrators can review requests and record decisions. The system will track quantities, units, expiry dates, availability and collection status.

Food safety is a core rule: expired or otherwise unsafe food must not be approved for allocation or distribution. The system will also preserve request decisions and collection records so that activities can be reviewed.

## 3. Data Source

The current project dataset is `data/raw/foodlink_food_donation_data.csv`. Its dataset card records 650 source rows, 35 columns and 40 exact duplicate rows. It is a **synthetic demonstration dataset supplied for this academic project**, not real data collected from Rwandan restaurants or community organizations. Its sample names, contact details and locations must not be presented as real records.

The dataset is used to demonstrate the database design, normalization, loading and testing workflow. Any future real operational data would require an appropriate source, permission and privacy review. The original CSV is retained unchanged; data cleaning is documented separately in the later implementation phase.

## 4. Planned Database Tables

The Phase II logical design contains eight tables:

1. **DONOR** – people or businesses offering food.
2. **COMMUNITY_ORGANIZATION** – organizations submitting food requests.
3. **ADMINISTRATOR** – users responsible for reviewing requests.
4. **FOOD_CATEGORY** – categories used to classify food.
5. **FOOD_ITEM** – food names linked to categories.
6. **DONATION** – donated food, quantity, expiry and availability.
7. **FOOD_REQUEST** – requests and their review decisions.
8. **REQUEST_DONATION** – matches between requests and donations, including collection details.

The junction table supports a many-to-many relationship: one request may be matched with multiple donations, and one donation may contribute to multiple requests. Only approved requests may proceed to fulfilment.

## 5. Planned PL/SQL Features

- **Procedures** to register donations and process request decisions.
- **Functions** to check available quantities and whether food is eligible for allocation.
- **Cursors** to produce reports about donations, requests and collections.
- **Packages** to group related donation and request operations.
- **Records and collections**, including **BULK COLLECT** and **FORALL**, for structured and efficient data processing.
- **Triggers** to enforce selected business rules and record important changes in an audit log.
- **Exception handling** to respond safely to invalid operations, missing records and rule violations.

The exact procedures, functions, triggers and packages will be documented with the implementation as they are completed.

## 6. Innovation

The planned innovation is a Python Streamlit interface connected to the Oracle database. It will provide an accessible way to view and manage donors, organizations, donations, requests and collection information without relying only on SQL Developer. The application will call the database operations, while the main business rules remain enforced in PL/SQL. The interface will be demonstrated with the project's test data.

## 7. References

- National Institute of Statistics of Rwanda. (2024). *Rwanda Seasonal Agricultural Survey 2024* [catalogue reference for agricultural context; not the source of the synthetic operational CSV]. https://microdata.statistics.gov.rw/index.php/catalog/113
- Oracle. (2024). *Oracle Database PL/SQL Language Reference, 21c*. https://docs.oracle.com/en/database/oracle/oracle-database/21/lnpls/
- World Bank. (2020). *Rwanda Food Smart: Country diagnostic*. https://documents.worldbank.org/curated/en/288911601302842762/pdf/Rwanda-Food-Smart-Country-Diagnostic.pdf
- Oroski, F. de A., & da Silva, J. M. (2023). Understanding food waste-reducing platforms: A mini-review. *Waste Management & Research, 41*(4), 816–827. https://doi.org/10.1177/0734242X221135248
- Tanksale, A., Dalal, J., & Dubey, N. (2024). Integrated foodbank network design: Model and a case study. *International Journal of Production Economics, 277*, 109385. https://doi.org/10.1016/j.ijpe.2024.109385
- Olio. (2024, November 18). *Olio partners with waste giant Biffa to tackle hunger crisis*. https://olioapp.com/business/2024/11/18/olio-partners-with-waste-giant-biffa-to-tackle-hunger-crisis/
