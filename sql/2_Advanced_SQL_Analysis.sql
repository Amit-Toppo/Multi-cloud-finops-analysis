#Record-level BilledCost vs EffectiveCost analysis
SELECT
    Id,
    ProviderName,
    ServiceName,
    BilledCost,
    EffectiveCost,
    (BilledCost - EffectiveCost) AS cost_difference
FROM finops_clean
LIMIT 10;

#Finding records with the largest cost differences
SELECT
    Id,
    ProviderName,
    ServiceName,
    BilledCost,
    EffectiveCost,
    (BilledCost - EffectiveCost) AS cost_difference
FROM finops_clean
ORDER BY ABS(BilledCost - EffectiveCost) DESC
LIMIT 10;

#Categorise all records by cost relationship
SELECT
    CASE
        WHEN BilledCost > EffectiveCost THEN 'BilledCost Higher'
        WHEN BilledCost < EffectiveCost THEN 'EffectiveCost Higher'
        ELSE 'Both Costs Equal'
    END AS cost_comparison,
    COUNT(*) AS total_records
FROM finops_clean
GROUP BY cost_comparison
ORDER BY total_records DESC;

#Comparing cost relationships across cloud providers
SELECT
    ProviderName,
    CASE
        WHEN BilledCost > EffectiveCost THEN 'BilledCost Higher'
        WHEN BilledCost < EffectiveCost THEN 'EffectiveCost Higher'
        ELSE 'Both Costs Equal'
    END AS cost_comparison,
    COUNT(*) AS total_records
FROM finops_clean
GROUP BY ProviderName, cost_comparison
ORDER BY ProviderName, total_records DESC;

#Identifying the most expensive resources
SELECT
    ProviderName,
    ResourceName,
    COUNT(*) AS total_records,
    SUM(BilledCost) AS total_billed_cost,
    SUM(EffectiveCost) AS total_effective_cost
FROM finops_clean
WHERE ResourceName IS NOT NULL
  AND ResourceName <> 'NULL'
  AND ResourceName <> ''
GROUP BY ProviderName, ResourceName
ORDER BY total_billed_cost DESC
LIMIT 10;

#Finding the top 3 resources for each provider
WITH resource_costs AS (
    SELECT
        ProviderName,
        ResourceName,
        COUNT(*) AS total_records,
        SUM(BilledCost) AS total_billed_cost
    FROM finops_clean
    WHERE ResourceName IS NOT NULL
      AND ResourceName <> 'NULL'
      AND ResourceName <> ''
    GROUP BY ProviderName, ResourceName
),
ranked_resources AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY ProviderName
            ORDER BY total_billed_cost DESC
        ) AS resource_rank
    FROM resource_costs
)
SELECT
    ProviderName,
    ResourceName,
    total_records,
    total_billed_cost,
    resource_rank
FROM ranked_resources
WHERE resource_rank <= 3
ORDER BY ProviderName, resource_rank;

#Investigating resource-name availability by provider
SELECT
    ProviderName,
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN ResourceName IS NULL
              OR ResourceName = 'NULL'
              OR ResourceName = ''
            THEN 1
            ELSE 0
        END
    ) AS unavailable_resource_names,
    SUM(
        CASE
            WHEN ResourceName IS NOT NULL
              AND ResourceName <> 'NULL'
              AND ResourceName <> ''
            THEN 1
            ELSE 0
        END
    ) AS available_resource_names
FROM finops_clean
GROUP BY ProviderName
ORDER BY ProviderName;

#Comparing top services across all providers
SELECT
    ProviderName,
    ServiceName,
    COUNT(*) AS total_records,
    SUM(BilledCost) AS total_billed_cost,
    SUM(EffectiveCost) AS total_effective_cost
FROM finops_clean
GROUP BY ProviderName, ServiceName
ORDER BY ProviderName, total_billed_cost DESC;

#Top 3 services for each cloud provider
WITH service_costs AS (
    SELECT
        ProviderName,
        ServiceName,
        COUNT(*) AS total_records,
        SUM(BilledCost) AS total_billed_cost,
        SUM(EffectiveCost) AS total_effective_cost
    FROM finops_clean
    WHERE ServiceName IS NOT NULL
      AND ServiceName <> 'NULL'
      AND ServiceName <> ''
    GROUP BY ProviderName, ServiceName
),
ranked_services AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY ProviderName
            ORDER BY total_billed_cost DESC
        ) AS service_rank
    FROM service_costs
)
SELECT
    ProviderName,
    ServiceName,
    total_records,
    total_billed_cost,
    total_effective_cost,
    service_rank
