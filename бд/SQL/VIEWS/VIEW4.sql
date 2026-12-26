-- спонсорские контракты сразу с именами спонсоров
CREATE VIEW music_festival.v_sponsorships_info AS
SELECT
    sp.sponsorship_id,
    s.name AS sponsor_name,
    sp.performance_id,
    sp.amount,
    sp.contract_dttm
FROM music_festival.sponsorship sp
JOIN music_festival.sponsor s
    ON s.sponsor_id = sp.sponsor_id;