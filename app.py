import streamlit as st
import base64

from utils.metrics import get_value
from utils.queries import (
    TOTAL_REVENUE,
    TOTAL_BOOKINGS,
    TOTAL_PASSENGERS,
    TOTAL_FLIGHTS,
    TOTAL_AIRLINES,
    AVERAGE_TICKET_PRICE
)

from utils.chart import (
    airline_revenue_chart,
    booking_trend_chart,
    payment_method_chart,
    seat_class_chart,
    route_bookings_chart,
    airport_traffic_chart
)


# ============================================================
# TOP NAVIGATION
# ============================================================




# ============================================================
# PAGE CONFIG
# ============================================================

st.set_page_config(
    page_title="Flight Analytics Dashboard",
    page_icon="✈️",
    layout="wide"
)


# ============================================================
# AVIATION BACKGROUND ASSETS
# ============================================================

def load_svg(path):
    with open(path, "rb") as file:
        return base64.b64encode(file.read()).decode()

def load_asset(path):
    with open(path, "rb") as file:
        return base64.b64encode(file.read()).decode()

world_map = load_svg("assets/WorldMap.svg")
a380 = load_asset("assets/a380.png")


# ============================================================
# PREMIUM AVIATION BACKGROUND 
# ============================================================

st.markdown(
    f"""
    <style>

    /* Main dashboard background */
    .stApp {{
        background:
            radial-gradient(
                circle at 75% 10%,
                rgba(30, 120, 180, 0.16),
                transparent 35%
            ),
            linear-gradient(
                135deg,
                #02070D 0%,
                #061522 55%,
                #02070D 100%
            );
    }}


    /* WORLD MAP */
    .stApp::before {{
        content: "";

        position: fixed;

        top: 20px;
        right: 10px;

        width: 75%;
        height: 470px;

        background-image:
            url("data:image/svg+xml;base64,{world_map}");

        background-repeat: no-repeat;

        background-position: center;

        background-size: contain;

        opacity: 0.07;

        pointer-events: none;

        z-index: 0;
    }}


    /* REAL A380 */
    .stApp::after {{
        content: "";

        position: fixed;

        top: 45px;
        right: 25px;

        width: 600px;
        height: 320px;

        background-image:
            url("data:image/png;base64,{a380}");

        background-repeat: no-repeat;
        background-position: center;
        background-size: contain;

        opacity: 0.20;

        filter:
            brightness(0.75)
            contrast(1.15)
            saturate(0.65);

        pointer-events: none;

        z-index: 1;
    }}

    </style>
    """,
    unsafe_allow_html=True
)




# ================= PREMIUM AVIATION THEME =================

