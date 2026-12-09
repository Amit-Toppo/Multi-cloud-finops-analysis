SELECT COUNT(*) AS total_records
FROM finops_clean;

SELECT *
FROM finops_clean
LIMIT 10;

#Calculating total cloud expenditure
SELECT
    COUNT(*) AS total_records,
    SUM(BilledCost) AS total_billed_cost,
    SUM(EffectiveCost) AS total_effective_cost
FROM finops_clean;

#Provider-wise cost analysis
SELECT
    ProviderName,
    COUNT(*) AS total_records,
    SUM(BilledCost) AS total_billed_cost,
    SUM(EffectiveCost) AS total_effective_cost
FROM finops_clean
GROUP BY ProviderName
ORDER BY total_billed_cost DESC;

#Identifying the most expensive cloud services
SELECT
    ServiceName,
    COUNT(*) AS total_records,
    SUM(BilledCost) AS total_billed_cost,
    SUM(EffectiveCost) AS total_effective_cost
FROM finops_clean
GROUP BY ServiceName
ORDER BY total_billed_cost DESC
LIMIT 10;

#Region-wise expenditure analysis
SELECT
    RegionName,
    COUNT(*) AS total_records,
    SUM(BilledCost) AS total_billed_cost,
    SUM(EffectiveCost) AS total_effective_cost
FROM finops_clean
GROUP BY RegionName
ORDER BY total_billed_cost DESC
LIMIT 10;

#Charge category analysis
SELECT
    ChargeCategory,
    COUNT(*) AS total_records,
    SUM(BilledCost) AS total_billed_cost,
    SUM(EffectiveCost) AS total_effective_cost
FROM finops_clean
GROUP BY ChargeCategory
ORDER BY total_billed_cost DESC;

#Analysing negative costs
SELECT
    ChargeCategory,
    COUNT(*) AS negative_records,
    SUM(BilledCost) AS total_negative_cost
FROM finops_clean
WHERE BilledCost < 0
GROUP BY ChargeCategory
ORDER BY total_negative_cost;

#Provider-wise negative costs
SELECT
    ProviderName,
    COUNT(*) AS negative_records,
    SUM(BilledCost) AS total_negative_cost
FROM finops_clean
WHERE BilledCost < 0
GROUP BY ProviderName
ORDER BY total_negative_cost;

#Monthly cost trend
SELECT
    BillingPeriodStart,
    COUNT(*) AS total_records,
    SUM(BilledCost) AS total_billed_cost,
    SUM(EffectiveCost) AS total_effective_cost
FROM finops_clean
GROUP BY BillingPeriodStart
ORDER BY BillingPeriodStart;

#BilledCost vs EffectiveCost by provider
SELECT
    ProviderName,
    SUM(BilledCost) AS total_billed_cost,
    SUM(EffectiveCost) AS total_effective_cost,
    SUM(BilledCost - EffectiveCost) AS cost_difference
FROM finops_clean
GROUP BY ProviderName
ORDER BY total_billed_cost DESC;

#Verifying the EffectiveCost totals
SELECT
    'OVERALL' AS provider,
    COUNT(*) AS total_records,
    ROUND(SUM(EffectiveCost), 12) AS total_effective_cost
FROM finops_clean

UNION ALL

SELECT
    ProviderName AS provider,
    COUNT(*) AS total_records,
    ROUND(SUM(EffectiveCost), 12) AS total_effective_cost
FROM finops_clean
GROUP BY ProviderName;