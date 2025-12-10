# DSA-2040_Practical_Exam_-Aaron-Irakoze-515-

Practical Exam: Data Warehousing and Data Mining
#Section 1: Data Warehousing

Explain why you chose star schema over snowflake - schema helps reduces the number of joins and makes queries much faster. It is also easier for users and reporting tools to understand, since the structure is simple with one central fact table and surrounding dimensions. Overall, star schemas improve performance, simplify analysis, and are more efficient for OLAP and business intelligence tasks. 

This consists with implementing Data Warehousing, ETL, OLAP analysis, and Data Mining tasks using Python and SQL. The data warehouse is built using a star schema with SalesFact, CustomerDim, ProductDim, and TimeDim tables, designed for fast analytical queries. SQL (SQLite syntax) is used to define and load these tables. The ETL workflow uses pandas, sqlite3, and datetime to extract retail data, clean missing values, convert dates, compute TotalSales, remove outliers, filter recent sales, and load results into retail_dw.db while logging row counts at each stage. OLAP analysis uses SQL queries to perform roll-up, drill-down, and slice operations, while matplotlib and pandas generate visualizations that highlight patterns such as top-performing countries and quarterly sales trends.

For Data Mining, preprocessing is performed using pandas, NumPy, scikit-learn, and seaborn, including scaling (MinMaxScaler), encoding, summary statistics, pairplots, heatmaps, and outlier boxplots, followed by an 80/20 train-test split. K-Means clustering with sklearn.cluster is applied with k = 3, alongside ARI evaluation, elbow analysis, and scatterplot visualization. Classification uses a Decision Tree and KNN (k=5), with metrics such as accuracy, precision, recall, and F1-score computed using sklearn.metrics, and the tree visualized using plot_tree. Association rule mining uses mlxtend.frequent_patterns to apply Apriori with min_support 0.2 and min_confidence 0.5, generating top rules and analyzing one for business insight.

This demonstrates full data lifecycle skills—designing schemas, transforming data, executing OLAP queries, building ML models, and interpreting analytical results—supported by clear folder organization, scripts, outputs, and visualizations.



File	Description
Task 1 Data Warehouse Design /  	Schema diagram, SQL script, explanation
ETL Process /	 ETL Python script + DB + screenshots
olap Queries and Analysis /  	SQL queries, visualization, report
Task 2 Clustering /  	Clustering script + plots + analysis
Part A Classification  /  	Decision tree, KNN, metrics, association rules
online_retail.xlsx	Dataset used (if real dataset)

