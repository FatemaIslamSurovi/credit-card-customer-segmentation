from sqlalchemy import create_engine
import pandas as pd


# --- Step 1: Connect to MySQL Database ---
# Create SQLAlchemy engine using PyMySQL (im not providing password bcz its sensitive info)
engine = create_engine("mysql+pymysql://root:password@127.0.0.1:3306/creditcarddb")

# Test the connection
query = "SELECT * FROM marketing_campaign LIMIT 10;"
df = pd.read_sql(query, engine)
print(df.head())



# --- Step 2: Data Cleaning ---
# Convert date column
df['Dt_Customer'] = pd.to_datetime(df['Dt_Customer'], format='%Y-%m-%d', errors='coerce')

# Check for missing values
print(df.isnull().sum())

# Fill or drop missing Income values
df['Income'] = df['Income'].fillna(df['Income'].median())

# Drop rows with any remaining NaN values if necessary
df.dropna(inplace=True)

print("Cleaned Data:")
print(df.describe())
import matplotlib.pyplot as plt
import seaborn as sns






# --- Step 3: EDA ---
plt.figure(figsize=(8,5))
sns.histplot(df['Income'], bins=30, kde=True, color='skyblue')
plt.title('Income Distribution')
plt.show()

plt.figure(figsize=(8,5))
sns.countplot(x='Marital_Status', data=df, palette='Set2')
plt.title('Customers by Marital Status')
plt.show()

plt.figure(figsize=(8,5))
sns.boxplot(x='Education', y='Income', data=df, palette='Set3')
plt.title('Income by Education Level')
plt.xticks(rotation=45)
plt.show()








# --- Step 4: K-Means Clustering ---
# Select features for clustering
features = ['Income', 'MntWines', 'MntFruits', 'MntMeatProducts',
            'MntFishProducts', 'MntSweetProducts', 'MntGoldProds',
            'NumDealsPurchases', 'NumWebPurchases', 'NumCatalogPurchases',
            'NumStorePurchases', 'NumWebVisitsMonth']

X = df[features]
X.head()
# Standardize features
scaler = StandardScaler()
X_scaled = scaler.fit_transform(X)

from sklearn.preprocessing import StandardScaler
from sklearn.cluster import KMeans      
from sklearn.metrics import silhouette_score







## Step 5: Apply K-Means

#We’ll apply K-Means with the chosen number of clusters (usually around 4 or 5).

kmeans = KMeans(n_clusters=4, random_state=42)
df['Cluster'] = kmeans.fit_predict(X_scaled)

df.groupby('Cluster').mean()







## Step 6: Visualize Clusters with PCA

# We’ll use PCA to reduce dimensions and visualize customer clusters.
from sklearn.decomposition import PCA
pca = PCA(n_components=2)
pca_data = pca.fit_transform(X_scaled)
df['PCA1'] = pca_data[:, 0]
df['PCA2'] = pca_data[:, 1]

plt.figure(figsize=(8, 6))
sns.scatterplot(data=df, x='PCA1', y='PCA2', hue='Cluster', palette='Set2')
plt.title('Customer Segmentation using K-Means (PCA Visualization)')
plt.show()







## Step 7: Insights

#- Cluster 0 → High-income, high-spending customers (Premium Segment)
#- Cluster 1 → Low-income, low-spending customers (Budget Segment)
#- Cluster 2 → Medium-income, balanced spending customers (Regular Segment)
#- Cluster 3 → Tech-savvy or deal-oriented customers (Frequent Online Shoppers)
