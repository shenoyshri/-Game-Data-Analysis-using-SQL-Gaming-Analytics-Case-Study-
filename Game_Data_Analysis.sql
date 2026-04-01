-- Basic Select commands
SELECT * FROM players;
SELECT * FROM game_events;
SELECT * FROM payments;

-- SQL checks for misisng values
SELECT COUNT(*)
FROM players
WHERE player_id IS NOT NULL OR install_date IS NULL;

-- Check Duplicates in payments
SELECT player_id,payment_date,amount, COUNT(*) AS count_all
FROM payments
GROUP BY player_id,payment_date,amount
HAVING COUNT(*) > 1;

-- Check date logic
SELECT 
    *
FROM
    players p
        JOIN
    game_events g ON p.player_id = g.player_id
WHERE
    g.event_date < p.install_date;
    
-- Check for negative or zero payment amounts
SELECT *
FROM payments
WHERE amount <= 0;

--  Check for unexpected / unknown event types
SELECT DISTINCT event_type
FROM game_events
WHERE event_type NOT IN ('login', 'level_complete', 'event_participation');

-- Check for invalid device types
SELECT DISTINCT device_type
FROM players
WHERE device_type NOT IN ('Android', 'iOS');

-- Check for missing critical categorical values
SELECT *
FROM game_events
WHERE event_type IS NULL;

-- Problem1    
-- Daily Player Engement Drop
SELECT event_date,
       COUNT(DISTINCT player_id) AS daily_players
FROM game_events
WHERE event_type = 'login'
GROUP BY event_date;

-- How many new player installed the game every day
SELECT install_date,
COUNT(player_id) AS new_players
FROM players
GROUP BY install_date;

-- Which players installed the game but never returned
SELECT p.player_id
FROM players p
LEFT JOIN game_events g
  ON p.player_id = g.player_id
 AND g.event_date > p.install_date
WHERE g.player_id IS NULL;

-- Compare Revenue before and during an event
SELECT 
	CASE WHEN payment_date BETWEEN '2024-01-10' AND '2024-01-15'
		THEN 'during_event'
		ELSE 'outside_event'
    END AS period,
    SUM(amount) AS revenue
FROM payments
GROUP BY period;

-- Average Revenue per player
SELECT 
  ROUND(SUM(amount) / COUNT(DISTINCT pl.player_id) ,2) AS avg_revenue_per_player
FROM players pl
LEFT JOIN payments py
  ON pl.player_id = py.player_id;
  
-- Average revenue per paying player
SELECT 
  ROUND(SUM(amount) / COUNT(DISTINCT player_id) ,2) AS avg_revenue_per_paying_player
FROM payments;




    


