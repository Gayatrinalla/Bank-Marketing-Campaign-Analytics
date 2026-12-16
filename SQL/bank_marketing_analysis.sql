CREATE DATABASE bank_marketing_analytics;

USE bank_marketing_analytics;

USE bank_marketing_analytics;

CREATE TABLE bank_marketing (
    age INT,
    job VARCHAR(50),
    marital VARCHAR(30),
    education VARCHAR(50),
    `default` VARCHAR(20),
    housing VARCHAR(20),
    loan VARCHAR(20),
    contact VARCHAR(30),
    month VARCHAR(10),
    day_of_week VARCHAR(10),
    duration INT,
    campaign INT,
    pdays INT,
    previous INT,
    poutcome VARCHAR(30),
    emp_var_rate DECIMAL(5,2),
    cons_price_idx DECIMAL(7,3),
    cons_conf_idx DECIMAL(6,2),
    euribor3m DECIMAL(6,3),
    nr_employed DECIMAL(7,1),
    y VARCHAR(5)
);

DESCRIBE bank_marketing;

USE bank_marketing_analytics;

SELECT COUNT(*) AS total_records
FROM bank_marketing;

SELECT
    y,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM bank_marketing),
        2
    ) AS percentage
FROM bank_marketing
GROUP BY y;

SELECT
    job,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY job
ORDER BY subscription_rate DESC;

SELECT
    marital,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY marital
ORDER BY subscription_rate DESC;

SELECT
    education,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY education
ORDER BY subscription_rate DESC;

SELECT
    poutcome AS previous_campaign_result,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY poutcome
ORDER BY subscription_rate DESC;

SELECT
    campaign AS contact_attempts,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY campaign
HAVING COUNT(*) >= 100
ORDER BY contact_attempts;

SELECT
    contact,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY contact
ORDER BY subscription_rate DESC;

SELECT
    month,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY month
ORDER BY FIELD(
    month, 'jan', 'feb', 'mar', 'apr',
    'may', 'jun', 'jul', 'aug',
    'sep', 'oct', 'nov', 'dec'
);

SELECT
    CASE
        WHEN age < 25 THEN 'Below 25'
        WHEN age BETWEEN 25 AND 35 THEN '25-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        WHEN age BETWEEN 56 AND 65 THEN '56-65'
        ELSE 'Above 65'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY age_group
ORDER BY MIN(age);

SELECT
    previous AS previous_contacts,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY previous
HAVING COUNT(*) >= 100
ORDER BY previous;

SELECT
    poutcome,
    contact,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY poutcome, contact
ORDER BY poutcome, subscription_rate DESC;

SELECT
    month,
    contact,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY month, contact
ORDER BY
    FIELD(month, 'jan', 'feb', 'mar', 'apr',
          'may', 'jun', 'jul', 'aug',
          'sep', 'oct', 'nov', 'dec'),
    contact;
    
WITH customer_segments AS (
    SELECT
        CASE
            WHEN age < 25 THEN 'Below 25'
            WHEN age BETWEEN 25 AND 35 THEN '25-35'
            WHEN age BETWEEN 36 AND 45 THEN '36-45'
            WHEN age BETWEEN 46 AND 55 THEN '46-55'
            WHEN age BETWEEN 56 AND 65 THEN '56-65'
            ELSE 'Above 65'
        END AS age_group,
        poutcome,
        y
    FROM bank_marketing
)

SELECT
    age_group,
    poutcome,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM customer_segments
GROUP BY age_group, poutcome
HAVING COUNT(*) >= 50
ORDER BY subscription_rate DESC;    

SELECT
    job,
    contact,
    poutcome,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY job, contact, poutcome
HAVING COUNT(*) >= 50
ORDER BY subscription_rate DESC;

SELECT
    job,
    CASE
        WHEN campaign = 1 THEN '1 Contact'
        WHEN campaign BETWEEN 2 AND 3 THEN '2-3 Contacts'
        WHEN campaign BETWEEN 4 AND 5 THEN '4-5 Contacts'
        ELSE 'Above 5 Contacts'
    END AS campaign_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY
    job,
    campaign_group
HAVING COUNT(*) >= 50
ORDER BY
    job,
    subscription_rate DESC;
    
