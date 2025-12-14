# 🎬 Netflix Content Analysis Using SQL

## 📌 Overview
This project focuses on analyzing Netflix movies and TV shows data using SQL.
The purpose of this project is to practice SQL concepts by exploring content types, ratings, countries, release trends, and other key attributes available in the dataset.

The analysis is based on a publicly available Netflix dataset, and all SQL queries were written independently as part of my SQL learning journey.

---

## 🎯 Objectives
- Compare the number of movies and TV shows on Netflix  
- Identify common content ratings  
- Analyze content by release year and country  
- Explore movie durations, TV show seasons, and genres  
- Practice SQL queries on real-world data  

---

## 📂 Dataset
- **Source:** Public Netflix dataset from Kaggle  
- **Description:**  
  The dataset contains information about Netflix titles including:
  - Content type (Movie / TV Show)
  - Title
  - Country
  - Rating
  - Release year
  - Duration
  - Genre
  - Director and cast information

---

## 🧱 Database Schema

```sql
CREATE TABLE netflix (
    show_id VARCHAR(10),
    type VARCHAR(20),
    title VARCHAR(255),
    director VARCHAR(255),
    casts TEXT,
    country VARCHAR(255),
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(20),
    listed_in VARCHAR(255),
    description TEXT
);
```

## ❓ SQL Questions Addressed

- Count the number of Movies vs TV Shows  
- Find the most common rating for Movies and TV Shows  
- List all movies released in a specific year  
- Identify the top countries with the most Netflix content  
- Find the longest movie  
- Find content added in the last 5 years  
- List TV shows with more than a certain number of seasons  
- Count content by genre  
- Analyze content trends by release year  
- Categorize content based on keywords in descriptions  



## 📊 Key Insights

- Movies are more common than TV shows on Netflix
- Netflix content has increased significantly after 2015
- A small number of countries contribute most of the content
- Drama is one of the most popular genres on the platform

## 📁 Project Structure

```text
netflix-content-analysis/
│
├── data/
│   └── netflix_dataset.xlsx              # Dataset used for analysis
│
├── sql/
│   ├── netflix-questions.sql             # List of SQL questions
│   └── netflix-solutions.sql             # SQL queries and solutions
│
├── insights/
│   └── summary.md                        # Summary of key findings
│
└── README.md                             # Project documentation

```

## 🛠 Tools Used

- SQL (MySQL)
- Git & GitHub
- Kaggle Dataset


## 📚 Learning Outcome

- Strengthened SQL querying skills
- Gained experience analyzing real-world datasets
- Improved understanding of data filtering, grouping, and aggregation
- Learned how to document a data analysis project using GitHub


