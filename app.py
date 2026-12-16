
import streamlit as st
import oracledb
import pandas as pd

st.set_page_config(
    page_title="FoodLink Rwanda",
    page_icon="🍲",
    layout="wide"
)

st.title("🍲 FoodLink Rwanda")
st.caption("Smart Food Redistribution Dashboard")

# Keep the Oracle connection details for this session
if "db_user" not in st.session_state:
    st.session_state.db_user = None
    st.session_state.db_password = None

DSN = "localhost:1521/grp_i_20252sen378_divin_fl_db"


def get_connection():
    return oracledb.connect(
        user=st.session_state.db_user,
        password=st.session_state.db_password,
        dsn=DSN
    )


def load_options(sql):
    with get_connection() as conn:
        with conn.cursor() as cursor:
            cursor.execute(sql)
            return cursor.fetchall()


# ---------------- DATABASE LOGIN ----------------

if not st.session_state.db_user:

    st.subheader("Connect to Oracle")

    username = st.text_input("Oracle username")
    password = st.text_input("Oracle password", type="password")

    if st.button("Connect"):
        try:
            conn = oracledb.connect(
                user=username,
                password=password,
                dsn=DSN
            )
            conn.close()

            st.session_state.db_user = username
            st.session_state.db_password = password

            st.success("Connected successfully!")
            st.rerun()

        except Exception as error:
            st.error(f"Connection failed: {error}")

    st.stop()


# ---------------- MAIN DASHBOARD ----------------

