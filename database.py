import mysql.connector
import pandas as pd
import streamlit as st


def get_connection():
    """
    Create and return a MySQL database connection.
    """

    connection = mysql.connector.connect(
        host=st.secrets["mysql"]["host"],
        user=st.secrets["mysql"]["user"],
        password=st.secrets["mysql"]["password"],
        port=st.secrets["mysql"]["port"],
        database=st.secrets["mysql"]["database"]
    )

    return connection


def fetch_data(query):
    """
    Execute SQL query and return result as DataFrame.
    """

    conn = get_connection()

    df = pd.read_sql(query, conn)

    conn.close()

    return df