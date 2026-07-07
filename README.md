# Introduction

Welcome to my SQL Portfolio Project, where I delve into the data job market with a focus on data analyst roles. This project is a personal exploration into identifying the top-paying jobs, in-demand skills, and the intersection of high demand with high salary in the field of data analytics.

Check out my SQL queries here: [project_sql folder](/project_sql/).

# Background

The motivation behind this project stemmed from my desire to understand the data analyst job market better. I aimed to discover which skills are paid the most and in demand, making my job search more targeted and effective.

The data for this analysis is from Luke Barousse’s [SQL Course](https://www.lukebarousse.com/sql). This data includes details on job titles, salaries, locations, and required skills.

### The questions I wanted to answer through my SQL queries were:

1. What are the top-paying data analyst jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data analysts?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn for a data analyst looking to maximize job market value?

# Tools I Used

In this project, I utilized a variety of tools to conduct my analysis:

- **SQL** (Structured Query Language): Enabled me to interact with the database, extract insights, and answer my key questions through queries.
- **PostgreSQL**: As the database management system, PostgreSQL allowed me to store, query, and manipulate the job posting data.
- **Visual Studio Code:** This open-source administration and development platform helped me manage the database and execute SQL queries.

# The Analysis

Each query for this project aimed at investigating specific aspects of the data analyst job market. Here’s how I approached each question:

### 1. Top Paying Data Analyst Jobs

To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field.

```sql
SELECT
    job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM
    job_postings_fact
WHERE
    job_title = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_location = 'Anywhere'
ORDER BY
    salary_year_avg DESC
LIMIT 10;
```

### Key Insights

- The highest-paying remote Data Analyst positions were concentrated in technology and financial services companies.
- Several roles offered salaries exceeding $150,000 annually, demonstrating the significant earning potential within the analytics field.
- The top-paying positions often extended beyond traditional reporting responsibilities and included strategic analytics, analytics engineering, and specialized data functions.
- Companies managing large-scale data ecosystems appeared willing to pay premium salaries for candidates with advanced analytical and technical skills.
- Salary distribution showed that a small number of positions significantly outperformed the rest of the market, indicating the presence of highly specialized analytics roles.
- Higher-paying opportunities frequently required a combination of technical expertise, business knowledge, and the ability to influence strategic decision-making.
- The data suggests that career progression from Data Analyst to Senior Analyst or Analytics Engineer can substantially increase earning potential.

![Top Paying Roles](assets/top_paying_jobs_skills.png)

_Bar graph visualizing the salary for the top 10 salaries for data analysts; ChatGPT generated this graph from my SQL query results_

### 2. Skills for Top Paying Jobs

To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.

```sql
-- Gets the top 10 paying Data Analyst jobs
WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title,
        salary_year_avg
    FROM
        job_postings_fact
    WHERE
        job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
        AND job_location = 'Anywhere'
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)
SELECT
    top_paying_jobs.job_id,
    top_paying_jobs.job_title,
    top_paying_jobs.salary_year_avg,
    skills_dim.skills
FROM
    top_paying_jobs
    INNER JOIN
    skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
    INNER JOIN
    skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    top_paying_jobs.salary_year_avg DESC;

```

### Key Insights

- SQL appeared in the majority of top-paying jobs, reinforcing its role as the foundational skill for high-income analytics positions.
- Tableau was one of the most frequently requested visualization tools, demonstrating the importance of communicating data-driven insights effectively.
- Python consistently appeared among the highest-paying roles, reflecting the growing demand for automation, advanced analytics, and data processing capabilities.
- Power BI, Oracle, and Snowflake were commonly associated with high-paying positions, highlighting the value of business intelligence and cloud data technologies.
- Employers offering the highest salaries often sought candidates with a combination of technical, analytical, and communication skills.
- Specialized technologies such as BigQuery, Redshift, and Snowflake appeared in several premium-paying roles, indicating increasing adoption of cloud-based data platforms.
- The most lucrative opportunities typically required expertise across multiple tools rather than proficiency in a single technology.

![Top Paying Jobs Skills](assets/top_paying_jobs_skills.png)

_Bar graph visualizing the skills of the top 10 salaries for data analysts; ChatGPT generated this graph from my SQL query results_

### 3. In-Demand Skills for Data Analysts

This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand.

```sql
SELECT
  skills_dim.skills,
  COUNT(skills_job_dim.job_id) AS demand_count
FROM
  job_postings_fact
  INNER JOIN
    skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
  INNER JOIN
    skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
  job_postings_fact.job_title_short = 'Data Analyst'
GROUP BY
  skills_dim.skills
ORDER BY
  demand_count DESC
LIMIT 5;

```

| Skill    | Demand Count |
| -------- | -----------: |
| SQL      |       16,082 |
| Python   |       10,386 |
| Excel    |        9,849 |
| Tableau  |        8,704 |
| Power BI |        6,300 |

### Key Insights

- SQL was the most in-demand skill in the dataset, appearing in **16,082 job postings**, reinforcing its position as the foundation of modern data analytics.
- Python ranked second with **10,386 postings**, highlighting the growing demand for analysts who can automate workflows, clean data, and perform advanced analysis.
- Excel remained one of the most requested tools with **9,849 postings**, demonstrating its continued importance in business reporting and decision-making.
- Data visualization skills were highly valued, with **Tableau (8,704)** and **Power BI (6,300)** appearing frequently across job postings, emphasizing the need for analysts to communicate insights effectively.
- The top five skills—SQL, Python, Excel, Tableau, and Power BI—represent the complete analytics workflow, from data extraction and transformation to visualization and business reporting.
- The data suggests that employers are increasingly seeking analysts with a combination of technical, analytical, and communication skills rather than expertise in a single tool.
- SQL, Python, and Tableau emerged as the strongest core skill stack due to their high demand and broad applicability across industries.

### 4. Skills Based on Salary

Exploring the average salaries associated with different skills revealed which skills are the highest paying.

```sql
SELECT
  skills_dim.skills AS skill,
  ROUND(AVG(job_postings_fact.salary_year_avg),2) AS avg_salary
FROM
  job_postings_fact
INNER JOIN
  skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN
  skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
  job_postings_fact.job_title_short = 'Data Analyst'
  AND job_postings_fact.salary_year_avg IS NOT NULL
GROUP BY
  skills_dim.skills
ORDER BY
  avg_salary DESC;

```

| Skill         | Average Salary |
| ------------- | -------------: |
| TypeScript    |       $445,000 |
| GraphQL       |       $264,000 |
| Bitbucket     |       $189,155 |
| Trello        |       $171,396 |
| Node.js       |       $170,813 |
| PySpark       |       $161,971 |
| Couchbase     |       $160,515 |
| Perl          |       $158,000 |
| DataRobot     |       $155,486 |
| Swift         |       $153,750 |
| Atlassian     |       $152,145 |
| Scala         |       $152,052 |
| Watson        |       $147,758 |
| Elasticsearch |       $145,000 |
| Kubernetes    |       $141,985 |
| Zoom          |       $139,029 |
| Splunk        |       $130,000 |
| Asana         |       $128,538 |
| Notion        |       $125,000 |
| Jira          |       $123,447 |
| Unreal Engine |       $120,000 |
| Shell         |       $119,058 |
| Go            |       $118,753 |
| Databricks    |       $117,633 |
| C             |       $117,469 |

### Key Findings

- TypeScript appeared as the highest-paying skill in the dataset with an average salary of **$445,000**.
- Cloud, infrastructure, and engineering-focused technologies such as **Kubernetes**, **Databricks**, **PySpark**, and **Elasticsearch** were associated with salaries above **$140,000**.
- Collaboration and productivity platforms including **Jira**, **Notion**, **Asana**, and **Atlassian** appeared in several high-paying roles, highlighting the importance of cross-functional business and project management skills.
- Big data technologies such as **PySpark** and **Databricks** continue to command premium salaries due to increasing demand for large-scale data processing.
- Many of the highest-paying skills are specialized technologies with lower overall demand, suggesting that they are valuable for career specialization after building a strong foundation in SQL, Python, Tableau, and Power BI.

### 5. Most Optimal Skills to Learn

Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.

```sql
WITH skills_demand AS (
  SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count
  FROM
    job_postings_fact
    INNER JOIN
    skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN
    skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
  WHERE
    job_postings_fact.job_title_short = 'Data Analyst'
    AND job_postings_fact.salary_year_avg IS NOT NULL
    AND job_postings_fact.job_location = 'Anywhere'
  GROUP BY
    skills_dim.skill_id
),
average_salary AS (
  SELECT
    skills_job_dim.skill_id,
    AVG(job_postings_fact.salary_year_avg) AS avg_salary
  FROM
    job_postings_fact
    INNER JOIN
    skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
  WHERE
    job_postings_fact.job_title_short = 'Data Analyst'
    AND job_postings_fact.salary_year_avg IS NOT NULL
    AND job_postings_fact.job_location = 'Anywhere'
  GROUP BY
    skills_job_dim.skill_id
)
SELECT
  skills_demand.skills,
  skills_demand.demand_count,
  ROUND(average_salary.avg_salary, 2) AS avg_salary
FROM
  skills_demand
  INNER JOIN
  average_salary ON skills_demand.skill_id = average_salary.skill_id
ORDER BY
  demand_count DESC,
  avg_salary DESC
LIMIT 10;

```

| Skill      | Demand Count | Average Salary |
| ---------- | -----------: | -------------: |
| SQL        |          820 |        $99,217 |
| Python     |          508 |        $98,671 |
| Tableau    |          500 |       $100,093 |
| Excel      |          467 |        $87,975 |
| R          |          288 |        $98,756 |
| Power BI   |          280 |        $91,958 |
| Looker     |          125 |        $93,223 |
| SAS        |          115 |        $93,933 |
| Snowflake  |           78 |       $106,715 |
| Oracle     |           70 |       $107,190 |
| Jira       |           68 |       $123,447 |
| SQL Server |           66 |       $100,103 |
| Sheets     |           53 |        $84,824 |
| Go         |           46 |       $118,753 |
| Redshift   |           45 |        $79,222 |
| SharePoint |           44 |        $84,191 |
| VBA        |           40 |        $92,270 |
| Zoom       |           39 |       $139,029 |

### Key Insights

- SQL offered the strongest combination of demand and salary, making it the most valuable skill for aspiring Data Analysts.
- Python and Tableau demonstrated an excellent balance of market demand and earning potential, reinforcing their importance in a modern analytics skill stack.
- Excel remained one of the most requested skills despite offering lower average salaries, highlighting its continued relevance in business environments.
- Specialized technologies such as Snowflake and Oracle were associated with higher salaries but appeared in significantly fewer job postings.
- The data suggests that analysts should first focus on high-demand foundational skills before pursuing niche technologies that offer salary premiums.
- Skills with the highest salaries were not always the most in-demand, emphasizing the importance of balancing employability with compensation potential.
- SQL, Python, and Tableau emerged as the strongest overall skill combination due to their broad industry adoption and consistent demand.

Each query not only served to answer a specific question but also strengthened my understanding of SQL and data analysis. Through this project, I learned how to use SQL to join datasets, aggregate data, and uncover meaningful insights about the Data Analyst job market. By analyzing salary trends, skill demand, and job requirements, I was able to identify which skills provide the greatest value for aspiring data professionals.

# Insights

From the analysis, several general insights emerged:

1. **Top-Paying Remote Data Analyst Jobs**: The highest-paying remote data analyst roles were concentrated in technology and finance, with specialized analytics positions offering salaries up to $445,000.

2. **Skills for Top-Paying Jobs**: SQL, Tableau, and Python were the most frequently requested skills among the highest-paying data analyst positions.

3. **Most In-Demand Skills**: SQL was the most sought-after skill in the job market, followed by Python, Excel, Tableau, and Power BI.

4. **Top-Paying Skills**: Specialized technologies such as TypeScript, GraphQL, PySpark, and Databricks were associated with the highest average salaries.

5. **Optimal Skills for Job Market Value**: SQL, Python, and Tableau offered the strongest combination of job demand and earning potential.

6. **The Most Effective Analytics Skill Stack**: A foundation in SQL, Python, and Tableau provides the strongest skill set for aspiring Data Analysts.

7. **Data-Driven Career Development**: The most valuable skills balance both market demand and salary potential rather than focusing solely on the highest-paying technologies.

# What I Learned

Throughout this project, I honed several key SQL techniques and skills:

- **Complex Query Construction**: Learning to build advanced SQL queries that combine multiple tables and employ functions like **`WITH`** clauses for temporary tables.
- **Data Aggregation**: Utilizing **`GROUP BY`** and aggregate functions like **`COUNT()`** and **`AVG()`** to summarize data effectively.
- **Analytical Thinking**: Developing the ability to translate real-world questions into actionable SQL queries that got insightful answers.

# Conclusions

This project enhanced my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning and adaptation to emerging trends in the field of data analytics.
