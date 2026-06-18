# Collibra Gravity Metamodel — DPDP Testing Substrate

## Why This Project Exists

This repository is the **sqlite-jdbc** JDBC driver, repurposed here as a testing substrate for the
**Data Product Definition Protocol (DPDP)** — a set of RDF schemas and ontologies that define how
data products, business terms, and measures are governed in a Collibra-centric organization.

SQLite serves as the mock database for unit and integration testing.
The same schema deploys to PostgreSQL for production governance workloads.
Both are intentional: the JDBC abstraction makes the transition cost-free.

---

## Felix's Gravity Model: Context at Center

Collibra CEO Felix Van de Maele captures the fundamental insight:

> "Context has gravity. Every agentic workflow orbits the same center: governed context."

Eight agent types orbit the governed context at different radii — a solar system where Collibra's
catalog is the star and every AI agent is a planet held in place by the pull of governed context.

| Agent Type                    | Orbital Radius (r) | Phase (θ) | Domain              |
|-------------------------------|--------------------|-----------|---------------------|
| Customer Service agents       | 1.0 (inner)        | 0°        | CRM / Support       |
| Engineering & Code agents     | 1.0 (inner)        | 315°      | Technology          |
| Sales & Revenue agents        | 1.0 (inner)        | 180°      | Revenue             |
| Marketing & Campaign agents   | 1.5                | 45°       | Marketing           |
| HR & Workforce agents         | 1.5                | 135°      | People              |
| Finance & FP&A agents         | 1.5                | 225°      | Finance             |
| Compliance & Audit agents     | 2.0 (outer)        | 270°      | Risk                |
| Supply Chain & Operations     | 2.0 (outer)        | 90°       | Operations          |

**Smaller r = tighter coupling to governed context.**
Inner-orbit agents update their governance context more frequently; outer-orbit agents interact
with it less often but still derive all meaning from it.

---

## Mathematical Foundation: Complex Plane Projections

Each orbital body occupies an exact position in the 2-dimensional governance plane:

```
z = r · e^(iθ)  =  r·cos(θ)  +  i·r·sin(θ)
```

