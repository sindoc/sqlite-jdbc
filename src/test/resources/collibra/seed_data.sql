-- ============================================================
-- DPDP SEED DATA — Collibra Gravity Metamodel
-- ============================================================
-- UUID namespace conventions:
--   00000000-0001-4000-8000-0000000000xx  communities
--   00000000-0002-4000-8000-0000000000xx  domains
--   00000000-0003-4000-8000-0000000000xx  asset types
--   00000000-0004-4000-8000-0000000000xx  assets (measures)
--   00000000-0005-4000-8000-0000000000xx  orbital bodies
--   00000000-0006-4000-8000-0000000000xx  singine activities
--
-- Bi-temporal key:
--   MATURE   valid_from='2020-01-01 00:00:00', tx_from='2020-01-15 09:00:00'
--   SEMI     valid_from='2021-06-01 00:00:00', tx_from='2021-06-20 14:30:00'
--   NEWT     valid_from=tx_from='2022-01-01 00:00:00'  (Newtonian — no distinction)
-- ============================================================

PRAGMA foreign_keys = ON;

BEGIN TRANSACTION;

-- ============================================================
-- ORBITAL BODIES (8 rows)
-- z = r·e^(iθ):  z_real = r·cos(θ),  z_imag = r·sin(θ)
-- ============================================================
INSERT INTO orbital_bodies
    (id, agent_type, domain, orbital_radius, orbital_phase,
     z_real, z_imag, description, collibra_uri, logseq_uri,
     valid_from, valid_to, tx_from, tx_to)
