# 💳 Credit Card Spending & Customer Segmentation (SQL + Python)

## 🎯 Objective
Segment customers by spending habits, income, and recency using SQL feature engineering and Python (K-Means).

## ⚙️ Tools
- SQL (MySQL) — data preparation & feature engineering
- Python (pandas, scikit-learn) — clustering & visualization
- Dataset: `marketing_campaign.csv`

## 🧩 Steps
1. Load CSV into MySQL (`data_loader.py`)
2. Run SQL scripts for RFM and behavior features
3. Execute Python clustering (`kmeans_segmentation.py`)
4. Analyze and interpret customer segments

## 📊 Example Segments
| Segment | Description | Behavior |
|----------|--------------|-----------|
| 0 | High income & high spenders | Best customers |
| 1 | Moderate spenders | Opportunity group |
| 2 | Low income, high recency | At-risk |
| 3 | New or inactive | Need re-engagement |

## 👩‍💻 Author
**Fatema Islam Surovi**  
Master of Data Analytics, University of Niagara Falls  
📧 fatema.surovi8944@myunfc.ca  
🔗 [LinkedIn](https://www.linkedin.com/in/fatemaislamsurovi/)