st.markdown("""
<style>

    /* ---------- MAIN BACKGROUND ---------- */

    .stApp {
        background:
            radial-gradient(
                circle at 15% 15%,
                rgba(30, 110, 180, 0.16),
                transparent 30%
            ),
            radial-gradient(
                circle at 85% 80%,
                rgba(0, 180, 210, 0.10),
                transparent 30%
            ),
            linear-gradient(
                135deg,
                #050b14 0%,
                #081522 45%,
                #03070d 100%
            );

        color: #f4f7fb;
    }

    /* ---------- REMOVE DEFAULT TOP SPACE ---------- */

    .block-container {
        padding-top: 2rem;
        padding-bottom: 3rem;
        max-width: 1450px;
    }


    /* ---------- MAIN TITLE ---------- */

    .dashboard-title {
        font-size: 34px;
        font-weight: 700;
        letter-spacing: -0.8px;
        margin-bottom: 5px;

        background: linear-gradient(
            90deg,
            #ffffff,
            #9edcff
        );

        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .dashboard-subtitle {
        color: #8194a8;
        font-size: 14px;
        margin-bottom: 30px;
        letter-spacing: 0.3px;
    }


    /* ---------- KPI CARDS ---------- */

    div[data-testid="stMetric"] {

        background:
            linear-gradient(
                145deg,
                rgba(18, 34, 51, 0.95),
                rgba(7, 15, 25, 0.92)
            );

        border: 1px solid rgba(120, 180, 220, 0.16);

        border-radius: 16px;

        padding: 20px 22px;

        min-height: 105px;

        box-shadow:
            0 12px 35px rgba(0,0,0,0.25),
            inset 0 1px 0 rgba(255,255,255,0.04);

        transition: all 0.25s ease;
    }


    div[data-testid="stMetric"]:hover {

        transform: translateY(-4px);

        border-color:
            rgba(90, 190, 255, 0.45);

        box-shadow:
            0 16px 40px rgba(0,0,0,0.35),
            0 0 25px rgba(40,160,220,0.08);
    }


    div[data-testid="stMetricLabel"] {

        color: #8fa5b9 !important;

        font-size: 13px !important;

        font-weight: 500;

        letter-spacing: 0.3px;
    }


    div[data-testid="stMetricValue"] {

        color: #f7fbff !important;

        font-size: 28px !important;

        font-weight: 650 !important;
    }


    /* ---------- SECTION HEADINGS ---------- */

    .section-title {

        font-size: 21px;

        font-weight: 650;

        color: #f4f8fc;

        margin-top: 35px;

        margin-bottom: 14px;

        padding-left: 12px;

        border-left: 3px solid #42b8ff;
    }


    /* ---------- DIVIDER ---------- */

    hr {

        border: none;

        height: 1px;

        background:
            linear-gradient(
                90deg,
                transparent,
                rgba(90,170,220,0.35),
                transparent
            );

        margin: 30px 0;
    }


    /* ---------- PLOTLY CONTAINERS ---------- */

    div[data-testid="stPlotlyChart"] {

        background:
            linear-gradient(
                145deg,
                rgba(13, 26, 40, 0.80),
                rgba(5, 12, 20, 0.72)
            );

        border-radius: 18px;

        border: 1px solid rgba(120,180,220,0.12);

        padding: 8px;

        box-shadow:
            0 15px 40px rgba(0,0,0,0.20);
    }

    
    /* ============================================================
    PREMIUM TRANSPARENT TOP NAVBAR
    ============================================================ */

    .top-navbar {
        width: 100%;
        background: transparent !important;
        border: none !important;

        display: flex;
        align-items: center;

        padding: 8px 0 14px 0;
        margin-bottom: 4px;
    }


    /* Brand */

    .nav-brand {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .nav-plane {
        font-size: 27px;
        color: #D9F3FF;

        filter: drop-shadow(0 0 7px rgba(55, 190, 240, 0.25));
    }

    .nav-title {
        color: #F1F7FA;

        font-size: 15px;
        font-weight: 800;

        letter-spacing: 1.2px;
    }

    .nav-subtitle {
        margin-top: 2px;

        color: #7693A3;

        font-size: 9px;
        font-weight: 600;

        letter-spacing: 1.6px;
    }


    /* ============================================================
    NAV LINKS
    ============================================================ */

    [data-testid="stPageLink"] {
        position: relative;

        background: transparent !important;
        border: none !important;

        padding: 8px 14px !important;

        transition:
            color 0.25s ease,
            background 0.25s ease,
            transform 0.25s ease;
    }


    /* Text */

    [data-testid="stPageLink"] a {
        color: #9FB2BE !important;

        font-size: 13px !important;
        font-weight: 600 !important;

        text-decoration: none !important;

        transition:
            color 0.25s ease,
            text-shadow 0.25s ease;
    }


    /* ============================================================
    HOVER
    ============================================================ */

    [data-testid="stPageLink"]:hover {
        background: rgba(54, 184, 235, 0.055) !important;

        border-radius: 8px;

        transform: translateY(-1px);
    }

    [data-testid="stPageLink"]:hover a {
        color: #E7F8FF !important;

        text-shadow:
            0 0 10px rgba(70, 200, 245, 0.35);
    }


    /* Small cyan hover line */

    [data-testid="stPageLink"]::after {
        content: "";

        position: absolute;

        left: 18%;
        right: 18%;
        bottom: 1px;

        height: 1px;

        background: rgba(63, 194, 240, 0.75);

        transform: scaleX(0);

        transform-origin: center;

        transition: transform 0.25s ease;

        box-shadow:
            0 0 7px rgba(63, 194, 240, 0.35);
    }

    [data-testid="stPageLink"]:hover::after {
        transform: scaleX(1);
    }


    /* ============================================================
    DIVIDER
    ============================================================ */

    .nav-divider {
        width: 100%;

        height: 1px;

        margin: 7px 0 28px 0;

        background: linear-gradient(
            90deg,
            rgba(75, 185, 225, 0.22),
            rgba(75, 185, 225, 0.08),
            transparent
        );
    }
    

    /* ---------- HIDE STREAMLIT FOOTER ---------- */

    footer {
        visibility: hidden;
    }

</style>
""", unsafe_allow_html=True)




