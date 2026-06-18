-- ============================================================
-- SINGINE-COLLIBRA GRAVITY METAMODEL SCHEMA
-- Data Product Definition Protocol (DPDP) Testing Substrate
-- ============================================================
--
-- Mathematical model: z = r·e^(iθ) positions each orbital body
-- in the complex governance plane. Governed context sits at z=0+0i.
--
-- Every table (except asset_types) carries four bi-temporal columns:
--   valid_from / valid_to  — business time (when the fact is true)
--   tx_from    / tx_to     — transaction time (when it was recorded)
--
-- The bi-temporality hypothesis: organizations where
--   valid_from != tx_from
-- have measurably better governance coupling (lower orbital radius).
-- ============================================================

PRAGMA foreign_keys = ON;
PRAGMA journal_mode  = WAL;

-- ------------------------------------------------------------
-- 1. ORBITAL BODIES
-- Felix's 8 agent types with exact complex-plane coordinates.
-- governance_coupling is generated: 1/r (inner orbit = stronger).
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS orbital_bodies (
    id                  TEXT PRIMARY KEY,
    agent_type          TEXT NOT NULL UNIQUE,
    domain              TEXT NOT NULL,
    orbital_radius      REAL NOT NULL CHECK(orbital_radius > 0),
    orbital_phase       REAL NOT NULL,  -- θ in radians (0=top, clockwise)
    z_real              REAL NOT NULL,  -- r·cos(θ)
    z_imag              REAL NOT NULL,  -- r·sin(θ)
    governance_coupling REAL GENERATED ALWAYS AS (1.0 / orbital_radius) STORED,
    description         TEXT,
    collibra_uri        TEXT NOT NULL,
    logseq_uri          TEXT NOT NULL,
    valid_from          TIMESTAMP NOT NULL DEFAULT '1970-01-01 00:00:00',
    valid_to            TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',
    tx_from             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tx_to               TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59'
);

-- ------------------------------------------------------------
-- 2. COLLIBRA COMMUNITIES
-- Top-level organizational containers. Each links to an orbital body.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS collibra_communities (
    id               TEXT PRIMARY KEY,
    name             TEXT NOT NULL,
    parent_id        TEXT REFERENCES collibra_communities(id),
    orbital_body_id  TEXT REFERENCES orbital_bodies(id),
    collibra_uri     TEXT NOT NULL,
    logseq_uri       TEXT NOT NULL,
    valid_from       TIMESTAMP NOT NULL DEFAULT '1970-01-01 00:00:00',
    valid_to         TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',
    tx_from          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tx_to            TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59'
);

-- ------------------------------------------------------------
-- 3. COLLIBRA DOMAINS
-- Subject-area containers within communities.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS collibra_domains (
    id               TEXT PRIMARY KEY,
    name             TEXT NOT NULL,
    domain_type      TEXT NOT NULL DEFAULT 'Business Asset Domain',
    community_id     TEXT NOT NULL REFERENCES collibra_communities(id),
    collibra_uri     TEXT NOT NULL,
    logseq_uri       TEXT NOT NULL,
    valid_from       TIMESTAMP NOT NULL DEFAULT '1970-01-01 00:00:00',
    valid_to         TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',
    tx_from          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tx_to            TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59'
);

-- ------------------------------------------------------------
-- 4. COLLIBRA ASSET TYPES
-- Classification hierarchy. No bi-temporal — types are structural.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS collibra_asset_types (
    id              TEXT PRIMARY KEY,
    name            TEXT NOT NULL UNIQUE,
    parent_type_id  TEXT REFERENCES collibra_asset_types(id),
    collibra_uri    TEXT NOT NULL,
    logseq_uri      TEXT NOT NULL
);

-- ------------------------------------------------------------
-- 5. COLLIBRA ASSETS
-- The governed artifacts. Bi-temporal + complex-plane coordinates
-- inherited from the orbital body that owns this asset's domain.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS collibra_assets (
    id              TEXT PRIMARY KEY,
    name            TEXT NOT NULL,
    display_name    TEXT,
    asset_type_id   TEXT NOT NULL REFERENCES collibra_asset_types(id),
    domain_id       TEXT NOT NULL REFERENCES collibra_domains(id),
    orbital_body_id TEXT REFERENCES orbital_bodies(id),
    status          TEXT NOT NULL DEFAULT 'Candidate'
                    CHECK(status IN ('Candidate','Under Review','Accepted','Deprecated','Rejected')),
    z_real          REAL,   -- inherited from orbital_body
    z_imag          REAL,   -- inherited from orbital_body
    collibra_uri    TEXT NOT NULL,
    logseq_uri      TEXT NOT NULL,
    valid_from      TIMESTAMP NOT NULL DEFAULT '1970-01-01 00:00:00',
    valid_to        TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',
    tx_from         TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tx_to           TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59'
);

