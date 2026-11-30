select
    id as supplier_id,
    company as supplier_company,
    city,
    country_region
from {{source('raw', 'supplier')
        }
}