SELECT
    poutcome,
    CASE
        WHEN campaign = 1 THEN '1 Contact'
        WHEN campaign BETWEEN 2 AND 3 THEN '2-3 Contacts'
        WHEN campaign BETWEEN 4 AND 5 THEN '4-5 Contacts'
        ELSE 'Above 5 Contacts'
    END AS campaign_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY
    poutcome,
    campaign_group
HAVING COUNT(*) >= 50
ORDER BY
    poutcome,
    subscription_rate DESC;  
    
SELECT
    CASE
        WHEN age < 25 THEN 'Below 25'
        WHEN age BETWEEN 25 AND 35 THEN '25-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        WHEN age BETWEEN 56 AND 65 THEN '56-65'
        ELSE 'Above 65'
    END AS age_group,
    contact,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY age_group, contact
HAVING COUNT(*) >= 50
ORDER BY age_group, subscription_rate DESC;    

SELECT
    education,
    contact,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY education, contact
HAVING COUNT(*) >= 50
ORDER BY education, subscription_rate DESC;

SELECT
    marital,
    contact,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY marital, contact
HAVING COUNT(*) >= 50
ORDER BY marital, subscription_rate DESC;

SELECT
    housing,
    loan,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY housing, loan
HAVING COUNT(*) >= 50
ORDER BY subscription_rate DESC;

SELECT
    CASE
        WHEN age < 25 THEN 'Below 25'
        WHEN age BETWEEN 25 AND 35 THEN '25-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        WHEN age BETWEEN 56 AND 65 THEN '56-65'
        ELSE 'Above 65'
    END AS age_group,
    education,
    contact,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY age_group, education, contact
HAVING COUNT(*) >= 50
ORDER BY subscription_rate DESC;

WITH job_performance AS (
    SELECT
        job,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
        ROUND(
            SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*), 2
        ) AS subscription_rate
    FROM bank_marketing
    GROUP BY job
)
SELECT
    job,
    total_customers,
    subscribers,
    subscription_rate,
    RANK() OVER (
        ORDER BY subscription_rate DESC
    ) AS subscription_rank
FROM job_performance
ORDER BY subscription_rank;

WITH job_performance AS (
    SELECT
        job,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
        ROUND(
            SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*), 2
        ) AS subscription_rate
    FROM bank_marketing
    GROUP BY job
)
SELECT
    job,
    total_customers,
    subscribers,
    subscription_rate,
    RANK() OVER (
        ORDER BY subscribers DESC
    ) AS subscriber_rank
FROM job_performance
ORDER BY subscriber_rank;

