from database import fetch_data


def get_value(query, column):
    df = fetch_data(query)
    return df.iloc[0][column]