WITH donations_by_assignments AS (
    SELECT a.assignment_id,
           a.assignment_name,
           a.region,
           a.impact_score,
           COUNT(d.donation_id) AS num_total_donations
    FROM  assignments a
    LEFT JOIN donations d
      ON a.assignment_id = d.assignment_id
    GROUP BY a.assignment_id, a.assignment_name, a.region, a.impact_score
),
assignments_by_region AS (
    SELECT dba.assignment_id,
           dba.region,
           ROW_NUMBER() OVER( 
               PARTITION BY dba.region
               ORDER BY dba.impact_score DESC
           ) AS rank
    FROM donations_by_assignments dba
)
SELECT dba.assignment_name, dba.region, dba.impact_score, dba.num_total_donations
FROM donations_by_assignments dba
JOIN assignments_by_region ar
  ON dba.assignment_id = ar.assignment_id AND dba.region = ar.region
WHERE ar.rank = 1;