WITH job_performance AS (
    SELECT
        job,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers
    FROM bank_marketing
    GROUP BY job
),
cumulative_analysis AS (
    SELECT
        job,
        total_customers,
        subscribers,
        SUM(subscribers) OVER (
            ORDER BY subscribers DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS cumulative_subscribers,
        SUM(subscribers) OVER () AS total_subscribers
    FROM job_performance
)
SELECT
    job,
    total_customers,
    subscribers,
    cumulative_subscribers,
    ROUND(
        cumulative_subscribers * 100.0 / total_subscribers, 2
    ) AS cumulative_percentage
FROM cumulative_analysis
ORDER BY subscribers DESC;

WITH job_performance AS (
    SELECT
        job,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers
    FROM bank_marketing
    GROUP BY job
)
SELECT
    job,
    total_customers,
    subscribers,
    ROUND(
        subscribers * 100.0 / SUM(subscribers) OVER (),
        2
    ) AS contribution_percentage,
    ROUND(
        SUM(subscribers) OVER (
            ORDER BY subscribers DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) * 100.0 / SUM(subscribers) OVER (),
        2
    ) AS cumulative_percentage
FROM job_performance
ORDER BY subscribers DESC;

WITH job_performance AS (
    SELECT
        job,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers
    FROM bank_marketing
    GROUP BY job
)
SELECT
    job,
    total_customers,
    subscribers,
    ROUND(
        total_customers * 100.0 / SUM(total_customers) OVER (),
        2
    ) AS customer_percentage,
    ROUND(
        subscribers * 100.0 / SUM(subscribers) OVER (),
        2
    ) AS subscriber_percentage,
    ROUND(
        subscribers * 100.0 / SUM(subscribers) OVER ()
        - total_customers * 100.0 / SUM(total_customers) OVER (),
        2
    ) AS contribution_difference
FROM job_performance
ORDER BY contribution_difference DESC;

SELECT
    job,
    poutcome,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY job, poutcome
HAVING COUNT(*) >= 50
ORDER BY subscription_rate DESC;

SELECT
    job,
    contact,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY job, contact
HAVING COUNT(*) >= 50
ORDER BY job, subscription_rate DESC;

SELECT
    month,
    poutcome,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY month, poutcome
HAVING COUNT(*) >= 50
ORDER BY
    FIELD(month, 'mar', 'apr', 'may', 'jun', 'jul',
          'aug', 'sep', 'oct', 'nov', 'dec'),
    poutcome;
    
SELECT
    CASE
        WHEN age < 25 THEN 'Below 25'
        WHEN age BETWEEN 25 AND 35 THEN '25-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        WHEN age BETWEEN 56 AND 65 THEN '56-65'
        ELSE 'Above 65'
    END AS age_group,
    month,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY age_group, month
HAVING COUNT(*) >= 50
ORDER BY
    FIELD(age_group, 'Below 25', '25-35', '36-45',
          '46-55', '56-65', 'Above 65'),
    FIELD(month, 'mar', 'apr', 'may', 'jun', 'jul',
          'aug', 'sep', 'oct', 'nov', 'dec');
          
SELECT
    month,
    CASE
        WHEN campaign = 1 THEN '1 Contact'
        WHEN campaign BETWEEN 2 AND 3 THEN '2-3 Contacts'
        WHEN campaign BETWEEN 4 AND 5 THEN '4-5 Contacts'
        ELSE 'Above 5 Contacts'
    END AS contact_frequency,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY month, contact_frequency
HAVING COUNT(*) >= 50
ORDER BY
    FIELD(month, 'mar', 'apr', 'may', 'jun', 'jul',
          'aug', 'sep', 'oct', 'nov', 'dec'),
    FIELD(contact_frequency, '1 Contact', '2-3 Contacts',
          '4-5 Contacts', 'Above 5 Contacts');  
          
SELECT
    job,
    CASE
        WHEN previous = 0 THEN 'No Previous Contact'
        WHEN previous = 1 THEN '1 Previous Contact'
        WHEN previous BETWEEN 2 AND 3 THEN '2-3 Previous Contacts'
        ELSE 'Above 3 Previous Contacts'
    END AS previous_contact_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY job, previous_contact_group
HAVING COUNT(*) >= 50
ORDER BY job, subscription_rate DESC;       

WITH channel_month AS (
    SELECT
        month,
        contact,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers
    FROM bank_marketing
    GROUP BY month, contact
)
SELECT
    month,
    contact,
    total_customers,
    subscribers,
    ROUND(
        subscribers * 100.0 /
        SUM(subscribers) OVER (), 2
    ) AS subscriber_contribution_pct
FROM channel_month
ORDER BY
    FIELD(month, 'mar', 'apr', 'may', 'jun', 'jul',
          'aug', 'sep', 'oct', 'nov', 'dec'),
    subscribers DESC;   
    
SELECT
    month,
    job,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers,
    ROUND(
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS subscription_rate
FROM bank_marketing
GROUP BY month, job
HAVING COUNT(*) >= 50
ORDER BY subscribers DESC;    

WITH job_month AS (
    SELECT
        job,
        month,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers
    FROM bank_marketing
    GROUP BY job, month
)
SELECT
    job,
    month,
    total_customers,
    subscribers,
    ROUND(
        subscribers * 100.0 /
        SUM(subscribers) OVER (), 2
    ) AS subscriber_contribution_pct
FROM job_month
WHERE subscribers > 0
ORDER BY subscribers DESC
LIMIT 20;

WITH job_month AS (
    SELECT
        job,
        month,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN y = 'yes' THEN 1 ELSE 0 END) AS subscribers
    FROM bank_marketing
    GROUP BY job, month
),
ranked_segments AS (
    SELECT
        job,
        month,
        total_customers,
        subscribers,
        ROUND(
            subscribers * 100.0 / total_customers, 2
        ) AS subscription_rate,
        RANK() OVER (
            ORDER BY subscribers DESC
        ) AS subscriber_rank
    FROM job_month
)
SELECT *
FROM ranked_segments
WHERE subscriber_rank <= 15
ORDER BY subscriber_rank;