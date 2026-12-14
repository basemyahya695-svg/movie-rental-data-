# Movie Rental Data Warehouse

[Project report](warehouse_report.pdf)

## Run the project

1. Open this folder in VS Code. Use Python 3.11, the Python and Jupyter extensions, and a running MySQL 8 server. In the VS Code terminal, run `python -m pip install -r python_requirements.txt` and select that Python environment as the notebook kernel.
2. From this folder, connect with `mysql -h 127.0.0.1 -P 3307 -u root -p`. If your MySQL port or username differs, adjust the command and the connection cell in each notebook.
3. For a fresh setup, enter the following commands in the MySQL console. The source dump replaces tables in the selected source database. If both project databases are already set up, continue to the notebooks.

   ```sql
   CREATE DATABASE IF NOT EXISTS movie_rental_source;
   USE movie_rental_source;
   SOURCE import_source.sql;
   SOURCE create_warehouse.sql;
   ```

4. Run the notebooks in order, from top to bottom. Enter your MySQL password at each prompt.

   1. `check_mysql.ipynb`
   2. `explore_source.ipynb`
   3. `load_warehouse.ipynb`
   4. `analyze_rentals.ipynb`

The analysis notebook displays the charts and creates its own output folders for exported charts and CSVs. To view the live facts and dimensions in a MySQL client, run `view_warehouse.sql`.

