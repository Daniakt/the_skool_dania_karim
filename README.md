# the_skool_dania_karim
SQL and DuckDB analysis of MYH application results 2025.

## Tools Used
- SQL
- DuckDB
- Python
- Jupyter Notebook
- uv
- GitHub

## Installation
Clone the repository:
git clone git@github.com:Daniakt/the_skool_dania_karim.git
cd the_skool_dania_karim

Install the Python dependencies:
uv sync## Installation

Clone the repository:

```bash
git clone git@github.com:Daniakt/the_skool_dania_karim.git
cd the_skool_dania_karim
```

Install the Python dependencies:

```bash
uv sync
```

## Connect to DuckDB
Open the database:
duckdb the_skool.duckdb

Import data and run the SQL scripts:
.read sql/task_0.sql
.read sql/task_1.sql
.read sql/task_2.sql

Disconnect from DuckDB:
.quit

## Python and DuckDB
Open `task_3.ipynb` in VS Code and run all cells with Python environment.

Connect to the database:
import duckdb
conn = duckdb.connect("the_skool.duckdb")

Disconnect from the database:
conn.close()

## Task 0
I imported Table 3 from Excel into DuckDB.
The dataset contains 1184 applications.

## Task 1
I used SQL to analyze applications and decisions.

Number of applications per education area:

![Task 1a](images/Task_1a.png)

Percentage of distance and on site education:

![Task 1h](images/Task_1h.png)

## Task 2
I created three questions using window functions,
set operations and regex.

Result from my window function:

![Task 2a](images/Task_2a.png)

## Task 3
I used Python and SQL to combine Table 3 and Table 4.

The combined data contains 1725 rows and
1184 unique applications.

Applications with multiple lokations have
the same decision in each location.

295 applications include more than one location.

![Task 3b](images/Task_3b.png)

YH Akademin AB has applications in the most
lokations, with a total of 38.

![Task 3c](images/Task_3c.png)

## AI usage
I used ChatGPT to understand how to make a useful readme, how to upplode pictures in the readme and understand errors.