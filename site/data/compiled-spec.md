# SealLink — Unified Compiled Specification

- **Project ID:** `proj_ynkqnj2zyzkh5xgblhrryxpoku`
- **Journal Sequence (`as_of_seq`):** `#70`
- **Generated At:** `2026-11-27T00:41:37Z`
- **Total Epistemic Nodes:** `13` (`18` support edges)

## Table of Contents

- **1. Root Axioms (Foundational Invariants)**
  - [`AXIOM-001` — SPEC-00: SealLink Architecture, 8 Core Principles, Actor Ontology & SSOT Governance (SL-ARCH-001..012)](#axiom-001)
- **2. Normative Specifications (RFC 2119 / RFC 8174)**
  - [`SPEC-001` — SPEC-01: Wire Format, Restricted RFC 8785 JCS, BIP-340/Ed25519/P-256 Crypto & 7-Predicate Constraint Algebra (SL-WIRE-001..018)](#spec-001)
  - [`SPEC-002` — SPEC-02: Abstract ChainView, Namecoin Binding v1, ScriptPolicy, Observation Brackets, SLNK OP_RETURN & UTXO Seals (SL-LEDG-001..022)](#spec-002)
  - [`SPEC-003` — SPEC-03: Identity & Custody — 520-Byte Name Value, Multi-Role Key Taxonomy, Manifest/1, Entity Card & 4-Channel Cascade (SL-IDNT-001..016)](#spec-003)
  - [`SPEC-004` — SPEC-04: Origin Certificates, N-Slot Guardianship & 4-Class Quorums, Ward Non-Autonomy, Emancipation & Voluntary Rebind 0x13 (SL-ORIG-001..017)](#spec-004)
  - [`SPEC-005` — SPEC-05: N-Party Salted Contracts, Symmetric Assent, Verifiable Credentials, Notary Acts, 0x14 LOG_CHECKPOINT & seallink-release/1 (SL-CNTR-001..019)](#spec-005)
  - [`SPEC-006` — SPEC-06: Universal Grants, Invocation & Two-Phase Crash-Safe Receipt Settlement, Depth-2 Re-Delegation, Bearer Sessions & Fenced Journals (SL-GRNT-001..014)](#spec-006)
  - [`SPEC-007` — SPEC-07: Sovereign Provider Authority, Pinned mTLS, Exclusive Service Migration (migration/1), Federated Screening & PII Disclosure (SL-SERV-001..005)](#spec-007)
- **3. Domain & Composition Profiles**
  - [`PROF-001` — PROFILE-mail-v1: Sovereign Mail Hosting & Delegated Mailbox Access (mail/list, mail/read, mail/send)](#prof-001)
  - [`PROF-002` — PROFILE-agent-v1: Bounded Autonomous Agent Sessions, Briefs, Tool Calls & Strict-Drop Guardian Message Intake](#prof-002)
  - [`PROF-003` — PROFILE-artifact-v1: Decentralized Artifact Notarization Gatekeeper (fsverity-sha256, m-of-n, SMT veto) & Tier-2 SPV](#prof-003)
- **4. SSOT Machine-Readable Registries & Schemas**
  - [`REG-001` — SSOT Machine-Readable Registries (8 JSON registries) & Closed Draft 2020-12 Schemas (14 RE2-gated schemas)](#reg-001)
- **5. Executable Conformance Suites & Vector Matrices**
  - [`CONF-001` — Executable Conformance Suite: 89/89 Refusal Matrix, 991 Security Cases, 1179/1179 Mutation Audit & 7 Live Namecoin nc28.0 Regtest Traces](#conf-001)

---

## 1. Root Axioms (Foundational Invariants)

### `AXIOM-001` — SPEC-00: SealLink Architecture, 8 Core Principles, Actor Ontology & SSOT Governance (SL-ARCH-001..012)

- **Type:** `axiom` · **State:** `accepted` · **Support:** `supported` · **Depth:** `0` · **Revision:** `rev_rblmpz76yqlfzlgbqvbyxibfiu`
- **Supports Downstream:** `SPEC-004`, `SPEC-001`, `SPEC-005`, `SPEC-006`, `SPEC-002`, `SPEC-003`, `SPEC-007`

## 1. Abstract, Scope & Non-Goals
SealLink v1.0 (1.0.0-draft.12) enables people, organizations, and autonomous software agents to register sovereign identities, relationships, contracts, verifiable credentials, and revocable powers of attorney (grants) verifiable independently on a local ledger node (ChainView / Namecoin Binding v1) without trusting issuer servers or message transports. Non-Goals: does not replace legal institutions, prove physical ground truth, mandate key hardware/transport, or allow reversible adult capacity in v1.0.

## 2. Terminology & Numbered Rule Inventory
- SL-ARCH-001 (decided): Independent Verification — verifiers MUST verify identities, chain history, anchors, and UTXO seals on their own ChainView using local verifier pins.
- SL-ARCH-002 (decided): Three-Valued Verdict Semantics — every verification MUST terminate in Admit, Refuse (non-closing), or Close (permanent durably journaled termination). Unknown evidence MUST NEVER degrade to Admit.
- SL-ARCH-003 (decided): Fast to Halt, Slow to Add or Transfer — seal spend closes authority on first validated observation (including local mempool accelerator); adding keys/guardians/transfers requires confirmed chain state and mandatory maturity delay.
- SL-ARCH-004 (decided): Prose Directs Work; Typed Fields and Scripts Authorize Effects — mechanical executors MUST refuse grants with operative free-text terms (GRANT_TEXT_FORBIDDEN).
- SL-ARCH-005 (decided): Monotonic Attenuation — delegated authority MUST ONLY narrow across capabilities, 7-predicate constraints, additive quotas, whole-parent pool sums, and windows.
- SL-ARCH-006 (decided): Strict Key-Role Separation — closed signing domains per key role (registry/key-roles.json).
- SL-ARCH-007 (decided): Availability-Only Storage & Transport — authenticity derives strictly from SHA-256 content addresses and signatures.
- SL-ARCH-008..009 (decided): Actor-Agnostic Core & Two Orthogonal Axes — Certified Class (person | agent | organization | unverified) x Legal Capacity (ward -> autonomous one-way).
- SL-ARCH-010 (decided): Single Source of Truth — prose + registry/*.json + schemas/*.schema.json + vectors/*.json; maturity ladder: prose -> vectors -> dual-impl -> chain-tested.
- SL-ARCH-011..012 (decided): Honest Threat Model & Privacy by Default — ledger carries only commitments and UTXO seals, never plaintext PII.

---

## 2. Normative Specifications (RFC 2119 / RFC 8174)

### `SPEC-001` — SPEC-01: Wire Format, Restricted RFC 8785 JCS, BIP-340/Ed25519/P-256 Crypto & 7-Predicate Constraint Algebra (SL-WIRE-001..018)

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `1` · **Revision:** `rev_ycapubfnbtkhfmhca6mym27u7q`
- **Grounded On Premises:** `AXIOM-001`
- **Supports Downstream:** `CONF-001`, `REG-001`

## 1. Abstract & Scope
Defines SealLink canonical wire serialization (Restricted RFC 8785 JCS, no floating-point numbers), dual integer domains (uint53/uint64_str), BIP-340 tagged hashes, SignatureSet & guardian_approvals[] policy binding, salted selective disclosure, and the decidable 7-predicate Constraint Algebra (eq, in, not_in, prefix, suffix, range, hash_eq).
## 2. Normative Rules (decided)
- SL-WIRE-001..006: Zero silent repair (WIRE_NOT_CANONICAL), outer-before-semantic framing, WIRE_SIZE checked before ACTION_UNSUPPORTED.
- SL-WIRE-007..018: BIP-340 Schnorr, RFC 8032 Ed25519, strict low-S NIST P-256 device signatures, and monotonic 7-predicate constraint evaluation.
## 3. Maturity: vectors (230 standalone Go/Rust golden crypto/logic checks).

---

### `SPEC-002` — SPEC-02: Abstract ChainView, Namecoin Binding v1, ScriptPolicy, Observation Brackets, SLNK OP_RETURN & UTXO Seals (SL-LEDG-001..022)

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `1` · **Revision:** `rev_ixtvo6mdlc6vaz2zscz6sbzcdm`
- **Grounded On Premises:** `AXIOM-001`
- **Supports Downstream:** `CONF-001`, `PROF-003`

## 1. Abstract & Scope
Defines abstract ChainView ledger oracle, Namecoin Binding Profile v1 (NAME_NEW / NAME_FIRSTUPDATE / NAME_UPDATE, CSV/SegWit), ScriptPolicy (P2WPKH and native P2WSH m-of-n multisig), opening/closing observation brackets with pre_effect_recheck, SLNK (534c4e4b) OP_RETURN actions (0x01..0x14 + forward-compatibility criticality ranges 0x15..0x2f), Merkle Batch 0x02, and UTXO seals with TRUC v3 P2A CPFP (240-sat floor).
## 2. Maturity: chain-tested (verified on two-node Namecoin Core nc28.0 regtest).

---

### `SPEC-003` — SPEC-03: Identity & Custody — 520-Byte Name Value, Multi-Role Key Taxonomy, Manifest/1, Entity Card & 4-Channel Cascade (SL-IDNT-001..016)

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `1` · **Revision:** `rev_xwykh465olhs5lgaegbqv6xq6y`
- **Grounded On Premises:** `AXIOM-001`
- **Supports Downstream:** `PROF-001`, `REG-001`

## 1. Abstract & Scope
Defines the 520-byte on-chain name value (role keys, on-chain role-policy pins, uniform origin commitment, manifest head m), 25 key roles with cold emergency reserve, seallink-manifest/1 with pinned providers[], seallink-card/1, 4-channel resolution cascade, provisional onboarding, and owner control plane (L0-L2 devices).
## 2. Maturity: vectors.

---

### `SPEC-004` — SPEC-04: Origin Certificates, N-Slot Guardianship & 4-Class Quorums, Ward Non-Autonomy, Emancipation & Voluntary Rebind 0x13 (SL-ORIG-001..017)

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `1` · **Revision:** `rev_v4f6o3apv4qblm34rthcxnd3u4`
- **Grounded On Premises:** `AXIOM-001`
- **Supports Downstream:** `PROF-002`

## 1. Abstract & Scope
Defines eternal seallink-origin/1 certificates (person, agent, organization) with salted privacy commitments, BranchKeySpec authorities (disposer_pk, arbiter_pk, challenger_pk), status_seal/roster_seal/recovery_seal continuation spines, single-use name-binding/1, N-slot guardianship with 4-class linear quorums, initial (0x12) & two-stage (0x0d/0x0e) activation, roster transitions (0x0f), ward non-autonomy, emancipation (calendar T or capacity/1), dual-mode name_recovery (0x10), and 0x13 VOLUNTARY_REBIND (144<=delay_blocks<=35000, BIP-113 MTP).
## 2. Maturity: chain-tested.

---

### `SPEC-005` — SPEC-05: N-Party Salted Contracts, Symmetric Assent, Verifiable Credentials, Notary Acts, 0x14 LOG_CHECKPOINT & seallink-release/1 (SL-CNTR-001..019)

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `1` · **Revision:** `rev_izaynearpmo2i2e6rsyzfcheya`
- **Grounded On Premises:** `AXIOM-001`
- **Supports Downstream:** `PROF-003`

## 1. Abstract & Scope
Defines N-party salted contracts (ward_origin_id, machine_clause_indices), framework nesting, confirmed contract seal termination, symmetric assent/1, verifiable credentials (eternal/revocable, 0x0b role in cred/notary/grant/release), general & artifact notary acts, 0x14 LOG_CHECKPOINT transparency/denial logs (RFC 9162 checkpoints_root + canonical Fixed-Depth-256 SMT + 4-mode seallink-log-fraud/1 + FencedJournal log-head anti-rollback), and seallink-release/1.
## 2. Maturity: chain-tested.

---

### `SPEC-006` — SPEC-06: Universal Grants, Invocation & Two-Phase Crash-Safe Receipt Settlement, Depth-2 Re-Delegation, Bearer Sessions & Fenced Journals (SL-GRNT-001..014)

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `1` · **Revision:** `rev_anicnmbtwg2wiav4xy4bgckyem`
- **Grounded On Premises:** `AXIOM-001`
- **Supports Downstream:** `CONF-001`, `PROF-002`, `PROF-001`

## 1. Abstract & Scope
Defines seallink-grant/1 (executor vs stateless executor_ref, UTXO seal vs root window_only, acyclic single_use 0x11), invocation/1 & receipt/1, depth-2 re-delegation (R8.5 whole-parent budget sum & R8.6 disjoint coin ranges), two-phase atomic admit_and_reserve() + commit_result() crash-safe recovery, optional bearer-sessions module (seallink-session-open/1), and witness-verified FencedJournal anti-rollback.
## 2. Maturity: chain-tested.

---

### `SPEC-007` — SPEC-07: Sovereign Provider Authority, Pinned mTLS, Exclusive Service Migration (migration/1), Federated Screening & PII Disclosure (SL-SERV-001..005)

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `1` · **Revision:** `rev_djwqjhrtxdj5p4moqqpq4mtqiu`
- **Grounded On Premises:** `AXIOM-001`

## 1. Abstract & Scope
Defines sovereign provider authority with pinned TLS mutual auth, optional service-migration module (seallink-migration/1 with stage vs activate 4-proof cut-over), optional federated-screening module (two-phase quota-bounded screening + L2 approve-pii-disclosure single-hop), and SLIP extension checklists.
## 2. Maturity: vectors.

---

## 3. Domain & Composition Profiles

### `PROF-001` — PROFILE-mail-v1: Sovereign Mail Hosting & Delegated Mailbox Access (mail/list, mail/read, mail/send)

- **Type:** `profile` · **State:** `accepted` · **Support:** `supported` · **Depth:** `2` · **Revision:** `rev_l62rloeojcida6syt4dgqv5scy`
- **Grounded On Premises:** `SPEC-006`, `SPEC-003`

Standard domain profile for sovereign email hosting with 69B MIME mail/read receipts, executor_ref delegation, and mempool seal revocation (verified by trace-01).

---

### `PROF-002` — PROFILE-agent-v1: Bounded Autonomous Agent Sessions, Briefs, Tool Calls & Strict-Drop Guardian Message Intake

- **Type:** `profile` · **State:** `accepted` · **Support:** `supported` · **Depth:** `2` · **Revision:** `rev_eo5hfhw5eigxmjow5efo5k5lia`
- **Grounded On Premises:** `SPEC-004`, `SPEC-006`

Standard domain profile for agent/brief, agent/tool, contract-bound agent/session, and agent/guardian-message strict_drop verification with guardian_approvals[] (verified by trace-04).

---

### `PROF-003` — PROFILE-artifact-v1: Decentralized Artifact Notarization Gatekeeper (fsverity-sha256, m-of-n, SMT veto) & Tier-2 SPV

- **Type:** `profile` · **State:** `accepted` · **Support:** `supported` · **Depth:** `2` · **Revision:** `rev_3c45n45aktzykaadnzcp73fikq`
- **Grounded On Premises:** `SPEC-005`, `SPEC-002`

Optional conformance module artifact-notarization (SL-ARTF-001..006): seallink-ticket/1, m-of-n quorum, absent-notary target: SMT veto, release_floor, Linux FS_IOC_MEASURE_VERITY fsverity-sha256, and consensus-exact 7-check Tier-2 SPV SegWitNameUpdateProof with Namecoin nc28.0 CAuxPow & H-2017 retarget.

---

## 4. SSOT Machine-Readable Registries & Schemas

### `REG-001` — SSOT Machine-Readable Registries (8 JSON registries) & Closed Draft 2020-12 Schemas (14 RE2-gated schemas)

- **Type:** `registry` · **State:** `accepted` · **Support:** `supported` · **Depth:** `2` · **Revision:** `rev_gqburkf2gsawc6t6zyxlkmvpvu`
- **Grounded On Premises:** `SPEC-001`, `SPEC-003`

8 authoritative SSOT registries: object-types.json (37 types), refusal-codes.json (89 codes), actions.json (7 actions), artifact-schemes.json (6 hash schemes including works.relux.curator/content-v2), opreturn-actions.json (0x01..0x2f), key-roles.json (25 roles), service-types.json (8 types), constraints.json (7 predicates), plus 14 Draft 2020-12 JSON Schemas.

---

## 5. Executable Conformance Suites & Vector Matrices

### `CONF-001` — Executable Conformance Suite: 89/89 Refusal Matrix, 991 Security Cases, 1179/1179 Mutation Audit & 7 Live Namecoin nc28.0 Regtest Traces

- **Type:** `conformance` · **State:** `accepted` · **Support:** `supported` · **Depth:** `2` · **Revision:** `rev_rj4wl6cg23tfhp77jacgh3uewu`
- **Grounded On Premises:** `SPEC-001`, `SPEC-006`, `SPEC-002`

Complete conformance harness: tools/seallink_verifier.py Reference Verifier Core, tools/speclint.py (5477 schema checks), tools/mutation_audit.py (477/477 refusal-return, 477/477 wrong-code, 225/225 boundary = 100.0% kill rate), tools/nc_rpc_adapter.py 9-method read-only cold observer, and 7 end-to-end live Namecoin Core nc28.0 regtest traces (49 live verdicts).

---

