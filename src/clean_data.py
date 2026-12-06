import pandas as pd
from sqlalchemy import create_engine

print('Loading raw data...')
df = pd.read_csv("data/raw/layoffs_events.csv")   #load csv file from the raw folder

#drop useless columns that do not business questions
cols_to_drop = ["funding_usd_millions",
                "funding_band",
                "ai_related",
               "event_id",
                "week_of_year",
                "source_url", "source_attribution"
               ] #
df = df.drop(columns=cols_to_drop)
#print(df)

#clean txt columns
text_cols = ["company",
            "hq_city",
            "country",
            "industry",
            "funding_stage"]       #all text columns we are working with
for col in text_cols:
    df[col] = df[col].fillna("Unknown").str.strip()   #replaces every missing text with unknown and removes all empty spaces

#fix data types
df["layoff_date"] = pd.to_datetime(df["layoff_date"])  #convert to python datetime objects

#convert the float headcount into an integer
df["laid_off_count"] = df["laid_off_count"].astype(int)

#create helper columns for sql
df["year_month"] = df["layoff_date"].dt.strftime("%Y-%m")   #combined year month string for easy sorting

#push to postgre
print("pushing to postgres ....")
engine = create_engine("postgresql+psycopg://postgres:172123@localhost:5432/layoffs_db")
df.to_sql("stg_layoffs", engine, if_exists="replace", index=False)  #to_sql now holds the dataframe, table name and engine

print(f"Successfully cleaned and loaded {len(df)} rows to the 'stg_layoffs' table.")


    
