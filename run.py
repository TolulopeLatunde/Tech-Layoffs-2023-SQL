import duckdb
from pathlib import Path

def run():
    with duckdb.connect() as db:
        source = Path(__file__).parent / "Tech Layoffs 2023.csv"
        db.execute("CREATE TABLE raw AS SELECT * FROM read_csv(?, all_varchar=true, nullstr=['', 'NULL', 'null'])", [str(source)])
        
        db.execute((Path(__file__).parent / "analysis.sql").read_text())
        raw=db.execute("SELECT count(*) FROM raw").fetchone()[0]
        clean=db.execute("SELECT count(*) FROM cleaned").fetchone()[0]
        assert 0 < clean <= raw
        assert db.execute("SELECT count(*) FROM cleaned WHERE total_laid_off<0 OR percentage_laid_off NOT BETWEEN 0 AND 1").fetchone()[0]==0
        assert db.execute("SELECT count(*) FROM (SELECT DISTINCT * FROM cleaned)").fetchone()[0]==clean
        print({"raw_rows":raw,"clean_rows":clean,"removed_rows":raw-clean})
if __name__=="__main__":
    run()
