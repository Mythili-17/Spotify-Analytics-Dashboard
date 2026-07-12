import pandas as pd
from sqlalchemy import create_engine

# Load CSV
df = pd.read_csv("spotify_cleaned.csv")

print("Rows in CSV:", len(df))

# MySQL Connection
engine = create_engine(
    "mysql+pymysql://root:Mythili%401306@localhost:3306/spotify_analytics"
)

# Upload to MySQL
df.to_sql(
    "spotify_tracks",
    con=engine,
    if_exists="replace",
    index=False
)

print("Upload Complete!")