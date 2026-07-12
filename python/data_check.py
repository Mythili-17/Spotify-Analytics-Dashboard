import pandas as pd

df = pd.read_csv("spotify-tracks-dataset-detailed.csv")

# print("Rows:", df.shape[0])
# print("Columns:", df.shape[1])
# print(df.head())
# print(df.columns)
# print(df.dtypes)
# print(df.isnull().sum())
# print(df.describe())
# top_genres = df['track_genre'].value_counts().head(10)
# print(top_genres)
# print(df.duplicated().sum())
# print(df.info())
# df = df.dropna()
# print(df.shape)
# df = df.drop_duplicates()
# print(df.shape)
# print(df.duplicated().sum())


# BUSINESS QUESTION - top genres based on popularity using groupby
# genre_popularity = (df.groupby('track_genre')['popularity'].mean().sort_values(ascending = False))
# print(genre_popularity.head(10))

# Next Business Question Which genres have the most tracks?
most_tracks = df['track_genre'].value_counts()
print(most_tracks.head(10))