-- ------------------------------------------------------------
-- 6. COLLIBRA ATTRIBUTES
-- Typed key-value metadata on assets. Bi-temporal.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS collibra_attributes (
    id              TEXT PRIMARY KEY,
    asset_id        TEXT NOT NULL REFERENCES collibra_assets(id),
    attribute_type  TEXT NOT NULL,
    value           TEXT,
    collibra_uri    TEXT NOT NULL,
    logseq_uri      TEXT NOT NULL,
    valid_from      TIMESTAMP NOT NULL DEFAULT '1970-01-01 00:00:00',
    valid_to        TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',
    tx_from         TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tx_to           TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59'
);

-- ------------------------------------------------------------
-- 7. COLLIBRA RELATIONS
-- Typed directed edges between assets. Bi-temporal.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS collibra_relations (
    id              TEXT PRIMARY KEY,
    source_asset_id TEXT NOT NULL REFERENCES collibra_assets(id),
    target_asset_id TEXT NOT NULL REFERENCES collibra_assets(id),
    relation_type   TEXT NOT NULL,  -- 'is type of' | 'relates to' | 'is part of' | 'measures'
    collibra_uri    TEXT NOT NULL,
    logseq_uri      TEXT NOT NULL,
    valid_from      TIMESTAMP NOT NULL DEFAULT '1970-01-01 00:00:00',
    valid_to        TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',
    tx_from         TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tx_to           TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59'
);

-- ------------------------------------------------------------
-- 8. SINGINE ACTIVITY TAXONOMY
-- Classifies every data operation by class and human/AI attribution.
-- human_ai_ratio: 0.0 = fully human, 1.0 = fully AI.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS singine_activities (
    id               TEXT PRIMARY KEY,
    activity_name    TEXT NOT NULL,
    activity_class   TEXT NOT NULL
                     CHECK(activity_class IN
                           ('Produce','Transform','Validate','Certify','Consume','Govern','Archive')),
    orbital_body_id  TEXT REFERENCES orbital_bodies(id),
    human_ai_ratio   REAL NOT NULL DEFAULT 0.5
                     CHECK(human_ai_ratio >= 0.0 AND human_ai_ratio <= 1.0),
    z_real           REAL,   -- inherited from orbital_body
    z_imag           REAL,   -- inherited from orbital_body
    description      TEXT,
    collibra_uri     TEXT NOT NULL,
    logseq_uri       TEXT NOT NULL,
    valid_from       TIMESTAMP NOT NULL DEFAULT '1970-01-01 00:00:00',
    valid_to         TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',
    tx_from          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tx_to            TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59'
);

-- ------------------------------------------------------------
-- 9. DPDP MEASURES
-- Business terms as formally governed measures.
-- Core table of the Data Product Definition Protocol.
-- The bi-temporality hypothesis is read from valid_from vs tx_from.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS dpdp_measures (
    id                  TEXT PRIMARY KEY,
    measure_name        TEXT NOT NULL UNIQUE,
    display_name        TEXT NOT NULL,
    definition          TEXT NOT NULL,
    formula             TEXT,         -- aggregation formula (SQL or natural language)
    asset_id            TEXT NOT NULL REFERENCES collibra_assets(id),
    orbital_body_id     TEXT NOT NULL REFERENCES orbital_bodies(id),
    primary_activity_id TEXT REFERENCES singine_activities(id),
    human_ai_ratio      REAL NOT NULL DEFAULT 0.5
                        CHECK(human_ai_ratio >= 0.0 AND human_ai_ratio <= 1.0),
    unit                TEXT,         -- e.g. 'USD', 'count', 'ratio', 'days'
    aggregation         TEXT,         -- SUM | AVG | COUNT | LAST_VALUE | RATIO
    collibra_uri        TEXT NOT NULL,
    logseq_uri          TEXT NOT NULL,
    -- Bi-temporal: the hypothesis lives here.
    -- Non-bi-temporal orgs have valid_from = tx_from.
    valid_from          TIMESTAMP NOT NULL DEFAULT '1970-01-01 00:00:00',
    valid_to            TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',
    tx_from             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tx_to               TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59'
);

