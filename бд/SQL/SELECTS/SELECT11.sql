SELECT
    contract_version_id,
    sponsorship_id,
    terms,
    amount
FROM music_festival.contract_version
WHERE amount > (
    SELECT AVG(amount)
    FROM music_festival.contract_version
)
ORDER BY amount DESC;