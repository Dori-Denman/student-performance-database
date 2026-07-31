# Student Academic Performance Database

## Question
How can a raw, flat student academic performance dataset be modeled as a normalized relational database that supports efficient queries on student, course, and performance data?

## Data Source
Kaggle student academic performance dataset (flat/denormalized CSV format).

## Method
- Analyzed the source dataset to identify entities (students, courses, enrollments, grades, etc.) and their relationships
- Designed an entity-relationship diagram (ERD), later expanded to represent a broader range of relationship types (one-to-many, many-to-many) per instructor feedback
- Wrote DDL scripts to create normalized tables with appropriate primary and foreign key constraints
- Wrote DML scripts to populate the schema from the source dataset
- Built and tested the schema in MySQL Workbench as part of a group final project (Group 5)

## What I Found / Delivered
- A normalized MySQL schema that eliminates redundancy present in the original flat dataset
- Working DDL/DML scripts that can recreate the full database from scratch
- An ERD documenting entities, attributes, and relationships, revised to satisfy course requirements

## Files
- `ddl.sql` — Table creation scripts (schema definition, constraints)
- `dml.sql` — Data population scripts
- `erd.png` / `erd.pdf` — Entity-relationship diagram
- `README.md` — This file

## Tools
MySQL, MySQL Workbench, ERD design

## Team
Group project (Group 5) — database systems course
