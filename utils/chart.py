import plotly.express as px
from database import fetch_data
from utils.queries import AIRLINE_REVENUE
import plotly.graph_objects as go
from database import fetch_data


def airline_revenue_chart():

    df = fetch_data(AIRLINE_REVENUE)

    fig = px.bar(
        df,
        x="airline_name",
        y="revenue",
        color="revenue",
        text="revenue",
        template="plotly_dark"
    )

    fig.update_traces(textposition="outside")

    fig.update_layout(
        title="Revenue by Airline",
        xaxis_title="Airline",
        yaxis_title="Revenue (₹)",
        title_x=0.5,
        height=550,
        coloraxis_showscale=False
    )

    return fig

# ------------------------------------------- BOOKING CHART TREND --------------------------------------------------------

def booking_trend_chart():

    from utils.queries import BOOKING_TREND

    df = fetch_data(BOOKING_TREND)

    fig = px.line(
        df,
        x="booking_date",
        y="total_bookings",
        markers=True,
        title="Booking Trend"
    )

    fig.update_layout(
        template="plotly_dark",
        height=500,
        xaxis_title="Booking Date",
        yaxis_title="Bookings",
        title_x=0.5
    )

    return fig


# ------------------------------------- PAYMENT RELATED CHART ---------------------------------------------------
def payment_method_chart():

    from utils.queries import PAYMENT_METHOD

    df = fetch_data(PAYMENT_METHOD)

    total = df["total"].sum()

    fig = px.pie(
        df,
        names="payment_method",
        values="total",
        hole=0.68
    )

    fig.update_traces(
        textinfo="percent",
        textposition="outside",

        hovertemplate=(
            "<b>%{label}</b><br>"
            "Transactions: %{value:,}<br>"
            "Share: %{percent}"
            "<extra></extra>"
        ),

        marker=dict(
            line=dict(
                color="#07121B",
                width=3
            )
        )
    )

    fig.update_layout(
        template="plotly_dark",
        title=None,

        height=480,

        margin=dict(
            l=20,
            r=20,
            t=20,
            b=85
        ),

        plot_bgcolor="rgba(0,0,0,0)",
        paper_bgcolor="rgba(0,0,0,0)",

        font=dict(
            family="Inter, sans-serif",
            color="#DDEAF0"
        ),

        showlegend=True,

        legend=dict(
            orientation="h",

            yanchor="top",
            y=-0.08,

            xanchor="center",
            x=0.5,

            bgcolor="rgba(0,0,0,0)",

            font=dict(
                size=10,
                color="#91A8B5"
            )
        ),

        annotations=[
            dict(
                text=(
                    f"<b>{total:,}</b>"
                    "<br>"
                    "<span style='font-size:10px'>TOTAL</span>"
                ),
                x=0.5,
                y=0.5,
                showarrow=False,
                font=dict(
                    size=20,
                    color="#F1F7FA"
                )
            )
        ],

        hoverlabel=dict(
            bgcolor="#0B1B27",
            bordercolor="rgba(70,190,230,0.3)",
            font=dict(
                color="#FFFFFF"
            )
        )
    )

    return fig
# ---------------------------------------------- MONTHLY REVENUE CHART -----------------------------------------------

def monthly_revenue_chart():

    from utils.queries import MONTHLY_REVENUE

    df = fetch_data(MONTHLY_REVENUE)

    fig = px.area(
        df,
        x="Month",
        y="Revenue",
        template="plotly_dark",
        markers=True
    )

    fig.update_layout(
        title="Monthly Revenue",
        title_x=0.5,
        height=500
    )

    return fig

# ------------------------------------ SEAT ANALYSIS ----------------------------------------------------
def seat_class_chart():

    from utils.queries import SEAT_CLASS

    df = fetch_data(SEAT_CLASS)

    df = df.sort_values("total", ascending=True)

    fig = px.bar(
        df,
        x="total",
        y="seat_class",
        orientation="h",
        text="total"
    )

    fig.update_traces(
        texttemplate="%{text:,}",
        textposition="outside",

        hovertemplate=(
            "<b>%{y}</b><br>"
            "Bookings: %{x:,}"
            "<extra></extra>"
        ),

        marker=dict(
            line=dict(width=0)
        )
    )

    fig.update_layout(
        template="plotly_dark",

        title=None,

        height=430,

        margin=dict(
            l=25,
            r=70,
            t=25,
            b=35
        ),

        plot_bgcolor="rgba(0,0,0,0)",
        paper_bgcolor="rgba(0,0,0,0)",

        font=dict(
            family="Inter, sans-serif",
            color="#DDEAF0"
        ),

        xaxis=dict(
            title=None,
            showgrid=True,
            gridcolor="rgba(120,160,180,0.08)",
            zeroline=False,
            showline=False
        ),

        yaxis=dict(
            title=None,
            showgrid=False,
            zeroline=False
        ),

        showlegend=False,

        hoverlabel=dict(
            bgcolor="#0B1B27",
            bordercolor="rgba(70,190,230,0.3)",
            font=dict(
                color="#FFFFFF"
            )
        )
    )

    return fig

