-- Отслеживание изменений суммы спонсорских контрактов: для каждой версии контракта
-- выводит сумму предыдущей версии в рамках того же спонсорства с помощью оконной функции LAG().
SELECT
    sponsorship_id,
    contract_version_id,
    valid_from,
    amount,
    LAG(amount) OVER (
        PARTITION BY sponsorship_id
        ORDER BY valid_from, contract_version_id
    ) AS prev_amount
FROM music_festival.contract_version
ORDER BY sponsorship_id, valid_from;