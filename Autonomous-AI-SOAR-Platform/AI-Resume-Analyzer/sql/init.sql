-- Open job positions
CREATE TABLE IF NOT EXISTS open_positions (
  id SERIAL PRIMARY KEY,
  title VARCHAR(100),
  department VARCHAR(50),
  requirements TEXT,
  is_active BOOLEAN DEFAULT true
);

-- All incoming applications
CREATE TABLE IF NOT EXISTS applications (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  job_title VARCHAR(100),
  years_experience INT,
  cv_text TEXT,
  status VARCHAR(20),
  ai_score FLOAT,
  ai_reasoning TEXT,
  red_flags JSONB,
  applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  responded_at TIMESTAMP
);

-- Daily hiring summaries
CREATE TABLE IF NOT EXISTS daily_reports (
  id SERIAL PRIMARY KEY,
  report_date DATE UNIQUE,
  total_applications INT,
  shortlisted INT,
  rejected INT,
  pending INT,
  avg_score FLOAT,
  ai_summary TEXT
);

-- Insert a sample job position to test the AI workflow
INSERT INTO open_positions (title, department, requirements) 
VALUES ('Software Engineer', 'Engineering', 'Strong knowledge of Node.js, Docker, PostgreSQL, and REST APIs. Minimum 3 years of experience.')
ON CONFLICT DO NOTHING;