VALUES
-- r=1.0, θ=0°=0.0000 rad  → z = 1.0 + 0.0i
('00000000-0005-4000-8000-000000000001',
 'Customer Service agents', 'CRM / Support',
 1.0, 0.0000, 1.0000, 0.0000,
 'Inner-orbit agents with highest governance coupling. Consume and produce context at highest frequency.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0005-4000-8000-000000000001',
 'logseq://graph/DPDP?block-id=00000000-0005-4000-8000-000000000001',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

-- r=1.5, θ=45°=0.7854 rad → z = 1.0607 + 1.0607i
('00000000-0005-4000-8000-000000000002',
 'Marketing & Campaign agents', 'Marketing',
 1.5, 0.7854, 1.0607, 1.0607,
 'Mid-orbit agents. Campaign data is seasonal — governance context is refreshed per campaign cycle.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0005-4000-8000-000000000002',
 'logseq://graph/DPDP?block-id=00000000-0005-4000-8000-000000000002',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

-- r=2.0, θ=90°=1.5708 rad → z = 0.0000 + 2.0000i
('00000000-0005-4000-8000-000000000003',
 'Supply Chain & Operations agents', 'Operations',
 2.0, 1.5708, 0.0000, 2.0000,
 'Outer-orbit agents. Long operational cycles and high data volume — governance coupling is loose.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0005-4000-8000-000000000003',
 'logseq://graph/DPDP?block-id=00000000-0005-4000-8000-000000000003',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

-- r=1.5, θ=135°=2.3562 rad → z = -1.0607 + 1.0607i
('00000000-0005-4000-8000-000000000004',
 'HR & Workforce agents', 'People',
 1.5, 2.3562, -1.0607, 1.0607,
 'Mid-orbit agents. Workforce data is sensitive — certified governance definitions are critical.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0005-4000-8000-000000000004',
 'logseq://graph/DPDP?block-id=00000000-0005-4000-8000-000000000004',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

-- r=1.0, θ=180°=3.1416 rad → z = -1.0000 + 0.0000i
('00000000-0005-4000-8000-000000000005',
 'Sales & Revenue agents', 'Revenue',
 1.0, 3.1416, -1.0000, 0.0000,
 'Inner-orbit agents. Revenue measures drive board-level decisions — governed context is mission-critical.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0005-4000-8000-000000000005',
 'logseq://graph/DPDP?block-id=00000000-0005-4000-8000-000000000005',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

-- r=1.5, θ=225°=3.9270 rad → z = -1.0607 + -1.0607i
('00000000-0005-4000-8000-000000000006',
 'Finance & FP&A agents', 'Finance',
 1.5, 3.9270, -1.0607, -1.0607,
 'Mid-orbit agents. Financial reporting requires precise temporal alignment — strong bi-temporal candidate.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0005-4000-8000-000000000006',
 'logseq://graph/DPDP?block-id=00000000-0005-4000-8000-000000000006',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

-- r=2.0, θ=270°=4.7124 rad → z = 0.0000 + -2.0000i
('00000000-0005-4000-8000-000000000007',
 'Compliance & Audit agents', 'Risk',
 2.0, 4.7124, 0.0000, -2.0000,
 'Outer-orbit agents but mandatory bi-temporal users. Regulatory requirements impose historical record-keeping.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0005-4000-8000-000000000007',
 'logseq://graph/DPDP?block-id=00000000-0005-4000-8000-000000000007',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

-- r=1.0, θ=315°=5.4978 rad → z = 0.7071 + -0.7071i
('00000000-0005-4000-8000-000000000008',
 'Engineering & Code agents', 'Technology',
 1.0, 5.4978, 0.7071, -0.7071,
 'Inner-orbit agents. DevOps telemetry is high-frequency — deployment_frequency metric is naturally bi-temporal.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0005-4000-8000-000000000008',
 'logseq://graph/DPDP?block-id=00000000-0005-4000-8000-000000000008',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59');

-- ============================================================
-- COLLIBRA COMMUNITIES (9 rows)
-- ============================================================
INSERT INTO collibra_communities
    (id, name, parent_id, orbital_body_id, collibra_uri, logseq_uri,
     valid_from, valid_to, tx_from, tx_to)
VALUES
('00000000-0001-4000-8000-000000000001',
 'Enterprise Data Governance', NULL, NULL,
 'https://collibra.example.org/rest/2.0/assets/00000000-0001-4000-8000-000000000001',
 'logseq://graph/DPDP?block-id=00000000-0001-4000-8000-000000000001',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0001-4000-8000-000000000002',
 'Finance Community', '00000000-0001-4000-8000-000000000001',
 '00000000-0005-4000-8000-000000000006',
 'https://collibra.example.org/rest/2.0/assets/00000000-0001-4000-8000-000000000002',
 'logseq://graph/DPDP?block-id=00000000-0001-4000-8000-000000000002',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0001-4000-8000-000000000003',
 'Customer Experience Community', '00000000-0001-4000-8000-000000000001',
 '00000000-0005-4000-8000-000000000001',
 'https://collibra.example.org/rest/2.0/assets/00000000-0001-4000-8000-000000000003',
 'logseq://graph/DPDP?block-id=00000000-0001-4000-8000-000000000003',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0001-4000-8000-000000000004',
 'Technology & Engineering Community', '00000000-0001-4000-8000-000000000001',
 '00000000-0005-4000-8000-000000000008',
 'https://collibra.example.org/rest/2.0/assets/00000000-0001-4000-8000-000000000004',
 'logseq://graph/DPDP?block-id=00000000-0001-4000-8000-000000000004',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0001-4000-8000-000000000005',
 'People & Workforce Community', '00000000-0001-4000-8000-000000000001',
 '00000000-0005-4000-8000-000000000004',
 'https://collibra.example.org/rest/2.0/assets/00000000-0001-4000-8000-000000000005',
 'logseq://graph/DPDP?block-id=00000000-0001-4000-8000-000000000005',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0001-4000-8000-000000000006',
 'Marketing Community', '00000000-0001-4000-8000-000000000001',
 '00000000-0005-4000-8000-000000000002',
 'https://collibra.example.org/rest/2.0/assets/00000000-0001-4000-8000-000000000006',
 'logseq://graph/DPDP?block-id=00000000-0001-4000-8000-000000000006',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0001-4000-8000-000000000007',
 'Supply Chain & Operations Community', '00000000-0001-4000-8000-000000000001',
 '00000000-0005-4000-8000-000000000003',
 'https://collibra.example.org/rest/2.0/assets/00000000-0001-4000-8000-000000000007',
 'logseq://graph/DPDP?block-id=00000000-0001-4000-8000-000000000007',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0001-4000-8000-000000000008',
 'Risk & Compliance Community', '00000000-0001-4000-8000-000000000001',
 '00000000-0005-4000-8000-000000000007',
 'https://collibra.example.org/rest/2.0/assets/00000000-0001-4000-8000-000000000008',
 'logseq://graph/DPDP?block-id=00000000-0001-4000-8000-000000000008',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0001-4000-8000-000000000009',
 'Sales & Revenue Community', '00000000-0001-4000-8000-000000000001',
 '00000000-0005-4000-8000-000000000005',
 'https://collibra.example.org/rest/2.0/assets/00000000-0001-4000-8000-000000000009',
 'logseq://graph/DPDP?block-id=00000000-0001-4000-8000-000000000009',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59');

-- ============================================================
-- COLLIBRA ASSET TYPES (10 rows)
-- ============================================================
INSERT INTO collibra_asset_types (id, name, parent_type_id, collibra_uri, logseq_uri) VALUES
('00000000-0003-4000-8000-000000000001', 'Business Term', NULL,
 'https://collibra.example.org/rest/2.0/assets/00000000-0003-4000-8000-000000000001',
 'logseq://graph/DPDP?block-id=00000000-0003-4000-8000-000000000001'),
('00000000-0003-4000-8000-000000000002', 'Measure',
 '00000000-0003-4000-8000-000000000001',
 'https://collibra.example.org/rest/2.0/assets/00000000-0003-4000-8000-000000000002',
 'logseq://graph/DPDP?block-id=00000000-0003-4000-8000-000000000002'),
('00000000-0003-4000-8000-000000000003', 'KPI',
 '00000000-0003-4000-8000-000000000002',
 'https://collibra.example.org/rest/2.0/assets/00000000-0003-4000-8000-000000000003',
 'logseq://graph/DPDP?block-id=00000000-0003-4000-8000-000000000003'),
('00000000-0003-4000-8000-000000000004', 'Data Product', NULL,
 'https://collibra.example.org/rest/2.0/assets/00000000-0003-4000-8000-000000000004',
 'logseq://graph/DPDP?block-id=00000000-0003-4000-8000-000000000004'),
('00000000-0003-4000-8000-000000000005', 'Policy', NULL,
 'https://collibra.example.org/rest/2.0/assets/00000000-0003-4000-8000-000000000005',
 'logseq://graph/DPDP?block-id=00000000-0003-4000-8000-000000000005'),
('00000000-0003-4000-8000-000000000006', 'Rule', NULL,
 'https://collibra.example.org/rest/2.0/assets/00000000-0003-4000-8000-000000000006',
 'logseq://graph/DPDP?block-id=00000000-0003-4000-8000-000000000006'),
('00000000-0003-4000-8000-000000000007', 'Report', NULL,
 'https://collibra.example.org/rest/2.0/assets/00000000-0003-4000-8000-000000000007',
 'logseq://graph/DPDP?block-id=00000000-0003-4000-8000-000000000007'),
('00000000-0003-4000-8000-000000000008', 'Data Source', NULL,
 'https://collibra.example.org/rest/2.0/assets/00000000-0003-4000-8000-000000000008',
 'logseq://graph/DPDP?block-id=00000000-0003-4000-8000-000000000008'),
('00000000-0003-4000-8000-000000000009', 'Data Attribute', NULL,
 'https://collibra.example.org/rest/2.0/assets/00000000-0003-4000-8000-000000000009',
 'logseq://graph/DPDP?block-id=00000000-0003-4000-8000-000000000009'),
('00000000-0003-4000-8000-000000000010', 'Data Domain', NULL,
 'https://collibra.example.org/rest/2.0/assets/00000000-0003-4000-8000-000000000010',
 'logseq://graph/DPDP?block-id=00000000-0003-4000-8000-000000000010');

-- ============================================================
-- COLLIBRA DOMAINS (18 rows, 2 per community)
-- ============================================================
INSERT INTO collibra_domains
    (id, name, domain_type, community_id, collibra_uri, logseq_uri,
     valid_from, valid_to, tx_from, tx_to)
VALUES
-- Enterprise Data Governance
('00000000-0002-4000-8000-000000000001','DPDP Registry','Governance Domain',
 '00000000-0001-4000-8000-000000000001',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000001',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000001',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0002-4000-8000-000000000002','Governance Center','Governance Domain',
 '00000000-0001-4000-8000-000000000001',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000002',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000002',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
-- Finance
('00000000-0002-4000-8000-000000000003','Revenue Reporting','Business Asset Domain',
 '00000000-0001-4000-8000-000000000002',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000003',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000003',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0002-4000-8000-000000000004','FP&A Planning','Business Asset Domain',
 '00000000-0001-4000-8000-000000000002',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000004',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000004',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
-- Customer Experience
('00000000-0002-4000-8000-000000000005','Customer Analytics','Business Asset Domain',
 '00000000-0001-4000-8000-000000000003',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000005',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000005',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0002-4000-8000-000000000006','Support Operations','Business Asset Domain',
 '00000000-0001-4000-8000-000000000003',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000006',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000006',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
-- Technology & Engineering
('00000000-0002-4000-8000-000000000007','Data Platform','Technology Domain',
 '00000000-0001-4000-8000-000000000004',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000007',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000007',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0002-4000-8000-000000000008','Software Delivery','Technology Domain',
 '00000000-0001-4000-8000-000000000004',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000008',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000008',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
-- People & Workforce
('00000000-0002-4000-8000-000000000009','Talent Acquisition','Business Asset Domain',
 '00000000-0001-4000-8000-000000000005',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000009',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000009',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0002-4000-8000-000000000010','Workforce Analytics','Business Asset Domain',
 '00000000-0001-4000-8000-000000000005',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000010',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000010',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
-- Marketing
('00000000-0002-4000-8000-000000000011','Campaign Management','Business Asset Domain',
 '00000000-0001-4000-8000-000000000006',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000011',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000011',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0002-4000-8000-000000000012','Brand Analytics','Business Asset Domain',
 '00000000-0001-4000-8000-000000000006',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000012',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000012',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
-- Supply Chain & Operations
('00000000-0002-4000-8000-000000000013','Inventory Management','Business Asset Domain',
 '00000000-0001-4000-8000-000000000007',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000013',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000013',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0002-4000-8000-000000000014','Logistics','Business Asset Domain',
 '00000000-0001-4000-8000-000000000007',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000014',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000014',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
-- Risk & Compliance
('00000000-0002-4000-8000-000000000015','Data Quality','Governance Domain',
 '00000000-0001-4000-8000-000000000008',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000015',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000015',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0002-4000-8000-000000000016','Regulatory Reporting','Governance Domain',
 '00000000-0001-4000-8000-000000000008',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000016',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000016',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
-- Sales & Revenue
('00000000-0002-4000-8000-000000000017','Pipeline Management','Business Asset Domain',
 '00000000-0001-4000-8000-000000000009',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000017',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000017',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0002-4000-8000-000000000018','Revenue Operations','Business Asset Domain',
 '00000000-0001-4000-8000-000000000009',
 'https://collibra.example.org/rest/2.0/assets/00000000-0002-4000-8000-000000000018',
 'logseq://graph/DPDP?block-id=00000000-0002-4000-8000-000000000018',
 '2019-01-01 00:00:00','9999-12-31 23:59:59','2019-01-15 09:00:00','9999-12-31 23:59:59');

-- ============================================================
-- COLLIBRA ASSETS (22 rows — one per DPDP measure)
-- All of type 'Measure' (00000000-0003-4000-8000-000000000002).
-- Domain assignment follows the orbital body primary domain.
-- z coordinates inherited from the orbital body.
-- Bi-temporal pattern mirrors dpdp_measures table below.
-- ============================================================
INSERT INTO collibra_assets
    (id, name, display_name, asset_type_id, domain_id, orbital_body_id, status,
     z_real, z_imag, collibra_uri, logseq_uri,
     valid_from, valid_to, tx_from, tx_to)
VALUES
-- Finance/FP&A (ob=006, z=-1.0607/-1.0607) — MATURE bi-temporal
('00000000-0004-4000-8000-000000000001','revenue_recognized','Revenue Recognized',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000003',
 '00000000-0005-4000-8000-000000000006','Accepted',-1.0607,-1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000001',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000001',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000002','gross_margin','Gross Margin',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000003',
 '00000000-0005-4000-8000-000000000006','Accepted',-1.0607,-1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000002',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000002',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000003','operating_expense_ratio','Operating Expense Ratio',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000004',
 '00000000-0005-4000-8000-000000000006','Accepted',-1.0607,-1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000003',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000003',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000004','budget_variance','Budget Variance',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000004',
 '00000000-0005-4000-8000-000000000006','Accepted',-1.0607,-1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000004',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000004',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

-- Customer Service (ob=001, z=1.0000/0.0000) — MATURE bi-temporal (3 of 4)
('00000000-0004-4000-8000-000000000005','net_promoter_score','Net Promoter Score',
 '00000000-0003-4000-8000-000000000003','00000000-0002-4000-8000-000000000005',
 '00000000-0005-4000-8000-000000000001','Accepted',1.0000,0.0000,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000005',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000005',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000006','customer_lifetime_value','Customer Lifetime Value',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000005',
 '00000000-0005-4000-8000-000000000001','Accepted',1.0000,0.0000,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000006',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000006',
 '2021-06-01 00:00:00','9999-12-31 23:59:59','2021-06-20 14:30:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000007','customer_acquisition_cost','Customer Acquisition Cost',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000005',
 '00000000-0005-4000-8000-000000000001','Accepted',1.0000,0.0000,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000007',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000007',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000008','churn_rate','Churn Rate',
 '00000000-0003-4000-8000-000000000003','00000000-0002-4000-8000-000000000006',
 '00000000-0005-4000-8000-000000000001','Accepted',1.0000,0.0000,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000008',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000008',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

-- Sales/Revenue (ob=005, z=-1.0000/0.0000) — SEMI bi-temporal (1 of 2)
('00000000-0004-4000-8000-000000000009','annual_recurring_revenue','Annual Recurring Revenue',
 '00000000-0003-4000-8000-000000000003','00000000-0002-4000-8000-000000000018',
 '00000000-0005-4000-8000-000000000005','Accepted',-1.0000,0.0000,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000009',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000009',
 '2021-06-01 00:00:00','9999-12-31 23:59:59','2021-06-20 14:30:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000010','pipeline_coverage','Pipeline Coverage',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000017',
 '00000000-0005-4000-8000-000000000005','Accepted',-1.0000,0.0000,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000010',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000010',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

-- Marketing (ob=002, z=1.0607/1.0607) — NEWTONIAN (0 of 2)
('00000000-0004-4000-8000-000000000011','campaign_roi','Campaign ROI',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000011',
 '00000000-0005-4000-8000-000000000002','Accepted',1.0607,1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000011',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000011',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000012','marketing_qualified_leads','Marketing Qualified Leads',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000012',
 '00000000-0005-4000-8000-000000000002','Accepted',1.0607,1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000012',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000012',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

-- HR/Workforce (ob=004, z=-1.0607/1.0607) — SEMI bi-temporal (1 of 3)
('00000000-0004-4000-8000-000000000013','headcount_fte','Headcount FTE',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000010',
 '00000000-0005-4000-8000-000000000004','Accepted',-1.0607,1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000013',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000013',
 '2021-06-01 00:00:00','9999-12-31 23:59:59','2021-06-20 14:30:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000014','attrition_rate','Attrition Rate',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000010',
 '00000000-0005-4000-8000-000000000004','Accepted',-1.0607,1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000014',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000014',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000015','time_to_hire','Time to Hire',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000009',
 '00000000-0005-4000-8000-000000000004','Accepted',-1.0607,1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000015',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000015',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

-- Supply Chain (ob=003, z=0.0000/2.0000) — NEWTONIAN (0 of 2)
('00000000-0004-4000-8000-000000000016','inventory_turns','Inventory Turns',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000013',
 '00000000-0005-4000-8000-000000000003','Accepted',0.0000,2.0000,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000016',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000016',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000017','on_time_delivery_rate','On-Time Delivery Rate',
 '00000000-0003-4000-8000-000000000002','00000000-0002-4000-8000-000000000014',
 '00000000-0005-4000-8000-000000000003','Accepted',0.0000,2.0000,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000017',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000017',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

-- Engineering (ob=008, z=0.7071/-0.7071) — MATURE bi-temporal (2 of 2)
('00000000-0004-4000-8000-000000000018','deployment_frequency','Deployment Frequency',
 '00000000-0003-4000-8000-000000000003','00000000-0002-4000-8000-000000000008',
 '00000000-0005-4000-8000-000000000008','Accepted',0.7071,-0.7071,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000018',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000018',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000019','mean_time_to_recovery','Mean Time to Recovery',
 '00000000-0003-4000-8000-000000000003','00000000-0002-4000-8000-000000000008',
 '00000000-0005-4000-8000-000000000008','Accepted',0.7071,-0.7071,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000019',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000019',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

-- Compliance (ob=007, z=0.0000/-2.0000) — MATURE bi-temporal (1 of 1)
('00000000-0004-4000-8000-000000000020','data_quality_score','Data Quality Score',
 '00000000-0003-4000-8000-000000000003','00000000-0002-4000-8000-000000000015',
 '00000000-0005-4000-8000-000000000007','Accepted',0.0000,-2.0000,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000020',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000020',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

-- Meta-measures in Governance Center (no orbital body — they measure the center itself)
-- Using Finance/FP&A orbital body as proxy (governance analysts are typically finance-adjacent)
('00000000-0004-4000-8000-000000000021','governance_coupling_index','Governance Coupling Index',
 '00000000-0003-4000-8000-000000000003','00000000-0002-4000-8000-000000000002',
 '00000000-0005-4000-8000-000000000006','Accepted',-1.0607,-1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000021',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000021',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000022','bitemporal_coverage_ratio','Bi-temporal Coverage Ratio',
 '00000000-0003-4000-8000-000000000003','00000000-0002-4000-8000-000000000002',
 '00000000-0005-4000-8000-000000000006','Accepted',-1.0607,-1.0607,
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000022',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000022',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59');

-- ============================================================
-- SINGINE ACTIVITIES (14 rows — 2 per activity class)
-- human_ai_ratio: 0.0=fully human, 1.0=fully AI
-- ============================================================
INSERT INTO singine_activities
    (id, activity_name, activity_class, orbital_body_id, human_ai_ratio,
     z_real, z_imag, description, collibra_uri, logseq_uri,
     valid_from, valid_to, tx_from, tx_to)
VALUES
-- Produce
('00000000-0006-4000-8000-000000000001',
 'Define Business Term','Produce',
 '00000000-0005-4000-8000-000000000006',0.10,-1.0607,-1.0607,
 'Human data steward authors a new business term definition and formula.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000001',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000001',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0006-4000-8000-000000000002',
 'Generate Metric Values','Produce',
 '00000000-0005-4000-8000-000000000008',0.95,0.7071,-0.7071,
 'AI pipeline computes and publishes metric values on each data refresh cycle.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000002',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000002',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
-- Transform
('00000000-0006-4000-8000-000000000003',
 'Aggregate Raw Data','Transform',
 '00000000-0005-4000-8000-000000000008',0.90,0.7071,-0.7071,
 'AI-driven aggregation pipeline applies measure formula to raw source data.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000003',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000003',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0006-4000-8000-000000000004',
 'Enrich Measure Context','Transform',
 '00000000-0005-4000-8000-000000000006',0.40,-1.0607,-1.0607,
 'Human analyst enriches a measure with business context, exceptions, and caveats.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000004',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000004',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
-- Validate
('00000000-0006-4000-8000-000000000005',
 'Automated Quality Check','Validate',
 '00000000-0005-4000-8000-000000000007',0.90,0.0000,-2.0000,
 'AI validates measure values against defined rules, thresholds, and expectations.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000005',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000005',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0006-4000-8000-000000000006',
 'Manual Data Review','Validate',
 '00000000-0005-4000-8000-000000000007',0.05,0.0000,-2.0000,
 'Human auditor reviews data anomalies flagged by the automated system.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000006',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000006',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
-- Certify
('00000000-0006-4000-8000-000000000007',
 'Certify Business Definition','Certify',
 '00000000-0005-4000-8000-000000000006',0.05,-1.0607,-1.0607,
 'Data owner formally certifies that a measure definition is approved for enterprise use.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000007',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000007',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0006-4000-8000-000000000008',
 'Auto-certify Schema Compliance','Certify',
 '00000000-0005-4000-8000-000000000008',0.85,0.7071,-0.7071,
 'AI verifies that a measure schema conforms to DPDP ontology constraints and auto-certifies.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000008',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000008',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
-- Consume
('00000000-0006-4000-8000-000000000009',
 'Analyst Dashboard Consumption','Consume',
 '00000000-0005-4000-8000-000000000006',0.30,-1.0607,-1.0607,
 'Human analyst queries measures via BI tool for reporting and decision support.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000009',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000009',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0006-4000-8000-000000000010',
 'AI-driven Insight Generation','Consume',
 '00000000-0005-4000-8000-000000000008',0.90,0.7071,-0.7071,
 'AI agent consumes certified measures to generate natural-language insights and recommendations.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000010',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000010',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
-- Govern
('00000000-0006-4000-8000-000000000011',
 'Stewardship & Policy Assignment','Govern',
 '00000000-0005-4000-8000-000000000007',0.05,0.0000,-2.0000,
 'Human data steward assigns ownership, policies, and stewardship responsibilities to a measure.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000011',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000011',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0006-4000-8000-000000000012',
 'Lineage Auto-mapping','Govern',
 '00000000-0005-4000-8000-000000000008',0.90,0.7071,-0.7071,
 'AI traces and maps data lineage from source systems to measure output automatically.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000012',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000012',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
-- Archive
('00000000-0006-4000-8000-000000000013',
 'Temporal Snapshot Archival','Archive',
 '00000000-0005-4000-8000-000000000008',1.00,0.7071,-0.7071,
 'Fully automated: system archives a bi-temporal snapshot at each period close.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000013',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000013',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0006-4000-8000-000000000014',
 'Regulatory Archive Review','Archive',
 '00000000-0005-4000-8000-000000000007',0.20,0.0000,-2.0000,
 'Human auditor reviews archived records for regulatory completeness before submission.',
 'https://collibra.example.org/rest/2.0/assets/00000000-0006-4000-8000-000000000014',
 'logseq://graph/DPDP?block-id=00000000-0006-4000-8000-000000000014',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59');

-- ============================================================
-- DPDP MEASURES (22 rows)
-- Shares UUID with collibra_assets (same identity, same URI).
-- Bi-temporal pattern: MATURE=valid!=tx, NEWT=valid==tx
-- ============================================================
INSERT INTO dpdp_measures
    (id, measure_name, display_name, definition, formula,
     asset_id, orbital_body_id, primary_activity_id,
     human_ai_ratio, unit, aggregation,
     collibra_uri, logseq_uri,
     valid_from, valid_to, tx_from, tx_to)
VALUES
-- ── Finance/FP&A ── MATURE bi-temporal (valid != tx)
('00000000-0004-4000-8000-000000000001',
 'revenue_recognized','Revenue Recognized',
 'Total revenue formally recognized in the reporting period per applicable accounting standards (ASC 606 / IFRS 15).',
 'SUM(transaction_amount) WHERE recognition_date BETWEEN period_start AND period_end AND status = ''Recognized''',
 '00000000-0004-4000-8000-000000000001','00000000-0005-4000-8000-000000000006',
 '00000000-0006-4000-8000-000000000001',
 0.10,'USD','SUM',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000001',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000001',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000002',
 'gross_margin','Gross Margin',
 'Percentage of revenue remaining after deducting the cost of goods sold. Primary indicator of pricing power and production efficiency.',
 '(SUM(revenue) - SUM(cogs)) / SUM(revenue)',
 '00000000-0004-4000-8000-000000000002','00000000-0005-4000-8000-000000000006',
 '00000000-0006-4000-8000-000000000003',
 0.15,'ratio','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000002',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000002',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000003',
 'operating_expense_ratio','Operating Expense Ratio',
 'Operating expenses as a proportion of total revenue. Measures operational efficiency and cost discipline.',
 'SUM(opex) / SUM(revenue)',
 '00000000-0004-4000-8000-000000000003','00000000-0005-4000-8000-000000000006',
 '00000000-0006-4000-8000-000000000003',
 0.20,'ratio','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000003',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000003',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000004',
 'budget_variance','Budget Variance',
 'Difference between actual spend and approved budget for the period, expressed in absolute currency and as a percentage.',
 'SUM(actual_spend) - SUM(budget_amount)',
 '00000000-0004-4000-8000-000000000004','00000000-0005-4000-8000-000000000006',
 '00000000-0006-4000-8000-000000000005',
 0.30,'USD','SUM',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000004',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000004',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

-- ── Customer Service ── MATURE bi-temporal (3 of 4)
('00000000-0004-4000-8000-000000000005',
 'net_promoter_score','Net Promoter Score',
 'Likelihood of customers to recommend the product or service, derived from survey responses on a -100 to +100 scale.',
 '(COUNT(promoters) - COUNT(detractors)) / COUNT(respondents) * 100',
 '00000000-0004-4000-8000-000000000005','00000000-0005-4000-8000-000000000001',
 '00000000-0006-4000-8000-000000000001',
 0.40,'score','LAST_VALUE',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000005',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000005',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000006',
 'customer_lifetime_value','Customer Lifetime Value',
 'Present value of all future net cash flows attributable to a customer relationship over its expected duration.',
 'SUM(net_revenue_per_period * discount_factor) OVER customer_lifetime',
 '00000000-0004-4000-8000-000000000006','00000000-0005-4000-8000-000000000001',
 '00000000-0006-4000-8000-000000000003',
 0.25,'USD','AVG',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000006',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000006',
 '2021-06-01 00:00:00','9999-12-31 23:59:59','2021-06-20 14:30:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000007',
 'customer_acquisition_cost','Customer Acquisition Cost',
 'Total sales and marketing expenditure divided by the number of new customers acquired in the period.',
 'SUM(sales_marketing_spend) / COUNT(new_customers)',
 '00000000-0004-4000-8000-000000000007','00000000-0005-4000-8000-000000000001',
 '00000000-0006-4000-8000-000000000003',
 0.20,'USD','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000007',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000007',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000008',
 'churn_rate','Churn Rate',
 'Percentage of customers who stopped using the product or service during the measurement period.',
 'COUNT(churned_customers) / COUNT(customers_at_period_start)',
 '00000000-0004-4000-8000-000000000008','00000000-0005-4000-8000-000000000001',
 '00000000-0006-4000-8000-000000000002',
 0.85,'ratio','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000008',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000008',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

-- ── Sales/Revenue ── SEMI bi-temporal (1 of 2)
('00000000-0004-4000-8000-000000000009',
 'annual_recurring_revenue','Annual Recurring Revenue',
 'Annualized value of all active subscription contracts, normalized to a 12-month period.',
 'SUM(monthly_recurring_revenue) * 12',
 '00000000-0004-4000-8000-000000000009','00000000-0005-4000-8000-000000000005',
 '00000000-0006-4000-8000-000000000001',
 0.15,'USD','SUM',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000009',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000009',
 '2021-06-01 00:00:00','9999-12-31 23:59:59','2021-06-20 14:30:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000010',
 'pipeline_coverage','Pipeline Coverage',
 'Ratio of total qualified sales pipeline value to the remaining revenue quota for the period.',
 'SUM(pipeline_weighted_value) / SUM(remaining_quota)',
 '00000000-0004-4000-8000-000000000010','00000000-0005-4000-8000-000000000005',
 '00000000-0006-4000-8000-000000000002',
 0.70,'ratio','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000010',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000010',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

-- ── Marketing ── NEWTONIAN (0 of 2)
('00000000-0004-4000-8000-000000000011',
 'campaign_roi','Campaign ROI',
 'Return on investment for a marketing campaign: revenue attributed to the campaign minus its cost, divided by its cost.',
 '(SUM(attributed_revenue) - SUM(campaign_cost)) / SUM(campaign_cost)',
 '00000000-0004-4000-8000-000000000011','00000000-0005-4000-8000-000000000002',
 '00000000-0006-4000-8000-000000000003',
 0.60,'ratio','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000011',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000011',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000012',
 'marketing_qualified_leads','Marketing Qualified Leads',
 'Count of leads that have met the agreed qualification criteria indicating readiness for sales engagement.',
 'COUNT(leads) WHERE qualification_score >= threshold AND source = ''marketing''',
 '00000000-0004-4000-8000-000000000012','00000000-0005-4000-8000-000000000002',
 '00000000-0006-4000-8000-000000000002',
 0.80,'count','COUNT',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000012',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000012',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

-- ── HR/Workforce ── SEMI bi-temporal (1 of 3)
('00000000-0004-4000-8000-000000000013',
 'headcount_fte','Headcount FTE',
 'Total number of full-time equivalent employees as of the measurement date, including part-time workers converted to FTE.',
 'SUM(hours_worked / standard_hours_per_period)',
 '00000000-0004-4000-8000-000000000013','00000000-0005-4000-8000-000000000004',
 '00000000-0006-4000-8000-000000000001',
 0.10,'count','LAST_VALUE',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000013',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000013',
 '2021-06-01 00:00:00','9999-12-31 23:59:59','2021-06-20 14:30:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000014',
 'attrition_rate','Attrition Rate',
 'Percentage of employees who left the organization during the measurement period (voluntary and involuntary).',
 'COUNT(departures) / AVG(headcount_fte)',
 '00000000-0004-4000-8000-000000000014','00000000-0005-4000-8000-000000000004',
 '00000000-0006-4000-8000-000000000002',
 0.50,'ratio','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000014',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000014',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000015',
 'time_to_hire','Time to Hire',
 'Average number of calendar days from job requisition approval to candidate offer acceptance.',
 'AVG(offer_accepted_date - requisition_approved_date)',
 '00000000-0004-4000-8000-000000000015','00000000-0005-4000-8000-000000000004',
 '00000000-0006-4000-8000-000000000002',
 0.40,'days','AVG',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000015',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000015',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

-- ── Supply Chain ── NEWTONIAN (0 of 2)
('00000000-0004-4000-8000-000000000016',
 'inventory_turns','Inventory Turns',
 'Number of times inventory is sold and replaced over the measurement period. High turns indicate lean operations.',
 'SUM(cogs) / AVG(inventory_value)',
 '00000000-0004-4000-8000-000000000016','00000000-0005-4000-8000-000000000003',
 '00000000-0006-4000-8000-000000000003',
 0.75,'count','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000016',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000016',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000017',
 'on_time_delivery_rate','On-Time Delivery Rate',
 'Percentage of customer orders delivered on or before the promised delivery date.',
 'COUNT(deliveries WHERE actual_date <= promised_date) / COUNT(deliveries)',
 '00000000-0004-4000-8000-000000000017','00000000-0005-4000-8000-000000000003',
 '00000000-0006-4000-8000-000000000002',
 0.90,'ratio','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000017',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000017',
 '2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),

-- ── Engineering ── MATURE bi-temporal (2 of 2)
('00000000-0004-4000-8000-000000000018',
 'deployment_frequency','Deployment Frequency',
 'Number of successful software deployments to production per unit time. A DORA elite metric.',
 'COUNT(deployments WHERE status = ''success'' AND environment = ''production'') / period_days',
 '00000000-0004-4000-8000-000000000018','00000000-0005-4000-8000-000000000008',
 '00000000-0006-4000-8000-000000000002',
 0.95,'count/day','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000018',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000018',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000019',
 'mean_time_to_recovery','Mean Time to Recovery',
 'Average time elapsed from the detection of a production incident to full service restoration.',
 'AVG(resolved_at - detected_at) WHERE incident_type = ''production''',
 '00000000-0004-4000-8000-000000000019','00000000-0005-4000-8000-000000000008',
 '00000000-0006-4000-8000-000000000002',
 0.90,'minutes','AVG',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000019',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000019',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

-- ── Compliance ── MATURE bi-temporal (1 of 1)
('00000000-0004-4000-8000-000000000020',
 'data_quality_score','Data Quality Score',
 'Composite data quality index (0–100) aggregating completeness, accuracy, consistency, timeliness, and uniqueness dimensions.',
 'AVG(completeness * 0.25 + accuracy * 0.30 + consistency * 0.20 + timeliness * 0.15 + uniqueness * 0.10) * 100',
 '00000000-0004-4000-8000-000000000020','00000000-0005-4000-8000-000000000007',
 '00000000-0006-4000-8000-000000000005',
 0.85,'score','AVG',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000020',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000020',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

-- ── Meta-measures ── MATURE bi-temporal (2 of 2)
('00000000-0004-4000-8000-000000000021',
 'governance_coupling_index','Governance Coupling Index',
 'Scalar measure of how tightly an agent type is coupled to the governed context center. Computed as 1/r where r is the complex plane orbital radius.',
 '1.0 / orbital_radius',
 '00000000-0004-4000-8000-000000000021','00000000-0005-4000-8000-000000000006',
 '00000000-0006-4000-8000-000000000011',
 0.05,'ratio','LAST_VALUE',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000021',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000021',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),

('00000000-0004-4000-8000-000000000022',
 'bitemporal_coverage_ratio','Bi-temporal Coverage Ratio',
 'Fraction of dpdp_measures records where valid_from != tx_from, indicating that the organization actively tracks business time separately from system time.',
 'SUM(CASE WHEN valid_from != tx_from OR valid_to != tx_to THEN 1.0 ELSE 0.0 END) / COUNT(*)',
 '00000000-0004-4000-8000-000000000022','00000000-0005-4000-8000-000000000006',
 '00000000-0006-4000-8000-000000000012',
 0.95,'ratio','RATIO',
 'https://collibra.example.org/rest/2.0/assets/00000000-0004-4000-8000-000000000022',
 'logseq://graph/DPDP?block-id=00000000-0004-4000-8000-000000000022',
 '2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59');

-- ============================================================
-- DPDP MEASURE ACTIVITIES (22 rows — primary assignment per measure)
-- ============================================================
INSERT INTO dpdp_measure_activities
    (measure_id, activity_id, is_primary, valid_from, valid_to, tx_from, tx_to)
VALUES
('00000000-0004-4000-8000-000000000001','00000000-0006-4000-8000-000000000001',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000002','00000000-0006-4000-8000-000000000003',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000003','00000000-0006-4000-8000-000000000003',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000004','00000000-0006-4000-8000-000000000005',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000005','00000000-0006-4000-8000-000000000001',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000006','00000000-0006-4000-8000-000000000003',1,'2021-06-01 00:00:00','9999-12-31 23:59:59','2021-06-20 14:30:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000007','00000000-0006-4000-8000-000000000003',1,'2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000008','00000000-0006-4000-8000-000000000002',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000009','00000000-0006-4000-8000-000000000001',1,'2021-06-01 00:00:00','9999-12-31 23:59:59','2021-06-20 14:30:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000010','00000000-0006-4000-8000-000000000002',1,'2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000011','00000000-0006-4000-8000-000000000003',1,'2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000012','00000000-0006-4000-8000-000000000002',1,'2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000013','00000000-0006-4000-8000-000000000001',1,'2021-06-01 00:00:00','9999-12-31 23:59:59','2021-06-20 14:30:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000014','00000000-0006-4000-8000-000000000002',1,'2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000015','00000000-0006-4000-8000-000000000002',1,'2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000016','00000000-0006-4000-8000-000000000003',1,'2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000017','00000000-0006-4000-8000-000000000002',1,'2022-01-01 00:00:00','9999-12-31 23:59:59','2022-01-01 00:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000018','00000000-0006-4000-8000-000000000002',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000019','00000000-0006-4000-8000-000000000002',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000020','00000000-0006-4000-8000-000000000005',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000021','00000000-0006-4000-8000-000000000011',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59'),
('00000000-0004-4000-8000-000000000022','00000000-0006-4000-8000-000000000012',1,'2020-01-01 00:00:00','9999-12-31 23:59:59','2020-01-15 09:00:00','9999-12-31 23:59:59');

COMMIT;

-- ============================================================
-- QUICK VALIDATION (see CLAUDE.md Testing section for queries)
-- ============================================================
