
import streamlit as st
import pandas as pd
import joblib
from pathlib import Path

# Load the trained machine learning model
MODEL_PATH = Path(__file__).parent / "bank_marketing_rf_bundle.joblib"

bundle = joblib.load(MODEL_PATH)

preprocessor = bundle["preprocessor"]
model = bundle["model"]
threshold = bundle["threshold"]
features = bundle["features"]
if "prediction_history" not in st.session_state:
    st.session_state.prediction_history = []
# Page configuration
st.set_page_config(
    page_title="Bank Marketing AI Predictor",
    page_icon="🏦",
    layout="wide"
)

st.markdown("""
<style>
    .stApp {
        background-color: #F4F7FB;
    }

    h1, h2, h3 {
        color: #142D4E;
    }

    div[data-testid="stMetric"] {
        background-color: white;
        border: 1px solid #DCE5EF;
        padding: 18px;
        border-radius: 12px;
    }

    div.stButton > button {
        background-color: #087F8C;
        color: white;
        border-radius: 8px;
        border: none;
        font-weight: bold;
        padding: 10px 20px;
    }

    div.stButton > button:hover {
        background-color: #065F68;
        color: white;
    }

    div[data-testid="stExpander"] {
        background-color: white;
        border-radius: 10px;
    }
</style>
""", unsafe_allow_html=True)


# Application title

st.markdown("""
<div style="
    background: linear-gradient(120deg, #142D4E, #087F8C);
    padding: 35px;
    border-radius: 16px;
    color: white;
    margin-bottom: 25px;
">
    <h1 style="color: white; margin-bottom: 10px;">
        🏦 Bank Marketing AI
    </h1>
    <h3 style="color: #D8F3F2; margin-top: 0;">
        Subscription Prediction & Decision Support
    </h3>
    <p style="color: white; font-size: 16px;">
        Predict customer subscription likelihood using
        Machine Learning and historical campaign data.
    </p>
    <hr style="border-color: #8CCBCB;">
    <span style="background: #D8F3F2; color: #142D4E;
        padding: 7px 12px; border-radius: 6px;">
        Random Forest Model
    </span>
    &nbsp;
    <span style="background: #D8F3F2; color: #142D4E;
        padding: 7px 12px; border-radius: 6px;">
        AI Decision Support
    </span>
</div>
""", unsafe_allow_html=True)


st.divider()

st.info(
    f"Prediction threshold: {threshold:.4f}"
)

st.header("👤 Customer Profile")

col1, col2, col3 = st.columns(3)

with col1:
    age = st.number_input(
    "Age",
    min_value=17,
    max_value=98,
    value=35
)

with col2:
    job = st.selectbox(
        "Job",
        ["admin.", "blue-collar", "entrepreneur", "housemaid",
         "management", "retired", "self-employed", "services",
         "student", "technician", "unemployed", "unknown"]
    )

with col3:
    marital = st.selectbox(
        "Marital Status",
        ["married", "single", "divorced", "unknown"]
    )

st.subheader("🎓 Education & Financial Details")

col1, col2, col3 = st.columns(3)

with col1:
    education = st.selectbox(
        "Education",
        ["university.degree", "high.school", "basic.4y",
         "basic.6y", "basic.9y", "professional.course",
         "illiterate", "unknown"]
    )

with col2:
    default = st.selectbox(
        "Has Credit in Default?",
        ["no", "yes", "unknown"]
    )

with col3:
    housing = st.selectbox(
        "Has Housing Loan?",
        ["yes", "no", "unknown"]
    )

loan = st.selectbox(
    "Has Personal Loan?",
    ["no", "yes", "unknown"]
)

st.header("📞 Contact & Campaign Details")

col1, col2, col3 = st.columns(3)

with col1:
    contact = st.selectbox(
        "Contact Type",
        ["cellular", "telephone"]
    )

with col2:
    month = st.selectbox(
        "Last Contact Month",
        ["mar", "apr", "may", "jun", "jul",
         "aug", "sep", "oct", "nov", "dec"]
    )

with col3:
    day_of_week = st.selectbox(
        "Last Contact Day",
        ["mon", "tue", "wed", "thu", "fri"]
    )

col1, col2 = st.columns(2)

with col1:
    campaign = st.number_input(
    "Contacts During Current Campaign",
    min_value=1,
    max_value=56,
    value=1
)

with col2:
    previous = st.number_input(
    "Contacts Before Current Campaign",
    min_value=0,
    max_value=7,
    value=0
)

poutcome = st.selectbox(
    "Previous Campaign Outcome",
    ["nonexistent", "failure", "success"]
)

previously_contacted = st.selectbox(
    "Was the Customer Previously Contacted?",
    [0, 1],
    format_func=lambda x: "Yes" if x == 1 else "No"
)

st.header("📊 Economic Indicators")

col1, col2, col3 = st.columns(3)

with col1:
    emp_var_rate = st.number_input(
      "Employment Variation Rate",
       min_value=-3.5,
       max_value=1.5,
       value=-1.8,
       format="%.3f"
    )

