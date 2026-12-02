# nw_dw_6830205939
วิชญาพร แผงบุดดา 683020593-9 
# **Command Lines**
- Create python env. with the name: .venv
`python -m venv .venv`

```python
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python scripts/data_extract.py
pip install duckdb dbt-duckdb

print('Hello World')
```
python scripts/query.py "DESCRIBE raw.employees" # เช็คว่ามีกี่แถว
dbt run --select stg_employees #test test