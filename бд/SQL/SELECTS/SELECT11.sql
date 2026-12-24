-- Поиск крупных спонсорских контрактов: выводит версии контрактов,
-- сумма взноса по которым превышает среднюю сумму по всем версиям контрактов (через подзапрос в WHERE).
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