FROM ranked_services
WHERE service_rank <= 3
ORDER BY ProviderName, service_rank;

#Calculating each service's percentage contribution
WITH service_costs AS (
    SELECT
        ProviderName,
        ServiceName,
        SUM(BilledCost) AS total_billed_cost
    FROM finops_clean
    GROUP BY ProviderName, ServiceName
),
service_analysis AS (
    SELECT
        ProviderName,
        ServiceName,
        total_billed_cost,

        SUM(total_billed_cost) OVER (
            PARTITION BY ProviderName
        ) AS provider_total_cost

    FROM service_costs
)
SELECT
    ProviderName,
    ServiceName,
    ROUND(total_billed_cost, 4) AS service_billed_cost,
    ROUND(provider_total_cost, 4) AS provider_total_cost,
    ROUND(
        (total_billed_cost / NULLIF(provider_total_cost, 0)) * 100,
        2
    ) AS contribution_percentage
FROM service_analysis
ORDER BY ProviderName, contribution_percentage DESC;

#Identifying services with negative BilledCost
SELECT
    ProviderName,
    ServiceName,
    COUNT(*) AS negative_records,
    ROUND(SUM(BilledCost), 4) AS total_negative_cost
FROM finops_clean
WHERE BilledCost < 0
GROUP BY ProviderName, ServiceName
ORDER BY total_negative_cost ASC;

#Negative costs by ChargeCategory and Provider
SELECT
    ProviderName,
    ChargeCategory,
    COUNT(*) AS negative_records,
    ROUND(SUM(BilledCost), 4) AS total_negative_cost,
    ROUND(AVG(BilledCost), 4) AS average_negative_cost
FROM finops_clean
WHERE BilledCost < 0
GROUP BY ProviderName, ChargeCategory
ORDER BY ProviderName, total_negative_cost;

#Provider-wise average cost
SELECT
    ProviderName,
    COUNT(*) AS total_records,
    ROUND(AVG(BilledCost), 6) AS average_billed_cost,
    ROUND(AVG(EffectiveCost), 6) AS average_effective_cost,
    ROUND(
        AVG(BilledCost - EffectiveCost), 6
    ) AS average_cost_difference
FROM finops_clean
GROUP BY ProviderName
ORDER BY average_billed_cost DESC;

#Monthly billing analysis
SELECT
    BillingPeriodStart,
    COUNT(*) AS total_records,
    ROUND(SUM(BilledCost), 4) AS total_billed_cost,
    ROUND(SUM(EffectiveCost), 4) AS total_effective_cost,
    ROUND(
        SUM(BilledCost) /
        (SELECT SUM(BilledCost) FROM finops_clean) * 100,
        2
    ) AS billed_cost_percentage
FROM finops_clean
GROUP BY BillingPeriodStart
ORDER BY BillingPeriodStart;

#RANK()
WITH service_costs AS (
    SELECT
        ProviderName,
        ServiceName,
        SUM(BilledCost) AS total_billed_cost
    FROM finops_clean
    GROUP BY ProviderName, ServiceName
)
SELECT
    ProviderName,
    ServiceName,
    ROUND(total_billed_cost, 4) AS total_billed_cost,
    RANK() OVER (
        PARTITION BY ProviderName
        ORDER BY total_billed_cost DESC
    ) AS service_rank
FROM service_costs
ORDER BY ProviderName, service_rank;

#DENSE_RANK()
WITH service_costs AS (
    SELECT
        ProviderName,
        ServiceName,
        SUM(BilledCost) AS total_billed_cost
    FROM finops_clean
    GROUP BY ProviderName, ServiceName
)
SELECT
    ProviderName,
    ServiceName,
    ROUND(total_billed_cost, 4) AS total_billed_cost,
    DENSE_RANK() OVER (
        PARTITION BY ProviderName
        ORDER BY total_billed_cost DESC
    ) AS service_rank
FROM service_costs
ORDER BY ProviderName, service_rank;

#Final SQL validation
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT Id) AS unique_ids,
    SUM(BilledCost) AS total_billed_cost,
    SUM(EffectiveCost) AS total_effective_cost,
    SUM(CASE WHEN BilledCost < 0 THEN 1 ELSE 0 END) AS negative_billed_cost_records,
    SUM(CASE WHEN BilledCost IS NULL THEN 1 ELSE 0 END) AS missing_billed_cost,
    SUM(CASE WHEN EffectiveCost IS NULL THEN 1 ELSE 0 END) AS missing_effective_cost
FROM finops_clean;