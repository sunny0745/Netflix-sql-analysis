# Netflix Data Analysis using MySQL

This project analyses the Netflix titles dataset with MySQL to answer business questions about movies and TV shows.

## Dataset
`netflix_titles.csv` (Kaggle), 8,807 titles.

## Attributes
| Column | Description |
|---|---|
| show_id | Unique ID of the title |
| type | Movie or TV Show |
| title | Name of the title |
| director | Director name(s) |
| casts | Actor names |
| country | Country of production |
| date_added | Date added to Netflix |
| release_year | Year of release |
| rating | Age rating |
| duration | Minutes or number of seasons |
| listed_in | Genres |
| description | Short summary |

## Steps
1. Created the database and table
2. Imported the CSV using `LOAD DATA LOCAL INFILE`
3. Checked for missing values and converted blanks to `NULL`
4. Fixed 3 rows where the duration was stored in the rating column
5. Wrote SQL queries to answer the business questions

## Business Questions
1. Count of Movies vs TV Shows
2. Most common rating for Movies and TV Shows
3. Movies released in 2020
4. Top 5 countries with the most content
5. Longest movie
6. Content added in the last 5 years (measured from the latest date in the dataset)
7. Content by director Rajiv Chilaka
8. TV Shows with more than 5 seasons
9. Content count in each genre
10. Average release year of Indian content
11. All documentary movies
12. Content without a director
13. Salman Khan movies in the last 10 years

## SQL Concepts Used
Filtering, `GROUP BY`, aggregate functions, window functions (`RANK`), subqueries, `CASE`, `JSON_TABLE`, string and date functions

## Key Findings
- The dataset has 6,131 Movies and 2,676 TV Shows
- The average release year of Indian content is about 2012
- The United States has the most content, followed by India
- International Movies is the most common genre

## How to Run
1. Run `setup_and_cleaning.sql` (change the CSV file path to yours)
2. Run the queries in `netflix_business_problems.sql` one at a time
