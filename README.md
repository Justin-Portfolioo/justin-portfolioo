# Data Analytics Portfolio

Welcome to my data analytics portfolio! This repository showcases projects and coursework involving data analysis, statistical modeling, programming, and data visualization.

## About Me

My name is Justin McQuaite, and I am a college student studying Data Science at St. Joseph's University in Philadelphia, PA. I am interested in data analytics, statistics, and using data to solve real-world problems. I enjoy working with data, identifying trends, and applying statistical techniques to answer meaningful questions.

Through my coursework and independent projects, I have developed experience using **R, Python, Excel, and data visualization tools**. I am particularly interested in applying data analytics to sports, business, and other areas where data can help inform decisions.

## Projects

### 1. NHL Expected Goals (xG) Analysis
Tools: R, Data.table, Logistic Regression, Generalized Additive Models (GAM), ggplot2, Plotly, pROC

This project develops an Expected Goals (xG) model using over 600,000 NHL shots from the 2021–2025 seasons. The goal is to estimate the probability of a shot resulting in a goal based on factors such as shot distance, shot angle, shot type, and game situation.

I developed and compared four statistical models, including logistic regression and a Generalized Additive Model (GAM), evaluating their performance using ROC curves, AUC, and Brier scores. The final model was used to estimate expected goals and evaluate shooting performance.

- [View NHL xG R Code](NHL_Final.R)
- [View Project Presentation](https://youtu.be/3TBbYjHAIIM)

### 2. Soccer Optimization
**Tools:** Python, Jupyter Notebook

This project uses Python and mathematical optimization to determine an efficient balance between close-range and long-range shots in soccer. Using optimization algorithms, the model identifies the shot distribution that minimizes inefficiency while maintaining a fixed number of total shots.

- [View Soccer Optimization Project](SoccerOptimization.ipynb)

### 3. Titanic Survival Prediction
**Tools:** R, Logistic Regression, Statistical Modeling, Predictive Analytics

This project uses R and logistic regression to analyze factors associated with passenger survival aboard the Titanic. Using variables such as passenger class, gender, age, and number of siblings or spouses aboard, I developed a predictive model to estimate survival probabilities. The project also evaluates model performance using a confusion matrix, sensitivity, and specificity, and applies the model to predict survival probabilities for individual passengers.

- [View Titanic Analysis](TitanicSurvival.R)
- [View Titanic Dataset](titanic.csv)

### 4. NHL Arena Geographic Visualization
**Tools:** R, Leaflet, Geographic Data Visualization

This project uses R and the Leaflet package to create interactive maps displaying the locations of three NHL arenas: the Philadelphia Flyers' Xfinity Mobile Arena, the Pittsburgh Penguins' PPG Paints Arena, and the New York Rangers' Madison Square Garden. The maps use geographic coordinates and interactive markers to identify each team's arena.

- [View Project Presentation](DSS445Midterm.pptx)
- [View R Script](Midterm.R)

### 5. Volleyball Object Detection (Deep Learning)
**Tools:** Python, Google Colab, YOLOv8, Roboflow

This project uses deep learning and computer vision to detect and locate volleyballs in game footage. I collected and annotated 100 volleyball images using Roboflow and trained a YOLOv8 Small object detection model using Google Colab.

The model was trained for 250 epochs and evaluated using precision, recall, F1 score, and mean Average Precision (mAP). The final model achieved a maximum F1 score of 0.97 and was deployed on game footage to demonstrate real-world volleyball detection. The project also explores challenges involving motion blur, camera movement, and object occlusion.

- [View Python Training Code](Volleyball_Final.ipynb)
- [View Project Presentation](Volleyball_Presentation.pptx)

## Tableau Public

Explore my interactive data visualizations and dashboards on Tableau Public.

[Visit My Tableau Public Profile](https://public.tableau.com/app/profile/justin.mcquaite/vizzes)