try:
    with get_connection() as conn:

        st.success("Connected to FoodLink Oracle database.")

        # Dashboard statistics
        tables = [
            ("Donors", "DONOR"),
            ("Organizations", "COMMUNITY_ORGANIZATION"),
            ("Food Items", "FOOD_ITEM"),
            ("Donations", "DONATION"),
            ("Requests", "FOOD_REQUEST")
        ]

        st.subheader("Database Overview")
        cols = st.columns(5)

        for col, (label, table) in zip(cols, tables):
            with conn.cursor() as cursor:
                cursor.execute(f"SELECT COUNT(*) FROM {table}")
                total = cursor.fetchone()[0]
            col.metric(label, total)

        st.divider()

        # Main navigation
        tab1, tab2, tab3, tab4, tab5, tab6 = st.tabs([
	    "View Records",
	    "Add Donation",
	    "Manage Donations",
	    "Manage Requests",
	    "Analytics & Alerts",
	    "Allocation Tracking"
	])
        # ---------------- VIEW RECORDS ----------------

        with tab1:
            st.subheader("FoodLink Records")

            table_names = [
                "DONOR",
                "COMMUNITY_ORGANIZATION",
                "ADMINISTRATOR",
                "FOOD_CATEGORY",
                "FOOD_ITEM",
                "DONATION",
                "FOOD_REQUEST",
                "REQUEST_DONATION"
            ]

            selected_table = st.selectbox(
                "Choose a table",
                table_names
            )

            with conn.cursor() as cursor:
                cursor.execute(f"SELECT * FROM {selected_table}")
                records = cursor.fetchall()
                headings = [col[0] for col in cursor.description]

            st.dataframe(
                pd.DataFrame(records, columns=headings),
                use_container_width=True
            )

        # ---------------- ADD DONATION ----------------

        with tab2:
            st.subheader("Register a Food Donation")

            donors = load_options("""
                SELECT Donor_ID, Donor_Name
                FROM DONOR
                ORDER BY Donor_Name
            """)

            items = load_options("""
                SELECT Food_Item_ID, Food_Item_Name
                FROM FOOD_ITEM
                ORDER BY Food_Item_Name
            """)

            if not donors or not items:
                st.warning(
                    "Register at least one donor and one food item first."
                )
            else:
                with st.form("donation_form"):

                    donation_id = st.text_input("Donation ID")

                    donor = st.selectbox(
                        "Food donor",
                        donors,
                        format_func=lambda x: f"{x[1]} ({x[0]})"
                    )

                    item = st.selectbox(
                        "Food item",
                        items,
                        format_func=lambda x: f"{x[1]} (ID: {x[0]})"
                    )

                    quantity = st.number_input(
                        "Quantity",
                        min_value=0.01,
                        value=1.0,
                        step=0.5
                    )

                    unit = st.selectbox(
                        "Unit",
                        ["kg", "bottles", "boxes", "cans",
                         "litres", "pcs", "trays"]
                    )

                    has_expiry = st.checkbox("Add expiry date")
                    expiry = None

                    if has_expiry:
                        expiry = st.date_input("Expiry date")

                    submitted = st.form_submit_button(
                        "Save Donation"
                    )

                    if submitted:
                        if not donation_id.strip():
                            st.error("Enter a donation ID.")
                        else:
                            try:
                                with get_connection() as db:
                                    with db.cursor() as cursor:
                                        message = cursor.var(
                                            oracledb.DB_TYPE_VARCHAR, size=4000
                                        )
                                        cursor.callproc(
                                            "PR_REGISTER_DONATION",
                                            [
                                                donation_id.strip(),
                                                donor[0],
                                                item[0],
                                                quantity,
                                                unit,
                                                expiry,
                                                message
                                            ]
                                        )

                                    db.commit()

                                st.success(
                                    "Donation registered successfully!"
                                )
                                st.rerun()

                            except Exception as error:
                                st.error(f"Could not save donation: {error}")

        # ---------------- MANAGE DONATIONS ----------------

        with tab3:
            st.subheader("Update Donation Information")

            donations = load_options("""
                SELECT Donation_ID, Availability_Status, Record_Status
                FROM DONATION
                ORDER BY Donation_ID
            """)

            if donations:
                selected_donation = st.selectbox(
                    "Select donation",
                    donations,
                    format_func=lambda x: (
                        f"{x[0]} | {x[1]} | {x[2]}"
                    )
                )

                with st.form("update_donation_form"):

                    new_availability = st.selectbox(
                        "Availability status",
                        ["Available", "Collected",
                         "Expired", "Unavailable"],
                        index=[
                            "Available", "Collected",
                            "Expired", "Unavailable"
                        ].index(selected_donation[1])
                    )

                    new_record_status = st.selectbox(
                        "Record status",
                        ["Active", "Archived", "Deactivated"],
                        index=[
                            "Active", "Archived", "Deactivated"
                        ].index(selected_donation[2])
                    )

                    update_donation = st.form_submit_button(
                        "Update Donation"
                    )

                    if update_donation:
                        try:
                            with get_connection() as db:
                                with db.cursor() as cursor:
                                    message = cursor.var(
                                        oracledb.DB_TYPE_VARCHAR, size=4000
                                    )
                                    cursor.callproc(
                                        "PR_UPDATE_DONATION_STATUS",
                                        [
                                            selected_donation[0],
                                            new_availability,
                                            new_record_status,
                                            message
                                        ]
                                    )

                                db.commit()

                            st.success("Donation updated successfully!")
                            st.rerun()

                        except Exception as error:
                            st.error(f"Update failed: {error}")
            else:
                st.info("No donations are registered yet.")

        # ---------------- MANAGE REQUESTS ----------------

        with tab4:
            st.subheader("Community Food Requests")

            requests = load_options("""
                SELECT
                    r.Request_ID,
                    o.Org_Name,
                    r.Request_Date,
                    r.Request_Status,
                    r.Feedback_Message
                FROM FOOD_REQUEST r
                JOIN COMMUNITY_ORGANIZATION o
                    ON r.Org_ID = o.Org_ID
                ORDER BY r.Request_Date DESC
            """)

            if requests:
                request_data = pd.DataFrame(
                    requests,
                    columns=[
                        "Request ID",
                        "Organization",
                        "Request Date",
                        "Status",
                        "Feedback"
                    ]
                )

                st.dataframe(
                    request_data,
                    use_container_width=True
                )

                selected_request = st.selectbox(
                    "Select request to review",
                    requests,
                    format_func=lambda x: (
                        f"{x[0]} - {x[1]} ({x[3]})"
                    )
                )

                admins = load_options("""
                    SELECT Admin_ID, Admin_Name
                    FROM ADMINISTRATOR
                    ORDER BY Admin_Name
                """)

                with st.form("review_request_form"):

                    decision = st.selectbox(
                        "Decision",
                        ["Pending", "Approved", "Rejected"],
                        index=[
                            "Pending", "Approved", "Rejected"
                        ].index(selected_request[3])
                    )

                    admin_id = None

                    if admins:
                        admin = st.selectbox(
                            "Administrator",
                            admins,
                            format_func=lambda x: (
                                f"{x[1]} ({x[0]})"
                            )
                        )
                        admin_id = admin[0]

                    feedback = st.text_area(
                        "Feedback message"
                    )

                    reason = st.text_input(
                        "Rejection reason"
                    )

                    review = st.form_submit_button(
                        "Save Decision"
                    )

                    if review:
                        if decision == "Rejected" and not reason.strip():
                            st.error(
                                "Enter a reason for rejecting the request."
                            )
                        else:
                            try:
                                with get_connection() as db:
                                    with db.cursor() as cursor:
                                        feedback_value = cursor.var(
                                            oracledb.DB_TYPE_VARCHAR, size=4000
                                        )
                                        feedback_value.setvalue(
                                            0, feedback.strip() or None
                                        )
                                        message = cursor.var(
                                            oracledb.DB_TYPE_VARCHAR, size=4000
                                        )
                                        cursor.callproc(
                                            "PR_REVIEW_REQUEST",
                                            [
                                                selected_request[0],
                                                admin_id,
                                                decision,
                                                feedback_value,
                                                reason.strip() or None,
                                                message
                                            ]
                                        )

                                    db.commit()

                                st.success("Request decision saved!")
                                st.rerun()

                            except Exception as error:
                                st.error(
                                    f"Could not update request: {error}"
                                )
            else:
                st.info("No community requests have been submitted.")

        st.divider()

        if st.button("Disconnect from Oracle"):
            st.session_state.db_user = None
            st.session_state.db_password = None
            st.rerun()
	
        # ---------------- ANALYTICS AND EXPIRY ALERTS ----------------

        with tab5:
            st.subheader("Donation Analytics")

            with conn.cursor() as cursor:
                cursor.execute("""
                    SELECT
                        Availability_Status,
                        COUNT(*) AS Donation_Count,
                        NVL(SUM(Quantity), 0) AS Total_Quantity
                    FROM DONATION
                    GROUP BY Availability_Status
                    ORDER BY Availability_Status
                """)

                summary_rows = cursor.fetchall()

            if summary_rows:
                summary = pd.DataFrame(
                    summary_rows,
                    columns=[
                        "Availability Status",
                        "Donation Count",
                        "Total Quantity"
                    ]
                )

                col1, col2 = st.columns(2)

                with col1:
                    st.write("Donations by status")
                    st.bar_chart(
                        summary.set_index("Availability Status")[
                            "Donation Count"
                        ]
                    )

                with col2:
                    st.write("Quantity by status")
                    st.bar_chart(
                        summary.set_index("Availability Status")[
                            "Total Quantity"
                        ]
                    )
            else:
                st.info("No donation records available.")

            st.divider()
            st.subheader("Food Expiry Alerts")

            with conn.cursor() as cursor:
                cursor.execute("""
                    SELECT
                        d.Donation_ID,
                        dn.Donor_Name,
                        fi.Food_Item_Name,
                        d.Quantity,
                        d.Unit,
                        d.Expiry_Date,
                        TRUNC(d.Expiry_Date) - TRUNC(SYSDATE)
                            AS Days_Remaining,
                        CASE
                            WHEN TRUNC(d.Expiry_Date) < TRUNC(SYSDATE)
                                THEN 'Expired'
                            WHEN TRUNC(d.Expiry_Date) <= TRUNC(SYSDATE) + 2
                                THEN 'Critical'
                            WHEN TRUNC(d.Expiry_Date) <= TRUNC(SYSDATE) + 4
                                THEN 'High'
                            ELSE 'Warning'
                        END AS Priority
                    FROM DONATION d
                    JOIN DONOR dn
                        ON d.Donor_ID = dn.Donor_ID
                    JOIN FOOD_ITEM fi
                        ON d.Food_Item_ID = fi.Food_Item_ID
                    WHERE d.Expiry_Date IS NOT NULL
                      AND d.Availability_Status = 'Available'
                      AND d.Record_Status = 'Active'
                      AND TRUNC(d.Expiry_Date) <= TRUNC(SYSDATE) + 7
                    ORDER BY
                        CASE
                            WHEN TRUNC(d.Expiry_Date) < TRUNC(SYSDATE)
                                THEN 1
                            WHEN TRUNC(d.Expiry_Date) <= TRUNC(SYSDATE) + 2
                                THEN 2
                            WHEN TRUNC(d.Expiry_Date) <= TRUNC(SYSDATE) + 4
                                THEN 3
                            ELSE 4
                        END,
                        d.Expiry_Date
                """)

                expiry_rows = cursor.fetchall()

            if expiry_rows:
                expiry_df = pd.DataFrame(
                    expiry_rows,
                    columns=[
                        "Donation ID",
                        "Donor",
                        "Food Item",
                        "Quantity",
                        "Unit",
                        "Expiry Date",
                        "Days Remaining",
                        "Priority"
                    ]
                )

                expired = sum(
                    1 for row in expiry_rows
                    if row[7] == "Expired"
                )
                critical = sum(
                    1 for row in expiry_rows
                    if row[7] == "Critical"
                )
                high = sum(
                    1 for row in expiry_rows
                    if row[7] == "High"
                )
                warning = sum(
                    1 for row in expiry_rows
                    if row[7] == "Warning"
                )

                col1, col2, col3, col4 = st.columns(4)
                col1.metric("Expired", expired)
                col2.metric("Critical · 0–2 days", critical)
                col3.metric("High · 3–4 days", high)
                col4.metric("Warning · 5–7 days", warning)

                st.caption(
                    "Priority is calculated from the expiry date. "
                    "Expired and soon-to-expire donations appear first."
                )

                st.dataframe(
                    expiry_df,
                    use_container_width=True,
                    hide_index=True
                )
            else:
                st.success(
                    "No active available donations are expired "
                    "or expiring within the next 7 days."
                )
	        # ---------------- ALLOCATION TRACKING ----------------

        with tab6:
            st.subheader("Food Allocation Tracking")

            with conn.cursor() as cursor:
                cursor.execute("""
                    SELECT
                        rd.Request_ID,
                        rd.Donation_ID,
                        co.Org_Name,
                        fi.Food_Item_Name,
                        d.Quantity,
                        d.Unit,
                        rd.Pickup_Date,
                        rd.Collection_Status
                    FROM REQUEST_DONATION rd
                    JOIN FOOD_REQUEST fr
                        ON rd.Request_ID = fr.Request_ID
                    JOIN COMMUNITY_ORGANIZATION co
                        ON fr.Org_ID = co.Org_ID
                    JOIN DONATION d
                        ON rd.Donation_ID = d.Donation_ID
                    JOIN FOOD_ITEM fi
                        ON d.Food_Item_ID = fi.Food_Item_ID
                    ORDER BY rd.Pickup_Date DESC
                """)
                allocation_rows = cursor.fetchall()

            if allocation_rows:
                allocation_df = pd.DataFrame(
                    allocation_rows,
                    columns=[
                        "Request ID",
                        "Donation ID",
                        "Organization",
                        "Food Item",
                        "Quantity",
                        "Unit",
                        "Pickup Date",
                        "Collection Status"
                    ]
                )

                total = len(allocation_df)
                collected = (
                    allocation_df["Collection Status"] == "Collected"
                ).sum()
                scheduled = (
                    allocation_df["Collection Status"] == "Scheduled"
                ).sum()
                not_collected = (
                    allocation_df["Collection Status"] == "Not Collected"
                ).sum()

                col1, col2, col3, col4 = st.columns(4)
                col1.metric("Total Allocations", total)
                col2.metric("Collected", int(collected))
                col3.metric("Scheduled", int(scheduled))
                col4.metric("Not Collected", int(not_collected))

                statuses = ["All"] + sorted(
                    allocation_df["Collection Status"].dropna().unique()
                )

                selected_status = st.selectbox(
                    "Filter by collection status",
                    statuses
                )

                if selected_status != "All":
                    allocation_df = allocation_df[
                        allocation_df["Collection Status"]
                        == selected_status
                    ]

                st.dataframe(
                    allocation_df,
                    use_container_width=True,
                    hide_index=True
                )

            else:
                st.info("No food allocations have been recorded yet.")

            st.divider()
            st.subheader("Assign a Donation to an Approved Request")

            approved_requests = load_options("""
                SELECT fr.Request_ID, co.Org_Name
                FROM FOOD_REQUEST fr
                JOIN COMMUNITY_ORGANIZATION co
                    ON fr.Org_ID = co.Org_ID
                WHERE fr.Request_Status = 'Approved'
                ORDER BY fr.Request_Date DESC
            """)

            available_donations = load_options("""
                SELECT d.Donation_ID, fi.Food_Item_Name,
                       d.Quantity, d.Unit
                FROM DONATION d
                JOIN FOOD_ITEM fi
                    ON d.Food_Item_ID = fi.Food_Item_ID
                WHERE d.Availability_Status = 'Available'
                  AND d.Record_Status = 'Active'
                  AND (d.Expiry_Date IS NULL
                       OR TRUNC(d.Expiry_Date) >= TRUNC(SYSDATE))
                  AND NOT EXISTS (
                      SELECT 1
                      FROM REQUEST_DONATION rd
                      WHERE rd.Donation_ID = d.Donation_ID
                  )
                ORDER BY d.Expiry_Date NULLS LAST
            """)

            if not approved_requests:
                st.info("There are no approved requests available for allocation.")
            elif not available_donations:
                st.info("There are no unassigned, active donations available.")
            else:
                with st.form("assign_donation_form"):
                    request_choice = st.selectbox(
                        "Approved request",
                        approved_requests,
                        format_func=lambda x: f"{x[0]} - {x[1]}"
                    )
                    donation_choice = st.selectbox(
                        "Available donation",
                        available_donations,
                        format_func=lambda x: (
                            f"{x[0]} - {x[1]} ({x[2]} {x[3]})"
                        )
                    )
                    pickup_date = st.date_input("Pickup date")
                    assign = st.form_submit_button("Assign Donation")

                    if assign:
                        try:
                            with get_connection() as db:
                                with db.cursor() as cursor:
                                    message = cursor.var(
                                        oracledb.DB_TYPE_VARCHAR, size=4000
                                    )
                                    cursor.callproc(
                                        "PR_ASSIGN_DONATION",
                                        [
                                            request_choice[0],
                                            donation_choice[0],
                                            pickup_date,
                                            message
                                        ]
                                    )
                                db.commit()

                            st.success(
                                message.getvalue()
                                or "Donation assigned successfully."
                            )
                            st.rerun()
                        except Exception as error:
                            st.error(f"Could not assign donation: {error}")

            st.subheader("Update Collection Status")
            allocation_choices = load_options("""
                SELECT rd.Request_ID, rd.Donation_ID,
                       co.Org_Name, rd.Collection_Status
                FROM REQUEST_DONATION rd
                JOIN FOOD_REQUEST fr
                    ON rd.Request_ID = fr.Request_ID
                JOIN COMMUNITY_ORGANIZATION co
                    ON fr.Org_ID = co.Org_ID
                ORDER BY rd.Pickup_Date DESC
            """)

            if allocation_choices:
                allocation_choice = st.selectbox(
                    "Select allocation",
                    allocation_choices,
                    format_func=lambda x: (
                        f"Request {x[0]} / Donation {x[1]} - "
                        f"{x[2]} ({x[3]})"
                    )
                )
                with st.form("collection_status_form"):
                    collection_status = st.selectbox(
                        "Collection status",
                        ["Scheduled", "Collected", "Not Collected"],
                        index=[
                            "Scheduled", "Collected", "Not Collected"
                        ].index(allocation_choice[3])
                    )
                    update_collection = st.form_submit_button(
                        "Update Collection Status"
                    )
                    if update_collection:
                        try:
                            with get_connection() as db:
                                with db.cursor() as cursor:
                                    message = cursor.var(
                                        oracledb.DB_TYPE_VARCHAR, size=4000
                                    )
                                    cursor.callproc(
                                        "PR_UPDATE_COLLECTION_STATUS",
                                        [
                                            allocation_choice[0],
                                            allocation_choice[1],
                                            collection_status,
                                            message
                                        ]
                                    )
                                db.commit()
                            st.success(
                                message.getvalue()
                                or "Collection status updated."
                            )
                            st.rerun()
                        except Exception as error:
                            st.error(
                                f"Could not update collection status: {error}"
                            )

except Exception as error:
    st.error(f"Database error: {error}")
