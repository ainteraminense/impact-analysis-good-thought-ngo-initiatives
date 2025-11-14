
SELECT a.assignment_name,
    a.region,
    ROUND(SUM(d.amount), 2) AS rounded_total_donation_amount,
    dr.donor_type
FROM donations d
JOIN assignments a
ON d.assignment_id = a.assignment_id
JOIN donors dr  
ON d.donor_id = dr.donor_id
GROUP BY a.assignment_name, a.region, dr.donor_type 
ORDER BY rounded_total_donation_amount DESC
LIMIT 5;