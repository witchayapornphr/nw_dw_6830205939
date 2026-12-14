import streamlit as st
from pathlib import Path
import duckdb


st.set_page_config(page_title="คลังข้อมูล Northwind", layout="wide")

st.markdown(
    "<h1 style='color: gray;'>hello world: This is my streamlit app: Miss Witchayaporn_Phaengbudda ID:683020593-9</h1>",
    unsafe_allow_html=True
)


st.title("คลังข้อมูล Northwind")
st.subheader("ชื่อตารางแยกตาม schema")

database_path = Path(__file__).resolve().parent / "scripts" / "northwind.duckdb"
schemas = {
    "raw": ("raw",),
    "staging": ("staging", "main_staging"),
    "warehouse": ("warehouse", "main_warehouse"),
}
if not database_path.exists():
    st.error(f"ไม่พบไฟล์ฐานข้อมูล: {database_path}")
    st.stop()

connection = duckdb.connect(str(database_path), read_only=True)
try:
    table_metadata = connection.execute(
        """
        select table_schema, table_name
        from information_schema.tables
        where table_schema in (
            'raw', 'staging', 'warehouse', 'main_staging', 'main_warehouse'
        )
        order by table_schema, table_name
        """
    ).fetchall()
finally:
    connection.close()

tables_by_schema = {schema_name: [] for schema_name in schemas}
for actual_schema, table_name in table_metadata:
    schema_name = next(
        name for name, actual_names in schemas.items()
        if actual_schema in actual_names
    )
    tables_by_schema[schema_name].append(table_name)

schema_columns = st.columns(len(tables_by_schema))
for column, (schema_name, table_names) in zip(
    schema_columns, tables_by_schema.items()
):
    with column:
        st.markdown(f"### {schema_name} — {len(table_names)} ตาราง")
        if table_names:
            st.markdown("\n".join(f"- {table_name}" for table_name in table_names))
        else:
            st.caption("ไม่มีตาราง")