Where:
- **r** = orbital radius = inverse of governance coupling strength
- **θ** = phase angle in radians (0 = 12-o'clock position, increasing clockwise)
- **Re(z)** = `z_real` column stored in `orbital_bodies`
- **Im(z)** = `z_imag` column stored in `orbital_bodies`

The **governance coupling strength** of an agent is simply `1/r`:

```
coupling(z_agent) = 1 / |z_agent|  =  1 / r
```

### Gravitational Mechanics in Governance Space

Following the analogy all the way through to Newtonian gravity:

```
Φ(z)   = -G·M / |z|           governance potential at position z
v_orb  = √(G·M / r)            velocity for stable orbit
T_orb  = 2π · r / v_orb        orbital period (governance update cycle)
```

Where:
- **G** = governance maturity constant (0–1, organization-specific)
- **M** = catalog mass = fraction of assets in "Accepted" status in Collibra
- Inner-orbit agents (small r) orbit faster — they consume and produce governed context at
  higher frequency, analogous to Mercury vs Neptune

**Practical interpretation:** an Engineering team releasing 50 times per day (deployment_frequency)
has a naturally short orbital period and must re-sync with governed context constantly.
A Compliance team issuing quarterly regulatory reports has a much longer period.

### Projection Query

To compute the scalar projection of any agent's governance coupling onto the central axis:

```sql
SELECT
    agent_type,
    orbital_radius                                AS r,
    1.0 / orbital_radius                          AS coupling_strength,
    ROUND(z_real * z_real + z_imag * z_imag, 6)  AS r_squared_check
FROM orbital_bodies
ORDER BY orbital_radius;
```

---

## The Bi-temporality Hypothesis

### Two Clocks, One Truth

Every datum lives on two independent time axes:

| Axis | Column pair | Meaning |
|---|---|---|
| **Valid time** (t_v) | `valid_from`, `valid_to` | When the fact is true in the business world |
| **Transaction time** (t_x) | `tx_from`, `tx_to` | When the fact was recorded in the system |

When `t_v = t_x`, the organization cannot distinguish "when did this happen?" from "when did we
learn about it?" — it is operating under **Newtonian governance**: a single absolute clock.

Organizations with `t_v ≠ t_x` can retroactively correct their governance context.
A finance team that back-dates a revenue_recognized adjustment from Q4 to Q3 needs valid_time
to capture the business reality while transaction_time records when the correction was made.

### The Hypothesis

**Organizations with fully bi-temporal data models demonstrate measurably better governance
coupling (lower effective orbital radius) because they can retroactively align their records
with the true valid time of business events — giving the governance catalog a more accurate
picture of context at any point in time.**

### The Testable Metric

```sql
-- v_bitemporal_coverage view computes this per orbital body
SELECT
    agent_type,
    orbital_radius,
    bitemporal_coverage_ratio,
    CASE
        WHEN bitemporal_coverage_ratio >= 0.75 THEN 'Bi-temporal mature'
        WHEN bitemporal_coverage_ratio >= 0.50 THEN 'Bi-temporal developing'
        WHEN bitemporal_coverage_ratio >= 0.25 THEN 'Bi-temporal early'
        ELSE                                        'Newtonian (no bi-temporal)'
    END AS maturity_tier
FROM v_bitemporal_coverage;
```

The seeded mock data includes a mix of bi-temporal and non-bi-temporal records across orbital
bodies so the hypothesis can be evaluated against the simulated organizational population.

---

## Collibra Metamodel (SQLite Implementation)

### Entity Hierarchy

```
Collibra Instance
└── Communities                   top-level organizational units
    └── Domains                   subject-area containers
        └── Assets                governed artifacts (Business Terms, Measures, Data Products…)
            ├── Asset Type        classification
            ├── Attributes        typed key-value metadata
            └── Relations         typed directed edges to other assets
```

### Core Tables

| Table | Purpose |
|---|---|
| `orbital_bodies` | Felix's 8 agent types with complex-plane coordinates |
| `collibra_communities` | Top-level org units, linked to their orbital body |
| `collibra_domains` | Subject-area containers within communities |
| `collibra_asset_types` | Classification hierarchy (Business Term → Measure → KPI) |
| `collibra_assets` | The main governed artifact — bi-temporal |
| `collibra_attributes` | Metadata key-value pairs on assets — bi-temporal |
| `collibra_relations` | Typed asset-to-asset edges — bi-temporal |
| `singine_activities` | Singine's activity taxonomy with human/AI attribution |
| `dpdp_measures` | Business terms as DPDP measures — the core protocol table |
| `dpdp_measure_activities` | Many-to-many: measure ↔ activity assignments |

Schema: `src/test/resources/collibra/schema.sql`
Seed data: `src/test/resources/collibra/seed_data.sql`

---

## Data Product Definition Protocol (DPDP)

### Business Terms as Measures

DPDP defines measures as semantically enriched business terms. Each measure:

- Has a **human-readable definition** and a formal **aggregation formula**
- Is linked to the **orbital body** of the agent type that primarily produces or consumes it
- Carries a **resolvable URI** in both Collibra and Logseq namespaces
- Stores a **`human_ai_ratio`** indicating how much of its production is automated
- Lives in a **bi-temporal record** — the organizational maturity hypothesis is read from this

### URI Conventions

Every asset has dual resolvability. Both URIs share the same UUID:

```
Collibra URI:  https://collibra.example.org/rest/2.0/assets/{uuid}
Logseq URI:    logseq://graph/DPDP?block-id={uuid}
```

In SilkPage, the same page is published at a human-readable URL that links to the Logseq block
and the Collibra asset, forming a three-way resolvable identity for each governed concept.

Replace `collibra.example.org` with your Collibra instance hostname.
Replace `DPDP` with your Logseq graph name if different.

### Measure Catalogue

| Measure | Orbital Body | Activity Class | Human/AI | Bi-temporal |
|---|---|---|---|---|
| revenue_recognized | Finance/FP&A | Produce | 0.10 | yes |
| gross_margin | Finance/FP&A | Transform | 0.15 | yes |
| operating_expense_ratio | Finance/FP&A | Transform | 0.20 | yes |
| budget_variance | Finance/FP&A | Validate | 0.30 | yes |
| net_promoter_score | Customer Service | Produce | 0.40 | yes |
| customer_lifetime_value | Customer Service | Transform | 0.25 | yes |
| customer_acquisition_cost | Customer Service | Transform | 0.20 | no |
| churn_rate | Customer Service | Produce | 0.85 | yes |
| annual_recurring_revenue | Sales/Revenue | Produce | 0.15 | yes |
| pipeline_coverage | Sales/Revenue | Produce | 0.70 | no |
| campaign_roi | Marketing | Transform | 0.60 | no |
| marketing_qualified_leads | Marketing | Produce | 0.80 | no |
| headcount_fte | HR/Workforce | Produce | 0.10 | yes |
| attrition_rate | HR/Workforce | Transform | 0.50 | no |
| time_to_hire | HR/Workforce | Produce | 0.40 | no |
| inventory_turns | Supply Chain | Transform | 0.75 | no |
| on_time_delivery_rate | Supply Chain | Produce | 0.90 | no |
| deployment_frequency | Engineering | Produce | 0.95 | yes |
| mean_time_to_recovery | Engineering | Produce | 0.90 | yes |
| data_quality_score | Compliance | Validate | 0.85 | yes |
| governance_coupling_index | Governed Context | Govern | 0.05 | yes |
| bitemporal_coverage_ratio | Governed Context | Govern | 0.95 | yes |

Bi-temporal coverage ratio across all 22 measures ≈ 0.68 (15/22).

---

## Singine Activity Taxonomy

Singine classifies every data operation into 7 activity classes, each measured on the
human ↔ AI attribution spectrum.

### Activity Classes

| Class | Description | Typical Human/AI Range |
|---|---|---|
| **Produce** | Generate new data, metrics, or artifacts | 0.10 – 0.95 |
| **Transform** | Reshape, aggregate, or enrich existing data | 0.15 – 0.90 |
| **Validate** | Check data against rules, schemas, or expectations | 0.05 – 0.90 |
| **Certify** | Formally endorse data quality or a definition | 0.00 – 0.20 |
| **Consume** | Read or use data for decisions or downstream processing | 0.30 – 0.90 |
| **Govern** | Apply policies, track lineage, manage stewardship | 0.05 – 0.90 |
| **Archive** | Move data to historical storage with temporal markers | 0.20 – 1.00 |

### Human vs AI Attribution

The `human_ai_ratio` column (REAL, 0.0 – 1.0):

- `0.0` = fully human (example: certifying a business term definition by a data steward)
- `0.5` = hybrid (example: AI drafts a measure definition, human approves it)
- `1.0` = fully AI (example: automated archival snapshot with no human review)

**Governance implication:** Activities dominated by human judgment (Certify, Govern) tend to be
the anchors of inner-orbit coupling. AI automation of Validate and Archive activities also
improves coupling by reducing latency in the governance feedback loop.

### Complex Plane Position for Activities

Each activity inherits the `z_real`/`z_imag` coordinates of its orbital body, allowing
queries that mix measures and activities in the same governance-space projection.

---

## Schema Conventions

### Bi-temporal Columns (all tables except `collibra_asset_types`)

```sql
valid_from  TIMESTAMP NOT NULL DEFAULT '1970-01-01 00:00:00',  -- business time start
valid_to    TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',  -- business time end
tx_from     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,       -- system time start
tx_to       TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59'   -- system time end
```

**Current record:** `tx_to = '9999-12-31 23:59:59'`
**Currently valid:** additionally `valid_from <= CURRENT_TIMESTAMP AND valid_to > CURRENT_TIMESTAMP`
**Non-bi-temporal record:** `valid_from = tx_from AND valid_to = tx_to`

### Complex Plane Coordinates

```sql
orbital_radius   REAL NOT NULL,   -- r: distance from context center (>0)
orbital_phase    REAL NOT NULL,   -- θ in radians (0 = 12-o'clock, clockwise)
z_real           REAL NOT NULL,   -- Re(z) = r·cos(θ)
z_imag           REAL NOT NULL    -- Im(z) = r·sin(θ)
```

Invariant: `ABS(z_real*z_real + z_imag*z_imag - orbital_radius*orbital_radius) < 0.001`

The `v_governance_projection` view verifies this for all orbital bodies.

### URI Format

```sql
collibra_uri  TEXT NOT NULL,  -- https://collibra.example.org/rest/2.0/assets/{uuid}
logseq_uri    TEXT NOT NULL   -- logseq://graph/DPDP?block-id={uuid}
```

---

## Testing

### Load Schema and Seed Data (SQLite)

```bash
# In-memory validation
sqlite3 :memory: '.read src/test/resources/collibra/schema.sql' \
                 '.read src/test/resources/collibra/seed_data.sql' \
                 'SELECT * FROM v_bitemporal_coverage;'

# From Java (JDBC)
Connection conn = DriverManager.getConnection("jdbc:sqlite::memory:");
try (Statement st = conn.createStatement()) {
    st.execute(Files.readString(Path.of("src/test/resources/collibra/schema.sql")));
    st.execute(Files.readString(Path.of("src/test/resources/collibra/seed_data.sql")));
}
```

Run the integration test suite:
```bash
mvn test -Dtest=CollibraMetamodelTest
```

### Key Assertions

```sql
-- 1. Complex coordinates are consistent with orbital radius (should return 0)
SELECT COUNT(*) AS inconsistent_bodies FROM orbital_bodies
WHERE ABS(z_real*z_real + z_imag*z_imag - orbital_radius*orbital_radius) > 0.001;

-- 2. All measure URIs are resolvable (Collibra or Logseq format)
SELECT COUNT(*) AS invalid_uris FROM dpdp_measures
WHERE collibra_uri NOT LIKE 'https://%/rest/2.0/assets/%'
   OR logseq_uri  NOT LIKE 'logseq://graph/DPDP?block-id=%';

-- 3. Bi-temporal point-in-time snapshot (current live records)
SELECT measure_name, valid_from, tx_from FROM dpdp_measures
WHERE tx_to    = '9999-12-31 23:59:59'
  AND valid_from <= CURRENT_TIMESTAMP
  AND valid_to  > CURRENT_TIMESTAMP;

-- 4. The bi-temporality hypothesis metric (expect > 0.5 overall)
SELECT ROUND(
    SUM(CASE WHEN valid_from != tx_from OR valid_to != tx_to THEN 1.0 ELSE 0.0 END) / COUNT(*),
    4
) AS overall_bitemporal_coverage
FROM dpdp_measures
WHERE tx_to = '9999-12-31 23:59:59';

-- 5. Governance coupling by orbital body (inner orbits should show higher coverage)
SELECT * FROM v_bitemporal_coverage;

-- 6. Full governance projection in complex plane
SELECT * FROM v_governance_projection;
```

---

## PostgreSQL Migration Path

Every SQLite type maps cleanly to PostgreSQL. The JDBC driver makes switching trivial.

| SQLite | PostgreSQL |
|---|---|
| `TEXT` (UUID field) | `UUID` |
| `TEXT` | `TEXT` |
| `REAL` | `DOUBLE PRECISION` |
| `INTEGER` | `BIGINT` |
| `TIMESTAMP` | `TIMESTAMPTZ` |
| `DEFAULT CURRENT_TIMESTAMP` | `DEFAULT NOW()` |
| Generated columns `AS (...) STORED` | `GENERATED ALWAYS AS (...) STORED` |
| `CREATE VIEW` | `CREATE VIEW` (identical SQL) |

Add bi-temporal indexes in PostgreSQL for production performance:

```sql
CREATE INDEX idx_measures_valid ON dpdp_measures (valid_from, valid_to)
    WHERE tx_to = '9999-12-31 23:59:59';
CREATE INDEX idx_measures_tx    ON dpdp_measures (tx_from, tx_to);
CREATE INDEX idx_measures_bitemp ON dpdp_measures (valid_from, valid_to, tx_from, tx_to);
```

For full bi-temporal range queries, consider the PostgreSQL `tstzrange` type as an upgrade path
(replace the four timestamp columns with two `tstzrange` columns and add GiST indexes).

---

## Seeded Mock Data Catalogue

`src/test/resources/collibra/seed_data.sql` populates:

| Entity | Count | Notes |
|---|---|---|
| Orbital bodies | 8 | Felix's agent types with exact complex coordinates |
| Communities | 9 | One per orbital body domain + Enterprise Data Governance |
| Domains | 18 | Two per community |
| Asset types | 10 | Business Term, Measure, KPI, Data Product, Policy, Rule, Report, Data Source, Data Attribute, Data Domain |
| Assets (measures) | 22 | One Collibra asset per DPDP measure |
| Singine activities | 14 | Two per activity class spanning the human↔AI spectrum |
| DPDP measures | 22 | Full catalogue with bi-temporal data, URIs, formulas |
| Measure activity links | 22 | One primary activity per measure |

Bi-temporal distribution in seed data:

| Orbital body | Measures | Bi-temporal | Coverage |
|---|---|---|---|
| Finance/FP&A | 4 | 4 | 1.00 |
| Customer Service | 4 | 3 | 0.75 |
| Engineering | 2 | 2 | 1.00 |
| Compliance | 1 | 1 | 1.00 |
| Governed Context (meta) | 2 | 2 | 1.00 |
| Sales/Revenue | 2 | 1 | 0.50 |
| HR/Workforce | 3 | 1 | 0.33 |
| Marketing | 2 | 0 | 0.00 |
| Supply Chain | 2 | 0 | 0.00 |
| **Total** | **22** | **14** | **0.64** |

The data is structured so that inner-orbit bodies (r=1.0) have higher bi-temporal coverage,
providing preliminary support for the hypothesis in the seeded test scenario.

---

## SilkPage Integration

SilkPage serves as the human-readable publishing layer for the DPDP ontology.
Each measure page in SilkPage:
- Embeds the Logseq block URI for live synchronization with the DPDP knowledge graph
- Links to the Collibra REST URI for governance workflow integration
- Displays the measure's orbital body position, activity class, and human/AI ratio
- Shows the bi-temporal coverage status as a governance maturity indicator

The three-way identity (SilkPage page ↔ Logseq block ↔ Collibra asset) is held together by
the shared UUID stored in all `logseq_uri` and `collibra_uri` fields in the schema.
