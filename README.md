
# 🎮 Game Data Analysis using SQL (Gaming Analytics Case Study)

This repository contains a **gaming analytics case study** demonstrating how SQL can be used to perform **data validation**, analyze **player engagement**, **retention**, and **monetization**, and translate query results into **business insights**.

---

## 📌 Project Objective

- Validate data quality before analysis
- Analyze player engagement and early churn
- Evaluate monetization performance
- Translate SQL outputs into business-relevant insights

---

## 🗂️ Data Model (Assumed Tables)

### `players`
| Column | Description |
|------|-------------|
| player_id | Unique player identifier |
| install_date | Date the game was installed |
| country | Player location |
| device_type | Android / iOS |

### `game_events`
| Column | Description |
|------|-------------|
| player_id | Player performing the action |
| event_date | Date of the event |
| event_type | login, level_complete, event_participation |

### `payments`
| Column | Description |
|------|-------------|
| player_id | Paying player |
| payment_date | Date of payment |
| amount | Transaction amount |

---

## 🧹 Data Quality Checks

### 1️⃣ Missing Values
```sql
SELECT COUNT(*)
FROM players
WHERE player_id IS NULL
   OR install_date IS NULL;
```

### 2️⃣ Duplicate Payments (Grain Validation)
```sql
SELECT player_id, payment_date, amount, COUNT(*) AS duplicate_count
FROM payments
GROUP BY player_id, payment_date, amount
HAVING COUNT(*) > 1;
```

### 3️⃣ Date Consistency
```sql
SELECT *
FROM players p
JOIN game_events g
  ON p.player_id = g.player_id
WHERE g.event_date < p.install_date;
```

### 4️⃣ Valid Values
```sql
SELECT *
FROM payments
WHERE amount <= 0;
```

```sql
SELECT DISTINCT event_type
FROM game_events
WHERE event_type NOT IN ('login', 'level_complete', 'event_participation');
```

---

## 📊 Business Analysis & KPIs

### 🧩 Daily Player Engagement
**KPI:** Daily Active Players

```sql
SELECT event_date,
       COUNT(DISTINCT player_id) AS daily_active_players
FROM game_events
WHERE event_type = 'login'
GROUP BY event_date
ORDER BY event_date;
```

**Insight:** Identifies engagement trends and potential retention issues.

---

### 🧩 Daily New Installs
**KPI:** Daily New Players

```sql
SELECT install_date,
       COUNT(player_id) AS new_players
FROM players
GROUP BY install_date
ORDER BY install_date;
```

---

### 🧩 Early Player Churn
**KPI:** Players who never returned after install

```sql
SELECT p.player_id
FROM players p
LEFT JOIN game_events g
  ON p.player_id = g.player_id
 AND g.event_date > p.install_date
WHERE g.player_id IS NULL;
```

**Insight:** Highlights onboarding or early gameplay issues.

---

### 🧩 Revenue Before vs During LiveOps Event
**KPI:** Event monetization impact

```sql
SELECT 
  CASE 
    WHEN payment_date BETWEEN '2024-01-10' AND '2024-01-15'
    THEN 'during_event'
    ELSE 'outside_event'
  END AS period,
  SUM(amount) AS revenue
FROM payments
GROUP BY period;
```

---

## 💰 Monetization Metrics

### Average Revenue per Player
(Includes paying and non-paying players)

```sql
SELECT 
  ROUND(SUM(py.amount) / COUNT(DISTINCT pl.player_id), 2) AS avg_revenue_per_player
FROM players pl
LEFT JOIN payments py
  ON pl.player_id = py.player_id;
```

### Average Revenue per Paying Player
```sql
SELECT 
  ROUND(SUM(amount) / COUNT(DISTINCT player_id), 2) AS avg_revenue_per_paying_player
FROM payments;
```

---

## ✅ Key Takeaways

- Data validation is critical before any analysis
- SQL insights must be translated into **business decisions**
- Engagement, retention, and monetization together define game health

---

## 🚀 How This Project Helps

- Demonstrates real-world **gaming analytics thinking**
- Suitable for **Data Analyst / Game Analyst / LiveOps Analyst** roles

---

👤 **Author:** Srikanth Shenoy  
📧 **Contact:** shenoy20shri@gmail.com
