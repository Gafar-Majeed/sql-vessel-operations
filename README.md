# Analysing Vessel Operations and Terminal Performance Using SQL

## Introduction

I analysed a vessel operations dataset extracted from Kaggle using SQL to uncover insights into terminal productivity, shipping line activity, berth utilisation, crane performance and shift operations.

The dataset comprises more than 10,000 vessel operation records, covering vessel names, shipping lines, berth assignments, crane utilisation, operation dates, shifts and container moves. Through SQL-based analysis, this project sought to uncover performance trends, assess terminal efficiency and illustrate the value of data-driven decision-making within a port operations environment.

## Dataset Overview

The dataset consists of a single operational table named **Vessel**, containing:

- Vessel name
- Shipping line
- Berth
- Crane
- Shift
- Operation date
- Number of moves

## Questions Answered

Using filtering, aggregation, grouping, sorting, pattern matching and a subquery, I answered questions including:

1. How many operational records are in the dataset?
2. How many records does each shipping line have?
3. Which vessels made the most moves in total?
4. Which operations happened on the night shift?
5. Which operations recorded more than 300 moves?
6. How do MSC and MAERSK operations compare?
7. What is the average number of moves, overall, per vessel, per shipping line and per berth?
8. How many vessels were handled at each berth?
9. How many total moves did each crane handle, and which cranes were highly utilised?
10. Which vessels performed above the overall average?
11. What are the earliest and latest operation dates in the dataset?

The full queries are in [`vessel_operations_analysis.sql`](vessel_operations_analysis.sql), explained question by question.

## Tools Used

- SQL

## Conclusion

This analysis demonstrates how SQL can be used to transform raw vessel operations data into actionable business insights. By exploring shipping line activity, vessel performance, berth utilisation, crane productivity, shift operations and operational trends, it was possible to identify patterns that influence terminal efficiency and resource utilisation.

Beyond answering analytical questions, this project highlights the critical role of data analytics in modern port and terminal operations. Accurate analysis of operational data empowers terminal managers and stakeholders to make informed decisions, optimise resource allocation, improve productivity and enhance overall operational performance.

## Full Write-Up

Read the full step-by-step article, with screenshots of each query result, on Medium:
https://medium.com/@gmajeed515/sql-queries-for-analytics-7b002e5e7f14