# ----------------------------- ROUTE BOOKING CHART -------------------------------------------------
def route_bookings_chart():

    from utils.queries import ROUTE_BOOKINGS

    df = fetch_data(ROUTE_BOOKINGS)

    # Sort so highest booking appears at top
    df = df.sort_values("total_bookings", ascending=True)

    fig = px.bar(
        df,
        x="total_bookings",
        y="route",
        orientation="h",
        text="total_bookings",
        color="total_bookings",
        color_continuous_scale="Blues"
    )

    # Value labels
    fig.update_traces(
        textposition="outside",
        textfont=dict(
            size=13,
            color="white"
        ),
        hovertemplate=(
            "<b>%{y}</b><br>"
            "Bookings: %{x:,}"
            "<extra></extra>"
        )
    )

    fig.update_layout(
        title=dict(
            text="✈ Top 10 Most Booked Flight Routes",
            x=0.02,
            xanchor="left",
            font=dict(
                size=22,
                color="white"
            )
        ),

        xaxis=dict(
            title="Number of Bookings",
            showgrid=True,
            gridcolor="rgba(255,255,255,0.08)",
            zeroline=False,
            tickfont=dict(color="#B8C7D9"),
            title_font=dict(color="#B8C7D9")
        ),

        yaxis=dict(
            title="",
            tickfont=dict(
                size=13,
                color="white"
            ),
            showgrid=False
        ),

        paper_bgcolor="rgba(0,0,0,0)",
        plot_bgcolor="rgba(0,0,0,0)",

        height=520,

        margin=dict(
            l=30,
            r=80,
            t=80,
            b=50
        ),

        coloraxis_showscale=False,

        hoverlabel=dict(
            bgcolor="#101820",
            font_size=13,
            font_color="white"
        )
    )

    return fig

# -------------------------------------- AIRPORT ANALYSIS -------------------------------------
def airport_traffic_chart():

    from utils.queries import AIRPORT_TRAFFIC

    df = fetch_data(AIRPORT_TRAFFIC)

    df = df.sort_values(
        "total_traffic",
        ascending=True
    ).head(10)

    fig = go.Figure()

    # Total traffic background
    fig.add_trace(
        go.Bar(
            y=df["airport"],
            x=df["total_traffic"],
            orientation="h",
            name="Total Traffic",
            marker=dict(
                opacity=0.18
            ),
            hovertemplate=
                "<b>%{y}</b><br>"
                "Total Traffic: %{x}<extra></extra>"
        )
    )

    # Departures
    fig.add_trace(
        go.Bar(
            y=df["airport"],
            x=df["departures"],
            orientation="h",
            name="🛫 Departures",
            marker=dict(
                opacity=0.95
            ),
            hovertemplate=
                "<b>%{y}</b><br>"
                "Departures: %{x}<extra></extra>"
        )
    )

    # Arrivals
    fig.add_trace(
        go.Bar(
            y=df["airport"],
            x=df["arrivals"],
            orientation="h",
            name="🛬 Arrivals",
            marker=dict(
                opacity=0.75
            ),
            hovertemplate=
                "<b>%{y}</b><br>"
                "Arrivals: %{x}<extra></extra>"
        )
    )

    fig.update_layout(
        title=dict(
            text="✈️ Airport Traffic Overview",
            x=0.02,
            font=dict(size=22)
        ),

        template="plotly_dark",

        barmode="group",

        height=520,

        paper_bgcolor="rgba(0,0,0,0)",
        plot_bgcolor="rgba(0,0,0,0)",

        xaxis=dict(
            title="Number of Flights",
            showgrid=True,
            gridcolor="rgba(255,255,255,0.07)",
            zeroline=False
        ),

        yaxis=dict(
            title="",
            showgrid=False
        ),

        legend=dict(
            orientation="h",
            y=1.08,
            x=0
        ),

        margin=dict(
            l=20,
            r=40,
            t=100,
            b=50
        )
    )

    return fig