# ============================================================
# HEADER
# ============================================================

st.markdown(
    '<div class="dashboard-title">Flight Booking & Revenue Analytics</div>',
    unsafe_allow_html=True
)

st.markdown(
    "### Aviation Performance & Booking Intelligence"
)

st.markdown("---")


# ============================================================
# KPI CALCULATIONS
# ============================================================

revenue = get_value(TOTAL_REVENUE, "revenue")
bookings = get_value(TOTAL_BOOKINGS, "bookings")
passengers = get_value(TOTAL_PASSENGERS, "passengers")
flights = get_value(TOTAL_FLIGHTS, "flights")
airlines = get_value(TOTAL_AIRLINES, "airlines")
avg_ticket = get_value(AVERAGE_TICKET_PRICE, "avg_ticket")


# ============================================================
# KPI CARDS
# ============================================================

col1, col2, col3 = st.columns(3)

with col1:
    st.metric(
        "Total Revenue",
        f"₹ {revenue:,.0f}"
    )

with col2:
    st.metric(
        "Total Bookings",
        f"{bookings:,}"
    )

with col3:
    st.metric(
        "Total Passengers",
        f"{passengers:,}"
    )


col4, col5, col6 = st.columns(3)

with col4:
    st.metric(
        "Total Flights",
        f"{flights:,}"
    )

with col5:
    st.metric(
        "Average Ticket Price",
        f"₹ {avg_ticket:,.0f}"
    )

with col6:
    st.metric(
        "Total Airlines",
        f"{airlines:,}"
    )


st.markdown("---")


# ============================================================
# AIRLINE REVENUE
# ============================================================

st.markdown(
    '<div class="section-title">Airline Revenue Intelligence</div>',
    unsafe_allow_html=True
)

fig_airline = airline_revenue_chart()

st.plotly_chart(
    fig_airline,
    use_container_width=True,
    key="airline_revenue_chart"
)


# ============================================================
# BOOKING TREND + PAYMENT METHODS
# ============================================================

col1, col2 = st.columns(2)


with col1:

    st.markdown(
    '<div class="section-title">Booking Activity</div>',
    unsafe_allow_html=True
    )

    fig_booking = booking_trend_chart()

    st.plotly_chart(
        fig_booking,
        use_container_width=True,
        key="booking_trend_chart"
    )


with col2:

    st.markdown("""
    <div class="section-header">
        <span class="section-accent"></span>
        <div>
            <div class="section-title">Payment Mix</div>
        </div>
    </div>
    """, unsafe_allow_html=True)

    fig_payment = payment_method_chart()

    st.plotly_chart(
        fig_payment,
        use_container_width=True,
        key="payment_method_chart"
    )


# ------------------------------------------- SEAT ANALYSIS ----------------------------------------
st.markdown("---")

st.markdown("""
<div class="section-header">
    <span class="section-accent"></span>
    <div>
        <div class="section-title">Seat Class Intelligence</div>
        <div class="section-subtitle">
            Booking distribution across cabin classes
        </div>
    </div>
</div>
""", unsafe_allow_html=True)

fig_seat = seat_class_chart()

st.plotly_chart(
    fig_seat,
    use_container_width=True,
    key="seat_class_chart"
)

# ---------------------------------- ROUTE BOOKING ANALYSIS -----------------------------------------
st.markdown("---")

st.markdown(
    '<div class="section-title">Flight Routes</div>',
    unsafe_allow_html=True
)

fig_route = route_bookings_chart()

st.plotly_chart(
    fig_route,
    use_container_width=True,
    key="route_bookings_chart"
)

# ----------------------------------- AIRPORT ANALYSIS SYSTEM ------------------------------------------------

st.markdown(
    '<div class="section-title">Airport Traffic Analysis</div>',
    unsafe_allow_html=True
)

fig_airport = airport_traffic_chart()

st.plotly_chart(
    fig_airport,
    use_container_width=True,
    key="airport_traffic_chart"
)

# ============================================================
# FOOTER
# ============================================================

st.markdown("---")

st.caption(
    "✈️ Flight Analytics Project | "
    "Vineet Sharma — Entry-Level Data Analyst"
)