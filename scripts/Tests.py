import os
from pathlib import Path
import duckdb

os.chdir(Path(__file__).resolve().parent.parent / 'analytics')

con = duckdb.connect('data/dev.duckdb', read_only=True)
con.sql("select * from top_locations limit 40").show()
con.close()