-- ------------------------------------------------------------
-- 10. DPDP MEASURE ACTIVITIES
-- Many-to-many: a measure can map to multiple Singine activities.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS dpdp_measure_activities (
    measure_id   TEXT NOT NULL REFERENCES dpdp_measures(id),
    activity_id  TEXT NOT NULL REFERENCES singine_activities(id),
    is_primary   INTEGER NOT NULL DEFAULT 0 CHECK(is_primary IN (0, 1)),
    valid_from   TIMESTAMP NOT NULL DEFAULT '1970-01-01 00:00:00',
    valid_to     TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',
    tx_from      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tx_to        TIMESTAMP NOT NULL DEFAULT '9999-12-31 23:59:59',
    PRIMARY KEY (measure_id, activity_id)
);

-- ============================================================
-- VIEWS
-- ============================================================

-- Current live records only (bi-temporal filter).
CREATE VIEW IF NOT EXISTS v_current_measures AS
SELECT
    m.*,
    ob.agent_type,
    ob.orbital_radius,
    ob.governance_coupling,
    ob.z_real  AS ob_z_real,
    ob.z_imag  AS ob_z_imag
FROM dpdp_measures m
JOIN orbital_bodies ob ON m.orbital_body_id = ob.id
WHERE m.tx_to    = '9999-12-31 23:59:59'
  AND m.valid_from <= CURRENT_TIMESTAMP
  AND m.valid_to  > CURRENT_TIMESTAMP;

-- Bi-temporality hypothesis: coverage ratio and maturity tier per orbital body.
CREATE VIEW IF NOT EXISTS v_bitemporal_coverage AS
SELECT
    ob.agent_type,
    ob.orbital_radius,
    ob.governance_coupling,
    COUNT(*)                                                                              AS measure_count,
    SUM(CASE WHEN m.valid_from != m.tx_from OR m.valid_to != m.tx_to THEN 1 ELSE 0 END) AS bitemporal_count,
    ROUND(
        SUM(CASE WHEN m.valid_from != m.tx_from OR m.valid_to != m.tx_to
                 THEN 1.0 ELSE 0.0 END) / COUNT(*),
        4
    )                                                                                     AS bitemporal_coverage_ratio,
    CASE
        WHEN ROUND(SUM(CASE WHEN m.valid_from != m.tx_from OR m.valid_to != m.tx_to
                            THEN 1.0 ELSE 0.0 END) / COUNT(*), 4) >= 0.75
             THEN 'Bi-temporal mature'
        WHEN ROUND(SUM(CASE WHEN m.valid_from != m.tx_from OR m.valid_to != m.tx_to
                            THEN 1.0 ELSE 0.0 END) / COUNT(*), 4) >= 0.50
             THEN 'Bi-temporal developing'
        WHEN ROUND(SUM(CASE WHEN m.valid_from != m.tx_from OR m.valid_to != m.tx_to
                            THEN 1.0 ELSE 0.0 END) / COUNT(*), 4) > 0.0
             THEN 'Bi-temporal early'
        ELSE      'Newtonian (no bi-temporal)'
    END                                                                                   AS maturity_tier
FROM dpdp_measures m
JOIN orbital_bodies ob ON m.orbital_body_id = ob.id
WHERE m.tx_to = '9999-12-31 23:59:59'
GROUP BY ob.id, ob.agent_type, ob.orbital_radius, ob.governance_coupling
ORDER BY ob.orbital_radius, ob.orbital_phase;

-- Complex plane projection: governance coupling by agent type.
-- Verifies z_real² + z_imag² = r² (complex coordinate invariant).
CREATE VIEW IF NOT EXISTS v_governance_projection AS
SELECT
    ob.agent_type,
    ob.orbital_radius                                              AS r,
    ROUND(ob.orbital_phase, 4)                                    AS theta_radians,
    ROUND(DEGREES(ob.orbital_phase), 1)                           AS theta_degrees,
    ROUND(ob.z_real, 6)                                           AS z_real,
    ROUND(ob.z_imag, 6)                                           AS z_imag,
    ROUND(ob.governance_coupling, 6)                              AS coupling,
    ROUND(ob.z_real * ob.z_real + ob.z_imag * ob.z_imag, 6)      AS r_squared_check,
    COUNT(m.id)                                                    AS measure_count,
    ROUND(AVG(m.human_ai_ratio), 3)                               AS avg_human_ai_ratio
FROM orbital_bodies ob
LEFT JOIN dpdp_measures m
       ON m.orbital_body_id = ob.id
      AND m.tx_to = '9999-12-31 23:59:59'
GROUP BY ob.id
ORDER BY ob.orbital_radius, ob.orbital_phase;