with col2:
    cons_price_idx = st.number_input(
       "Consumer Price Index",
        min_value=92.0,
        max_value=95.0,
        value=92.893,
        format="%.3f"
    )

with col3:
    cons_conf_idx = st.number_input(
       "Consumer Confidence Index",
        min_value=-51.0,
        max_value=-26.0,
        value=-46.2,
        format="%.3f"
    )

col1, col2 = st.columns(2)

with col1:
    euribor3m = st.number_input(
       "Euribor 3 Month Rate",
        min_value=0.6,
        max_value=5.1,
        value=1.299,
        format="%.3f"
    )

with col2:
    nr_employed = st.number_input(
       "Number of Employees",
        min_value=4960.0,
        max_value=5230.0,
        value=5099.1,
        format="%.3f"
    )
col1, col2, col3 = st.columns(3)

with col1:
    st.metric("Model", "Random Forest")

with col2:
    st.metric("Test F1 Score", "52.22%")

with col3:
    st.metric("Test ROC-AUC", "81.34%")
with st.expander("ℹ️ About Model Performance"):
    st.write("""
    This application uses a Random Forest classification model
    trained on historical bank marketing campaign data.

    - F1 Score measures the balance between precision and recall.
    - ROC-AUC measures the model's ability to distinguish
      between subscribers and non-subscribers.
    - The classification threshold was selected using
      validation data.

    The model provides estimates and should support,
    not replace, business decisions.
    """)    
st.divider()

st.header("🤖 Subscription Prediction")

if st.button("Predict Subscription", type="primary", use_container_width=True):

    input_data = {
        "age": age,
        "job": job,
        "marital": marital,
        "education": education,
        "default": default,
        "housing": housing,
        "loan": loan,
        "contact": contact,
        "month": month,
        "day_of_week": day_of_week,
        "campaign": campaign,
        "previous": previous,
        "poutcome": poutcome,
        "emp.var.rate": emp_var_rate,
        "cons.price.idx": cons_price_idx,
        "cons.conf.idx": cons_conf_idx,
        "euribor3m": euribor3m,
        "nr.employed": nr_employed,
        "previously_contacted": previously_contacted
    }

    # Arrange features in the exact training order
    input_df = pd.DataFrame([input_data])[features]

    # Apply the saved preprocessing pipeline
    processed_data = preprocessor.transform(input_df)

    # Predict subscription probability
    probability = float(model.predict_proba(processed_data)[0][1])

    if not 0 <= probability <= 1:
       st.error("Invalid prediction probability.")
       st.stop()

    # Apply the validation-selected threshold
    prediction = "yes" if probability >= threshold else "no"
    st.session_state.prediction_history.append({
    "Age": age,
    "Job": job,
    "Probability": round(probability * 100, 2),
    "Prediction": prediction.upper()
    })

    st.subheader("Prediction Result")

    st.progress(probability)

    st.caption(
       f"Estimated subscription likelihood: {probability * 100:.2f}%"
    )
    st.write("**Probability vs Decision Threshold**")

    col1, col2 = st.columns(2)

    with col1:
      st.metric(
        "Predicted Probability",
         f"{probability * 100:.2f}%"
    )

    with col2:
      st.metric(
        "Decision Threshold",
        f"{threshold * 100:.2f}%"
    )

    if prediction == "yes":
        st.success("Higher likelihood: Customer is predicted to subscribe.")
    else:
        st.warning("Lower likelihood: Customer is predicted not to subscribe.")

    st.caption(
        f"Decision threshold: {threshold:.4f} | "
        "This is a model estimate, not a guarantee."
    )
    st.subheader("💡 Business Interpretation")

    if probability >= threshold:
      st.write(
        "This customer has a higher predicted likelihood "
        "of subscribing. The marketing team may consider "
        "prioritizing this customer for follow-up."
     )
    else:
      st.write(
        "This customer has a lower predicted likelihood "
        "of subscribing. The marketing team may consider "
        "reviewing contact strategy and campaign costs."
      )
    st.divider()

    st.header("📋 Prediction History")

    if st.session_state.prediction_history:

        history_df = pd.DataFrame(
         st.session_state.prediction_history
     )
        st.subheader("📊 Prediction Analytics")
        prediction_counts = (
           history_df["Prediction"]
           .value_counts()
           .reindex(["YES", "NO"], fill_value=0)
        )
        st.bar_chart(prediction_counts)

        st.dataframe(
          history_df,
          use_container_width=True,
          hide_index=True
        )

        csv_data = history_df.to_csv(index=False).encode("utf-8")

        st.download_button(
           label="📥 Download Prediction History",
           data=csv_data,
           file_name="bank_marketing_prediction_history.csv",
           mime="text/csv",
           use_container_width=True
        )


        st.metric(
          "Total Predictions",
           len(history_df)
        )

    else:
       st.info("No predictions have been made yet.")  
    if st.session_state.prediction_history:
       if st.button("🗑️ Clear Prediction History"):
         st.session_state.prediction_history = []
         st.rerun()   

