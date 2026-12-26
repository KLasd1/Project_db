-- актуальные версии контрактов (где valid_to пустое), тоже обновляемое
CREATE VIEW music_festival.v_current_contract_versions AS
SELECT
    contract_version_id,
    sponsorship_id,
    terms,
    amount,
    valid_from,
    valid_to
FROM music_festival.contract_version
WHERE valid_to IS NULL
WITH LOCAL CHECK OPTION;