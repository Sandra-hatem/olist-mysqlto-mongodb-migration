# Olist E-Commerce: MySQL to MongoDB Migration

## Project Overview
This project demonstrates a relational-to-NoSQL database migration using the **Olist Brazilian E-Commerce dataset**. The workflow covers designing the relational schema in MySQL, exporting structured datasets, and migrating them into document-based collections in MongoDB.

## Tools Used
* **MySQL Workbench:** Database modeling (EER Diagram), schema creation, and data export.
* **MongoDB Compass:** Collection setup and JSON data import.

## Repository Contents
* `sql/sqlMIGRATION.sql.mwb` — MySQL Workbench EER model file.
* `sql/datamigration.sql` — SQL DDL/DML script for creating tables and relationships.

## Migration Workflow
1. **Relational Modeling & Setup:** Built the relational schema and imported the raw Olist CSV files into MySQL using `datamigration.sql`.
2. **Data Export:** Exported relational tables from MySQL Workbench into structured JSON format.
3. **NoSQL Import:** Imported the JSON files into MongoDB collections via MongoDB Compass and verified document structures.

> **Note:** Raw CSV and exported JSON files are excluded from this repository due to file size limits. The original dataset is publicly available on Kaggle (Brazilian E-Commerce Public Dataset by Olist).