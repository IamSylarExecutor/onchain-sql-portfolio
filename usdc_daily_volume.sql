-- Proje: Ethereum Gunluk USDC Transfer Hacmi (Son 72 Saat)
-- Kaynak: BigQuery Public Dataset (crypto_ethereum.token_transfers)
-- Not: USDC ondalik basamagi 6 (1e6) olarak Etherscan'dan dogrulandi.

SELECT
    DATE(block_timestamp) AS transfer_date,
    COUNT(*) AS total_transfers,
    ROUND(SUM(CAST(value AS FLOAT64) / 1e6), 2) AS daily_usdc_volume
FROM `bigquery-public-data.crypto_ethereum.token_transfers`
WHERE block_timestamp >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 72 HOUR)
  AND token_address = LOWER('0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48')
GROUP BY transfer_date
ORDER BY transfer_date DESC
