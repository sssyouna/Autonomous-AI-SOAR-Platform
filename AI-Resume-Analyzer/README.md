# Autonomous CV Analyzer & HR Automation Pipeline

An end-to-end automation system built with **n8n**, **PostgreSQL**, and **Google Gemini AI** to ingest, analyze, and categorize job applications autonomously.

## Features
* **Multi-Source Ingestion:** Automated Webhook and Email triggers for CV uploads.
* **AI Analysis:** Leverages Google Gemini to extract skills, experience, and "Culture Fit" scores.
* **Database Sync:** Stores structured candidate data in PostgreSQL for fast querying.
* **Interactive HR Portal:** A clean front-end to view and manage candidate scores in real-time.

## Technical Stack
* **Orchestration:** n8n (Self-hosted via Docker)
* **LLM:** Google Gemini 1.5 Pro
* **Database:** PostgreSQL
* **Web:** HTML5 / CSS3 / JavaScript

## Project Structure
* `/workflows`: JSON exports of the 3-stage n8n pipeline.
* `/sql`: Database initialization scripts.
* `/web`: The HR dashboard interface.

## Setup
1. Import the JSON files from `/workflows` into your n8n instance.
2. Run the `init.sql` script in your PostgreSQL database.
3. Configure your Gemini API credentials in the n8n nodes.
4. Set the Webhook URL in `index.html` to point to your n8n Production URL.
