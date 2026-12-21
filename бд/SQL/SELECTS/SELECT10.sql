-- Список спонсоров и условий их контрактов: объединяет таблицы спонсоров, спонсорства
-- и версий контрактов, сортируя записи по убыванию суммы спонсорского взноса.
SELECT
    sp.sponsor_id,
    sp.name AS sponsor_name,
    cv.contract_version_id,
    cv.amount,
    cv.valid_from
FROM music_festival.sponsor sp
JOIN music_festival.sponsorship s
    ON sp.sponsor_id = s.sponsor_id
JOIN music_festival.contract_version cv
    ON s.sponsorship_id = cv.sponsorship_id
ORDER BY cv.amount DESC;