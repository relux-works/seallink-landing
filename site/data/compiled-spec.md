# SealLink — Unified Compiled Specification

- **Project ID:** `proj_ynkqnj2zyzkh5xgblhrryxpoku`
- **Journal Sequence (`as_of_seq`):** `#100`
- **Generated At:** `2026-11-27T17:16:12Z`
- **Total Epistemic Nodes:** `13` (`32` support edges)

## Table of Contents

- **1. Root Axioms (Foundational Invariants)**
  - [`AXIOM-001` — AXIOM-001 / SPEC-00: SealLink Sovereign Overlay Architecture, Trust Model & Normative Glossary](#axiom-001)
- **2. Normative Specifications (RFC 2119 / RFC 8174)**
  - [`SPEC-001` — SPEC-01: Wire Format, Restricted RFC 8785 JCS & Cryptographic Suites](#spec-001)
  - [`SPEC-002` — SPEC-02: Abstract ChainView, Namecoin 520-Byte Anchors & 6-Block Finality](#spec-002)
  - [`SPEC-003` — SPEC-03: Identity & Custody — K_root/K_ops Split & IdentityManifest Hash-Chain](#spec-003)
  - [`SPEC-004` — SPEC-04: Origin Certificates, N-Slot Endpoint Rotation & Guardianship](#spec-004)
  - [`SPEC-005` — SPEC-05: N-Party Salted Contracts, Credentials & Verifiable Termination](#spec-005)
  - [`SPEC-006` — SPEC-06: Universal Grants, Invocation Envelopes & Monotonic Attenuation](#spec-006)
  - [`SPEC-007` — SPEC-07: Sovereign Provider Authority, Leases & Portable Migration](#spec-007)
- **3. Domain & Composition Profiles**
  - [`PROF-002` — PROFILE-agent-v1: Bounded Autonomous Agent Delegation Profile](#prof-002)
  - [`PROF-001` — PROFILE-mail-v1: Sovereign Mail Hosting & Store-and-Forward Profile](#prof-001)
  - [`PROF-003` — PROFILE-artifact-v1: Decentralized Content-Addressed Artifact Profile](#prof-003)
- **4. SSOT Machine-Readable Registries & Schemas**
  - [`REG-001` — REG-001: Complete SSOT Machine-Readable Registries (8 JSON Registries) & 14 JSON Schemas](#reg-001)
- **5. Executable Conformance Suites & Vector Matrices**
  - [`CONF-001` — CONF-001: Executable Conformance Suite, Namecoin nc28.0 Regtest Traces, Custody Guide & Open Questions](#conf-001)

---

## 1. Root Axioms (Foundational Invariants)

### `AXIOM-001` — AXIOM-001 / SPEC-00: SealLink Sovereign Overlay Architecture, Trust Model & Normative Glossary

- **Type:** `axiom` · **State:** `accepted` · **Support:** `supported` · **Depth:** `0` · **Revision:** `rev_ytpd6vhak4ttft4vv6cg5i3rp4`
- **Supports Downstream:** `SPEC-001`, `SPEC-002`

# SPEC-00: SealLink Architecture, Ontology, and Governance

- **Version:** `1.0.0-draft.12`
- **Status:** `draft` (normative rules tagged `decided` or `open`; open items tracked in `OPEN-QUESTIONS.md`)
- **Evidence / Maturity:** `prose`
- **Authors:** Ivan Oparin, Alexey Grigorev
- **Normative Language:** RFC 2119 and RFC 8174 (`MUST`, `MUST NOT`, `REQUIRED`, `SHALL`, `SHOULD`, `MAY`)
- **Conformance:** `CONFORMANCE.md`

---

## 1. Abstract and Positioning

SealLink is a protocol that enables intelligent actors — **people, organizations, and autonomous software agents** — to register sovereign identities, relationships, contracts, obligations, verifiable credentials, and revocable powers of attorney (grants) so that any verifier can validate them independently on its own ledger node without trusting the issuer's server, a central registry, or the message transport.

A name on a public UTXO-and-name ledger binds an actor to its cryptographic role keys and policies. A canonically encoded, cryptographically signed document expresses a relationship or capability. Every revocable relationship is bound to an unspent transaction output (a **seal**); spending that seal terminates the relationship across all observing verifiers without contacting the issuer's infrastructure.

### 1.1 Non-Goals and Institutional Boundaries

SealLink defines exact boundaries for what cryptography can and cannot establish:

- **Does not replace legal institutions.** A civil registry, licensed notary, court, or corporate registrar is represented as an actor with a name and keys. Whether to trust a given notary or registry is strictly a local verifier policy choice.
- **Does not prove ground truth or legal validity.** SealLink proves who signed what, under which authority chain, and when it was anchored or revoked. Real-world birth, consent free of coercion, and judicial fairness remain outside the protocol.
- **Does not mandate key storage, message transport, or agent OS isolation.** Hardware enclaves, personal key services, Nostr/Matrix/XMPP transports, and agent isolation runtimes (such as Swarma Runtime) are external specifications consuming SealLink (`guides/GUIDE-01-custody-and-signers.md`).
- **Does not hard-code one blockchain.** Core semantics depend on an abstract ledger interface (`ChainView`, `SPEC-02`); Namecoin is Binding Profile v1.
- **One-way legal capacity model.** In v1.0, legal capacity transitions at most once (`ward` -> `autonomous`). Adult conservatorship or reversible capacity states are outside v1.0 scope.

---

## 2. The Eight Core Principles

Every conforming SealLink implementation and extension profile **MUST** uphold these eight invariants:

| Rule ID | State | Principle |
| --- | --- | --- |
| `SL-ARCH-001` | `decided` | **Independent Verification.** The party executing an effect or relying on a claim MUST verify every identity, chain history, anchor, and seal on its own ledger view. Pins MUST come from local verifier configuration, never from presenter-supplied input. |
| `SL-ARCH-002` | `decided` | **Three-Valued Verdict Semantics.** Every verification terminates in exactly one of three outcomes: **Admit**, **Refuse** (non-closing; transient or invalid presentation), or **Close** (permanent, durably journaled termination). Unknown, unavailable, or unsupported evidence MUST NEVER degrade to Admit. |
| `SL-ARCH-003` | `decided` | **Fast to Halt, Slow to Add or Transfer.** Revocation via seal spend acts upon first validated observation (including local mempool as a fail-closed local accelerator) with durable local closure; confirmed chain state establishes the deterministic consensus fact shared across independent observers. Adding devices, appointing successor guardians, changing guardian rosters, transferring names, and recovering identities require confirmed chain state and mandatory delay where governed. |
| `SL-ARCH-004` | `decided` | **Prose Directs Work; Typed Fields and Scripts Authorize Effects.** Mechanical effect executors MUST decide solely from typed machine fields and on-chain scripts and MUST refuse grants carrying operative free-text terms (`GRANT_TEXT_FORBIDDEN`). Contract termination rules derive exclusively from the contract seal script, never from prose. |
| `SL-ARCH-005` | `decided` | **Monotonic Attenuation.** Delegated authority MUST ONLY narrow relative to its parent across capabilities, constraints, additive quotas, whole-parent pool sums, and validity windows. Every verifier checks narrowing mechanically. |
| `SL-ARCH-006` | `decided` | **Strict Key-Role Separation.** Every key role has a closed set of permitted signing domains (`registry/key-roles.json`, coherent with `registry/object-types.json`). Messaging keys NEVER grant authority; authentication keys NEVER authorize effects or contract assents; owner-control device keys NEVER authenticate to foreign verifiers. |
| `SL-ARCH-007` | `decided` | **Availability-Only Storage and Transport.** Off-chain stores, mirrors, and transports (inline, Blossom, HTTPS `.well-known`, Nostr, Matrix) are trusted for availability only. Content-addressed SHA-256 pins and cryptographic signatures establish authenticity regardless of delivery channel. |
| `SL-ARCH-008` | `decided` | **Actor-Agnostic Core with Origin-Certified Class.** Core mechanics treat all actors identically; refusing an actor solely for being human, corporate, or an agent is invalid unless required by explicit policy. Certified subject class (`person`, `agent`, `organization`) is established solely by a trusted `seallink-origin/1` certificate, never by self-declaration. |

---

## 3. Actor Ontology and Role Glossary

### 3.1 Two Orthogonal Axes

Every SealLink actor sits along two independent axes (`SL-ARCH-009`, `decided`):

1. **Certified Class** (fixed at origin; immutable):
   - `person` — human individual certified by a birth origin certificate (`origin_class = "person"`).
   - `agent` — materialized software agent certified by a materialization origin certificate (`origin_class = "agent"`).
   - `organization` — legal entity, collective, or institution certified by an incorporation origin certificate (`origin_class = "organization"`).
   - `unverified` — any ledger name (or ephemeral key-only actor) without a verified origin certificate. Fully usable for permissionless and pseudonymous interaction.
2. **Legal Capacity / Autonomy** (transitions at most once, one-way: `ward` -> `autonomous`):
   - `ward` — non-fully-autonomous actor (minor human child, or software agent prior to recognized legal capacity). Its name UTXO is controlled by a guardian/custodian `ScriptPolicy`; autonomous commitments signed solely by the ward are rejected at the protocol layer (`SPEC-04`).
   - `autonomous` — actor controlling its own name `ScriptPolicy` and executing grants and contracts in its own right (adult person, organization, unverified actor, or emancipated agent).

### 3.2 Canonical Role Glossary

| Normative Term (EN) | Companion Projection Term (RU) | Definition |
| --- | --- | --- |
| **Actor** | Актор | Any participant (person, organization, agent, or unverified key/name). |
| **Issuer** | Доверитель / Издатель | Actor issuing a grant, credential, origin certificate, or notary act. |
| **Recipient** | Поверенный / Получатель | Actor (single key, name, or `m-of-n` group) authorized to invoke a grant. |
| **Executor** | Исполнитель | Concrete service or host verifying a grant and executing the authorized action. |
| **Guardian** | Опекун | Autonomous actor holding an active guardianship slot responsible for a ward. |
| **Ward** | Подопечный | Actor in `ward` capacity represented by one or more guardians. |
| **Notary** | Нотариус | Independent third party certifying documents, facts, contracts, or optional delegations. |
| **Arbiter** | Арбитр | Independent party named in a contract seal or origin recovery/succession rule (e.g., court or arbitration key). |
| **Seal** | Печать | Dedicated ledger UTXO whose validated spend terminates or consumes a specific right or transition. |
| **Provider** | Провайдер | Service actor bound by `NamePin` in a holder's `seallink-manifest/1` for a labeled `service_type`. |

---

## 4. Protocol Layer Architecture

The SealLink v1.0 specification is organized as eight orthogonal normative documents plus pluggable domain profiles, machine-readable registries, JSON Schemas, and executable conformance vectors:

| Spec | Layer | Owns |
| --- | --- | --- |
| **`SPEC-00`** | Foundation | Principles, actor ontology, role glossary, threat model, governance. |
| **`SPEC-01`** | Wire & Crypto | Restricted RFC 8785 JCS, dual integers, BIP-340 tagged hashes, 3 hashes, `SignatureSet` & `guardian_approvals`, universal policy binding, salted selective disclosure, 7-predicate Constraint Algebra, wire pipeline. |
| **`SPEC-02`** | Ledger Binding | Abstract `ChainView`, Namecoin Binding v1 (`NAME_NEW` / `NAME_FIRSTUPDATE` / `NAME_UPDATE` grammars, CSV/SegWit), `ScriptPolicy`, `SIGHASH_ALL` writer check, multi-node freshness, Witness construction, `SLNK` `OP_RETURN`, Merkle batch `0x02`, UTXO seals & TRUC/P2A CPFP. |
| **`SPEC-03`** | Identity & Custody | 520-byte name value (multi-role keys / on-chain role-policy pins + uniform `origin` pin + `m` head), key taxonomy & cold emergency reserve, `manifest/1` (sets, self-service, pinned labeled `providers[]`, `auth`), `card/1`, 4-channel cascade, provisional onboarding & name auth, owner control plane (`devices`, L0–L2). |
| **`SPEC-04`** | Origin & Guardianship | Eternal `origin/1` (salted privacy commitments, `status_seal`, `roster_seal`, explicit `disposer_pk`/`arbiter_pk`/`challenger_pk`), single-use `name-binding/1`, `N` equal guardian slots & 4-class verifier-derived quorums, ward non-autonomy, initial (`0x12`) & two-stage (`0x0d`/`0x0e`) activation, roster transitions (`0x0f`), consistency invariants, emancipation (`capacity/1`), `end/1`, dual-mode `name_recovery` (`0x10` cancel) & seal continuation tables. |
| **`SPEC-05`** | Contracts & Credentials | N-party salted contracts (`ward_origin_id` for ward parties, `machine_clause_indices`), framework nesting, confirmed contract seal termination, symmetric `assent/1` (`guardian_approvals[]` for wards), on-chain assent, agreed config hash, verifiable credentials (`eternal`/`revocable`, `h_c`), general notary acts, violation verdicts & salted request attribution. |
| **`SPEC-06`** | Grants & Delegation | Universal `grant/1` (unilateral base + optional contract + ward `guardian_approvals[]`), concrete `executor` vs stateless `executor_ref`, UTXO seal vs root-only `window_only`, acyclic single-use attribution (`0x11`), `invocation/1` & `receipt/1`, depth-2 re-delegation (R8.5 aggregate budget + R8.6 disjoint coin ranges), early-auth admission pipeline, crash-in-effect-window `uncertain` recovery, bearer sessions, anti-rollback fenced journals. |
| **`SPEC-07`** | Services & Portability | Grant-gated executor contract, provider authority & pinned transport mutual auth, replaceable service cut-over (`migration/1`), federated screening & progressive PII disclosure (Contour A), extension/SLIP checklists. |

---

## 5. Specification Governance, Authority, and Maturity

### 5.1 Single Source of Truth (`SL-ARCH-010`, `decided`)

1. **Prose defines normative behavior; `registry/*.json`, `schemas/*.schema.json`, and `vectors/*.json` define exact identifiers, grammars, and required outcomes.** If prose, schemas, and test vectors disagree, the specification release is defective. An implementation is NEVER the normative oracle.
2. **Human books and whitepapers are downstream projections** of this specification. Where any guide or projection disagrees with `spec/`, `profiles/`, `registry/`, or `schemas/`, the normative specification prevails.
3. **Rule States:** Every normative rule carries one of two states: `decided` (normative requirement) or `open` (explicitly unresolved and tracked in `OPEN-QUESTIONS.md`; readers MUST fail closed on any unprofiled open construct).
4. **Evidence / Maturity Levels:** Each specification document independently tracks its empirical maturity:
   - `prose` — normative text and schemas authored and lint-checked;
   - `vectors` — deterministic positive/negative and end-to-end RFC 8448-style byte traces published and verified against schemas and reference cryptography;
   - `dual-impl` — verified byte-for-byte identical across at least two independent implementations with disjoint crypto stacks (target: Rust + Go);
   - `chain-tested` — end-to-end verified on Namecoin regtest and/or mainnet.
5. **Post-Freeze Evolution:** Once v1.0 freezes, protocol additions, new standard `service_type` entries, and new canonical object types are proposed via numbered SealLink Improvement Proposals (`SLIP-TEMPLATE.md`).

---

## 6. Global Threat Model and Privacy Default

### 6.1 Honest Security Guarantees (`SL-ARCH-011`, `decided`)

- **Issuer-independent, observer-local mempool-speed revocation vs. confirmed-chain determinism:** SealLink separates two distinct tiers of ledger observation: (1) **confirmed-chain facts** (block anchors, confirmed seals, name histories, confirmed spends) which are deterministic across all independent verifiers observing the same active chain tip; and (2) **local mempool observations**, which act strictly as **fail-closed local accelerators** for revocation (seals) and in-flight name-update visibility. SealLink does not promise zero-latency global simultaneous revocation across the Internet; it guarantees that any observing verifier reading its own healthy node permanently closes an authority upon first validated observation of a seal spend (in its mempool or in a block), without depending on the issuer's server.
- **Compromised executor limit:** Cryptography bounds whom an honest executor admits and creates auditable receipts and dispute bundles; it cannot prevent a compromised executor from misusing credentials it legitimately holds or copying already-disclosed plaintext.
- **Privacy by default (`SL-ARCH-012`, `decided`):** The public ledger MUST carry only cryptographic commitments (hashes and UTXO seals) — never personal names, birth dates, family graphs, private ward lists, or plaintext contract terms. Sensitive fields inside `seallink-origin/1` (initial guardians and majority timestamps) use salted selective-disclosure commitments (`SPEC-01 §5`, `SPEC-04 §2`). Off-chain signed documents default to private delivery (`loc_type = 0x00`, inline or E2EE transport); public publication via `seallink-card/1` or public mirrors is strictly opt-in. Note that public ledger graphs (UTXO spend timing and name-update frequency) remain observable to chain analysts.

---

## 7. References

### 7.1 Normative References
- **[RFC2119]** Bradner, S., "Key words for use in RFCs to Indicate Requirement Levels", BCP 14, RFC 2119, March 1997.
- **[RFC8174]** Leiba, B., "Ambiguity of Uppercase vs Lowercase in RFC 2119 Key Words", BCP 14, RFC 8174, May 2017.
- **[RFC8259]** Bray, T., "The JavaScript Object Notation (JSON) Data Interchange Format", STD 90, RFC 8259, December 2017.
- **[RFC8785]** Rundgren, A., Jordan, B., and S. Erdtman, "JSON Canonicalization Scheme (JCS)", RFC 8785, June 2020.
- **[RFC8032]** Josefsson, S. and I. Liusvaara, "Edwards-Curve Digital Signature Algorithm (EdDSA)", RFC 8032, January 2017.
- **[BIP-340]** Wuille, P., Nick, J., and T. Ruffing, "Schnorr Signatures for secp256k1", BIP-340.
- **[BIP-141]** Lombrozo, E., Lau, J., and P. Wuille, "Segregated Witness (Consensus layer)", BIP-141.
- **[BIP-143]** Lau, J. and P. Wuille, "Transaction Signature Verification for Version 0 Witness Program", BIP-143.
- **[BIP-112]** BtcDrak, Friedenbach, M., and E. Lombrozo, "CHECKSEQUENCEVERIFY", BIP-112.
- **[BIP-174]** Chow, A., "Partially Signed Bitcoin Transaction Format", BIP-174.
- **[SEC1]** Certicom Research, "SEC 1: Elliptic Curve Cryptography", Version 2.0, May 2009.
- **[JSON-SCHEMA-2020-12]** Wright, A., Andrews, H., Hutton, B., and G. Dennis, "JSON Schema: A Media Type for Describing JSON Documents", Draft 2020-12.

### 7.2 Informative References
- **[RFC8448]** Thomson, M., "Example Handshake Traces for TLS 1.3", RFC 8448, January 2019.
- **[BIP-431]** Sanders, G., "Topology Restrictions for Pinning (TRUC)", v3 transactions in Bitcoin Core v28 / Namecoin Core `nc28.0`.
- **[BIP-433]** Sanders, G., "Pay to Anchor (P2A)", witness v1 anchor output `51024e73` in Bitcoin Core v28 / Namecoin Core `nc28.0`.
- **[NC28]** Namecoin Core `nc28.0`, `src/script/names.cpp`, `src/script/solver.cpp`, `src/policy/policy.cpp`.

---

## 2. Normative Specifications (RFC 2119 / RFC 8174)

### `SPEC-001` — SPEC-01: Wire Format, Restricted RFC 8785 JCS & Cryptographic Suites

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `1` · **Revision:** `rev_bizipubhoyw2a5ju6s4eimmlui`
- **Grounded On Premises:** `AXIOM-001`
- **Supports Downstream:** `SPEC-004`, `SPEC-002`, `SPEC-003`, `REG-001`

# SPEC-01: Wire Format, Cryptography, Thresholds, and Constraint Algebra

- **Version:** `1.0.0-draft.12`
- **Status:** `draft` (normative rules `decided`; see `OPEN-QUESTIONS.md` for deferred algorithm extensions)
- **Evidence / Maturity:** `vectors` (`vectors/wire-jcs-and-hashes.json`, `vectors/constraints-and-schemas.json`, `vectors/refusal-coverage-matrix.json`)
- **Registries:** `registry/object-types.json`, `registry/refusal-codes.json`, `registry/constraints.json`
- **Schemas:** `schemas/common.schema.json`

---

## 1. Canonical Serialization (Restricted RFC 8785 JCS)

Every canonical SealLink document — signed or unsigned, including manifests, cards, lists, contracts, origins, credentials, grants, invocations, receipts, and journal entries — **MUST** use exactly one wire encoding: **Restricted RFC 8785 JSON Canonicalization Scheme (JCS)** ([RFC8785], [RFC8259]).

| Rule ID | State | Requirement | Refusal |
| --- | --- | --- | --- |
| `SL-WIRE-001` | `decided` | Every input MUST NOT exceed the global pre-parse ceiling of `1048576` bytes (`1 MiB`) and, once `type` is identified, MUST NOT exceed `max_bytes` registered for its `type` in `registry/object-types.json`. Container nesting depth MUST NOT exceed `16` (the root JSON object has depth `1`; each nested JSON object `{...}` or array `[...]` increments depth by `1`; scalar values do not increment depth). | `WIRE_SIZE` |
| `SL-WIRE-002` | `decided` | Input MUST be valid UTF-8 with no BOM and no leading or trailing bytes (including leading or trailing ASCII whitespace), parsing as exactly one RFC 8259 JSON object. | `WIRE_JSON` |
| `SL-WIRE-003` | `decided` | No JSON object at any nesting level MAY contain duplicate member names (compared after escape decoding). | `WIRE_DUPLICATE` |
| `SL-WIRE-004` | `decided` | Allowed JSON values are objects, arrays, strings, number-form integers (`SL-WIRE-007`), and booleans (`true`, `false`). The literal `null` is FORBIDDEN everywhere: optional fields MUST be omitted rather than set to `null`. | `WIRE_VALUE` |
| `SL-WIRE-005` | `decided` | Every string (including member names) MUST consist solely of Unicode scalar values `>= U+0020`, excluding `U+007F` (DEL), the C1 control block `U+0080..U+009F`, and unpaired surrogates. **Multiline prose exception:** `U+000A` (LF, encoded as `\n` under RFC 8785) is permitted ONLY at the exact four schema paths annotated with `"x-seallink-allow-lf": true`: `seallink-grant/1` (`payload.terms_text` / `terms_text`), `seallink-termination/1` (`payload.reason` / `reason`), `seallink-card/1` (`role`), and standalone `ClauseObject` (`text` / `terms_text`). LF at any other path, CR (`U+000D`), TAB (`U+0009`), and all other `< U+0020` code points remain FORBIDDEN everywhere. No Unicode normalization is performed; string equality is exact code-point equality. | `WIRE_STRING` |
| `SL-WIRE-006` | `decided` | The verifier MUST re-serialize the parsed value under RFC 8785 (no insignificant whitespace; object keys sorted by UTF-16 code units; literal UTF-8 strings with ONLY `\"`, `\\`, and `\n` where permitted; canonical decimal integers) and MUST refuse unless the re-serialized octets are byte-for-byte identical to the input. A reader MUST NEVER repair non-canonical input. | `WIRE_NOT_CANONICAL` |

> **Implementation note:** Standard library JSON serializers that HTML-escape `<`, `>`, `&`, or `U+2028`, or parse numbers via IEEE 754 `float64`, violate `SL-WIRE-006` and `SL-WIRE-007`. Verifiers MUST implement a dedicated strict JCS parser and serializer with explicit depth bounds (avoiding host recursion-limit crashes on hostile inputs). All regular expressions in `schemas/*.schema.json` and `registry/*.json` use lookaround-free syntax compatible with Draft 2020-12 ECMA-262, Python `re`, and Go `regexp` (RE2).

---

## 2. Exact Integer Forms

No numeric value in SealLink may pass through IEEE 754 binary64 floating-point arithmetic.

| Rule ID | State | Requirement | Refusal |
| --- | --- | --- | --- |
| `SL-WIRE-007` | `decided` | **Number form (`uint53`):** JSON integer token `0` or `[1-9][0-9]*` with no sign, fraction, exponent, or leading zero, value `<= 9007199254740991` (`2^53 - 1`), and within the schema's field bound. Used for heights, `vout`, sequence numbers, thresholds, and Unix seconds. | `WIRE_NUMBER` (malformed token or > `2^53 - 1`), `WIRE_INTEGER` (out of schema bound) |
| `SL-WIRE-008` | `decided` | **String form (`uint64_str`):** JSON string matching `^(0|[1-9][0-9]{0,19})$` with unsigned integer value `<= 18446744073709551615` (`2^64 - 1`). Used for monetary amounts, costs, token counts, byte sizes, quota ceilings, and range bounds. | `WIRE_INTEGER` |
| `SL-WIRE-009` | `decided` | Schema form is strictly enforced: a `uint53` where `uint64_str` is required (or vice versa) MUST refuse without coercion (`WIRE_MEMBER`). All arithmetic (sums, products, quota debits) MUST use exact integer or exact rational arithmetic without wrap; arithmetic overflow refuses before any reservation or effect (`WIRE_INTEGER` during parse/attenuation; `QUOTA_EXCEEDED` during debit reservation). | `WIRE_MEMBER`, `WIRE_INTEGER`, `QUOTA_EXCEEDED` |

---

## 3. Object Types, Three Hashes, and Domain Separation

Every registered SealLink object type in `registry/object-types.json` carries its exact string identifier in `type` (top-level for unsigned pinned objects, or `payload.type` for signed envelopes).

| Rule ID | State | Requirement | Refusal |
| --- | --- | --- | --- |
| `SL-WIRE-010` | `decided` | **Closed schemas.** Every object type has a closed member set (`additionalProperties: false`) defined in `schemas/` (plus action profile schemas for `Invocation.arguments`). Unknown, missing, or unregistered `type` values MUST refuse immediately. | `WIRE_TYPE` (unknown type), `WIRE_MEMBER` (schema error) |
| `SL-WIRE-011` | `decided` | **Three distinct hashes.** For any object with canonical `payload_bytes` (the JCS bytes of `payload` for signed objects, or the full document for unsigned objects) and `signed_bytes` (full JCS bytes of the complete signed envelope, either `{"payload":...,"signatures":...}` or `{"guardian_approvals":...,"payload":...}`):<br>1. **Object Identifier (`id`):** `SHA256(payload_bytes)` — excludes signatures and guardian approvals; immune to signature randomness.<br>2. **Typed Signing Digest (`digest`):** BIP-340 tagged hash `H_tag(payload.type, payload_bytes)` where `H_tag(tag, msg) = SHA256(SHA256(tag) || SHA256(tag) || msg)` and `tag` is the exact ASCII bytes of `payload.type` (e.g. `"seallink-grant/1"`).<br>3. **Content Address (`content_addr`):** `SHA256(signed_bytes)` — covers the entire signed envelope; used for retrieval pins and signed-form anchoring (`0x04`, `0x09`, `0x0d`, `0x0f`, `0x11`, `0x12`). | — |

---

## 4. Keys, Signatures, and Unified `SignatureSet`

SealLink defines one off-chain multi-signature and threshold envelope used uniformly across single-key actors, multi-key organizations, joint recipient groups, guardian quorums, and notary colleges.

### 4.1 Key Encodings (`SL-WIRE-012`, `decided`)

SealLink v1.0 specifies three exact off-chain signature algorithms plus one on-chain ledger key encoding:

| Algorithm / Role | Public Key Hex Encoding | Signature Hex Encoding | Normative Spec |
| --- | --- | --- | --- |
| `bip340` (default for all protocol objects) | 64 lowercase hex (`xonly_64hex`): valid secp256k1 x-coordinate (even Y). | 128 lowercase hex (64B BIP-340 Schnorr over `digest`). | [BIP-340] |
| `p256` (device keys ONLY) | 66 lowercase hex (`02`/`03` + 32B X): valid compressed SEC 1 point on NIST P-256. | 128 lowercase hex (64B raw `r \|\| s`, strict low-S `s <= n/2`, over pre-hashed `e = big_endian_uint256(digest)` without double-hashing). | [SEC1] |
| `ed25519` (device keys ONLY) | 64 lowercase hex: strictly canonical compressed Ed25519 point (`y < p`, canonical sign bit) that is NOT one of the 8 small-order points (including the identity point). | 128 lowercase hex (64B strict non-small-order cofactorless PureEdDSA over `M = digest`: canonical non-small-order `R`, `0 <= S < L`, strict equation `[S]B == R + [k]A`). | [RFC8032] (strict cofactorless profile) |
| Ledger `ScriptPolicy` keys (`SPEC-02`) | 66 lowercase hex (`compressed_66hex`, `02`/`03` + 32B X): valid secp256k1 point. | DER ECDSA + `0x01` (`SIGHASH_ALL`) inside SegWit v0 witness. | [BIP-141], [BIP-143] |

Invalid curve points, small-order or non-canonical Ed25519 points (`A` or `R`), non-lowercase hex, wrong byte lengths, or high-S `p256` signatures MUST refuse with `WIRE_KEY` (key defect, checked across ALL key fields present in the object even if unused in the current signature subset) or `WIRE_SIGNATURE` (signature defect).

### 4.2 Signed Envelope, `SignatureSet`, `guardian_approvals`, and Authoritative Policy Binding (`SL-WIRE-013`, `decided`)

Every signed SealLink object has one of two exact top-level shapes:

1. **Ordinary signed envelope** (all signed objects without `payload.guardian_context`):
```json
{"payload":{...},"signatures":{"policy":{"m":1,"pks":["..."]},"sigs":[{"pk":"...","sig":"..."}]}}
```
2. **Ward guardian-quorum envelope** (permitted ONLY on `seallink-grant/1` and `seallink-assent/1` when `payload.guardian_context` is present):
```json
{"guardian_approvals":[{"guardian_name":"id/guardian-a","revision":1,"signatures":{"policy":{"m":1,"pks":["..."]},"sigs":[{"pk":"...","sig":"..."}]},"slot":1}],"payload":{...}}
```

Verification rules over `digest = H_tag(payload.type, canonical_JCS(payload))`:

1. **Structural validity (`SignatureSet`):** `policy.m` MUST satisfy `1 <= m <= len(policy.pks) <= 32`. `policy.pks` MUST be strictly sorted in ascending lexicographical hex order with no duplicates. Each entry in `sigs` carries strictly `{"pk","sig"}`, and `sigs` MUST be ordered by strictly ascending lexicographical `pk` with no duplicate `pk` (`WIRE_SIGNATURE` otherwise).
2. **Canonical algorithm restriction (single encoding):** Standard `ThresholdPolicy` MUST omit `policy.alg` (implicitly `"bip340"`; supplying `"alg": "bip340"` is forbidden and refuses with `WIRE_MEMBER` so every policy has a single canonical encoding). `DeviceThresholdPolicy` (permitted **ONLY** on `seallink-owner-command/1` and `seallink-statement/1` when signed by a registered `device` key, `SPEC-03 §6`) either omits `policy.alg` (`"bip340"`, `xonly_64hex` keys) or sets `"alg": "p256"` (`compressed_66hex` keys) or `"alg": "ed25519"` (`ed25519_64hex` keys). All other signed objects (including every `guardian_approvals[i].signatures`) MUST omit `policy.alg` and use `"bip340"`.
3. **Cryptographic verification (`SignatureSet`):** Each entry in `sigs` MUST name a `pk` present in `policy.pks`, MUST appear strictly once in ascending `pk` order, and MUST verify strictly against `digest` under the effective algorithm. Verified distinct entries in `sigs` MUST number `>= policy.m`.
4. **Universal authoritative policy binding (ALL object types without exception):** Because `signatures.policy` lies outside `payload`, `signatures.policy` is NEVER trusted on its own. Every verifier MUST independently derive the **expected signing policy** from authoritative state (e.g., on-chain `link.<role>` for `grant`/`cred`/`notary`, `contract.parties[i].signing_policy`, `grant.recipient`, `grant.delegate.key`, `service.receipt_key`, `manifest.auth_key`, `seallink-device-list/1`, or each active slot guardian's resolved `link.grant` policy for `guardian_approvals[i].signatures`) and MUST require exact equality between `signatures.policy` and the derived expected policy. Any mismatch refuses with `WIRE_SIGNATURE`.
5. **Guardian quorum approvals (`guardian_approvals[]`, `SPEC-04`):** When `payload.guardian_context` is present (permitted ONLY on `seallink-grant/1` and `seallink-assent/1`), the payload cryptographically binds `(origin_id, ward_name, revision, event_class)` and the envelope MUST use `guardian_approvals[]` (and MUST NOT carry top-level `signatures`). Entries in `guardian_approvals[]` (`1..32` items) MUST be ordered by strictly ascending `slot` (`1..32`, no duplicate slots; `WIRE_SIGNATURE` otherwise), and every entry's `revision` MUST equal `payload.guardian_context.revision` (`GUARDIAN_QUORUM_UNMET` otherwise). For each entry, the verifier resolves slot `slot` at the active roster revision: if the slot is not `active` or its active guardian's name does not equal `entry.guardian_name`, refuse `GUARDIAN_INACTIVE`; otherwise derive that guardian's current `link.grant` policy at tip and verify `entry.signatures` under rules 1–4 with exact policy equality (`WIRE_SIGNATURE` on policy or signature mismatch). Because each slot carries its own independent `SignatureSet`, multi-key guardians cannot pool keys across slots or double-count. All approving slots MUST resolve to distinct `(name, registration)` guardians (`GUARDIAN_INACTIVE` on conflict), and the count of distinct satisfied slots MUST satisfy `required(derived_event_class)` against `revision_size` (`GUARDIAN_QUORUM_UNMET` on shortfall).

---

## 5. Salted Selective Disclosure Commitments

Contracts (`SPEC-05`), origin certificates (`SPEC-04`), and privacy-sensitive credentials (`SPEC-05`) use salted per-clause / per-claim commitments so a holder can reveal one item without disclosing siblings or permitting offline dictionary guesses (`SL-WIRE-014`, `decided`).

- **Normative commitment formula:**
  ```text
  commit(salt_32B, obj) = H_tag("seallink-clause/1", salt_32B || canonical_JCS(obj))
                        = SHA256(SHA256("seallink-clause/1") || SHA256("seallink-clause/1") || salt_32B || canonical_JCS(obj))
  ```
  where `salt_32B` is an **independent 32-byte CSPRNG salt** (encoded on wire as 64 lowercase hex when transmitted). Issuers MUST generate a fresh, independent 32-byte CSPRNG salt for every committed clause, claim, `majority_commitment`, and `initial_guardian_commitment` — salts MUST NEVER be reused across items.
- **Reference byte vector (`vectors/wire-jcs-and-hashes.json`):**
  For `salt_32B = 000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f` and `obj = {"text":"Room inspection"}` (JCS bytes `7b2274657874223a22526f6f6d20696e7370656374696f6e227d`):
  `commit(salt_32B, obj) = b030a8a82ef79e9d6829f08c2e0bfc74db8b6c259a3b052988027ecc50ffd368` *(verified in `vectors/wire-jcs-and-hashes.json`)*.
- **Disclosure proof:** Presenter supplies `(salt_hex, canonical_JCS(obj))` alongside the containing object. The verifier recomputes `commit(salt_32B, obj)` and requires exact byte equality with the committed digest.
- **Operational boundary:** Losing `salt_32B` permanently forfeits selective disclosure of that item. Salts provide hiding against offline guessing, not encryption of stored plaintext.

---

## 6. Structured Capability and Constraint Algebra

To guarantee decidable, mechanical attenuation (`child <= parent`) across all verifiers while remaining readable for human typed-display on signers, SealLink defines a closed 7-predicate lattice over action arguments (`SL-WIRE-015`, `decided`).

### 6.1 Capability Shape

Each entry in `capabilities[]` (max `64` entries) has:
- `action`: exact lowercase slash-separated leaf (`^[a-z0-9._-]+(/[a-z0-9._-]+)+$`). Exact string equality only; prefixes grant nothing.
- `target`: structured resource identifier (e.g., `mailbox:id/alice:work`). Exact match unless narrowed by profile target rules.
- `where` *(optional, max `32` keys)*: map of `arg_name -> ConstraintPredicate`. Keys combine by implicit logical `AND`. An omitted `where` or empty map `where: {}` represents an unconstrained conjunction (admitting any valid invocation arguments for `action`). For any `action` registered in `registry/actions.json`, every predicate operator used in `where` MUST be listed in that action's `allowed_where_predicates` (`WIRE_CONSTRAINT` otherwise).
- `quotas` *(optional, max `32` entries)*: array of additive stateful counters (`kind, resource, unit, max, window`), strictly separated from stateless `where` predicates. All entries within one capability's `quotas[]` MUST have pairwise distinct `(kind, resource, unit, window)` tuples (`WIRE_CONSTRAINT` on duplicate tuple).
- `extensions` *(reserved)*: MUST NOT be present in v1.0; any presence MUST refuse with `WIRE_CONSTRAINT`.

### 6.2 The Seven Predicates and Conservative Pairwise Attenuation (`SL-WIRE-016`, `decided`)

For an invocation argument value `v` (a missing constrained argument ALWAYS fails with `INVOKE_CONSTRAINT_FAILED`). Array operands of `in` and `not_in` MUST be non-empty, strictly sorted in ascending UTF-16 code-unit order, with no duplicates (`WIRE_CONSTRAINT` otherwise). For `range([min, max])`, `int(min) <= int(max)` MUST hold (`WIRE_CONSTRAINT` otherwise).

| Op | Operand Form | Invocation Match (`arg v`) | Conservative Attenuation (`child <= parent`) |
| --- | --- | --- | --- |
| `eq` | `string \| bool` | `type(v) == type(op)` and `v == op` | `child` is `eq(op)` |
| `in` | sorted unique nonempty array `<= 256` of `string` | `v` is `string` and `v in op` | `child` is `in(S')` with `S' ⊆ op`, OR `eq(x)` (`x` is `string`) with `x in op` |
| `not_in` | sorted unique nonempty array `<= 256` of `string` | `v` is `string` and `v not in op` | `child` is `not_in(S')` with `op ⊆ S'`, OR `in(S')` with `S' ∩ op = ∅`, OR `eq(x)` (`x` is `string`) with `x not in op` |
| `prefix` | nonempty `string` | `v` is `string` and `v.starts_with(op)` | `child` is `prefix(p')` with `p'.starts_with(op)`, OR `eq(x)` / `in(S')` where every element is a `string` starting with `op` |
| `suffix` | nonempty `string` | `v` is `string` and `v.ends_with(op)` | `child` is `suffix(s')` with `s'.ends_with(op)`, OR `eq(x)` / `in(S')` where every element is a `string` ending with `op` |
| `range` | `[uint64_str min, uint64_str max]`, `0 <= min <= max <= 2^64-1` | `v` is canonical `uint64_str` (exact grammar, `<= 2^64-1`, no leading zeros/newlines) or schema-typed `uint53` integer with `min <= int(v) <= max` | `child` is `range([a,b])` with `min <= a <= b <= max`, OR `eq(x)` / `in(S')` where every element is a canonical `uint64_str` with `min <= int(x) <= max` |
| `hash_eq` | `hex64` | `v` is `string` and (`v == op` OR `SHA256(UTF8(v)) == op`) | `child` is `hash_eq(op)` |

> **Conservative comparison semantics:** The table above is intentionally conservative and performs no syntactic rewriting. For example, a parent using `eq("Invoices")` rejects a child using singleton `in(["Invoices"])`; to narrow `eq(x)`, a child MUST emit `eq(x)`.

**Universal Capability Attenuation Rule (`SL-WIRE-017`, `decided`):**
A child capability `C` narrows a parent capability `P` iff:
1. `C.action == P.action` and `C.target == P.target`;
2. For every key `k` present in `P.where`, `k` MUST be present in `C.where` and `C.where[k] <= P.where[k]` per the table above (`C.where` MAY add additional keys not present in `P.where`);
3. For every quota `(kind, resource, unit, window)` present in `P.quotas`, `C.quotas` MUST contain a matching quota with `int(C.max) <= int(P.max)`, and `C.quotas` MUST NOT introduce a quota with an incompatible `window` counting mode.

**Complexity bound:** Pairwise predicate comparison runs in $O(|op|)$ time. Checking a child capability list of length $|C| \le 64$ against a parent template list of length $|P| \le 64$ with at most $|W| \le 32$ `where` keys runs in $O(|C| \cdot |P| \cdot |W| \cdot |op|)$ bounded deterministic time without scripts or external notaries.

---

## 7. Deterministic Wire Validation Pipeline

Every verifier parsing any SealLink object **MUST** execute checks in this exact whole-tree order and return the **first** failure (`SL-WIRE-018`, `decided`):

1. **Pre-parse global size (`<= 1048576` bytes)** (`SL-WIRE-001`) -> `WIRE_SIZE`.
2. **Strict UTF-8 / JSON syntax / lexical depth** (`SL-WIRE-001`, `SL-WIRE-002`): reject UTF-8 BOM, invalid UTF-8, leading/trailing bytes (including ASCII whitespace), non-object root, or unclosed containers (`WIRE_JSON`). Reject container-only nesting depth `> 16` (`WIRE_SIZE`) via iterative lexical scan before recursive decoding. Malformed JSON numeric tokens (leading zeros such as `01`/`-01`, explicit `+1`, `.5`, `1.`) MUST map deterministically to `WIRE_NUMBER` rather than `WIRE_JSON`.
3. **Duplicate object member names** across the entire JSON tree (`SL-WIRE-003`) -> `WIRE_DUPLICATE`.
4. **Whole-tree value / number / string scan (strict precedence across the whole AST):**
   - `a.` Any container depth `> 16` -> `WIRE_SIZE`.
   - `b.` Any disallowed `null` value anywhere in the tree (`SL-WIRE-004`) -> `WIRE_VALUE` (strictly BEFORE `WIRE_NUMBER` and `WIRE_STRING`, so `{"a":"\t","b":null}` MUST return `WIRE_VALUE`).
   - `c.` Any floating-point number, negative integer, or integer `> 9007199254740991` (`SL-WIRE-007`) -> `WIRE_NUMBER`.
   - `d.` Any forbidden string code point (`< U+0020`, `U+007F..U+009F`, or unpaired surrogate) anywhere in keys or values, applying the exact 4-path `x-seallink-allow-lf` allowlist (`SL-WIRE-005`, keyed by root `type` / `payload.type`) -> `WIRE_STRING`.
5. **Restricted RFC 8785 byte-for-byte round-trip** (`SL-WIRE-006`) -> `WIRE_NOT_CANONICAL`.
6. **Registered `type` check** (`SL-WIRE-010`, `registry/object-types.json`) -> `WIRE_TYPE`.
7. **Per-type `max_bytes` check** (`registry/object-types.json`: e.g. `65536` for `seallink-journal-entry/1` and `seallink-manifest/1`, `1048576` for `seallink-members-list/1`) -> `WIRE_SIZE`.
7b. **Optional-module activation gate (`CONFORMANCE.md §1.1`):** If the object's `type` or discriminated sub-kind belongs to a disabled optional v1.0 module (`seallink-session-open/1` -> `bearer-sessions`; `seallink-migration/1`, `seallink-statement/1` with `statement_kind ∈ {"migration-accept", "migration-fence"}`, or `seallink-assent/1` with `target_type = "seallink-migration/1"` -> `service-migration`; `seallink-owner-command/1` with `command = "approve-pii-disclosure"` -> `federated-screening`; `seallink-ticket/1` or `seallink-tier2-name-history/1` -> `artifact-notarization`), refuse uniformly with **`ACTION_UNSUPPORTED`** and zero journal writes (NEVER `WIRE_TYPE`).
8. **Closed Draft 2020-12 JSON Schema & library-independent discriminator resolution** (`SL-WIRE-010`, `SL-WIRE-015..016`):
   - **Discriminator-first `oneOf` / `anyOf` selection:** To eliminate divergence across JSON Schema libraries (Python `jsonschema`, Rust `jsonschema`, Go validators), whenever an instance fails a `oneOf` or `anyOf` schema, verifiers MUST first narrow candidate branches using the protocol's fixed discriminator rules:
     1. *JSON value type* (`string` vs `object`, e.g., `BranchKeySpec`, `RoleKeyOrPolicyPin`, `nostr` field).
     2. *Scalar discriminator property* (`kind`, `template`, `mode`, `op`, `command`, `subject_kind`, `activation_mode`, `action`, `lifecycle`, `statement_kind`, `binding_mode`, `fraud_mode`, `scheme`) matched by `const` / `enum`.
     3. *`DeviceThresholdPolicy` `alg` presence* (omitted -> `bip340` branch; `"p256"` / `"ed25519"` -> matching branch).
     4. *Structural presence discriminators*: `guardian_approvals` vs `signatures`, `guardian_context` vs `signatures`, `parent` vs `issuer`, `executor_ref` vs `executor`, `ward_origin_id` vs `signing_policy`.
     5. *Single-key operator discriminator* for `ConstraintPredicate` (`eq`, `in`, `not_in`, `prefix`, `suffix`, `range`, `hash_eq`).
   - **Leaf-wins error mapping:** Evaluate errors inside the selected branch(es) recursively. A failing leaf node's own `x-seallink-refusal` annotation overrides any enclosing parent annotation (so a malformed pubkey inside `ScriptPolicy` ALWAYS yields `WIRE_KEY`, an out-of-range integer yields `WIRE_INTEGER`, a bad predicate yields `WIRE_CONSTRAINT`, and an unrecognized/unsupported script template yields `CHAIN_SCRIPT_UNSUPPORTED`). A JSON type/form mismatch (`validator == "type"`, e.g. `uint53` vs `uint64_str` per `SL-WIRE-009`) maps to `WIRE_MEMBER` unless enclosed in a `WIRE_CONSTRAINT` subtree.
   - **Fixed refusal precedence:** When multiple schema errors occur simultaneously, select the lowest-rank code in:
     `WIRE_TYPE` -> `WIRE_DUPLICATE` -> `WIRE_MEMBER` -> `WIRE_STRING` -> `WIRE_INTEGER` -> `WIRE_KEY` -> `WIRE_SIGNATURE` -> `WIRE_CONSTRAINT` -> `CHAIN_SCRIPT_UNSUPPORTED`.
   - **Post-schema structural wire invariants** (checked at Step 8):
     - Every `ConstraintPredicate` `in`/`not_in` operand array is strictly sorted ascending in UTF-16 code units with no duplicates, `range` satisfies `int(min) <= int(max)`, and every operator used for a registered standard `action` is listed in `registry/actions.json` `allowed_where_predicates` (`WIRE_CONSTRAINT`).
     - No `Capability.quotas[]` contains duplicate `(kind, resource, unit, window)` tuples (`WIRE_CONSTRAINT`).
     - Every `seallink-receipt/1` with `refusal_code` uses a code registered in `registry/refusal-codes.json` (`WIRE_MEMBER`), and every entry in `settlements[]` satisfies exact integer equality `int(reserved) == int(settled) + int(released)` (`WIRE_INTEGER`).
     - Every `ScriptPolicy` object complies with canonical pair ordering (`a < b`) and disjoint branch x-coordinates (`SPEC-02 §3.1`, `CHAIN_SCRIPT_UNSUPPORTED`).
9. **Public key syntax, curve-point & embedded `ThresholdPolicy` validation** (`SL-WIRE-012`): validate ALL key fields and ALL embedded `ThresholdPolicy` / `DeviceThresholdPolicy` objects (`1 <= m <= len(pks) <= 32`, strictly sorted ascending unique `pks`) across the entire typed document — even if unused in the current signature subset — skipping open opaque subtrees (`Credential.claims` and `Invocation.arguments`) whose member names are domain-defined. Invalid keys or curve points refuse with `WIRE_KEY`; malformed embedded `ThresholdPolicy` (`m > len(pks)` or unsorted/duplicate `pks`) refuses with `WIRE_SIGNATURE`.
10. **Cryptographic signature verification, strictly ascending `sigs[].pk` and `guardian_approvals[].slot` ordering, and `SignatureSet` threshold check** (`SL-WIRE-013`) -> `WIRE_SIGNATURE`.

---

## 8. Security Considerations

- **No blind digest signing:** Signing services MUST parse the canonical object, validate `type`, display human-readable fields (for presence-gated keys), and compute the tagged digest internally — never sign an opaque caller-supplied 32-byte digest.
- **No signature malleability as replay:** `id = SHA256(payload_bytes)` excludes `signatures`, ensuring re-signing the same payload with fresh randomness or a different valid subset of an `m-of-n` `SignatureSet` never produces a new grant ID, contract ID, or invocation deduplication key.
- **No `null` ambiguity:** Banning `null` eliminates parser divergence between absent optional fields and `null`-valued fields.
- **Fail-closed extensions:** Any unrecognized `type`, predicate operator, or populated `extensions` field refuses unconditionally.
- **Policy binding:** Because `signatures.policy` sits outside `payload_bytes`, verifiers MUST always compare `signatures.policy` against an independently derived expected policy (`SL-WIRE-013` item 4).

---

## 9. References

- **Normative:** [RFC2119], [RFC8174], [RFC8259], [RFC8785], [RFC8032], [BIP-340], [SEC1], [JSON-SCHEMA-2020-12].
- **Informative:** [RFC8448].

---

### `SPEC-002` — SPEC-02: Abstract ChainView, Namecoin 520-Byte Anchors & 6-Block Finality

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `2` · **Revision:** `rev_3zs6jknm5eym4myymclcowaa5u`
- **Grounded On Premises:** `SPEC-001`, `AXIOM-001`
- **Supports Downstream:** `SPEC-003`, `REG-001`

# SPEC-02: Ledger Interface, Namecoin Binding, ScriptPolicy, Merkle Batching, and UTXO Seals

- **Version:** `1.0.0-draft.12`
- **Status:** `draft` (normative rules `decided` except provisional freshness constants and Tier 2 profile marked `open` in `OPEN-QUESTIONS.md`)
- **Evidence / Maturity:** `vectors` (`vectors/ledger-scripts-and-opreturn.json`, `vectors/refusal-coverage-matrix.json`; two-node P2A regtest proof in `conformance/p2a-regtest/`)
- **Registries:** `registry/opreturn-actions.json`, `registry/refusal-codes.json`
- **Schemas:** `schemas/common.schema.json`

---

## 1. Abstract Ledger Interface (`ChainView`)

Core SealLink semantics (`SPEC-03` through `SPEC-07`) depend solely on an abstract ledger interface (`ChainView`) satisfied by any public ledger providing eight primitives (`SL-LDGR-001`, `decided`):

1. **Globally unique names** owned by an authenticated script/policy.
2. **Totally ordered name updates** forming an auditable history chain from initial registration.
3. **Name liveness / expiry rules** deterministically evaluable at any block height.
4. **Compact name-attached value** sufficient for role keys/policy pins and one manifest SHA-256 head.
5. **Single-spend transaction outputs (UTXOs)** powering revocable seals, single-use seals, row coins, stop coins, status spines, and guardian slots.
6. **Compact arbitrary data commitments** (`OP_RETURN` or equivalent) anchored to block height.
7. **Script-agnostic output control** supporting single-key and `m-of-n` threshold policies without changing ledger consensus.
8. **Verifiable chain tip, block height, and median block time.**

### 1.1 Verifier Conformance Tiers (`SL-LDGR-002`, `decided` Tier 1 / `open` Tier 2)

| Tier | Architecture | Cryptographic Guarantees & Honest Boundaries | Permitted Use |
| --- | --- | --- | --- |
| **Tier 1 (Full-Node Verifier)** | Verifier reads its own locally controlled, read-only, tx-indexed full node (`txindex=1`, plus `namehistory=1` or equivalent historical registration archive), cross-checked against `>= 1` independent comparison node. | Full cryptographic verification of current and historical registration lineages (addressable independently by pinned `registration` outpoint even after expiry and re-registration of the same spelling), anchor inclusion, and **absence of spends or name updates in the active chain and its locally observed mempool**. Does not guarantee instant observation of unpropagated network transactions. | **Normative default; REQUIRED** for all effect executors (mail hosts, agent runtimes, wallets, locks, notaries). |
| **Tier 2 (Light / Proof-Bundle Verifier)** | PoW block header chain + Merkle transaction inclusion proofs + cross-query of `k >= 2` independent UTXO/name servers. | **Proves:** transaction inclusion, signatures, and already-observed spends. **Cannot cryptographically prove on Namecoin/Bitcoin** (no UTXO state root in block headers) that servers did not withhold a newer seal spend or name update, nor observe mempool spends. Security rests on at least 1 honest, non-eclipsed source among `k`. | `open` (deferred to a post-v1.0 profile; see `OPEN-QUESTIONS.md`). |

---

## 2. Namecoin Binding Profile v1

### 2.1 Chain Pins and Consensus Facts (`SL-LDGR-003`, `decided`)

- **Networks:**
  - `main`: genesis `000000000062b72c5e2ceb45fbc8587e807c155b0da735e6483dfba2f0a9c770`, name expiry `D = 36000` blocks, SegWit ([BIP-141]) and CSV ([BIP-112]) activated at height `475000`, Taproot inactive.
  - `regtest`: verifier-configured genesis hash, name expiry `D = 30` blocks, SegWit active from genesis and CSV ([BIP-112]) active from height `1` (matching Namecoin Core `nc28.0` consensus parameters).
- No other network identifier is valid in SealLink v1.0 (`schemas/common.schema.json#/$defs/Network` closes `network` to `"main" | "regtest"`). A verifier MUST explicitly pin `network` and `genesis` in local configuration and refuse any node reporting a mismatch (`CHAIN_MISMATCH`).
- **Name value byte limit:** Namecoin consensus (`nc28.0` `MAX_VALUE_LENGTH`) allows `1023` bytes, while Namecoin Core wallet UI enforces `MAX_VALUE_LENGTH_UI = 520` bytes. SealLink fixes **`520` bytes** as its protocol limit (`SPEC-03`) for universal wallet compatibility.
- **Name registration:** Two-step flow (`OP_NAME_NEW` committing salted `HASH160(rand || name)`, followed `>= 12` blocks later by `OP_NAME_FIRSTUPDATE` revealing name and initial value, locking `0.01 NMC`). A name is live at tip height `H` iff its latest name operation confirmed at height `h` satisfies `H < h + D` (`NAME_EXPIRED` otherwise).
- **Read-only node route:** Verifier node credentials MUST NOT expose wallet or transaction-submission RPCs (e.g., restricted via `rpcwhitelist`).

### 2.2 Normative `ChainView` Snapshot Fields and Fail-Closed Defaults (`SL-LDGR-015`, `decided`)

To ensure deterministic cross-language verification between Rust, Go, and reference implementations, every chain adapter populating an immutable `ChainView` snapshot MUST supply the following exact fields and units (omitted or malformed fields fail closed as indicated):

| Field | Type & Unit | Fail-Closed Requirement |
| --- | --- | --- |
| `network`, `genesis` | `string` (`"main" \| "regtest"`), `hex64` | MUST match local verifier config AND the reading node's `getblockchaininfo()["chain"]` (`CHAIN_MISMATCH` / `CHAIN_UNHEALTHY`). |
| `tip_height`, `tip_hash`, `tip_header_time` | `uint53` blocks, `hex64`, `uint53` Unix seconds | Active tip block height, hash, and header timestamp. |
| `tip_median_time_past` | `uint53` Unix seconds (BIP-113 `mediantime`) | REQUIRED for evaluating any ward origin with `majority_commitment` (`GUARDIAN_TIME_BOUNDARY` if omitted). |
| `best_header_height`, `in_ibd`, `txindex`, `node_reachable` | `uint53`, `bool`, `bool`, `bool` | ALL four fields are REQUIRED (omitted or non-conforming type fails closed `CHAIN_UNHEALTHY`). MUST satisfy `node_reachable == true`, `in_ibd == false`, `txindex == true` (verified via `getindexinfo`), and `best_header_height - tip_height <= LAG` where `LAG` and future bound `S` are owned strictly by local verifier configuration (never overridden by untrusted snapshot fields). |
| `now`, `tip_first_sight`, `clock_watermark` | `uint53` Unix seconds | ALL three fields are REQUIRED (`CHAIN_CLOCK_ERROR` if omitted). `now < clock_watermark` refuses `CHAIN_CLOCK_ERROR`; `tip_header_time - now > S` refuses `CHAIN_CLOCK_ERROR`; `tip_first_sight` records durable first observation of `tip_hash`. |
| `observation_bracket` *(+ optional `rebracket_tip`)* | `{consistent: bool, start: {hash, height}, end: {hash, height}}` | REQUIRED by default (`require_observation_bracket = true`); checked BEFORE peer comparison and downstream stages. Missing bracket, `consistent != true`, `start != end`, or `start != (tip_hash, tip_height)` ALWAYS refuses `CHAIN_OBSERVATION_VOID` (even if `rebracket_tip` is present; when `rebracket_tip` is present it MUST additionally match `(tip_hash, tip_height)`). During `pre_effect_recheck`, `consistent` MUST remain `prev_consistent && (recheck_start == recheck_end)` (a voided bracket MUST NEVER be resurrected). |
| `comparison_peers` | array of `{id, healthy, height, hash_at_tip}` (`schemas/common.schema.json#/$defs/ChainViewComparisonPeer`) | REQUIRED (`CHAIN_UNHEALTHY` if omitted or empty). At least one peer with `healthy == true`, valid `uint53` `height`, and 64-hex `hash_at_tip` is required (`CHAIN_UNHEALTHY`); any healthy peer with `height > tip_height` or `hash_at_tip != tip_hash` vetoes (`CHAIN_NODE_DISAGREEMENT`). |
| `txs`, `blocks`, `block_times` | closed `ChainViewTx` maps (`schemas/common.schema.json#/$defs/ChainViewTx`); `blocks` maps `block_hash -> height`; `block_times` maps `height_str -> uint53` BIP-113 `mediantime` | Every confirmed tx MUST carry `confirmed_height` (`uint53`, omitted — NEVER `null` — on unconfirmed mempool txs), verify `confirmations >= 1` and `blocks[block_hash] == confirmed_height`, and carry closed `inputs[]` (`ChainViewInput`) and `outputs` (`ChainViewOutput`, with optional `value_sat: uint53` and `absent_from_utxo?: bool`; `ChainViewOpReturn` requires `value_sat: uint53`). `block_times` records strictly verified BIP-113 `mediantime` (adapters MUST NEVER substitute ordinary `header.time` when `mediantime` is unavailable, MUST copy confirmed `block_time` values from `name_registrations` into `block_times`, and MUST fetch `getblockhash(h_rec + delay_blocks)` -> `mediantime` inside the same observation bracket for every pending/promoted `0x0c` deadline `<= tip_height` so quiet maturity blocks remain verifiable on cold nodes). `gettxout` responses MUST be strictly `null` (absent) or a valid object with `scriptPubKey` and `confirmations` — transient `gettxout` RPC errors or malformed responses MUST fail closed `CHAIN_UNHEALTHY` with zero closures written (NEVER treated as `absent_from_utxo`). |
| `names`, `name_registrations` | closed `ChainViewLineage` records (`schemas/common.schema.json#/$defs/ChainViewLineage`) keyed by `name` -> `{registration, history_truncated, first_error_height?, updates, mempool_updates?}` | Each lineage records ordered confirmed updates (`ChainViewNameUpdate`: `txid, vout, op, confirmed_height, block_time?` [BIP-113 `mediantime`], `output_script_hex, owner_policy, prev_input?, opreturn_hex? / opreturns?`), per-registration `history_truncated: bool`, optional `first_error_height` (`uint53`, recording the earliest height where an unparseable/non-SegWit update corrupted that lineage — never masking `history_truncated` during `resolve_name` because independent re-registrations are separated into distinct `name_registrations[name][]` lineages), and optional `mempool_updates[]` (`ChainViewMempoolUpdate`: locally observed mempool `OP_NAME_UPDATE` spends of that registration; any unparseable or unfetchable mempool spend MUST set `unparseable: true`, failing closed with retryable `NAME_HISTORY_UNAVAILABLE` without writing a permanent role closure). Namecoin Core `nc28.0` RPC error codes `-1` / `-4` with missing-name message map to absent name (`NAME_NOT_FOUND`); any other `name_history` RPC error (including `-32601 Method not found` on nodes without `namehistory=1`) or unparseable history entry sets `history_truncated = true` and fails closed (`NAME_HISTORY_UNAVAILABLE` / `CHAIN_SCRIPT_UNSUPPORTED`). |

---

## 3. Unified `ScriptPolicy` (On-Chain Ownership and Seal Scripts)

SealLink uses one deterministic **`ScriptPolicy`** primitive covering **name ownership**, **contract termination seals**, **guardianship slots**, **status/roster spines**, and **single-use seals**.

### 3.1 Supported Templates, Canonical Pair Ordering, and `BranchKeySpec` (`SL-LDGR-004`, `decided`)

Every `ScriptPolicy` deterministically compiles to an exact native SegWit v0 trailing `scriptPubKey` (`P2WPKH` 22 bytes or `P2WSH` 34 bytes). All compressed secp256k1 keys MUST be valid points on the curve (`WIRE_KEY` otherwise).

- **Strict canonical input order & distinct x-coordinates:** Within `multisig.pks[]`, `BranchKeySpec.pks[]`, and ALL unordered key pairs `(a, b)` (`either_of_2`, `both_of_2`, and `(a, b)` in `arbiter_or_both`), inputs MUST be supplied in **strict ascending canonical order** (`a < b` as lowercase hex for single keys, or `canonical_JCS(a) < canonical_JCS(b)` when either side is a `BranchKeySpec` object). Furthermore, all compressed secp256k1 keys appearing across any distinct keys or roles within the same `ScriptPolicy` MUST have **pairwise distinct 32-byte x-coordinates** (rejecting duplicate keys and `02X`/`03X` negated-point pairs with `CHAIN_SCRIPT_UNSUPPORTED`).
- **On-chain vs. off-chain policy identity:**
  1. *On-chain UTXO matching* compares the compiled trailing `scriptPubKey` byte-for-byte against the ledger output script.
  2. *Off-chain policy equality* (e.g., `NamePin.owner_policy` equality, `ThresholdPolicy` equality, and `ScriptPolicy` comparisons across pins) verifies compilation and compares exact **canonical JCS bytes** (`SPEC-01 §1`). Because every supported `ScriptPolicy` template enforces a unique canonical input representation (`a < b`, sorted `pks[]`, no `1-of-1` object form), canonical JCS equality is unambiguous and unique per policy.
- **Relative locktime `<D>`:** Uses minimal Bitcoin Script `CScriptNum` encoding (`1 <= D <= 52560`, BIP-68 block-based relative locktime with bit 22 cleared: `1..16` MUST compile to single-byte `OP_1`..`OP_16` `0x51..0x60`; `D >= 17` uses minimal little-endian signed push).
- **Contract seal restriction:** `Contract.termination.seal.script_policy` MUST use `ContractSealScriptPolicy` (closed in `schemas/contract.schema.json` to `key`, `multisig`, `either_of_2`, `both_of_2`, or `arbiter_or_both`; `single_use_1_of_2` and `guardian_slot_pending` are forbidden on contract seals).

**Institutional `BranchKeySpec` (single key OR compact `m-of-n`):** To allow institutional roles (`disposer`, `arbiter`, `challenger`, and the `arbiter` branch of `arbiter_or_both`) to use either a single key / threshold-ECDSA MPC signer OR a native offline PSBT `m-of-n` multisig without inflating single-key scripts, those branch slots accept a **`BranchKeySpec`**:
- Either a single `CompressedPubkey66` string `pk` -> `clause(pk) = <pk> OP_CHECKSIG`, `clause_verify(pk) = <pk> OP_CHECKSIGVERIFY`;
- Or a compact native multisig object `{"m": k, "pks": [p_1, ..., p_n]}` with `2 <= n <= 5`, `1 <= k <= n`, strictly ascending `CompressedPubkey66` keys with distinct x-coordinates (`1-of-1` object form is FORBIDDEN to guarantee a single canonical encoding) -> `clause(spec) = OP_k <p_1> ... <p_n> OP_n OP_CHECKMULTISIG`, `clause_verify(spec) = OP_k <p_1> ... <p_n> OP_n OP_CHECKMULTISIGVERIFY`.

| `kind` / `template` | Compilation to Output `scriptPubKey` | Primary Use |
| --- | --- | --- |
| `{"kind":"key","pk":"<66hex>"}` | `P2WPKH` (22B): `OP_0 PUSH20 HASH160(pk)`. Spent with ECDSA. *(Namecoin `P2WPKH` validates strictly ECDSA, never BIP-340 Schnorr / FROST; any single-key threshold custody MUST use qualified threshold ECDSA.)* | Individual actor name, ordinary revocable grant seal, row coin, stop coin, disposable revoke seal. |
| `{"kind":"multisig","m":k,"pks":[...]}` | `P2WSH` (34B): `OP_0 PUSH32 SHA256(witnessScript)`, where `witnessScript = OP_k <pk_1> ... <pk_n> OP_n OP_CHECKMULTISIG`, `1 <= k <= n <= 15`. | Child name (`2-of-3`), organization name (`3-of-5`), multi-guardian agent name (`2-of-3`), signed via `namepsbt`. |
| `{"kind":"branch","template":"either_of_2","keys":{"a","b"}}` | `P2WSH` (34B), requiring `a < b` (single-key hex or `canonical_JCS`). If `a` and `b` are single keys: `OP_1 <a> <b> OP_2 OP_CHECKMULTISIG` (71B). If either is an `m-of-n` `BranchKeySpec`: `OP_IF <clause(a)> OP_ELSE <clause(b)> OP_ENDIF`. | Contract seal (`either_party`); active guardian slot (`guardian OR disposer`); `status_seal`. |
| `{"kind":"branch","template":"both_of_2","keys":{"a","b"}}` | `P2WSH` (34B), requiring `a < b` (single-key hex or `canonical_JCS`). If `a` and `b` are single keys: `OP_2 <a> <b> OP_2 OP_CHECKMULTISIG` (71B). If either is an `m-of-n` `BranchKeySpec`: `<clause_verify(a)> <clause(b)>`. | Contract seal (`both_together`); on-chain 2-party assent; vacant guardian slot (`disposer AND arbiter`); `roster_seal`; `recovery_seal`. |
| `{"kind":"branch","template":"arbiter_or_both","keys":{"a","b","arbiter"}}` | `P2WSH` (34B), requiring `a < b` (`a, b` single keys; `arbiter` is `BranchKeySpec`, all x-coords pairwise disjoint): `OP_IF OP_2 <a> <b> OP_2 OP_CHECKMULTISIG OP_ELSE <clause(arbiter)> OP_ENDIF`. | Contract seal (`arbiter` termination branch `0` or mutual termination branch `1`). |
| `{"kind":"branch","template":"single_use_1_of_2","keys":{"issuer","grantee"}}` | `P2WSH` (34B): `OP_IF <issuer> OP_CHECKSIG OP_ELSE <grantee> OP_CHECKSIG OP_ENDIF` (`issuer, grantee` single keys with distinct x-coordinates; witness selector evaluated via Bitcoin Script `CastToBool`: non-empty truthy `0x01` = issuer revoke; empty `""` = grantee use). | Single-use UTXO grant seal (unambiguous branch attribution). |
| `{"kind":"branch","template":"guardian_slot_pending","keys":{"disposer","challenger","guardian"},"delay_blocks":D}` | `P2WSH` (34B): `OP_IF <clause(disposer)> OP_ELSE OP_IF <clause(challenger)> OP_ELSE <D> OP_CHECKSEQUENCEVERIFY OP_DROP <guardian> OP_CHECKSIG OP_ENDIF OP_ENDIF` (`disposer, challenger` are `BranchKeySpec`; `guardian` is a single key; all x-coords pairwise disjoint; witness selectors evaluated via Bitcoin Script `CastToBool`). | Stage 1 pending guardian slot: disposer or challenger MAY veto during delay `D`; after `D` blocks, guardian spends to Stage 2 active `either_of_2(guardian, disposer)` (`SPEC-04 §3.3`), permanently terminating challenger veto. |

#### Normative Witness Stack Layouts (Bottom-to-Top, BIP-141)

For every `m-of-n` `OP_CHECKMULTISIG` / `OP_CHECKMULTISIGVERIFY` clause (`multisig` or `m-of-n` `BranchKeySpec`), BIP-141 `NULLDUMMY` REQUIRES a leading empty byte vector `""` (`OP_0` dummy) immediately below the `m` DER+`SIGHASH_ALL` signatures (`sigs_of(spec)` denotes `[sig]` for a single key, or `["", sig_1, ..., sig_m]` for an `m-of-n` `BranchKeySpec`):

| Template & Branch | Exact Witness Stack (Bottom -> Top) | Sequence / Notes |
| --- | --- | --- |
| `key` (`P2WPKH`) | `[sig, pk]` | `sig` ends with `0x01` (`SIGHASH_ALL`) |
| `multisig` (`P2WSH`) | `["", sig_1, ..., sig_k, witnessScript]` | Signatures ordered matching ascending `pks[]` |
| `either_of_2` (single keys) | `["", sig, witnessScript]` | `OP_1 <a> <b> OP_2 OP_CHECKMULTISIG` |
| `either_of_2` (`BranchKeySpec`, branch `a` / `b`) | `[...sigs_of(a), "01", witnessScript]` / `[...sigs_of(b), "", witnessScript]` | Truthy `"01"` selects `a`; empty `""` selects `b` |
| `both_of_2` (single keys) | `["", sig_a, sig_b, witnessScript]` | `sig_a` before `sig_b` matching `a < b` |
| `both_of_2` (`BranchKeySpec`) | `[...sigs_of(b), ...sigs_of(a), witnessScript]` | `<clause_verify(a)>` consumes top first, then `<clause(b)>` |
| `arbiter_or_both` (both / arbiter) | `["", sig_a, sig_b, "01", witnessScript]` / `[...sigs_of(arbiter), "", witnessScript]` | Branch `1` = both parties; branch `0` = arbiter |
| `single_use_1_of_2` (issuer / grantee) | `[sig_issuer, "01", witnessScript]` / `[sig_grantee, "", witnessScript]` | Branch `1` = revoke; branch `0` = grantee use + `0x11` |
| `guardian_slot_pending` (disposer / challenger / CSV guardian) | `[...sigs_of(disposer), "01", witnessScript]` / `[...sigs_of(challenger), "01", "", witnessScript]` / `[sig_guardian, "", "", witnessScript]` | CSV guardian branch MUST have exact 4-item witness with `wit[-1] == witnessScript`, `CastToBool(wit[-2]) == false`, `CastToBool(wit[-3]) == false`, `sig_guardian` ending in `0x01`, AND BIP-68 input `sequence` with bit 31 & bit 22 cleared and `(sequence & 0xffff) >= delay_blocks` |

> **Namecoin Core `nc28.0` compatibility note:** In `src/script/solver.cpp:146-148`, Namecoin strips the `OP_NAME_*` prefix before evaluating `WITNESS_V0_SCRIPTHASH` (`IsWitnessProgram(true, ...)`), so native `P2WSH` name outputs pass standard relay policy up to 3,600-byte witness scripts and 100 stack items. Even a worst-case `guardian_slot_pending` with 5-of-5 `disposer` and 5-of-5 `challenger` compiles to under 400 bytes.

### 3.2 Name Output Prefix Grammars and Pre-Spend Verification (`SL-LDGR-005`, `decided`)

1. **Exact Namecoin name script grammars:** A Namecoin name output `scriptPubKey` MUST match one of the three exact prefix forms followed immediately by a trailing native SegWit `scriptPubKey` (`P2WPKH` 22 bytes or `P2WSH` 34 bytes; legacy `P2PKH` is NOT supported):

| Operation | Opcode | Exact Prefix Before Trailing `scriptPubKey` |
| --- | :-: | --- |
| `NAME_NEW` | `0x51` (`OP_NAME_NEW`) | `OP_NAME_NEW <20B_hash> OP_2DROP <scriptPubKey>` |
| `NAME_FIRSTUPDATE` | `0x52` (`OP_NAME_FIRSTUPDATE`) | `OP_NAME_FIRSTUPDATE <name> <rand> <value> OP_2DROP OP_2DROP <scriptPubKey>` |
| `NAME_UPDATE` | `0x53` (`OP_NAME_UPDATE`) | `OP_NAME_UPDATE <name> <value> OP_2DROP OP_DROP <scriptPubKey>` |

   - **Namecoin `nc28.0` data-push rule:** Inside Namecoin name prefixes (`src/script/names.cpp`), an empty value MUST be pushed as `OP_0` (`0x00`), any 1-byte argument (including `0x01..0x10` and `0x81`) MUST be pushed as a direct 1-byte data push (`0x01 <byte>`, NOT `OP_1..OP_16` / `OP_1NEGATE`), and multi-byte arguments MUST use minimal `0x02..0x4b`, `OP_PUSHDATA1` (`0x4c` for 76..255B), or `OP_PUSHDATA2` (`0x4d` for 256..520B).
   - **Fail-closed history parsing:** Any output violating these exact prefix and cleanup opcodes, or any unparseable/unfetched name operation encountered during history traversal, MUST refuse (`CHAIN_SCRIPT_UNSUPPORTED` or `NAME_HISTORY_UNAVAILABLE`). A verifier or chain adapter MUST NEVER silently drop an unparseable history transaction.
2. **Pre-spend verification:** Because an unspent `P2WSH` output exposes only `OP_0 PUSH32 SHA256(witnessScript)` on chain, any pin, contract, manifest, or origin naming an output MUST include its complete `ScriptPolicy`. The verifier compiles `ScriptPolicy` to the exact trailing `scriptPubKey` (`22` bytes for `key`, `34` bytes for `multisig` and `branch`) and requires byte-for-byte equality with the trailing `scriptPubKey` extracted from the on-chain output. Mismatch or unknown template MUST refuse with `CHAIN_SCRIPT_UNSUPPORTED` (non-closing; never inferred as a transfer).
3. **No covenant renewal-only branch (`SL-LDGR-006`, `decided`):** Unmodified Namecoin lacks output covenants (`OP_CTV`). Any spending branch in a name's `ScriptPolicy` can technically transfer the name to another script. Deployments MUST NOT add a low-threshold "renewal-only" branch to a name output; renewals MUST use the name's full `ScriptPolicy` threshold.

### 3.3 Author / Writer Verification and Mempool Name Updates (`SL-LDGR-007`, `decided`)

Receiving a name output proves neither authorship nor consent. To prove a name value or ownership transfer was **authored** by `owner_policy`:
1. The spent previous name input's trailing `scriptPubKey` MUST equal `compile(owner_policy)`, and the spending witness MUST satisfy `owner_policy` (verified via witness script hash and pubkeys for `P2WSH`, or pubkey hash for `P2WPKH`);
2. Every authorizing ECDSA signature in that input's witness MUST end with strict sighash byte **`0x01` (`SIGHASH_ALL`, without `ANYONECANPAY`)**, committing to every output (including the new name value, any transferred destination script, and any `OP_RETURN` break or cancel frame);
3. For a newly registered name whose `OP_NAME_FIRSTUPDATE` was signed by a funding wallet, the pinned `owner_policy` MUST sign one subsequent `OP_NAME_UPDATE` of its own before that value is treated as owner-authored (`NAME_WRITER_UNVERIFIED` otherwise);
4. **Mempool `OP_NAME_UPDATE` acceleration:** Tier 1 verifiers inspect locally observed mempool transactions spending the current active name output. A valid owner-authored (`SIGHASH_ALL`) mempool `OP_NAME_UPDATE` that changes or removes `link.grant` immediately accelerates revocation locally (`NAME_ROLE_CHANGED`), whereas new grants, manifest advances, and recoveries take effect only once confirmed on the active chain.

### 3.4 Normative Bitcoin / Namecoin Script Constants

| Constant | Hex / Value | Role |
| --- | --- | --- |
| `OP_0` / `OP_1..OP_16` | `0x00` / `0x51..0x60` | Empty push, multisig thresholds, minimal `CScriptNum` `1..16` |
| `OP_IF` / `OP_ELSE` / `OP_ENDIF` | `0x63` / `0x67` / `0x68` | Branch templates (`either_of_2` multisig, `arbiter_or_both`, `single_use_1_of_2`, `guardian_slot_pending`) |
| `OP_RETURN` | `0x6a` | Framed `SLNK` commitment output (single zero-value output per anchor tx) |
| `OP_2DROP` / `OP_DROP` | `0x6d` / `0x75` | Namecoin prefix cleanup & `OP_CHECKSEQUENCEVERIFY` stack cleanup |
| `OP_CHECKSIG` / `OP_CHECKSIGVERIFY` | `0xac` / `0xad` | Single-key signature check (`clause` / `clause_verify`) |
| `OP_CHECKMULTISIG` / `OP_CHECKMULTISIGVERIFY` | `0xae` / `0xaf` | `m-of-n` multisig check (`clause` / `clause_verify`) |
| `OP_CHECKSEQUENCEVERIFY` | `0xb2` | Relative block locktime (`BIP-112`, bit 22 cleared, `1 <= D <= 52560`, `nVersion >= 2`) |
| `OP_NAME_NEW` / `FIRSTUPDATE` / `UPDATE` | `0x51` / `0x52` / `0x53` | Namecoin name prefix opcodes (`src/script/names.cpp`) |
| `SIGHASH_ALL` | `0x01` | Required final byte of every authorizing ECDSA signature |
| `P2WPKH` / `P2WSH` / `P2A` | `00 14 <20B>` / `00 20 <32B>` / `51 02 4e73` | SegWit v0 outputs (22B, 34B) and TRUC v3 CPFP anchor output (4B, dust `240` base units) |

---

## 4. Observation, Multi-Node Freshness, and Risk Cutoffs

Every chain-dependent decision executes inside one **consistent observation** (`SL-LDGR-008`, `decided` algorithm & `K = 432` / `open` provisional constants `LAG`, `S` tracked in `OPEN-QUESTIONS.md`):

1. **Snapshot bracket (checked first):** Read tip `(hash_0, height_0)` on the reading node before all queries, and `(hash_1, height_1)` after. If `(hash_0, height_0) != (hash_1, height_1)`, discard the observation with `CHAIN_OBSERVATION_VOID` **before** evaluating comparison peers or downstream admission steps (no closure written, except any validated seal spend already witnessed).
2. **Active-chain authenticity & multi-node health:** Reading node MUST be synced (`!IBD`, real `txindex=1` verified via `getindexinfo` or equivalent, `best_header - tip <= LAG`, provisional `LAG = 1`; else `CHAIN_UNHEALTHY`). Every confirmed transaction and block hash (`recent_block`, anchor tx, seal tx, name history tx) MUST be verified on the active chain (`confirmations >= 1` AND `getblockhash(block_height) == block_hash`); unverified presenter hints MUST NEVER be treated as confirmed spends or chain facts. Verifier MUST cross-check `(hash_0, height_0)` against `>= 1` independent healthy comparison node (distinct operator source, querying `getblockhash(height_0)` on each healthy peer); if zero healthy comparison nodes are configured or reachable, refuse `CHAIN_UNHEALTHY`. If *any* healthy comparison node reports a different hash at `height_0` or a higher height than `height_0`, refuse `CHAIN_NODE_DISAGREEMENT` (a single disagreeing healthy peer vetoes).
3. **Dual tip-age freshness:** Verifier maintains a durable monotonic UTC clock watermark (clock regression -> `CHAIN_CLOCK_ERROR`; on `network = "main"`, operational wall-clock mode is MANDATORY and deterministic test-clock overrides are FORBIDDEN) and rejects headers with `header_time - now > S` (provisional `S = 600s`). Verifier durably records `first_sight_time` on first observation of each block hash using atomic transactional read-modify-write merging (`min(first_sight_time)`, `max(clock_watermark)`):
   ```text
   tip_age = max(now - header_time, now - first_sight_time)
   ```
   Risk cutoffs:
   - **Class 1 (money, irreversible effects, custody/guardian transitions, issuance):** `tip_age <= 3600s` (60 min; default if unstated).
   - **Class 2 (other privileged/read-only actions):** `tip_age <= 5400s` (90 min).
   Exceeding cutoff refuses `CHAIN_TIP_STALE`.
4. **Recency & confirmation depth:** Grant `recent_block` `R` MUST lie on the active chain (`getblockhash(R.height) == R.hash`); anchor height `A` MUST satisfy `R < A <= R + K` (`K = 432` blocks, ~72h on Namecoin; else `CHAIN_RECENCY_INVALID`). Confirmation depth is `H - h + 1`, requiring `>= max(signed_min_depth, operator_floor)` where `signed_min_depth` is `grant.min_depth` (default `1` if omitted) (`CHAIN_DEPTH_INSUFFICIENT`).
5. **Pre-effect recheck:** Immediately before reserving or executing an irreversible effect, the executor MUST execute a bounded `pre_effect_recheck` that:
   - preserves the initial observation snapshot for auditability;
   - advances to one unified decision clock `now_recheck >= now_initial` applied consistently to BOTH invocation expiry (`expires_at`) and refreshed `tip_age`;
   - re-verifies node sync/lag (`!IBD`, `best_header - tip <= LAG`), comparison peers, all relevant name outputs (including mempool `OP_NAME_UPDATE`), and all active seals (including mempool spends);
   - closes the recheck bracket with a second tip read AFTER all refreshed queries and preserves `consistent = prev_consistent && (recheck_open == recheck_close)` (so a previously voided snapshot is NEVER resurrected, and any tip move mid-recheck refuses `CHAIN_OBSERVATION_VOID`); and
   - persists updated operational watermark / `first_sight` records via atomic transactional read-modify-write merge.

---

## 5. Witness Profile (`W`), `SLNK` `OP_RETURN` Framing, and Merkle Batching (`0x02`)

### 5.1 Witness Construction Profile (`W`) (`SL-LDGR-009`, `decided`)

- **Every input** of a seal-creation transaction `T` and an anchoring transaction `A` MUST be non-empty and native SegWit v0 (`P2WPKH` or `P2WSH`) with empty `scriptSig` and strict `SIGHASH_ALL` (`0x01`) on all signatures (`CHAIN_TX_CONSTRUCTION`).
- **Exact linkage output:**
  - For **every** individual grant anchor (`0x01`) — both root grants AND depth-2 child grants — when `A` anchors a grant whose seal was created in `T` at `seal_vout`, `T` MUST create a native SegWit linkage output at `vout = seal_vout + 1`, and `A` MUST spend exact prevout `(seal_txid, seal_vout + 1)` (never spending the seal). For a depth-2 child grant, `A` therefore spends **both** the parent's delegation `row_coin` AND the child's own `(child_seal_txid, child_seal_vout + 1)` linkage output.
  - For a Merkle batch anchor (`0x02`), **root grants ONLY** are permitted (depth-2 child grants spending a delegation row coin MUST use individual `0x01` anchors so row-coin linkage is unambiguous; `CHAIN_FRAME_INVALID` otherwise). Every root grant leaf `i` in a `0x02` batch MUST have its seal-creation tx `T_i` create linkage output `(seal_txid_i, seal_vout_i + 1)` spent directly by an input of `A`.
  - Only the linkage output(s) (and for a depth-2 child grant, the parent's confirmed `row_coin`) may be spent together with `T`; all other funding inputs of `A` MUST be confirmed at a block height strictly `< anchor_height` (`CHAIN_TX_CONSTRUCTION`). `T` and `A` MAY confirm in the same block.
- **Legacy profile (`L`):** Reserved solely for future non-SegWit UTXO chains; refused on Namecoin (`CHAIN_TX_CONSTRUCTION`).

### 5.2 Framed `OP_RETURN` Format (`SLNK`) (`SL-LDGR-010`, `decided`)

Every SealLink on-chain commitment uses **exactly one** zero-value (`value == 0`) `SLNK` `OP_RETURN` output per anchoring transaction (`CHAIN_FRAME_INVALID` if missing, duplicated, non-zero value, reserved `0x06`, malformed, or carrying a `loc_type` outside the action's normative `allowed_locators` in `registry/opreturn-actions.json`):

```text
OP_RETURN (0x6a)  PUSH5 (0x05)  "SLNK" (53 4c 4e 4b)  <action:1B>  <PUSH_N>  <payload:N bytes>
```

Standard payload (`N = 34` for `loc_type = 0x00`, total script **42 bytes**; `N = 66` for `loc_type = 0x01 | 0x02 | 0x05`, total script **74 bytes** — strictly below the 83-byte standard relay limit):

```text
<version:1B = 0x01> || <commitment:32B> || <loc_type:1B> || [pointer:0B|32B]
```

Exception — Action `0x0b` (`KEY_COMPROMISE_BREAK`, total script **50 bytes**, `N = 42`):

```text
<version:1B = 0x01> || <typed_digest:32B> || <h_c_le64:8B> || <loc_type:1B = 0x00>
```

Example hex (`action = 0x01`, `loc_type = 0x00`, 42 bytes):
```text
6a 05 534c4e4b 01 22 01 <commitment:32B> 00
```

All action codes (`0x01`–`0x14`, with `0x06` reserved) and locator types (`0x00`, `0x01`, `0x02`, `0x05`) are registered in `registry/opreturn-actions.json`. Locators are strictly non-exclusive hints: an unavailable locator NEVER invalidates a document whose exact bytes match `commitment` when supplied inline or via any other channel.

**Name-history `SLNK` criticality & deterministic decoding precedence (200-year forward-compatibility):** When walking confirmed name history (`resolve_name`, covering EVERY confirmed entry from `updates[0]` `OP_NAME_FIRSTUPDATE` through the tip), EVERY confirmed entry carrying an `SLNK` `OP_RETURN` output MUST be validated in strict outer-before-semantic precedence (semantic `0x0b` / `0x10` / `0x13` effects additionally require `idx >= 1` AND owner-authored `SIGHASH_ALL` per `SL-LDGR-007`; a non-`SIGHASH_ALL` `0x0b`, `0x10`, or `0x13` frame with valid framing is semantically inert and MUST NOT trigger a compromise break, cancel, or `ORIGIN_STATUS_INCOMPLETE`):
1. **Outer envelope check (always FIRST -> `CHAIN_FRAME_INVALID`):** At most ONE `SLNK` `OP_RETURN` output per transaction, strictly `value_sat == 0`, total script `8 <= len <= 83` bytes starting with `6a 05 534c4e4b <action:1B>`, followed by exactly one **minimal** Bitcoin Script data push reaching end-of-script with non-empty payload: because the 7-byte header leaves at most `76` bytes inside the `83`-byte script cap, minimal push encoding requires single-byte length prefix `0x01..0x4b` for `1 <= N <= 75` (non-minimal `OP_PUSHDATA1` `0x4c` for `< 76` bytes, `OP_PUSHDATA2`/`4`, `OP_0`, or `OP_1..16` MUST refuse **`CHAIN_FRAME_INVALID`**). Any violation refuses **`CHAIN_FRAME_INVALID`** before consulting action-range criticality.
2. **Known v1.0 actions (`0x01`–`0x05`, `0x07`–`0x14`):** Strict body decode (`version == 0x01`, exact length 42B/74B or 50B for `0x0b`, allowed `loc_type`, and `h_c <= confirmed_height` for `0x0b`); any violation refuses **`CHAIN_FRAME_INVALID`**. Confirmed **owner-authored (`SIGHASH_ALL`)** `0x13 VOLUNTARY_REBIND` frames in name history act strictly forward-only: historical lookups at `at_height < h_13` succeed normally, while live lookups or `at_height >= h_13` fail closed **`ORIGIN_STATUS_INCOMPLETE`** unless resolved through the subject's `origin_bundle` (`SPEC-04 §6.1`, `SL-ORIG-017`). Confirmed `0x14 LOG_CHECKPOINT` frames anchor single-use transparency/denial log checkpoints (`SPEC-05 §6`, `SL-CONT-012`).
3. **Critical forward-only reserved range (`0x15`–`0x1a`):** Reserved for future state transitions that act strictly forward from `confirmed_height` without retroactively altering earlier blocks. A v1.0 verifier MUST NOT attempt to parse future payload internals: on live evaluation (`at_height == None`) or historical evaluation with `at_height >= confirmed_height`, fail closed **`ORIGIN_STATUS_INCOMPLETE`**; on historical evaluation strictly prior to the frame (`at_height < confirmed_height`), the future forward-only frame does NOT invalidate the earlier historical fact.
4. **Critical retroactive reserved range (`0x1b`–`0x1f`):** Reserved for future emergency/retroactive actions (e.g., future post-quantum compromise breaks). A v1.0 verifier MUST fail closed **`ORIGIN_STATUS_INCOMPLETE`** on EVERY evaluation (live AND historical at any `at_height`) without attempting to parse future payload internals.
5. **Advisory ignorable range (`0x20`–`0x2f`):** Reserved for non-critical soft-fork annotations. A v1.0 verifier verifies standard 42B/74B `SLNK` v1 framing (`CHAIN_FRAME_INVALID` if malformed) and then safely ignores well-formed frames at all heights.
6. **Reserved `0x06` or any unknown action outside `0x15`–`0x2f`:** MUST fail closed **`CHAIN_FRAME_INVALID`**.

### 5.3 Merkle Batch Anchor Construction (`0x02`) (`SL-LDGR-014`, `decided`)

Action `0x02` (`BATCH_ANCHOR`, permitted for **root grants ONLY** — never depth-2 child grants) commits to a non-empty set of `1 <= N <= 65536` distinct 32-byte item commitments (`item_digest_32B`) in a single `OP_RETURN` frame:

1. **Ordering:** Deduplicate all `item_digest_32B` entries and sort them in strictly ascending unsigned byte order (`d_0 < d_1 < ... < d_{N-1}`).
2. **Tagged leaf hash:** `L_i = H_tag("seallink-merkle-leaf/1", d_i)`.
3. **Tagged internal node hash:** `node(left, right) = H_tag("seallink-merkle-node/1", left || right)`.
4. **Odd-node promotion (no duplication):** At each level of length `k > 1`, pair `(level[0], level[1])`, `(level[2], level[3])`, ...; if `k` is odd, promote `level[k - 1]` unchanged to the next level. *(Promoting rather than duplicating prevents tree-duplication second-preimage malleability.)* If `N == 1`, `root = L_0`.
5. **Proof verification (`MerkleProof`):** Starting with `cur = H_tag("seallink-merkle-leaf/1", leaf_digest)`, for each step `{side, hash}` in `steps[]` (`len <= 16`):
   - If `side == "L"`, `cur = node(hash, cur)`.
   - If `side == "R"`, `cur = node(cur, hash)`.
   Verify `cur == proof.root` and `proof.root == op_return.commitment` (`CHAIN_FRAME_INVALID` on mismatch). Reference 5-leaf odd-promotion vector is published in `vectors/ledger-scripts-and-opreturn.json`.

---

## 6. UTXO Seal State Machine and Fast-Revocation Fee Bumping

### 6.1 Unified Three-Valued Seal State (`SL-LDGR-011`, `decided`)

Every standard revocable seal (grant seal, contract seal, credential seal, active guardian slot seal, device seal, member seal, auth seal, row stop coin) follows this deterministic state table:

| Observed Ledger Condition | Seal State | Verifier Action | Refusal Code |
| --- | --- | --- | --- |
| Creation tx confirmed at `>= required_depth`, trailing script matches compiled `ScriptPolicy`, UTXO unspent at tip and no valid spend in mempool. | **`unspent`** | Continue verification. | — |
| Creation tx confirmed with matching `ScriptPolicy`, AND either (a) a valid spend is witnessed in mempool or confirmed block, OR (b) confirmed output is absent from node's UTXO set (`gettxout == null` -> adapter MUST report `absent_from_utxo = true`, NEVER silent `unspent`). | **`revoked`** | Durably write permanent `closure` entry to fenced journal (`SPEC-06 §6`) BEFORE returning refusal. Reorgs or mempool eviction MUST NOT reopen a closed seal. | `SEAL_SPENT` |
| Creation tx unknown, unconfirmed, script mismatches `ScriptPolicy`, or node read inconclusive. | **`unavailable`** | Refuse WITHOUT writing permanent closure. | `SEAL_UNAVAILABLE` |

### 6.2 Single-Use Attribution (`SL-LDGR-012`, `decided`)

For `single_use_1_of_2` grant seals, a spend has **two distinct branches** and MUST NOT be folded blindly into `SEAL_SPENT`:

| Observed Seal Condition | Single-Use State | Verifier Action | Refusal / Outcome |
| --- | --- | --- | --- |
| Seal unspent (no grantee spend observed). | `awaiting_spend` | Refuse without closure (grantee must spend branch `0` first). | `SEAL_UNAVAILABLE` |
| Spent via branch `1` (`issuer`), OR spent without valid `0x11` frame, OR absent from UTXO with unknown branch. | `revoked` | Write permanent `closure(cause="SEAL_SPENT")` to journal. | `SEAL_SPENT` |
| Spent via branch `0` (`grantee`) with a valid `0x11` frame whose `txid` or committed `content_addr` belongs to a *different* invocation (foreign/mismatched `0x11` presentation). | `revoked` (non-closing) | Refuse **WITHOUT** writing a permanent `grant` closure (anti-DoS: a mismatched invocation presentation MUST NOT poison the legitimate `0x11` spend). | `SEAL_SPENT` |
| Spent via branch `0` (`grantee`, `SIGHASH_ALL`) with `OP_RETURN 0x11` committing `content_addr(invocation/1)`, depth `< required_depth` (mempool or shallow block). | `pending_confirm` | Refuse without closure; retryable once depth reaches `required_depth`. | `CHAIN_DEPTH_INSUFFICIENT` |
| Spent via branch `0` with matching `0x11`, confirmed `>= required_depth`, NOT yet in journal `single-use-consumed`. | `ready_once` | Execute at most once; commit completion atomically in ONE `settlement` journal entry (`single_use_consumed: true`, `use_txid`, `closes_grant_id`, `SPEC-06 §6`) updating derived single-use and grant closure state with `+1` witness advance. Across an `uncertain -> executed/refused` reconciliation, `single_use_consumed: true` MUST be recorded **at most once** (on the first settlement entry for that `invocation_id`, never duplicated on reconciliation). | **Admit** (`executed`) |
| Spent via branch `0`, already recorded in journal `single-use-consumed`. | `consumed` | Identical `invocation_id`: perform zero second effect and return cached receipt (or `INVOKE_REPLAY` if profile forbids cached return). Different `invocation_id`: refuse. | Cached receipt or `INVOKE_REPLAY` |

Block and mempool scanners projecting seal candidates MUST index tracked outpoints first and parse only transactions spending tracked seals.

### 6.3 Pre-Signed Disposable Seals and TRUC/P2A CPFP Anchor Output (`SL-LDGR-013`, `decided` format / `open` production propagation qualification)

Fast-revocation seals for devices, auth keys, and member entries use a **CSPRNG-only private key** (never BIP-39 derived) whose private key is **destroyed immediately** after pre-signing and replicating `tx_revoke`:
- A zero-fee pre-signed `tx_revoke` **MUST** use `nVersion = 3` (TRUC topology rules, [BIP-431]) signed with `SIGHASH_ALL` spending the seal UTXO and creating **one standard Pay-to-Anchor (`P2A`) output** ([BIP-433]): 4-byte witness v1 scriptPubKey `OP_1 PUSH2 0x4e73` (`51024e73`, classified as standard type `"anchor"` in Namecoin Core `nc28.0`) alongside its burn/return output. *(An `nVersion = 2` `tx_revoke` is permitted ONLY if pre-funded with a standalone fee `>= minrelaytxfee`, because Namecoin Core `nc28.0` rejects zero-fee v2 parents even inside 1p1c packages.)* The `P2A` output value MUST meet or exceed Namecoin Core `nc28.0`'s `P2A` dust floor of **`240` base units**. Bare `OP_TRUE` (`nonstandard` in `nc28.0`) MUST NOT be used.
- **Namecoin minimum relay fee note:** Namecoin Core `nc28.0` sets default `minrelaytxfee = 0.001 NMC / 1000 vB` (`100,000` base units per 1000 vB — 100× Bitcoin's default). A zero-fee pre-signed `tx_revoke` parent is therefore rejected standalone (`min relay fee not met`) and is relayed as a 1-parent-1-child (`1p1c`) v3 package with a dynamically signed CPFP child spending the `P2A` output and funding the combined package fee (`>= minrelaytxfee` and current mempool feerate), without ever needing the destroyed seal private key.
- A reproducible two-node Namecoin Core `nc28.0` regtest positive control proving standalone parent rejection, `submitpackage` acceptance, P2P propagation before mining, and block confirmation is preserved in `conformance/p2a-regtest/` (production propagation and fee-competition qualification remain tracked under `OQ-006`).

---

## 7. Security Considerations

- **Mempool visibility is observer-local:** Revocation operates at mempool speed at each witnessing verifier; network propagation latency remains a physical limit.
- **Cold emergency fee reserve:** A hot signer compromise MUST NOT allow an attacker to drain fee UTXOs required for emergency name updates or CPFP revocations; emergency fee UTXOs remain in cold custody (`SPEC-03 §2`).
- **History walk DoS protection:** Verifiers MUST enforce a configurable maximum step bound when walking a name's update chain; hitting the bound refuses `NAME_HISTORY_UNAVAILABLE` without closure.

---

## 8. References

- **Normative:** [BIP-112], [BIP-141], [BIP-143], [BIP-174], [BIP-340].
- **Informative:** [BIP-431], [BIP-433], [NC28].

---

### `SPEC-003` — SPEC-03: Identity & Custody — K_root/K_ops Split & IdentityManifest Hash-Chain

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `3` · **Revision:** `rev_b6bmn72fazln3cz4qa4aouxuje`
- **Grounded On Premises:** `SPEC-001`, `SPEC-002`
- **Supports Downstream:** `SPEC-004`, `SPEC-005`, `REG-001`

# SPEC-03: Identity, Name Value, Manifest, Key Taxonomy, Authentication, and Owner Control

- **Version:** `1.0.0-draft.12`
- **Status:** `draft` (normative rules `decided`; domain-binding verification and FIDO2/SSH device extensions tracked `open` in `OPEN-QUESTIONS.md`)
- **Evidence / Maturity:** `vectors` (`vectors/trace-01-mail-offline-revoke.json`, `vectors/refusal-coverage-matrix.json`)
- **Registries:** `registry/object-types.json`, `registry/key-roles.json`, `registry/service-types.json`, `registry/refusal-codes.json`
- **Schemas:** `schemas/name-value.schema.json`, `schemas/manifest.schema.json`, `schemas/card.schema.json`, `schemas/invocation.schema.json`

---

## 1. Name Value Format (520-Byte Protocol Budget)

An actor's ledger name (conventionally `id/<label>`, which MAY be a human-readable handle or an opaque pseudonymous identifier such as `id/u-8f3a91c4e2`) carries a compact Restricted JCS JSON object (`SPEC-01`, `schemas/name-value.schema.json`) of **at most `520` bytes** (`SL-IDEN-001`, `decided`).

### 1.1 Top-Level Members (`SL-IDEN-002`, `decided`)

A SealLink reader MUST match top-level keys `link`, `m`, and `nostr` strictly — refusing duplicate keys and all 71 Unicode simple case-fold aliases of `link`, `m`, and `nostr` (explicitly enumerated in `schemas/name-value.schema.json`) with `WIRE_DUPLICATE` (other malformed name values refuse with `NAME_VALUE_INVALID`) — and MUST ignore unknown owner-defined top-level members.

| Top-Level Key | Optional | Structure & Purpose | Closes Grants on Edit? |
| --- | :-: | --- | :-: |
| `link` | Yes | Authority & origin root object: closed subset of `{cred, grant, notary, release, origin}`. Each of `cred`, `grant`, `notary`, `release` is either a single `xonly_64hex` key or an on-chain threshold pin `{"p":"<sha256_of_JCS(ThresholdPolicy)>"}`. | **Per-role only (`SL-IDEN-003`)** |
| `m` | Yes | Single manifest head: `{"h":"<64hex>","s":<PositiveUint53>}` pinning `seallink-manifest/1` (JCS sorted keys `h`, `s`). Zero URLs or `loc` allowed. | **Never** |
| `nostr` | Yes | Optional transport messaging key: `"<64hex>"` OR NIP-05 object `{"names":{"_":"<64hex>"},"relays":{...}}`. Only `"_"` is read. Zero authority. | **Never** |

### 1.2 Multi-Role Keys, On-Chain Role Policies, and Uniform `origin` Pin (`SL-IDEN-003`, `decided`)

One `id/` name MAY publish distinct, strictly isolated role keys or threshold role-policy pins simultaneously inside `link`:

```json
{"link":{"cred":"<64hex>","grant":{"p":"<64hex>"},"notary":"<64hex>","origin":"<64hex>"},"m":{"h":"<64hex>","s":1}}
```

- **On-chain role threshold integrity:** Every role policy (`1-of-1` direct key OR `m-of-n` `ThresholdPolicy` pinned as `{"p":"<sha256>"}`) is anchored **directly inside `link.<role>` on the ledger** — never governed solely by an off-chain manifest update.
  - When `link.<role>` is a 64-hex string `k`, the resolved role policy is `{"m":1,"pks":[k]}`.
  - When `link.<role>` is `{"p":h}`, the presenter supplies the full `ThresholdPolicy` (inside the signed object's `issuer.role_policy` and/or `manifest.role_policies.<role>`), and the verifier MUST confirm `SHA256(canonical_JCS(role_policy)) == h` (`WIRE_SIGNATURE` on mismatch). *(For ward-represented `seallink-grant/1` objects using `guardian_approvals[]`, `issuer.role_policy` is omitted on the ward's `issuer` pin and signing authority is resolved from each approving guardian's `link.grant` policy per `SPEC-04`.)*
  - Rotating any key or threshold inside a role policy changes `link.<role>` via an owner-authored (`SIGHASH_ALL`) ledger update, triggering the exact per-role closure rule below.
- **Byte budget:** With all four threshold role pins (`cred`, `grant`, `notary`, `release`) + `origin` + `m` (at `uint53` max), canonical Restricted JCS occupies at most **510 bytes** — strictly within the 520-byte protocol limit.
- **Per-role history isolation:** Rotating or removing `link.notary`, `link.cred`, or `link.release` MUST NOT close live grants bound to `link.grant`. Rotating or removing `link.grant` closes active grants (`NAME_ROLE_CHANGED`), while leaving eternal credentials, release records, and notary acts intact unless closed by `0x0b` (`h_c`) or log fraud (`NOTARY_LOG_COMPROMISED`).
- **Privacy-preserving `origin` pin:** Every origin-certified actor (child, adult, organization, or materialized agent) writes the identical field name `link.origin = "<origin_id_64hex>"`. Public chain observers cannot distinguish subject class or capacity from the name value alone (`SL-ARCH-012`).
- **Role key & policy-pin disjointness:** Within one name, every public key appearing in `link.grant`, `link.cred`, `link.notary`, `link.release` (whether direct `xonly_64hex` or expanded via `{"p":...}` `role_policies`), `nostr` (direct 64-hex string OR NIP-05 `names._`), and `manifest.auth_key` MUST be pairwise disjoint, AND no two distinct roles in `{link.grant, link.cred, link.notary, link.release}` MAY share the same on-chain policy-hash pin `{"p": ...}` (`NAME_VALUE_INVALID` on any collision).
- **Name history walk (`SL-IDEN-004`, `decided`):** To verify an issuer's `grant` role policy for an active grant, the verifier resolves the name (refusing `NAME_NOT_FOUND` if absent on the active chain) and walks the name's confirmed update chain back to `issuer.registration`: `owner_policy` and `link.grant` MUST remain unchanged across every step from the grant's `recent_block` through the tip (detecting even `K1 -> K2 -> K1` rotations for grants issued before the rotation; renewals, `m` updates, `nostr` updates, and unrelated role changes close nothing). Every historical update MUST parse cleanly under the exact Namecoin prefix grammar and 520-byte JCS rules (unparseable historical updates fail closed with `CHAIN_SCRIPT_UNSUPPORTED` / `NAME_VALUE_INVALID`, never silently skipped) and MUST pass writer verification against the pinned `owner_policy` (`SL-LDGR-007`). An owner-signed (`SIGHASH_ALL`) change or removal of `link.grant` (in mempool or block — ALWAYS inspecting `mempool_updates[]` regardless of whether `recent_block_height` was supplied) writes a durable cause- and epoch-scoped `NAME_ROLE_CHANGED` closure pinned by `retired_before_height` (the height of the update removing that policy, or `tip_height + 1` for a mempool update) — so grants with `recent_block < retired_before_height` remain closed permanently, while for confirmed `A -> B -> A` returns both stateful and freshly started verifiers yield identical verdicts for new grants whose `recent_block >= retired_before_height` (if a mempool update is later evicted without confirming, a witness that already observed that mempool rotation keeps grants with `recent_block <= tip_height` closed permanently until a fresh `recent_block >= tip_height + 1` is minted). An unparseable or unfetchable mempool update (`unparseable: true`) fails closed with retryable **`NAME_HISTORY_UNAVAILABLE`** without writing a permanent role closure (separating missing observation from proven rotation).

---

## 2. Key Taxonomy and Cold Custody Rules

All 25 key roles, curves, derivation accounts, and permitted signing domains are authoritatively fixed in `registry/key-roles.json` (`SL-IDEN-005`, `decided`):

1. **Cold isolation:** `name_owner` (separate cold seed `m/84'/7'/0'`) and `emergency_fee_reserve` (cold seed `m/84'/7'/3'`, strictly isolated from all hot signers so a hot compromise cannot drain emergency update/CPFP fees) MUST NEVER reside on an agent host or ordinary hot wallet.
2. **Authority separation:** `grant`, `cred`, `notary`, and `release` keys sign ONLY their registered BIP-340 domains (`registry/object-types.json`) and NEVER sign ledger transactions or spend seals. `log_seal` (secp256k1 ECDSA) controls `0x14` log-checkpoint continuation UTXOs and MUST remain strictly isolated from ordinary `funding` UTXOs.
3. **Auth vs Device vs Messaging:**
   - `auth` (`m/84'/7'/2'/0/i`) authenticates to foreign services ONLY (`seallink-auth-challenge/1`, `seallink-auth-upgrade/1`) and confers zero grant, contract assent, or effect authority.
   - `device` keys control the owner's own executors and agent key holders ONLY (`seallink-owner-command/1`, `seallink-statement/1`) and MUST NEVER sign foreign login challenges, assents, or grants (`DEVICE_UNAUTHORIZED`).
   - `messaging_or_request` keys carry messages and invoke grants only where explicitly named as recipient; they NEVER issue grants or child grants.
4. **Dynamic seal/row/stop pool (`>= 10'`):** Per-seal keys (`grant_seal`, `child_seal`, `row_coin`, `stop_coin`, `contract_seal`, `guardian_seal`) live in independent hardened accounts `>= 10'` with operator-secret xpubs.
5. **Disposable fast-revocation seals:** `auth_seal`, device seals, and member-entry seals MUST be generated from a CSPRNG (NEVER BIP-39), pre-signed with a `P2A` CPFP anchor output (`SL-LDGR-013`), and destroyed immediately after recording `tx_revoke`.

*(Concrete custody deployments — hardware enclaves, HSMs, Keyholder daemons — are informative and documented in `guides/GUIDE-01-custody-and-signers.md`.)*

---

## 3. Unified Manifest (`seallink-manifest/1`) and Off-Chain Sets

The single `m` pin in the name value authenticates one canonical JCS `seallink-manifest/1` object (`<= 65536` bytes, `schemas/manifest.schema.json`) (`SL-IDEN-006`, `decided`).

### 3.1 Manifest Members

1. **`sets`** *(optional)*: Hash + monotonic `seq` pins for up to four off-chain JCS sets:
   - `card` (`seallink-card/1`): Public entity metadata card (`person | agent | organization | service`, display name, transports, relays, role, contact). Self-declared `kind` carries zero authority; if an `origin/1` is verified, `card.kind` MUST match `origin_class` and `card.name` MUST match the verified name.
   - `devices` (`seallink-device-list/1`): Owner control-plane devices (`label, alg ∈ {bip340, p256, ed25519}, key, presence, ceiling ∈ {0,1,2}, seal`).
   - `members` (`seallink-members-list/1`, `<= 1048576` bytes): Up to 1,024 managed/member actor pins `(name, registration, owner_policy, seal)`. Pinning `registration` prevents an expired member name string from being hijacked upon re-registration. Verifiers MUST bound per-issuer journaled entries to prevent unbounded state growth.
   - `certs` (`seallink-certset-head/1`): Head committing to an actor's active self-signed `seallink-statement/1` records. Every `seallink-statement/1` payload carries closed members `(type, network, genesis, issuer: NamePin, statement_kind, subject, seq, not_before, not_after)` (plus `body_sha256` on `config-section`), where `statement_kind` discriminates the exact closed `subject` schema:
     - `"config-section"`: `{host_id, section}` (paired with `body_sha256`);
     - `"transport-binding"`: `{transport ∈ {"https-tls-spki","nostr","matrix","xmpp","ssh"}, endpoint, key_alg, key_hex}`;
     - `"root-rotate"`: `{host_id, new_role_policy: ThresholdPolicy}`;
     - `"root-cancel"`: `{host_id, override_id: Hex64}`;
     - `"migration-accept"`: `{migration_id: Hex64, holder: NamePin, source_executor: NamePin, inventory_sha256: Hex64}`.
     Normative commitment formula: `set_sha256 = SHA256(canonical_JCS(sorted_content_addrs))` where `sorted_content_addrs` is the strictly ascending array of `content_addr` hex digests of the active statements (`count == len(sorted_content_addrs)`).
2. **`service`** *(optional)*: Self-declaration when this actor operates a service (`service_type, actions, receipt_key, endpoint`, optional `tls_spki_sha256` pin). Discovery only; never substitutes for a pinned grant executor key.
3. **`providers`** *(optional, `SL-IDEN-007`, `decided`)*: Labeled bindings declaring which external service actors host this actor's resources. Each entry binds `(service_type, label)` to a full **`provider: NamePin`** (`{name, registration, owner_policy}`) plus optional `transport_key`:
   ```json
   "providers": [
     {
       "label": "work",
       "provider": {
         "name": "id/mail-host-a",
         "owner_policy": {"kind": "key", "pk": "02..."},
         "registration": {"txid": "...", "vout": 0}
       },
       "service_type": "mail"
     }
   ]
   ```
   - Each `(service_type, label)` pair MUST be unique within `providers`.
   - **Provider continuity:** Because `provider` pins `(name, registration, owner_policy)`, an attacker who re-registers an expired provider name string cannot hijack dynamic `executor_ref` delegations (`SERVICE_PROVIDER_UNBOUND` if holder's manifest lacks a matching `(service_type, label, provider)` entry; `NAME_OWNER_MISMATCH` if the pinned provider name's confirmed ledger output does not match `provider.owner_policy`). Switching providers requires an explicit owner-authored manifest update.
4. **`auth_key` + `auth_seal`** *(paired optional)*: Dedicated BIP-340 foreign-service login key and its disposable fast-revocation seal.
5. **`role_policies`** *(optional availability hint ONLY)*: Carries full `ThresholdPolicy` preimages for on-chain `link.<role>.p` pins (`grant`, `cred`, `notary`, `release`). A `role_policies` entry has ZERO authority unless `SHA256(canonical_JCS(policy))` equals the confirmed on-chain `link.<role>.p` hash (`SL-IDEN-003`).
6. **`notary` / `release`** *(optional operational declarations, `schemas/manifest.schema.json`)*: Operational discovery blocks (`notary` carries `mirror_endpoints[]`, optional `policy_sha256`, `supported_claim_ids[]`, `supported_schemes[]`, and `log: LogBindingSpec`; `release` carries `allowed_product_prefixes[]`, `mirror_endpoints[]`, and optional `log: LogBindingSpec`), where `LogBindingSpec` pins `{log_id, genesis_seal: Seal, heartbeat_max_blocks, predecessor_logs?: [{log_id, terminal_seq, terminal_denials_root}]}`. Availability & discovery hints only; authentic log heads and revocations are verified strictly from on-chain `0x14` checkpoints and signatures (`SPEC-05 §6`).
   - **v1.0 `link` 520-byte freeze note:** The 4 authority roles (`cred`, `grant`, `notary`, `release`) + `origin` + `m` occupy up to `510 / 520` bytes under Namecoin's UI limit, so `link`'s key set is fixed for v1.0.

### 3.2 Monotonicity, Removal, and Reorg Rules (`SL-IDEN-008`, `decided`)

Verifiers journal `(seq, manifest_sha256, anchoring_txid)` for the manifest and `(seq, sha256)` plus removal marks for each set, keyed by `(name, registration)`:
- On confirmed updates while `anchoring_txid` remains on the active chain: `manifest.seq` MUST strictly increase (`new > old`), and every retained set's `seq` MUST NOT decrease (`new >= old`; equal `seq` with different `sha256` refuses `MANIFEST_ROLLBACK`).
- Omitting a previously present set in a valid newer manifest records a durable removal mark at its highest seen `seq`; reintroducing the set requires a strictly higher `seq`.
- If `anchoring_txid` is orphaned by a chain reorg, the verifier adopts the highest confirmed manifest on the new active chain while retaining all recorded removal marks and seal closures.
- **Revocation independence:** Validated seal spends MUST be processed and journaled even if `seallink-manifest/1` is unavailable.

---

## 4. Non-Exclusive Four-Channel Distribution Cascade

Verifiers resolve `seallink-manifest/1` and pinned off-chain sets using a strictly non-exclusive cascade (`SL-IDEN-009`, `decided` cascade / `open` domain-binding verification profile in `OPEN-QUESTIONS.md`):

| Priority | Channel | Availability & Policy |
| :-: | --- | --- |
| **0** | **Inline** | Supplied directly by the presenter/peer alongside the request. Always works, including for opaque names with zero domain and zero Nostr key. |
| **1** | **Local Cache / Configured Stores** | Verifier's local hash cache or operator-configured Blossom (`GET /<sha256>`) / HTTP mirrors. |
| **2** | **HTTPS `.well-known`** | Optional; used ONLY if the name explicitly declares a verified domain -> `https://<domain>/.well-known/seallink/<object>/<sha256>`, under strict SSRF/redirect-denial policy. |
| **3** | **Nostr Relay (`kind 30079`)** | Optional; used ONLY if the name publishes a `nostr` pubkey -> query verifier-configured relays for addressable event `kind 30079` authored by that key with tag `["d", "seallink-manifest"]` (or `seallink-card`, etc.). |

Bytes from ANY channel are accepted **if and only if** `SHA256(bytes)` equals the confirmed ledger/manifest pin and full JCS/schema validation passes (`MANIFEST_MISMATCH` otherwise). Missing bytes refuse `MANIFEST_UNAVAILABLE` without silent unconfigured outbound fetches.

---

## 5. Provisional Onboarding and Foreign-Service Authentication

A foreign replaceable service authenticates actors using `seallink-auth-challenge/1` and `seallink-auth-upgrade/1` (`SL-IDEN-010`, `decided`):

1. **Challenge lifecycle:** Service generates a 32-byte CSPRNG `nonce`, records `(nonce, service_id, issued_at, expires_at)` durably with `issued_at < expires_at <= issued_at + 120`. Client signs with `auth_key` (never `device`, `grant`, or `name_owner`). Service verifies `SPEC-01 §7`, confirms exact equality of `(service_id, nonce, issued_at, expires_at)` against its own stored challenge record (`AUTH_CHALLENGE_INVALID` on any mismatch or unknown/reused nonce), verifies `issued_at <= now < expires_at` (`AUTH_CHALLENGE_EXPIRED`), and **atomically consumes the nonce** before creating any session.
2. **Named mode:** Service resolves `name`, walks owner history, verifies `manifest/1`, confirms `manifest.auth_key == auth_pubkey` (`AUTH_KEY_UNPINNED`), and confirms `manifest.auth_seal` is unspent (`SEAL_SPENT` if spent, `SEAL_UNAVAILABLE` if unconfirmed or inconclusive). Existing service accounts MUST retain their original `(name, registration, owner_policy)` binding; a re-registered name string MUST NOT take over an old account.
3. **Provisional key-only onboarding:** A service MAY admit a challenge without `name` into a strictly rate- and storage-capped local cell (zero effect, PII-release, or federation rights).
4. **Sponsored client-owned registration & atomic upgrade:** A sponsor MAY fund UTXOs controlled exclusively by the client so the client broadcasts `OP_NAME_NEW` and (`>= 12` blocks later) `OP_NAME_FIRSTUPDATE` (sponsor never owns the name). Once confirmed at required depth, client signs `seallink-auth-upgrade/1` under the same `auth_key` to atomically bind the confirmed registration to the provisional cell.
5. **Authentication is NOT authorization:** A successful login session confers zero authority to spend funds, disclose data to third parties, or bypass grant checks.

---

## 6. Owner Control Plane (Own Executors and Trust-Root Pin)

For commanding an actor's **own** hosts, executors, and managed agent key holders (`SL-IDEN-011`, `decided`):

1. **Device levels and closed command set:** `seallink-owner-command/1` carries a closed command enum (`agent-dispatch`, `session-terminate`, `policy-apply`, `keyholder-halt`, `approve-pii-disclosure`) with typed `arguments` schemas (`schemas/invocation.schema.json`). Every `owner-command/1` MUST be verified against an active entry in the owner's confirmed `manifest.sets.devices` (`seallink-device-list/1`) whose `seal` is unspent and whose `(alg, key)` matches the command's signing key (`DEVICE_UNAUTHORIZED` otherwise), with `device.ceiling >= command.level` and, for `level == 2`, `device.presence == true`:
   - **L0:** Cognitive work / read-only dispatch (`agent-dispatch` with `level = 0`); zero effects.
   - **L1:** Policy-bounded operational control (`agent-dispatch`, `session-terminate` within local executor caps).
   - **L2:** High-assurance presence-verified device (`presence = true`, `ceiling = 2`): may issue `policy-apply` (paired with an L2-signed `seallink-statement/1`), `keyholder-halt`, `approve-pii-disclosure` (Contour A targeted PII release, `SPEC-07 §3`, strictly `route_mode = "direct"`), and fast device revocation (`tx_revoke`).
   - **Level inheritance:** Any agent run launched by an `seallink-owner-command/1` inherits its `level` ceiling; the run's key holder MUST NOT sign effects above that level.
2. **Foreign boundary:** Device keys MUST NEVER be accepted by foreign services (`DEVICE_UNAUTHORIZED`).
3. **Host Trust-Root Pin and Delayed Admin Override (`SL-IDEN-012`, `decided`):** An isolated host/runtime pins `(network, genesis, root_name, registration, owner_policy, pinned_grant_policy)` in admin-owned read-only storage outside agent write reach. Routine rotation uses a `root-rotate` statement signed by the old `pinned_grant_policy`. Unassisted administrator overwrite enters a mandatory pending delay `D` (default `1008` blocks) with out-of-band owner alerts on every load; the old `pinned_grant_policy` (via a signed `seallink-statement/1` with `kind = "root-cancel"`) OR the name's cold `owner_policy` (via an owner-authored `SIGHASH_ALL` `OP_NAME_UPDATE`) MAY cancel before `effective_height`.

---

## 7. Security Considerations

- **No silent downgrade of manifest:** Once a verifier observes a confirmed manifest for `(name, registration)`, missing or malformed manifests refuse without falling back to stale caches.
- **Bidi spoofing in Entity Cards:** Clients rendering `card.display` or `card.role` SHOULD isolate untrusted text and flag Unicode bidirectional controls (`U+202A..202E`, `U+2066..2069`).
- **Key compromise blast radius:** Separating `auth`, `grant`, `cred`, `notary`, `device`, and `name_owner` ensures a leaked mobile login key cannot forge contracts, grants, origin certificates, or hijack the ledger name.

---

## 8. References

- **Normative:** [RFC8785], [BIP-340], [RFC8032], [SEC1], [JSON-SCHEMA-2020-12].
- **Informative:** [NC28].

---

### `SPEC-004` — SPEC-04: Origin Certificates, N-Slot Endpoint Rotation & Guardianship

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `4` · **Revision:** `rev_x5qjo2wnvkcdwod2yndpuyq44q`
- **Grounded On Premises:** `SPEC-001`, `SPEC-003`
- **Supports Downstream:** `SPEC-005`, `SPEC-006`, `PROF-003`, `REG-001`

# SPEC-04: Origin Certificates, Legal Capacity, and Multi-Guardian Quorums

- **Version:** `1.0.0-draft.12`
- **Status:** `draft` (core model and acyclic transitions `decided`; trusted calendar time-interval oracle profile remains `open` in `OPEN-QUESTIONS.md`)
- **Evidence / Maturity:** `vectors` (`vectors/trace-02-guardian-succession-assent.json`, `vectors/trace-04-agent-guardian-intake.json`, `vectors/refusal-coverage-matrix.json`)
- **Registries:** `registry/object-types.json`, `registry/opreturn-actions.json`, `registry/refusal-codes.json`
- **Schemas:** `schemas/origin.schema.json`, `schemas/guardian.schema.json`, `schemas/contract.schema.json`

---

## 1. The Three-Record Separation Model and Authenticated Status Spines

A single "who owns whom" record fails when a parent loses parental rights or an agent changes guardians, because a verifier must independently establish: (1) the origin certificate remains permanently authentic; (2) the ledger name still belongs to the subject; (3) the subject has neither emancipated nor ended; and (4) the presenting guardian(s) currently hold live slots meeting the event quorum.

SealLink therefore separates origin, status, binding, roster, and per-slot guardianship into cleanly linked UTXO-backed lines (`SL-ORIG-001`, `decided`):

| Record | Object Type | Anchor / UTXO Spine | Question Answered |
| --- | --- | --- | --- |
| **1. Origin Certificate** | `seallink-origin/1` | Eternal anchor `0x09` + declares `binding_seal`, `status_seal`, and optional `roster_seal` (`disposer_pk`, `arbiter_pk`, `challenger_pk`) | Who certified immutable `origin_class` (`person \| agent \| organization`), salted initial guardians, quorum policy, and `name_recovery`? |
| **2. Status Spine** | `seallink-capacity/1`, `seallink-end/1` | Spends `status_seal` with `0x09` (`capacity/1` continues spine via `next_status_vout`; `end/1` is terminal) | While `status_seal` is unspent, proves **neither emancipation nor subject end has occurred** without global chain scanning. |
| **3. Name Binding** | `seallink-name-binding/1` | Spends `binding_seal` (or `recovery_seal`, continuing via `next_recovery_vout`) with `0x0c` | Which ledger registration `(name, registration_outpoint)` and `owner_policy` belong to `origin_id`? |
| **4. Roster Revision** | `seallink-guardian-roster/1` | Spends `roster_seal` (`both_of_2(disposer_pk, arbiter_pk)`) with `0x0f` | What is the current approved `revision`, `revision_size`, role keys (`disposer_pk`, `arbiter_pk`, `challenger_pk`), and valid slot set (including recovery of burned slots)? |
| **5. Slot Guardianship** | `seallink-guardian/1` | Per-slot UTXO chain (`0x12` direct initial activation OR `0x0d` Stage 1 pending -> `0x0e` Stage 2 active) | Who occupies slot `i`, under what term, and is that slot active? |

**Identity permanence:** Identity rests on the eternal `origin_id` and its verifiable UTXO spines, not on the mutable ledger name string.

---

## 2. Origin Certificates, Privacy Commitments, and Status Spine (`seallink-origin/1`)

### 2.1 Origin-Certified Class and Private Commitments (`SL-ORIG-002`, `decided`)

1. Subject class (`person`, `agent`, `organization`) is established **solely** by a verified `seallink-origin/1` signed by an issuer `cred` policy whose complete **`NamePin`** (`name`, `registration`, `owner_policy`) is pinned in local verifier configuration (`trusted_origin_issuer_pins: list[NamePin]`, never bare name strings alone).
2. Self-declared `seallink-card/1` fields prove nothing; if a card is present for a verified origin, `card.kind` MUST match `origin_class` AND `card.name` MUST match the verified bound name (`ORIGIN_UNVERIFIED` on mismatch).
3. Two conflicting trusted origin certificates for one registration MUST refuse (`ORIGIN_UNVERIFIED`). Absence of an origin certificate yields class `unverified`. An `organization` origin MUST NOT declare `guardian_policy` (`WIRE_MEMBER`). Whenever `guardian_policy` is present, `name_recovery.mode` MUST be `"dual_party_delayed"` (`WIRE_MEMBER`), ensuring guardian key loss or refusal at majority can never permanently lock a ward's identity.
4. **Pre-registration issuance:** `seallink-origin/1` is signed and anchored *before* name registration (`h_origin < h_firstupdate`), identifying the subject by `subject_initial_key` and committing `claims.intended_name` and `claims.intended_owner_policy`. All seals declared in `origin/1` (`binding_seal`, `status_seal`, optional `roster_seal`, optional `recovery_seal`, and every `guardian_policy.slots[i].vacant_utxo`) MUST have pairwise-distinct outpoints, MUST be confirmed on the active chain, and MUST match their compiled `ScriptPolicy` (`ORIGIN_UNVERIFIED` / `CHAIN_SCRIPT_UNSUPPORTED` / `ORIGIN_STATUS_INCOMPLETE` otherwise).
5. **Privacy of birth and initial guardians:** `seallink-origin/1` MUST NOT store plaintext `majority_unix` or plaintext initial guardian names:
   - `claims.majority_commitment` is **REQUIRED** for `origin_class = "person"` with `guardian_policy`, and **FORBIDDEN** for `origin_class = "agent"` or `"organization"` (`WIRE_MEMBER`). It commits to `{"majority_unix": T}` using salted selective disclosure with an independent 32-byte CSPRNG salt (`SL-WIRE-014`). Whenever `claims.majority_commitment` is present in `origin/1`, verifiers MUST require off-chain disclosure `(salt, {"majority_unix": T})` before admitting any guardian action: withheld disclosure refuses **`ORIGIN_STATUS_INCOMPLETE`**; a presented opening whose computed hash mismatches `claims.majority_commitment` refuses **`ORIGIN_UNVERIFIED`**.
   - Each `guardian_policy.slots[i].initial_guardian_commitment` commits to the initial guardian's complete `NamePin` (`{name, registration, owner_policy}`) using salted selective disclosure with its own independent 32-byte CSPRNG salt (`SL-WIRE-014`). Initial activation (`0x12`) opens `(salt_i, initial_guardian_NamePin)` and verifies exact commitment equality (`ORIGIN_UNVERIFIED` on mismatch).
6. **Authenticated status discovery, exact authority pins, and continuation (`status_seal`):** `seallink-origin/1` MUST pin a confirmed `status_seal` whose controlling `ScriptPolicy` keys belong exclusively to the designated `capacity_authority` / `end_authority` (defaulting to `origin.issuer` when omitted). Every status-spine and guardianship record MUST match its authorized `NamePin` (`name`, `registration`, `owner_policy`) **exactly**:
   - `seallink-capacity/1` `issuer` MUST equal `origin.capacity_authority` (or `origin.issuer` if `capacity_authority` is omitted), and its `status_prev_outpoint` MUST equal the exact current `status_seal` outpoint spent by its `0x09` transaction (`ORIGIN_STATUS_INCOMPLETE` on mismatch);
   - `seallink-end/1` `issuer` MUST equal `origin.end_authority` (or `origin.capacity_authority` if `end_authority` is omitted, or `origin.issuer` if both are omitted), and its `status_prev_outpoint` MUST equal the exact current `status_seal` outpoint spent by its `0x09` transaction (`ORIGIN_STATUS_INCOMPLETE` on mismatch);
   - `seallink-guardian/1` and `seallink-guardian-roster/1` `issuer` MUST equal `origin.issuer` (or `origin.capacity_authority` when present).
   Any verifier checking current status walks the status spine from `origin.status_seal` on its own node (with bounded walk depth of `256` transitions / `<= 257` seals, failing closed with `ORIGIN_STATUS_INCOMPLETE` if exhausted), verifying signatures against the authorized issuer's `link.cred` policy resolved at anchor height (bounded by `0x0b` `h_c`):

| Current Spine State | Observed Spend of Current `status_seal` | Next Spine State | Verifier Action |
| --- | --- | --- | --- |
| `initial` | Unspent at tip and no valid spend in mempool. | `initial` (`ward` if `guardian_policy` present, else `autonomous`) | Continue verification. |
| `initial` | Confirmed `0x09` (`>= required_depth`) matching presented `seallink-capacity/1` (exact authority `NamePin` verified at anchor height) creating `next_status_policy` at `next_status_vout`. | `emancipated` (successor `status_seal = (T_cap, next_status_vout)`) | Continue walking from `(T_cap, next_status_vout)`; require confirmed handover transfer (`SL-ORIG-011`). |
| `initial` or `emancipated` | Confirmed `0x09` (`>= required_depth`) matching presented `seallink-end/1` (exact authority `NamePin` verified at anchor height). | `ended` (terminal; no successor seal) | Durably close all guardianship slots and refuse `SUBJECT_ENDED`. |
| `initial` or `emancipated` | Spent in mempool or block (or `absent_from_utxo`) without matching presented `capacity/1` or `end/1`, or malformed `next_status_vout` / unauthorized issuer. | `incomplete` | Fail closed with `ORIGIN_STATUS_INCOMPLETE`. |

7. **Eternal validity & compromise cutoff:** Verified against `issuer.role_policy` (`link.cred`) **at `h_origin`**, surviving routine key rotation and name expiry, provided `h_origin < h_c` under any `0x0b` compromise break (`CRED_ISSUER_CLOSED`). Issuer services MUST enforce durable idempotency by `request_sha256`.

### 2.2 Single-Use Name Binding and History-Based Origin Detection (`SL-ORIG-003`, `decided`)

1. `seallink-origin/1` names a pre-created confirmed single-use `binding_seal` matching its compiled `ScriptPolicy`.
2. After `OP_NAME_FIRSTUPDATE` for `registration` confirms at `h_firstupdate > h_origin` with trailing output script matching `claims.intended_owner_policy`, the registrar spends `binding_seal` (`SIGHASH_ALL`) in a confirmed `OP_RETURN 0x0c` transaction (`>= required_depth`) committing `id(seallink-name-binding/1)` with `seq = 1`, `origin_id = id(origin/1)`, `network`/`genesis` matching local pin, `name == claims.intended_name`, `owner_policy == claims.intended_owner_policy`, and active `registration` (`ORIGIN_BINDING_INVALID` on any mismatch or unspent/malformed `binding_seal`). Verifiers MUST verify that `binding.registration` exists on the active chain and MUST NEVER fall back to a different registration of the same name spelling (`NAME_NOT_FOUND` / `ORIGIN_BINDING_INVALID`).
3. The subject's name value writes `"link": {"origin": "<origin_id_64hex>"}` (`SL-IDEN-003`). **History- and binding-based permanent origin detection:** Verifiers MUST scan the entire confirmed update history of `registration` (from `OP_NAME_FIRSTUPDATE` through tip) for any `link.origin` pin AND check any presented or observed `0x0c` name binding for that registration — NEVER relying solely on the tip name value. Removing or altering `link.origin` in a later update NEVER unbinds an already confirmed registration and MUST NOT allow a ward to bypass guardianship by erasing `link.origin` (`WARD_AUTONOMOUS_FORBIDDEN` / `ORIGIN_UNVERIFIED`).
4. **Reverse uniqueness:** A registration already bound to one `origin_id` MUST refuse any second initial binding (`ORIGIN_BINDING_INVALID`).

---

## 3. Multi-Guardian Slots, Closed Event Classes, and Slot Transitions

### 3.1 Revision-Denominated Quorums and Verifier-Derived `event_class` (`SL-ORIG-004`, `SL-ORIG-005`, `decided`)

1. `origin.guardian_policy` initializes `revision = 1`, `revision_size = N` (`1 <= N <= 32`), explicit **`BranchKeySpec`** institutional signers **`disposer_pk`**, independent **`arbiter_pk`** (`arbiter_pk != disposer_pk`, disjoint key sets), and pre-activation **`challenger_pk`** (each either a single `CompressedPubkey66` or a compact native `P2WSH` `m-of-n` multisig with `2 <= n <= 5`, `SPEC-02 §3.1`), `roster_seal` (`both_of_2(disposer_pk, arbiter_pk)`), `appointment_delay_blocks`, a closed 4-class `QuorumMap`, and `slots[1..N]` (each beginning in `initial_vacant` with `vacant_utxo` locked by `both_of_2(disposer_pk, arbiter_pk)`).
2. **Closed 4-class linear `GuardianEventClass` (verifier-derived — NEVER signer-chosen):** ONLY objects carrying `payload.guardian_context` (`seallink-grant/1` and `seallink-assent/1`) map to `GuardianEventClass`. The four classes form a strict linear order `routine_read < effect_grant < contract_assent < custody_change`. The verifier deterministically derives the required class from the object type, structural flags (`delegate`, `contract_id`, `single_use`, `quotas`), and each capability's `action` via `registry/actions.json` (single source of truth, taking the maximum across all capabilities; any unrecognized/custom action NOT in `registry/actions.json` **MUST fail closed to `contract_assent`** — or `custody_change` when `delegate` is present — and MUST NEVER downgrade to `routine_read`), and MUST verify `payload.guardian_context.event_class == derived_class` (`GUARDIAN_QUORUM_UNMET` on mismatch):

| `GuardianEventClass` | Normative Carrier Objects & Scope (Highest Matching Class Applies) |
| --- | --- |
| `routine_read` | Stateless read-only `seallink-grant/1` whose every capability `action` is registered in `registry/actions.json` with `guardian_event_class = "routine_read"` (`external_mutation = false`, no `quotas`, no `delegate`, not `single_use`, no `contract_id`). |
| `effect_grant` | Unilateral `seallink-grant/1` (no `delegate`, no `contract_id`) whose capability carries `quotas`, `single_use` revocation, OR an action registered in `registry/actions.json` with `guardian_event_class = "effect_grant"` (such as `mail/send`, `agent/tool-call`, `agent/guardian-message`). |
| `contract_assent` | `seallink-assent/1` with `target_type = "seallink-contract/1"`, any contract-bound `seallink-grant/1` (`contract_id` present, without `delegate`), OR any grant containing an action registered with `guardian_event_class = "contract_assent"` or an unknown/custom action (fail-closed default). |
| `custody_change` | Delegating `seallink-grant/1` (`delegate` present), `seallink-assent/1` with `target_type = "seallink-migration/1"`, OR any grant containing an action registered with `guardian_event_class = "custody_change"`. |

   *(Roster transitions `0x0f`, emancipation `seallink-capacity/1`, subject end `seallink-end/1`, and dual-party name recovery `0x0c` are governed directly by their dedicated on-chain seals and `issuer.role_policy` — never by `guardian_approvals[]` — so a deadlocked or burned guardian quorum never blocks institutional governance.)*
3. **Revision-denominated threshold (`SL-ORIG-005`):** For derived class `E` with quorum `{num, den, min}` from the active roster revision, required distinct valid guardian slots MUST be computed strictly against **`revision_size`** (NEVER against transient active slot count):
   ```text
   required(E) = max(min, ceil(num * revision_size / den))
   ```
4. **Distinct guardian rule:** Only an `autonomous` actor MAY hold a guardianship slot. Two slots MAY NOT simultaneously be held by the same `(name, registration)`. Each approving slot supplies its own independent `SignatureSet` inside `guardian_approvals[]` matching that guardian's resolved `link.grant` policy (`SL-WIRE-013`), so a multi-key guardian satisfies its own threshold independently and counts as at most one slot.

### 3.2 Guardianship Consistency Invariants (`SL-ORIG-016`, `decided`)

Every verifier validating `seallink-origin/1`, `seallink-guardian-roster/1`, or `seallink-guardian/1` MUST enforce these mechanical invariants:

1. **Rational quorum bounds & monotonicity:** For every entry `{num, den, min}` in `quorums`, `1 <= num <= den <= 32` and `1 <= min <= revision_size` MUST hold, AND derived thresholds MUST be monotonically non-decreasing across the linear class order: `required(routine_read) <= required(effect_grant) <= required(contract_assent) <= required(custody_change)` (`WIRE_INTEGER` on violation). *(Note: signed ward envelopes remain subject to per-type `max_bytes` — `65536`B for `seallink-grant/1` and `32768`B for `seallink-assent/1` — so deployments combining high `revision_size` with large per-guardian `ThresholdPolicy` sets MUST budget envelope size accordingly.)*
2. **Exact slot coverage & distinct outpoints:** `len(slots) == revision_size`, all `slot` numbers MUST be distinct, and the set of slot numbers MUST equal `{1, ..., revision_size}` (`WIRE_INTEGER` on violation). All seal outpoints declared across an origin certificate (`binding_seal`, `status_seal`, `roster_seal`, `recovery_seal`, and every `slots[i].vacant_utxo`) MUST be pairwise distinct (`ORIGIN_UNVERIFIED` on duplicate outpoint).
3. **Key independence, script binding, and delay floor:** `disposer_pk != arbiter_pk` (distinct canonical `BranchKeySpec` and disjoint compressed key sets) MUST hold on BOTH `guardian_policy` and `name_recovery` (`ORIGIN_UNVERIFIED` on violation). `roster_seal.script_policy`, `next_roster_policy`, and every `vacant_utxo` / `new_vacant_policy` MUST compile to `both_of_2(disposer_pk, arbiter_pk)`. Whenever a `seallink-guardian-roster/1` transition changes `disposer_pk` or `arbiter_pk` relative to the previous roster revision, `retain_active` and `retain_vacant` are **FORBIDDEN** — every slot in the new revision MUST use `new_vacant` locked to `both_of_2(new_disposer_pk, new_arbiter_pk)` (`CHAIN_SCRIPT_UNSUPPORTED` on violation). Every `seallink-guardian-roster/1` MUST satisfy `effective_delay_blocks >= origin.guardian_policy.appointment_delay_blocks` (`GUARDIAN_INACTIVE` / `ORIGIN_STATUS_INCOMPLETE` on shortfall), and no `0x0d` appointment spending a `new_vacant` output from a `0x0f` transition is valid before the roster takes effect (`h_app >= h_roster + effective_delay_blocks`, else `GUARDIAN_INACTIVE`). Every Stage 1 `pending_policy` MUST compile to `guardian_slot_pending` with `disposer == active_roster.disposer_pk`, `challenger == active_roster.challenger_pk`, `guardian == guardian_seal_pk`, and `delay_blocks == effective_delay_blocks >= origin.guardian_policy.appointment_delay_blocks` (`CHAIN_SCRIPT_UNSUPPORTED` on script/key mismatch; `GUARDIAN_INACTIVE` on delay shortfall). Every `active_policy` MUST compile to `either_of_2(guardian_seal_pk, active_roster.disposer_pk)`.
4. **Term ceiling against majority:** For a human ward (`origin_class = "person"`) whose `claims.majority_commitment` is opened to `{"majority_unix": T}`, every `seallink-guardian/1` carrying a `calendar` term MUST satisfy `term.not_after_unix <= T` (`GUARDIAN_INACTIVE` on violation).

### 3.3 Protocol-Level Ward Non-Autonomy (`SL-ORIG-006`, `decided`)

While a subject is in `ward` status (verified `origin/1` with `guardian_policy` present and no completed emancipation), every verifier evaluating a `seallink-grant/1` or `seallink-assent/1` for that subject MUST enforce this single canonical refusal precedence:

1. Missing `payload.guardian_context` or carrying top-level `signatures` instead of `guardian_approvals[]` -> **`WARD_AUTONOMOUS_FORBIDDEN`**
2. `payload.guardian_context.origin_id` or `ward_name` mismatch -> **`ORIGIN_UNVERIFIED`**
3. `payload.guardian_context.revision` mismatch with latest effective roster revision, OR any `guardian_approvals[i].revision != payload.guardian_context.revision` -> **`GUARDIAN_QUORUM_UNMET`**
4. **Pass 1 — All slot states before any signature or `0x0b` checks:** Across ALL entries in `guardian_approvals[]` (strictly ascending `slot`, checked at wire step -> `WIRE_SIGNATURE`), verify before testing any entry's cryptographic signature or `0x0b` break status that: slot is in the evaluated roster revision, slot is not durably closed (`guardian_slot` closure in journal), slot state == `active`, active guardian name == `entry.guardian_name`, calendar/ceiling term is unexpired at evaluation time/height, approving guardian's own `(name, registration, owner_policy)` is live and passes writer-verified history (including `link.grant` continuity back to `recent_block` for live grants, preventing `A -> B -> A` rotation rollback), and all approving slots resolve to pairwise-distinct `(name, registration)` guardians -> **`GUARDIAN_INACTIVE`**.
5. **Pass 2 — Guardian signatures & `0x0b` compromise check (historical AND live tip):** For every entry, verify `entry.signatures.policy` strictly equals that guardian's resolved `link.grant` policy (at tip for live grants, or at `h_anchor` for anchored historical contracts), check retroactive `0x0b` `CredentialBreak` for `role = "grant"` at the evaluation height (`h_eval >= h_c` refuses **`CRED_ISSUER_CLOSED`**, while historical `h_anchor < h_c` survives; Pass-1 `GUARDIAN_INACTIVE` always takes precedence over Pass-2 `CRED_ISSUER_CLOSED`), and verify BIP-340 signatures -> **`WIRE_SIGNATURE`**.
6. `payload.guardian_context.event_class != derived_class`, OR count of distinct satisfied slots `< required(derived_class)` -> **`GUARDIAN_QUORUM_UNMET`**.

**Intentional fail-safe halt on live grants vs. survival of concluded contracts:** Live ward `seallink-grant/1` objects are evaluated against the **latest effective roster revision** and each approving guardian's **live `link.grant` policy at tip** (requiring `recent_block`-to-tip continuity). Consequently, any effective `0x0f` roster transition or rotation of an approving guardian's `link.grant` immediately halts prior operational ward grants (`GUARDIAN_QUORUM_UNMET` or `WIRE_SIGNATURE`) and requires the new roster / updated keys to reissue them. By contrast, an **already-anchored `seallink-contract/1`** evaluates each ward party's `seallink-assent/1` against the ward's active roster, active slots, and approving guardians' `link.grant` policies **at verified contract anchor height `h_anchor`** (bounded by retroactive `0x0b` `h_c`), so routine guardian rotations or `0x0f` roster transitions never invalidate already-concluded contracts (`SPEC-05 §2.2`).

### 3.4 Initial Activation (`0x12`), Acyclic Two-Stage Appointment (`0x0d`/`0x0e`), and Slot State Machine (`SL-ORIG-007`, `decided`)

To eliminate `txid <-> hash` cycles, preserve privacy of initial guardians, and eliminate indefinite challenger vetoes, slot activation supports two explicit modes in `seallink-guardian/1` (`activation_mode`):

1. **Initial Slot Activation (`activation_mode = "initial"`, `0x12`):**
   - Each slot declared in `origin.guardian_policy.slots[i]` begins in state **`initial_vacant`** at `vacant_utxo` (`both_of_2(disposer_pk, arbiter_pk)`).
   - To activate initial guardian `G_init` without delay: the presenter opens `(salt_i, initial_guardian_NamePin)` verifying `commit(salt_i, initial_guardian_NamePin) == origin.guardian_policy.slots[i].initial_guardian_commitment` (`SL-WIRE-014`); `G_init` signs `seallink-assent/1` (`target_type = "seallink-guardian/1"`); and `issuer` signs `seallink-guardian/1` with `activation_mode = "initial"`, `revision = 1`, `prev_outpoint = vacant_utxo`, `active_vout`, and `active_policy = either_of_2(guardian_seal_pk, disposer_pk)`.
   - Both `disposer_pk` and `arbiter_pk` co-sign one PSBT spending `vacant_utxo` (`both_of_2`), creating `active_policy` at `active_vout`, and anchoring `content_addr(seallink-guardian/1)` in `OP_RETURN 0x12` (`GUARDIAN_INITIAL_ACTIVATION`).
   - Once confirmed at `h_init` (`>= required_depth`) with txid `T_init` (verifying `prev_outpoint == slot.vacant_utxo` and `T_init` spends `prev_outpoint`), the live active slot seal is deterministically **`(T_init, active_vout)`**. `activation_mode = "initial"` is permitted ONLY from `initial_vacant` at `revision = 1`; appointing ANY successor MUST use `activation_mode = "appointed"` below.
2. **Stage 1 — Successor Appointment (`activation_mode = "appointed"`, `0x0d`, creates `pending_delay`):**
   - Incoming guardian `G_new` signs `seallink-assent/1` (`target_type = "seallink-guardian/1"`).
   - Appointing authority (`issuer.role_policy`, verified against `link.cred` at `h_app` with exact authority `NamePin` match) signs the **acyclic** `seallink-guardian/1` with `activation_mode = "appointed"`, committing `prev_outpoint` (MUST strictly equal the slot's current `vacant` or `initial_vacant` outpoint), `pending_vout`, `pending_policy` (`guardian_slot_pending` with `{disposer: active_roster.disposer_pk, challenger: active_roster.challenger_pk, guardian: guardian_seal_pk}` and `delay_blocks = effective_delay_blocks`), and `active_policy` (`either_of_2(guardian_seal_pk, active_roster.disposer_pk)`).
   - Both `disposer_pk` and `arbiter_pk` co-sign one PSBT spending `prev_outpoint` (`both_of_2`), creating `pending_policy` at `pending_vout`, and anchoring `content_addr(seallink-guardian/1)` in `OP_RETURN 0x0d`. If `prev_outpoint` originated as a `new_vacant` output of a `0x0f` roster transition at `h_roster`, `h_app >= h_roster + effective_delay_blocks` MUST hold (`GUARDIAN_INACTIVE` if premature).
   - Once confirmed at `h_app` (`>= required_depth`) with txid `T_app`, the pending slot outpoint is deterministically **`(T_app, pending_vout)`**. During `[h_app, h_app + delay_blocks)`, the slot has zero authority; `disposer_pk` or `challenger_pk` MAY spend `(T_app, pending_vout)` to veto the appointment.
3. **Stage 2 — Activation (`0x0e`, removes challenger veto permanently):**
   - At height `h_act >= h_app + delay_blocks`, `G_new` spends `(T_app, pending_vout)` via the CSV-unlocked `<guardian>` branch (`SIGHASH_ALL`, BIP-68 input `sequence` with bit 31 and bit 22 cleared and `(sequence & 0xffff) >= delay_blocks`, and exact 4-item witness `[sig_guardian, "", "", witnessScript]` where `wit[-1]` equals `compile(pending_policy)` witnessScript and BOTH `OP_IF` selectors evaluate FALSE under Bitcoin Script `CastToBool` — rejecting disposer or challenger veto spends that masquerade as `0x0e`), creating `active_policy` (`either_of_2(guardian_seal_pk, active_roster.disposer_pk)`) at output `vout = 0`, and anchoring `id(seallink-guardian/1)` in `OP_RETURN 0x0e`.
   - Once confirmed at `h_act` (`>= required_depth`) with txid `T_act`, the live active slot seal is deterministically **`(T_act, 0)`**. `challenger_pk` is absent from `active_policy` and has zero power once activated.
4. **Fast Halt (1 party, mempool speed) & Unconfirmed Non-Burning:** Either `guardian` resigns OR `disposer_pk` halts immediately by spending the active slot seal (`either_of_2`) to a fresh `vacant` UTXO locked by `both_of_2(disposer_pk, arbiter_pk)` (optionally carrying `0x0a` for-cause withdrawal, which bars re-appointment without a new ruling). First observation in mempool permanently terminates that guardian's authority (`GUARDIAN_INACTIVE` on ward actions; `SEAL_SPENT` on direct seal check). Conversely, unconfirmed `0x12`/`0x0d`/`0x0e`/`0x0f` transition spends MUST NOT transition a vacant/pending slot into `contested_burned` (they are ignored until confirmed). Slot and roster walk bounds are `256` transitions (`<= 257` seals); exhausting the walk bound MUST return `ORIGIN_STATUS_INCOMPLETE` (never `contested_burned`).

#### Complete Slot State Transition Table

Because Namecoin lacks output covenants, a malicious spender could spend a slot UTXO to an invalid output script ("burning" the slot). Every possible spend is handled deterministically:

| Current State | Observed Spend / Event | Next State | Guardian Authority | Recovery Path |
| --- | --- | --- | :-: | --- |
| `initial_vacant` | Valid `0x12` tx (`both_of_2`) for disclosed `initial_guardian_commitment` + guardian assent creating `active_policy` at `active_vout`. | `active` (outpoint `(T_init, active_vout)`) | **Active** | Normal operation. |
| `initial_vacant` | Valid `0x0d` tx (`both_of_2`, `activation_mode = "appointed"`) creating `pending_policy` at `pending_vout`. | `pending_delay` (outpoint `(T_app, pending_vout)`) | None | Stage 2 after `delay_blocks`. |
| `initial_vacant` | Any other spend of `vacant_utxo`. | `contested_burned` | None | `seallink-guardian-roster/1` (`0x0f`). |
| `vacant` | Valid `0x0d` tx (`both_of_2`, `activation_mode = "appointed"`) creating `pending_policy` at `pending_vout`. | `pending_delay` (outpoint `(T_app, pending_vout)`) | None | Stage 2 after `delay_blocks`. |
| `vacant` | Any other spend (including `0x12`) of `vacant_utxo`. | `contested_burned` | None | `seallink-guardian-roster/1` (`0x0f`). |
| `pending_delay` | Spend by `disposer_pk` or `challenger_pk` before Stage 2. | `vetoed` (if recreated as `both_of_2` at `vout = 0` -> `vacant`, else `contested_burned`) | None | New `0x0d` or `0x0f` roster transition. |
| `pending_delay` | Valid `0x0e` tx (`<guardian>` CSV branch) creating `active_policy` at `vout = 0`. | `active` (outpoint `(T_act, 0)`) | **Active** | Normal operation. |
| `pending_delay` | Any malformed spend of `(T_app, pending_vout)`. | `contested_burned` | None | `seallink-guardian-roster/1` (`0x0f`). |
| `active` | Spend of active seal creating valid `both_of_2(disposer_pk, arbiter_pk)` at `vout = 0` (with optional `0x0a`). | `vacant` | **Ended** | New `0x0d` appointment. |
| `active` | Spend of active seal to ANY other script ("slot burn"). | `contested_burned` | **Ended** | `seallink-guardian-roster/1` (`0x0f`). |
| Any | `seallink-capacity/1` transfer completed OR `seallink-end/1` verified. | `closed` | **Ended** | Terminal. |

### 3.5 Roster Revision Transitions (`seallink-guardian-roster/1`, `0x0f`, `SL-ORIG-015`, `decided`)

To change approved `revision_size` (e.g., reducing `2 -> 1` when one parent loses parental rights, adding a slot, rotating `disposer_pk`/`arbiter_pk`/`challenger_pk`, updating `quorums`, or re-anchoring a `contested_burned` slot):

1. **Authorization without old-roster quorum:** Roster transitions are authorized strictly by `disposer_pk + arbiter_pk` co-signing a PSBT spending the current `roster_seal` (`both_of_2(disposer_pk, arbiter_pk)`), combined with `issuer.role_policy` (`link.cred`) signing `seallink-guardian-roster/1` and waiting `effective_delay_blocks`. They NEVER require signatures from the old guardian roster, ensuring deadlocked or burned rosters remain recoverable.
2. The `0x0f` transaction creates `next_roster_policy` (`both_of_2(new_disposer_pk, new_arbiter_pk)`) at `next_roster_vout`, creates any `new_vacant` slot UTXOs at their declared `new_vacant_vout` indices, and anchors `content_addr(seallink-guardian-roster/1)` via `OP_RETURN 0x0f`. Each slot entry in `slots[]` specifies one of three transition actions (each carried-forward outpoint from the immediately preceding revision MAY be referenced at most once, allowing deterministic slot renumbering when shrinking `revision_size`):
   - **`retain_active`:** Carries forward an unspent active slot outpoint `(active_outpoint, guardian_id)` that existed as an active slot in the immediately preceding revision (FORBIDDEN if `disposer_pk` or `arbiter_pk` changed, because the existing `either_of_2` output would still reference the retired `disposer_pk`).
   - **`retain_vacant`:** Carries forward an unspent vacant slot outpoint (`vacant_outpoint`) that existed as a vacant or initial-vacant slot in the immediately preceding revision (never an arbitrary UTXO; FORBIDDEN if `disposer_pk` or `arbiter_pk` changed, because the existing `both_of_2` output would still reference retired keys).
   - **`new_vacant`:** Creates a fresh `both_of_2(new_disposer_pk, new_arbiter_pk)` vacant slot UTXO at `(txid_0x0f, new_vacant_vout)` (REQUIRED for every slot whenever `disposer_pk` or `arbiter_pk` changes, and used to recover `contested_burned` slots or add new slots). **Operational consequence:** because rotating `disposer_pk` or `arbiter_pk` recreates all slots as `new_vacant`, the ward remains without active guardians (fail-closed) for at least one appointment delay window (`appointment_delay_blocks`) until successor appointments complete `0x0d -> 0x0e`.
3. `payload.revision` MUST equal `prev_revision + 1`, `payload.prev_roster_outpoint` MUST equal the spent previous roster outpoint, and `payload` MUST satisfy all `SL-ORIG-016` invariants (`len(slots) == revision_size`, `1 <= num <= den`, `1 <= min <= revision_size`, monotonic `QuorumMap`, `disposer_pk != arbiter_pk`, `effective_delay_blocks >= origin.guardian_policy.appointment_delay_blocks`, and no `retain_active` / `retain_vacant` when `disposer_pk` or `arbiter_pk` changes -> `CHAIN_SCRIPT_UNSUPPORTED`).
4. The new roster takes effect after `effective_delay_blocks` confirmations (`>= origin.guardian_policy.appointment_delay_blocks`). While `roster_seal` is spent and `seallink-guardian-roster/1` is not presented (or fails verification, or walk depth exceeds `256`), verifiers fail closed with `ORIGIN_STATUS_INCOMPLETE`.
5. **Issuer-key survival (`SL-ORIG-008`, `decided`):** Both `seallink-guardian/1` and `seallink-guardian-roster/1` verify `issuer.role_policy` (`link.cred`) **at their confirmed anchor height**, bounded by `0x0b` (`h_c`), so routine issuer key rotation never orphans wards.

---

## 4. Guardianship Terms: Indefinite vs. Calendar Time

| Subject / Mode | `term` Form | Termination Rule (`SL-ORIG-009`, `decided`) |
| --- | --- | --- |
| **Agent / Indefinite** | `{"mode":"indefinite"}` | Lives until slot seal spend, verified `seallink-capacity/1`, verified `seallink-end/1`, or compromise cutoff `h_c`. |
| **Human Minor / Calendar** | `{"mode":"calendar","not_after_unix":T,"ceiling_height":H_max}` | Guardianship ends automatically at calendar majority `T` (bounded by `T <= opened majority_unix` per `SL-ORIG-016`, and never exceeding `H_max`, which is a failsafe ceiling and never extends past `T`). |

**Asymmetric Safety Rule at Majority Boundary (`SL-ORIG-010`, `open` time-interval oracle profile; safety rule `decided`):**
Block intervals drift by weeks over 18 years; chain median time past (MTP, `tip_median_time_past`) is a **MANDATORY** auxiliary necessary constraint (`tip_median_time_past < T` MUST hold for guardian admission; omitting `tip_median_time_past` from `ChainView` when evaluating a ward with `majority_commitment` MUST fail closed with `GUARDIAN_TIME_BOUNDARY`), never sufficient alone.
- Guardian admission is allowed ONLY if the entire credible UTC interval `[t_low, t_high]` lies strictly below `T`, `tip_median_time_past < T`, `claims.majority_commitment` has been opened to `T`, and tip is fresh under `SPEC-02`.
- Once `t_low >= T` for a `person`, guardian authority ceases automatically and unconditionally without requiring any institution (`State 3: GUARDIAN_TRANSFER_PENDING`, immediately revoking former-guardian `0x10` recovery-cancel veto). Advancing to `State 4 (autonomous)` requires cryptographically authenticated emancipation handover or `0x0c` recovery (`SL-ORIG-011`).
- If `[t_low, t_high]` straddles `T`, `tip_median_time_past` is missing or `>= T` while `t_low < T`, tip is stale, or the credible interval cannot be established, admission pauses for BOTH sides (`GUARDIAN_TIME_BOUNDARY`). *(The normative trusted time-interval oracle profile is tracked in `OPEN-QUESTIONS.md`.)*

---

## 5. Ward Admission State Machine, Unified Emancipation, and Subject End

### 5.1 Four Ward Admission States and Unified Authenticated Emancipation (`SL-ORIG-011`, `decided`)

A verifier evaluating any action for an origin-certified actor walks `origin/1`, `status_seal`, `roster_seal`, `binding_seal`, and active slot seals:

| State | Condition | Permitted Admission |
| --- | --- | --- |
| **1. Under Guardianship** | `status_seal` unspent (no `capacity/1` or `end/1`); for `person`, `majority_commitment` opened and `t_high < T` and `tip_median_time_past < T`; active slot(s) at latest effective roster `revision` satisfy `required(derived_event_class)` via `guardian_approvals[]`; confirmed name binding matches current `owner_policy`. | Actions authorized by guardian quorum (and separate service grant where required). |
| **2. Guardianship Halted** | Not in State 3/4, but active slots cannot meet `required(derived_event_class)` (halted, vacant, pending, or `contested_burned`). | None (`GUARDIAN_INACTIVE` if cited slot is inactive; `GUARDIAN_QUORUM_UNMET` if valid active slots fall below `required`). |
| **3. Transfer Pending** | Emancipation trigger reached — either **(a)** calendar majority `t_low >= T` for `person` (automatic, institution-free guardian cutoff), OR **(b)** confirmed `seallink-capacity/1` spent `status_seal` naming `subject_new_owner_policy` (`person` or `agent`) — BEFORE authenticated handover or `0x0c` recovery completes. | None for either side (`GUARDIAN_TRANSFER_PENDING`). Name renewal, revocation, handover transfer, and `dual_party_delayed` recovery (`0x0c`) remain allowed; **former guardians lose `0x10` recovery-cancel veto immediately upon entering State 3** (evaluated at the `0x10` transaction's own block time/height) so a hostile former guardian cannot block handover recovery. |
| **4. Autonomous** | Unified for BOTH `person` and `agent` — requires cryptographically authenticated subject key ownership via EITHER:<br>1. **Cooperative Handover (`capacity/1`):** Confirmed `seallink-capacity/1` spending `status_seal` naming `subject_new_owner_policy` + confirmed `NAME_UPDATE` at `u_xfer >= h_capacity_anchor` transferring the active binding to `subject_new_owner_policy` + confirmed subject-authored `SIGHASH_ALL` `OP_NAME_UPDATE` under `subject_new_owner_policy`; **OR**<br>2. **Governed Recovery (`0x0c` taking effect at/after State 3):** Confirmed `dual_party_delayed` `0x0c` recovery (`seq >= 2`, delay elapsed with no valid `0x10`) binding `origin_id` to a fresh subject registration + confirmed subject-authored `SIGHASH_ALL` self-update, satisfying **strict post-trigger promotion timing**: EITHER `h_rec + delay_blocks >= h_capacity_anchor` (for `capacity/1`, allowing key recovery to fresh `K2 != K1` if `subject_new_owner_policy` `K1` was lost) OR BIP-113 `block_times[h_rec + delay_blocks] >= T` (for calendar majority `T`; a childhood `0x0c` promoted before `T` MUST NEVER auto-emancipate when `T` arrives and MUST remain `GUARDIAN_TRANSFER_PENDING`).<br>**Mandatory pubkey disjointness (`M-9`):** In BOTH paths, the emancipated `owner_policy` MUST share **zero** secp256k1 **32-byte x-coordinates** (matching `ScriptPolicy` disjointness in `SL-LDGR-004`, rejecting `02X`/`03X` negated-point reuse) with `intended_owner_policy` or any pre-trigger guardian update (treating missing `block_time` on pre-trigger updates fail-closed as pre-majority) or childhood `0x0c` owner policy (`GUARDIAN_TRANSFER_PENDING` if any x-coordinate overlaps). Cold observers MUST resolve `block_times[h_rec + delay_blocks]` using strictly verified BIP-113 `mediantime` (never substituting ordinary `header.time`) inside the same observation bracket for every maturity height `<= tip_height`. | Full autonomous protocol admission; guardianship slots permanently `closed`. **Effective active owner policy advances to `effective_binding.owner_policy`** (the emancipated subject's `owner_policy`), enabling autonomous grants, contracts, and routine owner key rotation. |

- **Why State 4 always requires authenticated subject keys:** Calendar majority `T` alone transitions a human ward into State 3 (`GUARDIAN_TRANSFER_PENDING`) as an automatic institution-free safety cutoff, preventing former guardians from acting or blocking recovery. Requiring `seallink-capacity/1` (`subject_new_owner_policy`) or governed `0x0c` recovery to enter State 4 prevents colluding custodians from faking a self-transfer (`A -> B`) to impersonate the newly adult subject, while providing one unified autonomy mechanism for both humans and autonomous agents.
- **Subject End (`SL-ORIG-012`, `decided`):** An eternal `seallink-end/1` record spending `status_seal` terminally (`0x09`, `status_prev_outpoint` matching spent seal, creating no successor `status_seal`) permanently closes all guardianship slots and refuses all future admission (`SUBJECT_ENDED`). Silence or lost keys NEVER constitute proof of end.

---

## 6. Dual-Mode Name Recovery (`name_recovery`) and Seal Continuation

`seallink-origin/1` immutably declares one of two recovery policies at issuance (`SL-ORIG-013`, `decided`):

1. **`"mode": "none"` (Irreversible Binding — autonomous/organization origins ONLY):** FORBIDDEN whenever `guardian_policy` is present (`WIRE_MEMBER`). No third party can ever re-bind `origin_id` to a new ledger name. Attempting recovery refuses `RECOVERY_FORBIDDEN`.
2. **`"mode": "dual_party_delayed"` (Governed Recovery):**
   - `origin/1` pins `disposer_pk`, independent `arbiter_pk` (`BranchKeySpec`, `disposer_pk != arbiter_pk`), `delay_blocks >= 144` (recommended `>= 1008`), and a `both_of_2(disposer_pk, arbiter_pk)` `recovery_seal`.
   - To recover after catastrophic key loss (or refusal by former guardians to execute a Path A / Path B emancipation handover), both `disposer_pk` and `arbiter_pk` co-sign a transaction `T_rec` spending the live `recovery_seal` with `OP_RETURN 0x0c` committing a new `seallink-name-binding/1` (`seq = prev_binding.seq + 1`, naming the new confirmed registration, new `owner_policy`, `supersedes_binding_id = id(prev_binding)`, AND continuation `next_recovery_vout` + `next_recovery_policy = both_of_2(disposer_pk, arbiter_pk)`).
   - Once `T_rec` confirms at `h_rec`, the live recovery seal advances to `(T_rec, next_recovery_vout)`. During `[h_rec, h_rec + delay_blocks)`, the previous binding stops admitting and the new binding sits in `pending_delay` (`RECOVERY_FORBIDDEN` for both bindings, enforced consistently for BOTH live tip evaluation and historical `at_height` evaluation whenever `h_rec <= eval_h < h_rec + delay_blocks` without a valid `0x10` cancel).
   - **Live-owner cancellation veto (`SL-ORIG-014`, `decided`):** At any block strictly prior to `h_rec + delay_blocks` (and `h_cancel <= eval_h` for historical evaluation) — PROVIDED the origin was NOT in State 3 (`transfer_pending`) **at `(h_cancel, cancel_block_time)` itself** (non-retroactive lockout: when `claims.majority_commitment` is opened to `T`, `cancel_block_time` [BIP-113 `mediantime`] MUST be present and strictly `< T`, failing closed as locked out if omitted; and `h_cancel < h_capacity_anchor` for any confirmed `capacity/1`, UNLESS the origin had already completed authenticated State-4 emancipation strictly prior to `h_cancel`; **rotating guardian key `W1 -> W2` prior to `T`/`h_cap` MUST NEVER bypass State-3 lockout**, while an already-emancipated State-4 adult MAY cancel a subsequent rogue `0x0c`; a valid `0x10` veto confirmed before lockout is NEVER retroactively invalidated after `T` or later emancipation) — the live binding `B_k`'s exact `(name, registration, owner_policy)` MAY broadcast an owner-authored (`SIGHASH_ALL`) `OP_NAME_UPDATE` containing `OP_RETURN 0x10` (`RECOVERY_CANCEL`) committing `id(pending_name_binding/1)`. Verifiers MUST scan the entire confirmed update history of `B_k.registration` during `[h_rec, h_rec + delay_blocks)` (never an unrelated re-registration of the same spelling, and never losing a confirmed `0x10` after subsequent routine owner key rotation or expiry). Observing confirmed `0x10` cryptographically proves the old keys are alive, permanently aborts the pending recovery (`RECOVERY_FORBIDDEN` for the cancelled binding), **immediately restores admission under `B_k`**, and preserves the continued `recovery_seal` at `(T_rec, next_recovery_vout)` for any genuine future recovery.
   - Old grants bound to the old name/key NEVER carry over to a recovered name.

#### Recovery Seal State Transition Table

| Current State | Observed Chain Event | Next State | Admitted Binding |
| --- | --- | --- | --- |
| `active_binding(B_k)` | `recovery_seal` unspent. | `active_binding(B_k)` | `B_k` |
| `active_binding(B_k)` | **Unconfirmed** spend of `recovery_seal` in mempool, OR `recovery_seal` absent from UTXO with unknown spending tx. | `incomplete` (transient) | None (**`ORIGIN_STATUS_INCOMPLETE`**; NEVER burns `recovery_seal` without a provably confirmed malformed spend). |
| `active_binding(B_k)` | Confirmed valid `0x0c` spend (`T_rec` at `h_rec`) creating `next_recovery_policy` at `next_recovery_vout` committing digest `H`, where the presenter **withholds** a `seallink-name-binding/1` with `id == H`. | `incomplete` | None (**`ORIGIN_STATUS_INCOMPLETE`**; NEVER silently reverts to `B_k`). |
| `active_binding(B_k)` | Confirmed valid `0x0c` spend (`T_rec` at `h_rec`, `seq = k + 1`, `supersedes_binding_id = id(B_k)`) creating `next_recovery_policy` at `next_recovery_vout` committing presented `B_{k+1}`. | `pending_recovery(B_{k+1})` (successor seal `(T_rec, next_recovery_vout)`) | None (`RECOVERY_FORBIDDEN` during delay). |
| `pending_recovery(B_{k+1})` | Owner-authored `SIGHASH_ALL` `OP_NAME_UPDATE` in confirmed history of `B_k.registration` (not locked out at its own `block_height`/`block_time`) with `0x10` committing `id(B_{k+1})` confirmed in `[h_rec, h_rec + delay_blocks)`. | `active_binding(B_k)` (successor seal `(T_rec, next_recovery_vout)`) | **`B_k` restored immediately**; `B_{k+1}` permanently aborted (`RECOVERY_FORBIDDEN`). |
| `pending_recovery(B_{k+1})` | Tip reaches `H >= h_rec + delay_blocks` with no valid `0x10` cancel. | `active_binding(B_{k+1})` | **`B_{k+1}` active**; `B_k` permanently superseded (`ORIGIN_BINDING_INVALID`). |
| `active_binding(B_k)` | **Confirmed** spend of `recovery_seal` that is provably malformed on chain (no valid `0x0c` or missing valid `next_recovery_policy` continuation output), OR confirmed `0x0c` whose verified preimage `id == H` violates `seq`/`origin_id`/`supersedes_binding_id`. | `recovery_burned` (active binding `B_k` preserved; no future recovery possible) | **`B_k` continues admitting normally**; any future recovery attempt refuses `RECOVERY_FORBIDDEN`. *(Prevents a malformed recovery spend from serving as an unvetoable kill switch against a live identity while preventing withholding attacks.)* |

### 6.1 Voluntary Name Rebinding (`0x13 VOLUNTARY_REBIND`) and 5-Subphase Deterministic Automaton (`SL-ORIG-017`, `decided`)

An **autonomous (`State 4`)** origin-certified subject (under EITHER `name_recovery.mode = "dual_party_delayed"` OR `"none"`) MAY voluntarily migrate its active `origin_id` binding from current binding `B_1` to a clean new registration `B_2` (`binding_mode = "voluntary"`, `seq = prev + 1`) using unmodified Namecoin Core `nc28.0` (`nVersion = 0x7100`, max 1 name-input and max 1 name-output per transaction):

1. **Discriminated `seallink-name-binding/1` (`schemas/guardian.schema.json`):** Every `seallink-name-binding/1` carries a mandatory `binding_mode` discriminator: `"initial"` (`seq == 1`, `0x0c` via `binding_seal`), `"recovery"` (`seq >= 2`, `0x0c` via `recovery_seal` with `next_recovery_vout`/`next_recovery_policy`), or `"voluntary"` (`seq >= 2`, `0x13` with `consent_outpoint` and `delay_blocks ∈ [max(144, nr.delay_blocks), 35000]`, strictly below Namecoin mainnet's `36000`-block expiry so `B_1` cannot expire before its cancellation window closes).
2. **Three-step on-chain ceremony:**
   - **Step 1 (`T_offer` at `h_offer < h_13`):** Owner of `B_2` (`B_2.owner_policy`) broadcasts a confirmed owner-authored (`SIGHASH_ALL`) `OP_NAME_UPDATE` (`nVersion = 0x7100`) on `B_2.registration` creating a non-name native SegWit `consent_utxo = (T_offer, consent_vout)` locked strictly to `compile(B_2.owner_policy)`. `B_2` MUST remain un-expired, writer-verified (`SL-LDGR-007`), free of any `link.origin` (until Step 3 `h_act >= h_13 + D`), and invariant in `B_2.owner_policy` across the ENTIRE interval **`[h_offer, h_13 + D]`** (including `(h_offer, h_13)`; pre-offer key rotations strictly before `h_offer` are permitted and MUST NOT block Step 3 activation). Spending `consent_utxo` before `T_rebind` cancels the offer at UTXO consensus level.
   - **Step 2 (`T_rebind` at `h_13`):** Single PSBT (`nVersion = 0x7100`, Witness Profile `W`, matching inputs/outputs strictly by prevout & compiled script without hardcoded `vin`/`vout` indices) spending both `B_1`'s previous name UTXO (under current writer-verified `eff_pol_1 = effective_binding.owner_policy` immediately before `T_rebind`, allowing routine cold `owner_policy` rotation on `B_1` prior to `T_rebind` while verifying `b1_updates[0].owner_policy == active_binding.owner_policy`) and `consent_utxo` (under `B_2.owner_policy`), updating `B_1` to exact canonical `value = "{}"` while **preserving `compile(eff_pol_1)` unchanged** (so `0x10` cancellation and post-rebind `0x0b` compromise breaks remain executable on `B_1`), and carrying one zero-value owner-authored (`SIGHASH_ALL`) `SLNK 0x13 VOLUNTARY_REBIND` frame committing `object_id(B_2)`. A non-`SIGHASH_ALL` `0x13` frame (or a `0x13` confirmed while the origin is NOT yet autonomous `State 4`) is semantically inert and MUST NOT block admission. An owner-authored `0x13` on an autonomous origin whose preimage `B_2` is withheld or lost enters an **unknown-preimage pending window** `[h_13, h_13 + 35000)`: admission refuses `ORIGIN_STATUS_INCOMPLETE` during the window, while `0x10` (committing the frame's 32-byte commitment on `B_1`) OR a `dual_party_delayed` `0x0c` recovery cleanly rescues the origin (if neither occurs by `h_13 + 35000`, the origin fails closed `ORIGIN_STATUS_INCOMPLETE` until rescued by `0x0c`). Any invalid presented `0x13` preimage or failed precondition is deterministically rejected without setting `recovery_burned`. **Active-log operational precondition:** an actor operating an active `0x14` transparency/denial log (`SPEC-05 §6`) MUST terminate (`terminal = true`) that log on `B_1` before executing `0x13`, because `log_id` binds `issuer_name` and `issuer_registration`.
   - **Delay window `[h_13, h_13 + D)` & two cancellation channels:** During `[h_13, h_13 + D)`, both `B_1` and `B_2` refuse **`RECOVERY_FORBIDDEN`**. Strictly prior to `h_13 + D` (inclusive of `H == h_13`): (a) under `dual_party_delayed`, a valid `0x0c` (`disposer + arbiter`, `supersedes_binding_id = id(B_1)`) intercepts `0x13` cleanly without `recovery_burned` and enters `pending_recovery`; (b) under all modes, an owner-authored (`SIGHASH_ALL`) `0x10` (`id(B_2)`) on `B_1` (under `eff_pol_1`) OR `B_2` (under `B_2.owner_policy`) immediately aborts `0x13` and restores `B_1`.
   - **Step 3 (`awaiting_activation` gate at `h_act >= h_13 + D`):** Upon maturing at `H == h_13 + D` with `B_2` intact across `[h_offer, h_13 + D]`, `B_2` supersedes `B_1` (`B_1` permanently refuses `ORIGIN_BINDING_INVALID` for live admission) and enters **`awaiting_activation`** until `B_2.owner_policy` confirms an owner-authored (`SIGHASH_ALL`) `OP_NAME_UPDATE` at `h_act >= h_13 + D` writing `link.origin = origin_id` (and continuing writer-verified / non-expired through `eval_h`, updating `effective_binding.owner_policy` to the current writer-verified policy on `B_2`). While in `awaiting_activation`, live admission refuses `ORIGIN_BINDING_INVALID` and a second `0x13` (`B_2 -> B_3`) is forbidden, while emergency `0x0c` recovery remains permitted.
3. **Deterministic 5-subphase per-height order (`1 -> 2 -> 3 -> 4 -> 4b`, zero `tx_index` dependence) & fail-closed automaton budget:** Verifiers schedule ONLY relevant state-transition heights (status/emancipation, `0x0c`/`0x13` proposals and deadlines, `0x10` cancels, and Step-3 activation — NEVER ordinary renewals or routine updates), enforce a fail-closed upper bound of `MAX_AUTOMATON_STEPS = 1024` (refusing **`ORIGIN_STATUS_INCOMPLETE`** — NEVER returning partial active state — if exceeded), and apply `max_history_steps` consistently across every lineage walk. For every ascending event height `H` in `[h_bind, eval_h]`:
   - **Phase 1:** Apply `status_seal` / emancipation handover (including delayed `H_self > H_promo` self-update emancipation for post-trigger `B_rec`) and Step 3 `B_2` activation.
   - **Phase 2:** Mature pending `0x0c` (`H == h_rec + D_rec`, resetting any superseded `emancipated_owner_policy` on post-emancipation `0x0c` recovery and tracking `effective_binding.owner_policy` on autonomous recoveries) and pending `0x13` (`H == h_13 + D_13`, aborting back to `B_1` if `B_2` violated `[h_offer, H]` invariance).
   - **Phase 3:** Apply `0x0c` intercept and `0x10` cancellations on previously opened pending transitions (`H < deadline`; an already-emancipated `State 4` origin MAY cancel a subsequent `0x0c` via `0x10` even after calendar majority `T` or `capacity/1`).
   - **Phase 4:** Apply new proposals, processing `0x0c` **strictly before** `0x13` (so same-block `0x0c` beats `0x13` without `recovery_burned`).
   - **Phase 4b:** Process same-block `0x10` cancellations confirmed at `H == h_rec` or `H == h_13` against transitions opened in Phase 4, enforcing exact half-open windows `[h_start, h_start + D)`.
4. **Lineage error isolation (`first_error_height`), `origin_bundle` wiring, & full `NamePin` verification:** Independent re-registrations of a spelling live in distinct `name_registrations[name][]` lineages (`SPEC-02 §2.2`), and `first_error_height` bounds history walks for superseded `B_1` at `H > cutoff` so post-rebind corruption of `B_1` NEVER poisons completed `B_2` (while NEVER masking `history_truncated` inside `resolve_name`). Every live entrypoint resolving a name that carries a cancelled or resolved `0x13` in confirmed history (`verify_grant`, `verify_credential`, `verify_notary_act`, `verify_assent`, `verify_auth_challenge`, `verify_owner_command`, `verify_session_open`, `verify_federation_disclosure`, `verify_migration`, `verify_release`) MUST pass the subject's `origin_bundle` into `verify_origin_and_status` (using `allow_unresolved_voluntary_rebind = true` ONLY after `verify_origin_and_status` proves the binding active and the `0x13` resolved/cancelled) and verify exact `NamePin` equality (`_name_pin_equal(effective_binding, presented_pin)` -> `ORIGIN_BINDING_INVALID` if superseded). `verify_assent` MUST additionally check `registered_bindings` so a pre-`link.origin` `0x0c`-bound name cannot bypass `origin_bundle` verification.
5. **Post-rebind `0x0b` boundary:** `0x0b KEY_COMPROMISE_BREAK` for role keys published on `B_1` remains authenticated strictly on `B_1.registration` (`eff_pol_1`); keeping `B_1` renewed during any audit window preserves `0x0b` reachability for pre-rebind signatures (`GUIDE-01 §1`).

---

## 7. Security Considerations

- **Three-place key custody limit:** A `2-of-3` child name (`Parent A`, `Parent B`, `Notary`) survives any 1 lost share, but any 2 colluding holders can spend the name UTXO. Preventing both single-point loss and 2-party collusion requires `3-of-4` with an independent 4th custodian.
- **Name renewal obligation:** Over an 18-year childhood on Namecoin (`D = 36000`), guardians execute ~27–30 renewals. Off-chain agreements SHOULD define when the 3rd custodian co-signs renewals while keeping the on-chain script at full threshold (`SL-LDGR-006`).
- **Compromised issuer key:** Independent `arbiter_pk` requirements (`SL-ORIG-007`, `SL-ORIG-013`, `SL-ORIG-015`) prevent unilateral appointment, roster takeover, or name recovery; institutional authorities SHOULD configure `BranchKeySpec` native `m-of-n` (`2 <= n <= 5`) or qualified threshold ECDSA for `disposer_pk`, `arbiter_pk`, `challenger_pk`, and cold multisig `owner_policy`.
- **Institutional DoS boundary on `status_seal`:** Because a non-`0x09` or malformed spend of `status_seal` transitions the status spine to terminal `incomplete`, a malicious or misconfigured holder of the `status_seal` key (`capacity_authority` / `end_authority`) can cause an institutional denial of service that fails safely closed (`ORIGIN_STATUS_INCOMPLETE`), halting future admission for that origin without enabling forged emancipation or forged subject end. Conversely, a malformed spend of `recovery_seal` burns only future recovery (`recovery_burned`) without killing the active binding `B_k`. Institutional authorities SHOULD guard `status_seal` keys with cold native `P2WSH` multisig or qualified threshold ECDSA custody.

---

## 8. References

- **Normative:** [BIP-112], [BIP-141], [BIP-174], [BIP-340], [RFC8785].
- **Informative:** [RFC8448], [NC28].

---

### `SPEC-005` — SPEC-05: N-Party Salted Contracts, Credentials & Verifiable Termination

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `5` · **Revision:** `rev_l2ucobbk2zocygft5mnpligoqy`
- **Grounded On Premises:** `SPEC-004`, `SPEC-003`
- **Supports Downstream:** `SPEC-006`, `PROF-002`, `PROF-001`, `SPEC-007`, `REG-001`

# SPEC-05: Contracts, Symmetric Assent, Verifiable Credentials, and General Notary Acts

- **Version:** `1.0.0-draft.12`
- **Status:** `draft` (normative rules `decided`)
- **Evidence / Maturity:** `vectors` (`vectors/wire-jcs-and-hashes.json`, `vectors/trace-02-guardian-succession-assent.json`, `vectors/refusal-coverage-matrix.json`)
- **Registries:** `registry/object-types.json`, `registry/key-roles.json`, `registry/opreturn-actions.json`, `registry/refusal-codes.json`, `registry/artifact-schemes.json`
- **Schemas:** `schemas/contract.schema.json`, `schemas/credential.schema.json`, `schemas/log.schema.json`

---

## 1. Relationship Between Grants and Contracts

In SealLink v1.0, a **unilateral grant (`SPEC-06`) is the base authorization primitive**: it requires no recipient assent and imposes no obligations on the recipient. A **contract (`seallink-contract/1`)** is the bilateral or multilateral overlay that adds mutual agreement, obligations, framework governance, and shared or arbiter-controlled termination (`SL-CONT-001`, `decided`).

- A contract MAY exist without any grant (e.g., an anchored agreement between two people or organizations).
- Any action profile imposing payment, work, rental, or liability obligations on the recipient (such as `rental` or contract-bound `agent/session`) MUST declare `requires_contract = true`; executors refuse unilateral grants for such actions (`GRANT_CONTRACT_REQUIRED`).

---

## 2. N-Party Structured Contracts (`seallink-contract/1`)

### 2.1 Structure, Salted Selective Disclosure, and Machine-Clause Completeness (`SL-CONT-002`, `decided`)

A `seallink-contract/1` object (`<= 65536` bytes, `schemas/contract.schema.json`) binds `N >= 2` parties (any combination of people, organizations, agents, or unverified actors):

1. **Header fields & party binding:** `type`, `network`, `genesis`, `profile`, `contract_salt` (32 CSPRNG bytes, preventing offline guessing of short contracts), `parties[2..32]` — where each entry carries a mandatory unique-within-contract **`party_id`** (`^[a-z0-9][a-z0-9._-]{0,63}$`, allowing multiple parties to share a legal `role` such as co-tenants `"tenant"` with `"tenant-1"` and `"tenant-2"`; duplicate `party_id` refuses `WIRE_MEMBER`) and is either an **autonomous party** `{party_id, role, name_pin?, signing_policy: ThresholdPolicy}` or a **ward party** `{party_id, role, ward_origin_id, name_pin}` (omitting static `signing_policy` so guardian succession never invalidates a live contract) — `window` (`not_before_height`, optional `not_after_height`, optional calendar `not_after_unix`), optional `machine_clause_indices`, optional `framework_id`, optional/required `seal`, optional `assent_output`, optional `config_sha256`, and optional `moderation`.
   - **Autonomous `name_pin` & ward detection:** Whenever an autonomous party declares `name_pin`, the verifier MUST verify `(name, registration, owner_policy)` on the active chain, verify `party.signing_policy` matches that name's `link.grant` policy at the contract anchor height (or current tip pre-anchor), AND perform history-based origin detection (`SL-ORIG-003`): if that registration belongs to a non-emancipated ward, refusing `WARD_AUTONOMOUS_FORBIDDEN` prevents a ward from bypassing guardianship by listing itself as an autonomous party.
   - **Distinct party identities:** All entries in `contract.parties[]` MUST represent pairwise-distinct party identities (comparing `(name, registration, canonical owner_policy)` when `name_pin` is present, or `ward_origin_id`, or canonical `signing_policy` for key-only parties; duplicate party identities refuse `CONTRACT_TERMS_MISMATCH`).
   - **Grant participant binding:** For any grant bound to `contract_id`, BOTH the grant's `issuer` and its `recipient` MUST correspond to distinct parties listed in `contract.parties[]` (by `(name, registration, owner_policy)` for named actors, or exact `signing_policy` match for key/group recipients; `CONTRACT_TERMS_MISMATCH` otherwise).
2. **Clauses, Closed `ClauseObject` / `MachineClauseTerms`, & Selective Disclosure:** Each disclosed clause `i` conforms to the closed `ClauseObject` schema (`schemas/contract.schema.json`, `minProperties: 1`, `additionalProperties: false`): optional `title` (single-line string `1..256`), optional `text` (`1..16384`, where `\n` is allowed per `SL-WIRE-005`), and optional `machine_terms` (`MachineClauseTerms`, closed: required `capabilities[1..64]`, optional `config_sha256`, optional `not_before_height`, optional `not_after_height`). The contract stores ONLY the ordered array `clause_commitments[]` where:
   ```text
   clause_commitments[i] = H_tag("seallink-clause/1", salt_i || canonical_JCS(clause_i))
   contract_id           = SHA256(canonical_JCS(seallink-contract/1))
   ```
   When a grant binds `contract_id` (and optionally `framework_id`), both complete contract documents MUST be presented (`CONTRACT_NOT_PRESENTED`), MUST recompute to their bound identifiers (`CONTRACT_ID_MISMATCH`), and MUST NOT have persisted `contract` or `framework` closures in the local journal (`SEAL_SPENT`).
3. **Deterministic machine-clause completeness & narrowing:** Every clause index carrying machine-enforced terms MUST be listed in strictly ascending order in `machine_clause_indices[]` (with every index `< len(clause_commitments)`). An executor MUST require disclosure of `(salt_i, clause_i)` for EVERY index `i` in `machine_clause_indices[]`, verify `commit(salt_i, clause_i) == clause_commitments[i]`, validate `clause_i` against `ClauseObject` requiring `clause_i.machine_terms` to be present and valid under `MachineClauseTerms`, and mechanically verify that: (a) every capability in `grant.capabilities[]` narrows (`SL-WIRE-017`) at least one capability declared across the disclosed `machine_terms.capabilities[]`, (b) any declared `machine_terms.config_sha256` equals `contract.config_sha256`, and (c) the grant's block window nests inside any declared `machine_terms.not_before_height` / `machine_terms.not_after_height` (`CONTRACT_TERMS_MISMATCH` on missing disclosure or mismatch). Prose-only clauses outside `machine_clause_indices[]` MAY remain undisclosed to the executor.
4. **Framework Nesting & Window Enforcement (`SL-CONT-003`, `decided`):** A contract MAY name at most one `framework_id`, and a framework contract MUST NOT name another framework contract (maximum nesting depth = 1). Every grant's block window MUST nest inside its bound contract's window (`not_before_height` and optional `not_after_height`), which MUST nest inside its framework contract's window (`CONTRACT_TERMS_MISMATCH` on violation). Whenever `contract.window.not_after_unix` or `framework.window.not_after_unix` is present, verifiers MUST refuse `GRANT_WINDOW_CLOSED` once decision time `now >= not_after_unix`.

### 2.2 Symmetric Native Assent (`seallink-assent/1`) and Anchoring (`SL-CONT-004`, `decided`)

1. **Symmetric off-chain assent (`AssentPayload`):** Every `seallink-assent/1` (`<= 32768` bytes, accommodating multi-guardian `guardian_approvals[]` and up to 32-of-32 `SignatureSet`) carries closed members `(type, network, genesis, target_type, target_id, party_id, party_role, issued_at, expires_at, nonce)` plus optional `party_name` (REQUIRED when `target_type ∈ {"seallink-guardian/1", "seallink-migration/1"}`, and verified against `party.name_pin.name` when present on contracts) and optional `guardian_context` (REQUIRED for ward parties; paired strictly with `guardian_approvals[]`). A contract is concluded when EVERY distinct `party_id` in `parties[]` is covered 1-to-1 by a valid `seallink-assent/1` (`target_type = "seallink-contract/1"`, `target_id = contract_id`, matching `party_id` and `party_role == party.role`; duplicate or missing `party_id` assents refuse `CONTRACT_ASSENT_INVALID`):
   - Permitted signer roles for `seallink-assent/1` are strictly `grant` and `guardian_quorum` (`registry/object-types.json`, coherent with `registry/key-roles.json`); `auth` and `device` keys MUST NEVER sign `seallink-assent/1` (`WIRE_SIGNATURE`).
   - For an **autonomous party** (`signing_policy` present), `seallink-assent/1` uses the ordinary `{"payload","signatures"}` envelope whose `signatures.policy` MUST strictly equal `party.signing_policy` (`SL-WIRE-013`).
   - For a **ward party** (`ward_origin_id` present, `SPEC-04`), `seallink-assent/1` MUST carry `payload.guardian_context` (`origin_id == party.ward_origin_id`, `ward_name == party.name_pin.name`, `event_class = "contract_assent"`, `revision` matching that ward's active roster revision) and top-level `guardian_approvals[]` satisfying `required("contract_assent")` across distinct active guardian slots (`SL-ORIG-006` refusal precedence: `WARD_AUTONOMOUS_FORBIDDEN`, then `ORIGIN_UNVERIFIED`, then `GUARDIAN_INACTIVE`, then `WIRE_SIGNATURE`, then `GUARDIAN_QUORUM_UNMET`). Contracts MAY include **multiple distinct ward parties**; verifiers MUST resolve each ward party against its own origin bundle keyed by `party.ward_origin_id` (`ORIGIN_UNVERIFIED` if any ward party lacks a verified matching origin bundle).
   - **Historical ward representation at confirmed anchor height `h_anchor`:** Once a contract is anchored on chain at confirmed height `h_anchor` (via `0x07` or `0x01`), each ward party's `seallink-assent/1` — specifically its ward name resolution (`party_name` vs active binding at `h_anchor`), active guardian roster revision, active slot states, and each approving guardian's `link.grant` signing policy — MUST be verified **at `h_anchor`** (and checked against any retroactive `0x0b` `CredentialBreak` for `role = "grant"`: `h_anchor < h_c` survives, while `h_anchor >= h_c` refuses **`CRED_ISSUER_CLOSED`**), rather than against tip. Consequently, subsequent `0x0f` roster revisions or guardian key rotations NEVER break already-concluded contracts, while contract window, unspent contract seal, and any *new* ward grants/invocations continue to be evaluated at tip.
   - **Assent freshness anchored at conclusion/issuance:** Assent freshness is evaluated strictly against the confirmed **`block_time`** of the `0x07` contract anchor (or confirmed `0x01` grant anchor for unanchored contract grants; missing anchor `block_time` MUST fail closed with `CHAIN_FRAME_INVALID` — NEVER silently falling back to local wall-clock `now`) using exact bounds:
     ```text
     issued_at <= anchor_time < expires_at   AND   expires_at - issued_at <= 259200   AND   anchor_time - issued_at <= 259200
     ```
     (`<= 72` hours; `CONTRACT_ASSENT_INVALID` on stale, expired, overlong, or post-dated assent at anchor time). Concluded contracts therefore remain valid throughout their declared `window` without re-testing assent freshness against later invocation wall-clock time.
2. **Contract anchor (`0x07`):** A contract is anchored via `OP_RETURN` action `0x07` committing `contract_id` (`loc_type = 0x00` default for private contracts).
3. **Optional on-chain assent:** Parties MAY additionally name a confirmed `N-of-N` `P2WSH` `assent_output` in `seallink-contract/1` and have the `0x07` anchor transaction spend it (`SIGHASH_ALL` on all signatures), proving mutual assent on chain even to observers who never see contract plaintext.

### 2.3 The Contract Seal Decides Termination (`SL-CONT-005`, `decided`)

1. **Mandatory seal before signing:** Every framework contract and every contract under which any grant is issued MUST name a confirmed `seal` whose `script_policy` conforms to `ContractSealScriptPolicy` (`key`, `multisig`, `either_of_2`, `both_of_2`, or `arbiter_or_both`) created **before** parties sign `seallink-assent/1`. Signing services and verifiers MUST check confirmation and exact compiled `ScriptPolicy` match of both the bound contract's seal and any named framework contract's seal on their own node (`CONTRACT_SEAL_MISSING` on conclusive absence/mismatch; `SEAL_UNAVAILABLE` on inconclusive read).
2. **Script derives termination type — never prose:** Every reader, renderer, and UI MUST derive the contract's termination type strictly from `seal.script_policy` (`SL-LDGR-004`):
   - `{"kind":"key"}` or `{"kind":"multisig"}` -> **`issuer_only`**
   - `{"kind":"branch","template":"either_of_2"}` -> **`either_party`**
   - `{"kind":"branch","template":"both_of_2"}` -> **`both_together`**
   - `{"kind":"branch","template":"arbiter_or_both"}` -> **`arbiter`**
   A prose clause describing termination binds parties as text only and NEVER ends a contract or overrides the script-derived type.
3. **One spend ends all grants:** Spending a contract or framework seal (`SEAL_SPENT`) durably terminates every grant bound to that contract (or framework) upon first observation and records a durable `contract` / `framework` closure. The spending transaction SHOULD carry `OP_RETURN` action `0x08` committing `typed_digest(seallink-termination/1)` (`SIGHASH_ALL`), where `seallink-termination/1` is signed under the terminating party's or arbiter's `grant` / contract signing policy; however, the spend alone terminates the contract regardless of whether `0x08` is valid or present.

### 2.4 Agreed Configuration Hash (`SL-CONT-006`, `decided`)

Any contract profile under which a runtime launches a configured agent (`profiles/PROFILE-agent-v1.md`) MUST require `config_sha256`. A runtime launcher that cannot reproduce `config_sha256` from the exact profile, skills, and tools it is about to launch MUST refuse to start (`CONTRACT_CONFIG_MISMATCH`).

---

## 3. Violation Verdicts and Salted Request Attribution (`seallink-verdict/1`)

For moderated contracts (e.g., hosted services or agent sessions), `seallink-contract/1` MAY declare `moderation: {rules_sha256, moderator_key, moderator_kind}` (`SL-CONT-007`, `decided`):

1. Each recorded violation is a moderator-signed `seallink-verdict/1` chained via `ordinal` and `prev_verdict_id`, committing to `rules_sha256`, `violated_rule`, `request_salted_sha256`, and `response_salted_sha256`.
2. **Salted invocation attribution:** To allow dispute evidence without exposing plaintext on chain or enabling dictionary guesses against short messages, `seallink-invocation/1` MAY include a fresh 32-byte `content_salt` (distinct from `nonce`), with `salted_hash = SHA256(content_salt || plaintext_bytes)`.
3. A grant-seal revocation spend MAY include `OP_RETURN` action `0x03` committing `typed_digest(seallink-verdict/1)`. Closure still follows the seal spend alone; the verdict frame supplies auditable dispute evidence.

---

## 4. Verifiable Credentials (`seallink-credential/1`)

Third-party attestations about a subject — diplomas, licenses, notary credentials, human-verification claims (`subject-claim`), runtime isolation audits (`agent-audit`), and work-completion acts — share one object type: **`seallink-credential/1`** (`SL-CONT-008`, `decided`).

### 4.1 Lifecycles, Anchoring, and Compromise Cutoff `h_c`

1. **Signing role:** Signed ONLY by the issuer's `link.cred` role policy (`issuer.role_policy`, verified per `SL-IDEN-003` and `SL-WIRE-013`). A credential is NEVER a grant and confers zero execution authority by itself; verifier policies may only use credentials to narrow admission.
2. **Signed-form anchoring (`0x09`):** Every credential MUST be anchored via a presenter-supplied confirmed `OP_RETURN` action `0x09` transaction (`anchor_txid`) on the active chain committing **`content_addr = SHA256(signed_bytes)`**, proving the signature existed at or before confirmed block `h_anchor` (`CRED_ANCHOR_MISSING`). Presenters SHOULD supply the earliest confirmed `0x09` anchor transaction (because an earlier `h_anchor < h_c` strictly dominates a later anchor; Tier 1 Namecoin nodes do not maintain a global `OP_RETURN`-content index).
3. **Two lifecycles and subject binding modes (`key`, `name`, `origin`):**
   - **`eternal`:** MUST NOT carry `revocation_seal`; `not_after_height` / `not_after_unix` optional. Verified against the historical registration lineage matching `issuer.registration` at `h_anchor` (`link.cred` role policy active at `h_anchor`). Similarly, if `subject.mode = "name"`, `subject.name_pin` `(name, registration, owner_policy)` is verified at **`h_anchor`** (so an eternal diploma survives both issuer and subject name expiry/transfer). If `subject.mode = "origin"`, the presenter MUST supply a verified `origin_bundle` matching `subject.origin_id` (`ORIGIN_UNVERIFIED` if omitted or invalid), and the verifier verifies **historical origin existence and trusted issuance** (`h_origin <= h_anchor`, confirmed `binding_seal` and `status_seal` UTXOs at `<= h_anchor` [failing closed `ORIGIN_STATUS_INCOMPLETE` if missing/unconfirmed], valid `name_binding` if supplied, and `h_origin < h_c` under any origin-issuer `0x0b` break) — independent of whether an initial `0x0c` name binding had already confirmed at `h_anchor`, and independent of subsequent emancipation, status change, `seallink-end/1`, or name transfer.
   - **`revocable`:** MUST carry a confirmed `revocation_seal`; `not_after_height` / `not_after_unix` optional. By default verifies the issuer's `link.cred` role policy, `subject.name_pin` (when `subject.mode = "name"`), and active `origin_bundle` status (when `subject.mode = "origin"`, `ORIGIN_UNVERIFIED` if missing/invalid) current at tip (exceptions such as `seallink-guardian/1` verify issuer at `h_anchor`, `SL-ORIG-008`). Spending the seal closes the credential (`SEAL_SPENT`); spending with `OP_RETURN 0x0a` (`typed_digest(seallink-credential-withdrawal/1)`) records `CRED_REVOKED_FOR_CAUSE` (`seallink-credential-withdrawal/1` is an unsigned cause record authenticated by the on-chain spend of `revocation_seal`; when presented alongside `0x0a`, verifiers validate its closed schema and exact `credential_id` / `typed_digest` match against the `0x0a` frame; a `0x0a` spend without an off-chain document still revokes permanently and NEVER admits).
4. **Owner-authenticated compromise break `h_c` (`0x0b`, `SL-CONT-009`, `decided`):**
   - If an issuer's, notary's, release publisher's, or guardian's `cred`, `notary`, `grant`, or `release` role policy (current or retired) is compromised, the actor's cold `name_owner` `ScriptPolicy` broadcasts an `OP_NAME_UPDATE` (removing/replacing the role if current, signed `SIGHASH_ALL`) containing the 50-byte `0x0b` frame embedding `h_c_le64` (`<= inclusion_height`) and `typed_digest(seallink-credential-break/1)`.
   - Because verifiers reconstruct `seallink-credential-break/1` (`schemas/credential.schema.json#/$defs/CredentialBreak`, with `role ∈ {"cred", "notary", "grant", "release"}`) directly from the name history — using the confirmed spent previous name output `name_input` (whose trailing script MUST equal `compile(issuer.owner_policy)` and whose spend MUST pass `SL-LDGR-007`), `issuer` `NamePin`, `role`, candidate historical canonical `compromised_policy` (`ThresholdPolicy` without `"alg"`), and on-chain `h_c` — withholding off-chain break documents cannot hide a compromise.
   - For the exact affected `(issuer, registration, owner_policy, role, compromised_policy)` whose reconstructed `typed_digest(seallink-credential-break/1)` matches the `0x0b` frame commitment: anchors at `h_anchor < h_c` (e.g., `h_anchor = h_c - 1`) **survive**, while anchors at `h_anchor >= h_c` (`h_anchor = h_c` or `h_anchor = h_c + 1`) durably refuse **`CRED_ISSUER_CLOSED`** (for eternal and revocable credentials, notary acts, AND both historical and live-tip ward `grant` approvals). Multiple breaks matching the same policy narrow by `min(h_c)`. Durable `role` closures in `FencedJournal` MUST be keyed by **`(cause, name, registration, role, policy_sha256)`** (`schemas/invocation.schema.json#/$defs/ClosureSubject`) — separating `CRED_ISSUER_CLOSED` (`cutoff_height = h_c`) from routine `NAME_ROLE_CHANGED` (`retired_before_height`) so a later `0x0b` NEVER overwrites or weakens an earlier `NAME_ROLE_CHANGED` closure, scoping the closure to that exact `(name, registration, role, policy_sha256)` even across subsequent `owner_policy` changes on the same registration, and writing idempotently (zero duplicate writes on repeated observation). Observing a late anchor `h_late >= h_c` NEVER blocks an earlier anchor `h_early < h_c` of the same document or a distinct successor policy `B` installed via valid `OP_NAME_UPDATE` in the same journal. *(Because `0x0b` is an on-chain owner-authenticated ledger fact reconstructed directly from confirmed name history rather than caller-asserted metadata, recording a verified `CRED_ISSUER_CLOSED` cutoff upon witnessing a confirmed `0x0b` frame does not depend on validating an unauthenticated caller's signature.)*
5. **Privacy:** Raw PII MUST NOT appear on chain (`loc_type = 0x00` default). Issuers deduplicating humans MUST NOT hash raw biometrics directly. Per-claim selective disclosure uses `claim_commitments` with an independent 32-byte CSPRNG salt per entry (`SL-WIRE-014`).

### 4.2 Deterministic Credential Verification Order (`SL-CONT-010`, `decided`)

1. Wire pipeline (`SPEC-01 §7`) -> `WIRE_*`
2. Supported `credential_kind` -> `WIRE_TYPE`; claim schema compliance -> `WIRE_MEMBER`
3. Chain/genesis match -> `CHAIN_MISMATCH`
4. Presenter-supplied confirmed signed-form `0x09` anchor present on active chain -> `CRED_ANCHOR_MISSING`; confirmation depth `>= required_depth` -> `CHAIN_DEPTH_INSUFFICIENT`
5. Subject verification: if `subject.mode = "name"`, verify `subject.name_pin` at `h_anchor` (`eternal`) or tip (`revocable`) -> `NAME_OWNER_MISMATCH` / `NAME_NOT_FOUND`; if `subject.mode = "origin"`, require a verified `origin_bundle` matching `subject.origin_id` (`historical_existence_only` with `h_origin <= h_anchor` for `eternal`, without requiring initial `0x0c` binding to exist at `h_anchor`; live origin status for `revocable`) -> `ORIGIN_UNVERIFIED`
6. Issuer `link.cred` history walk available -> `NAME_HISTORY_UNAVAILABLE`; `owner_policy` & `role_policy` match (at `h_anchor` for `eternal` or tip for `revocable`) -> `NAME_OWNER_MISMATCH` / `WIRE_SIGNATURE`; `0x0b` compromise check (`h_anchor >= h_c` refuses; `h_anchor < h_c` survives) -> `CRED_ISSUER_CLOSED`
7. Height window (`not_before_height <= H < not_after_height`) AND calendar window (`now < not_after_unix` when present) -> `CRED_WINDOW_CLOSED`
8. Persisted journal `credential` closure check AND revocable seal state (`0x0a` cause -> `CRED_REVOKED_FOR_CAUSE`; plain spend -> `SEAL_SPENT`; unavailable -> `SEAL_UNAVAILABLE`)

---

## 5. General Notary Acts (`seallink-notary/1`)

A notary is an independent off-authority-path actor (human, organization, or agent; refusing by actor class is invalid unless required by explicit policy) acting under its `link.notary` role policy (`SL-CONT-011`, `decided`):

1. **Five act kinds (each with a closed `details` schema bound strictly to `act_kind == details.kind` in `schemas/credential.schema.json`):**
   - `contract-notarization`: certifies that named parties executed `contract_id` (plus optional `notary_clause_sha256`).
   - `certified-copy`: certifies correspondence of `original_sha256` and `media_type` to an inspected original.
   - `fact-attestation`: certifies a witnessed `fact_sha256` under `fact_schema` at `(tip_height, tip_hash)`.
   - `child-within-parent`: optional re-delegation attestation naming `(parent_grant_id, child_grant_id, ordinal)` when parent policy demands prose/policy review alongside mechanical narrowing.
   - `artifact-notarization`: certifies claims (`claims[]`, each with `claim_id` and `verdict ∈ {"pass", "fail", "inconclusive"}`) over a canonical `artifact_identity` (`schemas/log.schema.json#/$defs/ArtifactIdentity`), requiring `target_sha256 == H_tag("seallink-artifact-id/1", JCS({"digest", "scheme"}))` strictly excluding `params` (`SL-CONT-013`).
2. **Lifecycles & Anchoring (`0x04` and `0x14`):** Supports THREE lifecycles: **`eternal`** (`0x04`, no `notary_seal`, verified against `link.notary` at `h_anchor`, bounded by `0x0b` `h_c`), **`revocable`** (`0x04` + `notary_seal`; plain spend withdraws allowing recertification; spend with `0x05` committing `typed_digest(seallink-credential-withdrawal/1)` records `CRED_REVOKED_FOR_CAUSE`), and **`log_tracked`** (`log_id` required, `notary_seal` forbidden; batched inside a `0x14` transparency/denial log checkpoint per `§6` with SMT denial key `act:<act_id>|*` and optional `target:<target_id>|*` veto).
3. **Notary identity pin & deterministic verification order:** Every reference to a notary pins `(name, registration, owner_policy)` with mandatory writer verification (`SL-LDGR-007`) so transferring a notary's name never transfers notarizing authority. Verifying any `seallink-notary/1` MUST execute in order:
   1. Wire pipeline (`SPEC-01 §7`) & `network`/`genesis` match (`CHAIN_MISMATCH`) & canonical `target_sha256` check for `artifact-notarization` (`WIRE_MEMBER`);
   2. For `eternal`/`revocable`: presenter-supplied confirmed `0x04` anchor matching `content_addr(seallink-notary/1)` (`CRED_ANCHOR_MISSING`) at depth `>= required_depth` (`CHAIN_DEPTH_INSUFFICIENT`); for `log_tracked`: verify `0x14` checkpoint inclusion, ancestor chain, durable log closure (`NOTARY_LOG_COMPROMISED`), and canonical SMT denial proof (`§6`);
   3. Notary `link.notary` history walk & writer-verified `owner_policy` match at `h_anchor` (`eternal`/`log_tracked`) or tip (`revocable`) (`NAME_HISTORY_UNAVAILABLE` / `NAME_OWNER_MISMATCH` / `WIRE_SIGNATURE`) + `0x0b` compromise check (`h_anchor >= h_c` refuses `CRED_ISSUER_CLOSED`; `h_anchor < h_c` survives);
   4. Persisted journal `credential` closure check AND (for `revocable`) `notary_seal` state (`0x05` -> `CRED_REVOKED_FOR_CAUSE`; plain spend -> `SEAL_SPENT`; unavailable -> `SEAL_UNAVAILABLE`);
   5. When required by a parent grant (`notary_mode != "none"`): `act_kind == "child-within-parent"`, exact `(parent_grant_id, child_grant_id, ordinal)` equality, and exact notary `NamePin` membership in `parent.delegate.notaries[]` (plus `notary.name == parent.delegate.notary_name` when configured; `NOTARY_REQUIRED` otherwise).

---

## 6. Transparency & Denial Logs (`0x14 LOG_CHECKPOINT`), Canonical SMT & Fraud Proofs (`SL-CONT-012`, `decided`)

To support high-volume notarization and software release publishing without per-item UTXO churn, SealLink Core defines a single-use-seal transparency and denial log (`schemas/log.schema.json`) shared uniformly by `role ∈ {"notary", "release"}`:

1. **Immutable `log_id` & unconditional issuer binding (survives cold `owner_policy` rotation):**
   - `log_id = H_tag("seallink-log-id/1", JCS({"genesis", "genesis_seal_outpoint": {"txid", "vout"}, "issuer_name", "issuer_registration", "network", "role"}))`.
   - Every `seallink-log-checkpoint/1` (for ALL `seq >= 1`) and every `seallink-log-fraud/1` carries a REQUIRED **`genesis_seal_outpoint`** (`Outpoint`). Verifiers MUST recompute `expected_log_id = compute_log_id(network, genesis, role, issuer.name, issuer.registration, genesis_seal_outpoint)` and verify `expected_log_id == log_id` on EVERY checkpoint and fraud proof (`CHAIN_FRAME_INVALID` on mismatch, checked BEFORE any journal read/write), making it impossible for an unrelated actor to forge checkpoints or equivocation proofs under a victim's `log_id`.
   - Cross-height log consistency (`checkpoint` vs `head_checkpoint` vs `item` vs `state_record` vs `predecessor`) matches issuer identity strictly on **`(issuer.name, issuer.registration)`** (NOT exact `owner_policy`) so routine cold `owner_policy` rotation on a notary/release name never breaks historical log entries or checkpoints (`issuer.owner_policy` is still verified against confirmed name history at each object's own confirmation height `h`).
2. **Checkpoint chain (`seallink-log-checkpoint/1`, `OP_RETURN 0x14`), UTXO Seal Auth & Head Freshness:**
   - Each confirmed `0x14` transaction spends `prev_log_outpoint` (`genesis_seal_outpoint` at `seq == 1`, or `(prev_txid, prev.next_log_vout)` at `seq >= 2`), creates `next_log_policy` at `next_log_vout` when `terminal == false` (forbids both when `terminal == true`), and commits `content_addr(seallink-log-checkpoint/1)` signed by `link.<role>`.
   - **Head freshness (`is_head = true`)**: Whenever a non-terminal (`terminal == false`) checkpoint is verified as the current log head (`is_head = true`), the verifier MUST confirm that `(cp_txid, next_log_vout)` is **UNSPENT** on the active chain and local mempool (`absent_from_utxo != true`, `spent_by_txid == null`, and no transaction in `chain.txs` spending `(cp_txid, next_log_vout)`). A spent continuation output proves a newer checkpoint exists and refuses **`CHAIN_FRAME_INVALID`** (mapped to **`TICKET_PROOF_INVALID`** in Gatekeeper tickets, forcing the client to fetch the latest head — identically on both fresh and stateful verifiers!).
   - **`log_seal` single-use-seal chain authentication (`seq >= 2`):** Every `seq >= 2` checkpoint MUST authenticate its `prev_log_outpoint` back along the confirmed `0x14` UTXO chain — never accepting an arbitrary funding UTXO signed only with a leaked `link.<role>` key (`CHAIN_FRAME_INVALID`):
     1. `prev_tx = chain.get_tx(prev_log_outpoint.txid)` MUST be a confirmed active-chain `0x14` transaction committing `prev_checkpoint_id`, and walking confirmed `0x14` predecessors MUST reach either `journal.log_heads[log_id]` or `genesis_seal_outpoint`;
     2. Whenever `prev_cp_env` (`prev_cp_txid`), `checkpoint_chain`, or a persisted `journal.log_heads[log_id]` at `max_seq == seq - 1` is available, verifiers MUST additionally enforce exact `prev_log_outpoint == (prev_txid, prev.next_log_vout)` and `prev_out.script_pubkey_hex == compile(prev.next_log_policy)` (and `cumulative_entries_count`, `checkpoints_root`).
   - **`batch_root` & `denials_delta_root`:** Constructed via `SPEC-02 §5.3` over tagged leaves `H_tag("seallink-log-entry/1", kind_byte || content_addr_32B)` (`0x01` issue, `0x02` revocation, `0x03` reinstatement), or `H_tag("seallink-batch-empty/1", b"")` when empty (`batch_count == 0` requires both roots empty).
   - **Acyclic RFC 9162 `checkpoints_root` (strictly over predecessors `1..(seq - 1)`):** At `seq == 1`, `checkpoints_root == H_tag("seallink-log-ckpt-empty/1", b"")`. At `seq = k >= 2`, `checkpoints_root == MTH([C_0, ..., C_{k-2}])` per RFC 9162 §2.1.1 where `C_i = H_tag("seallink-log-ckpt-leaf/1", uint64_be(i + 1) || content_addr_32B(cp_{i+1}))` and `M(L, R) = H_tag("seallink-log-ckpt-node/1", L || R)`.
   - **Authenticated `O(1)` log handover (`seq == 1`):** When `predecessor_log_id` and `predecessor_terminal_denials_root` are present (paired via `dependentRequired`, permitted strictly at `seq == 1`), `cp_1` MUST satisfy `denials_root == predecessor_terminal_denials_root`, `denials_delta_root == H_tag("seallink-batch-empty/1", b"")`, AND authenticate the predecessor's terminal checkpoint (via a verified confirmed `predecessor_terminal_checkpoint` or persisted `terminal == true` `journal.log_heads[predecessor_log_id]` matching `predecessor_log_id`, `role`, `(issuer.name, issuer.registration)`, and `denials_root`, while refusing `NOTARY_LOG_COMPROMISED` if `predecessor_log_id` is closed).
   - **Reorg-safe journal persistence (`log-head`):** Verifiers persist confirmed heads in `FencedJournal` as `JournalEntry(kind = "log-head")` (`SPEC-06 §6`, recording `checkpoint_id = content_addr(cp)`, `checkpoint_object_id = object_id(cp.payload)`, and when `terminal == false` also `next_log_outpoint` and `next_log_policy`) strictly after reaching `required_depth` and confirming `cp_tx.block_hash` (missing `block_hash` refuses `CHAIN_UNHEALTHY`). Same `seq == max_seq` with `object_id(cp.payload) != ex_head.checkpoint_object_id` refuses **`NOTARY_LOG_COMPROMISED`** (immune to `m-of-n` signature-subset differences on identical payloads); stale `seq < max_seq` refuses non-closing **`CHAIN_FRAME_INVALID`** (`TICKET_PROOF_INVALID` in Gatekeeper tickets), matching fresh-verifier spent-`next_log_vout` semantics without falsely closing a healthy log. When `terminal == true`, heartbeat freshness stops while the final `denials_root` remains valid permanently.
3. **Canonical Fixed-Depth-256 Logical Binary SMT (`denials_root`) & Historical `StateRecordInclusion`:**
   - Key hash `k = SHA256(UTF8(denial_key))` over the closed v1.0 3-key universe **`act:<id>|*`**, **`rel:<id>|*`**, and **`target:<id>|*`** (`schemas/log.schema.json#/$defs/DenialKeyStr`, `maxLength: 80`), MSB-first bit order (`d = 0` at root, `d = 255` at leaf), empty defaults `D[0] = H_tag("seallink-smt-empty/1", b"")`, `D[h] = H_tag("seallink-smt-node/1", D[h-1] || D[h-1])`, leaf `L(k, v) = H_tag("seallink-smt-leaf/1", k || v_32B)`.
   - Every `SmtProof` carries MSB-first `bitmap_hex` (32 B) and bottom-up `siblings[]` (`h = 1..256`, `len == popcount(bitmap_hex)`), enforcing canonical **`sib != D[h - 1]`** for every `1`-bit.
   - `seallink-log-revocation/1` (`state_seq >= 1`, `0x02`) and `seallink-log-reinstatement/1` (`state_seq >= 2`, `0x03`) both require `prev_record_id` iff `state_seq >= 2` (forbidding it at `state_seq == 1`), supporting audited `revoke -> reinstate -> revoke` transitions while forbidding deletion back to `D[0]`.
   - **Historical key-rotation survival (`StateRecordInclusion`):** Whenever an SMT leaf `state_record` (revocation or reinstatement) was signed under a previously active `link.<role>` key rotated *before* `head_checkpoint`'s height `h_head`, the presenter MAY supply `state_record_inclusion: StateRecordInclusion` (`{checkpoint, checkpoint_txid, batch_proof, checkpoints_proof?}`) proving `state_record` entered `batch_root` (`0x02` for revocation, `0x03` for reinstatement) in an ancestor checkpoint `cp_intro` confirmed at `h_intro <= h_head` (included in `head_checkpoint.checkpoints_root`). Verifiers then verify `state_record`'s `link.<role>` signature and `0x0b` cutoff strictly at **`h_intro`** (falling back to `h_head` when `state_record_inclusion` is omitted and the key was not rotated).
4. **4-Mode `seallink-log-fraud/1` & Unified 100% `CLOSE`:**
   - Unsigned publicly verifiable fraud proof (requiring `genesis_seal_outpoint` binding `log_id` to `(issuer.name, issuer.registration)` on every checkpoint) supporting 4 discriminated modes (`fraud_mode`):
     1. `"equivocation"`: two valid checkpoints for identical `(log_id, seq)` with `object_id(cp_a.payload) != object_id(cp_b.payload)` (confirmed `cp_*_txid` verified against `link.<role>` at `h_conf`; unconfirmed/offline checkpoint verified against live `link.<role>` at tip with `0x0b` check).
     2. `"revocation_omission"`: confirmed `cp_a` includes `0x02 || content_addr(revocation)` in `batch_root`, `cp_b` is `cp_a` (`seq_b == seq_a`, no `checkpoints_proof`, identical `content_addr`) or a descendant (`seq_b > seq_a` proven via RFC 9162 `checkpoints_proof` of leaf `seq_a - 1` in size `seq_b - 1`), yet `cp_b.denials_root` EITHER proves `revocation.denial_key` `"absent"` OR proves `"included"` at a stale record `rec_b` with `rec_b.state_seq < revocation.state_seq` (catching hidden re-revocations omitted after an earlier reinstatement).
     3. `"illegal_reversion"`: confirmed `cp_a` (`seq_a < seq_b`, proven in `cp_b.checkpoints_root`) includes `rec_a` (verified at `h_a`, or via optional `rec_a_inclusion` if rotated), while `cp_b` either **(3a)** deletes the key to `"absent"`, **(3b)** rolls back/substitutes `rec_b.state_seq <= rec_a.state_seq` (`content_addr(rec_b) != content_addr(rec_a)`), **(3c)** breaks adjacency (`rec_b.state_seq == rec_a.state_seq + 1` with `rec_b.prev_record_id != content_addr(rec_a)`), or **(3d)** commits a **different** (`content_addr(rec_b) != content_addr(rec_a)`) invalid successor `rec_b` (checked at `h_intro` when `rec_b_inclusion` is provided, else `h_b` — an unchanged `content_addr(rec_b) == content_addr(rec_a)` record MUST NEVER trigger false fraud after honest `link.<role>` or cold `owner_policy` rotation!).
     4. `"invalid_checkpoint_chain"`: confirmed `cp_next` violates `seq == 1` empty `checkpoints_root` / `cumulative_entries_count == batch_count` / `O(1)` handover invariants, OR at `seq = k >= 2` (given confirmed `cp_prev` and `peaks[]` of length `popcount(k - 2)` matching `cp_prev.checkpoints_root`) violates `append_rfc9162_leaf(peaks, k - 2, C_{k-2}) == cp_next.checkpoints_root` or `cumulative_entries_count == prev + batch_count`.
   - Any verified `seallink-log-fraud/1` records durable `ClosureSubject(subject_kind = "log", log_id)` with cause **`NOTARY_LOG_COMPROMISED`**, unconditionally blocking **100%** of acts and releases of `log_id` across all verifier modes.

---

## 7. Artifact Identity and Software Release Records (`seallink-release/1`, `SL-CONT-013`, `decided`)

1. **Canonical `target_id` (`registry/artifact-schemes.json`):** For every `ArtifactIdentity`, `target_id = target_sha256 = H_tag("seallink-artifact-id/1", JCS({"digest", "scheme"}))` strictly excluding `params` (preventing scheme-parameter split-identity attacks). Standard schemes include `sha256`, `fsverity-sha256` (Linux kernel `FS_IOC_MEASURE_VERITY`: `SHA256(256-byte little-endian fsverity_descriptor)` with `version = 1` [1B], `hash_algorithm = 1` [1B], `log_blocksize = 12` [1B, `4096`B], `salt_size = 0` [1B], `__reserved_0x04 = 0` [4B LE], `data_size` [8B LE], 32-byte Merkle root over 4096-byte zero-padded blocks [or `00*32` for empty file], and 208 trailing zero bytes; empty-file digest `3d248ca542a24fc62d1c43b916eae5016878e2533c88238480b26128a1f1af95`, and JSON `params = {"version": 1, "hash_alg": "sha256", "block_size": 4096, "salt_hex": ""}`), `oci-digest-sha256`, `git-tree-sha256`, `apple-cdhash-sha256`, and namespaced reverse-DNS schemes (e.g., `works.relux.curator/content-v2`).
2. **`seallink-release/1` (`schemas/log.schema.json`):** Signed strictly under `link.release` (`issuer.role_policy`), binding `(product_id, version_str, release_seq, artifact_identity, target_sha256, lifecycle ∈ {"eternal", "log_tracked"}, released_at)` (plus `log_id` iff `log_tracked`). `eternal` releases anchor via `0x09`; `log_tracked` releases anchor via `0x14` (`role = "release"`, denial key `rel:<release_id>|*`). Subject to `0x0b` `CredentialBreak(role = "release")` and `NOTARY_LOG_COMPROMISED`.

---

## 8. Security Considerations

- **Choosing `h_c`:** Setting `h_c` too late preserves earlier attacker forgeries; setting `h_c` too early invalidates legitimate historical documents.
- **Selective clause context:** Disclosing a single contract clause without qualifying clauses can mislead; `machine_clause_indices` ensures executors always see every machine-enforced clause, while arbiters MAY demand additional prose clauses before ruling.
- **Notary truth limit:** A notary act cryptographically binds the notary's accountability to a claim; it never proves physical truth mathematically.
- **Log fee-bumping:** Log operators MUST use CPFP (or RBF committing the identical `seallink-log-checkpoint/1` payload) so fee-bumping never creates an `equivocation` fraud proof.

---

## 9. References

- **Normative:** [RFC8785], [RFC9162], [BIP-340], [BIP-141], [JSON-SCHEMA-2020-12].
- **Informative:** [RFC8448].

---

### `SPEC-006` — SPEC-06: Universal Grants, Invocation Envelopes & Monotonic Attenuation

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `6` · **Revision:** `rev_pktdokywgvla73p5q7ig26drsq`
- **Grounded On Premises:** `SPEC-004`, `SPEC-005`
- **Supports Downstream:** `PROF-003`, `PROF-002`, `PROF-001`, `SPEC-007`, `REG-001`

# SPEC-06: Universal Grants, Invocations, Re-Delegation, Sessions, and Anti-Rollback Journals

- **Version:** `1.0.0-draft.12`
- **Status:** `draft` (normative rules `decided`; external CAS witness transport protocol tracked `open` in `OPEN-QUESTIONS.md`)
- **Evidence / Maturity:** `vectors` (`vectors/trace-01-mail-offline-revoke.json`, `vectors/trace-03-delegation-pool-single-use.json`, `vectors/trace-04-agent-guardian-intake.json`, `vectors/refusal-coverage-matrix.json`)
- **Registries:** `registry/object-types.json`, `registry/constraints.json`, `registry/opreturn-actions.json`, `registry/refusal-codes.json`
- **Schemas:** `schemas/grant.schema.json`, `schemas/invocation.schema.json`

---

## 1. Universal Grant Model (`seallink-grant/1`)

A `seallink-grant/1` (`<= 65536` bytes, `schemas/grant.schema.json`) is the universal authorization instrument across people, organizations, services, and agents (`SL-GRNT-001`, `decided`). Every grant carries **exactly one** of `issuer` (root grant) or `parent` (depth-2 child grant).

### 1.1 Unilateral Base and Optional Contract Binding

- **Unilateral base:** An autonomous root grant requires ONLY the issuer's valid `SignatureSet` matching `issuer.role_policy` (pinned on chain in `link.grant` per `SL-IDEN-003`). A root grant issued on behalf of a `ward` omits `issuer.role_policy`, sets `payload.guardian_context`, and carries top-level `guardian_approvals[]` satisfying `required(derived_event_class)` (`SL-WIRE-013`, `SL-ORIG-006`). Neither form requires recipient assent or imposes obligations on the recipient.
- **Contract-bound grants:** Setting optional `contract_id` binds the grant to a `seallink-contract/1` (`SPEC-05`): the grant's window MUST nest inside the contract (and any framework contract), all `machine_clause_indices` MUST be disclosed and match the grant's capabilities, and spending the contract or framework seal terminates the grant (`SEAL_SPENT`). Action profiles with `requires_contract = true` refuse unilateral grants (`GRANT_CONTRACT_REQUIRED`).

### 1.2 Recipient Modes (`SL-GRNT-002`, `decided`)

Every grant selects **exactly one** recipient mode:
1. **By Key (`mode = "key"`):** Names one `xonly_64hex` public key (suitable for ephemeral key-only workers and hardware keys). Ledger name resolution is skipped for the recipient.
2. **By Name (`mode = "name"`):** Names `(name, registration, owner_policy)`. At invocation, the verifier resolves `name`, confirms its active registration equals `registration`, confirms its current live output matches `owner_policy` with writer-verified history (`NAME_OWNER_MISMATCH`), and accepts signatures from the name's current authorized `nostr`/request key, permitting same-owner key rotation and name renewal without reissuing the grant while preventing an expired-name re-registrant from inheriting prior grants.
3. **By Group (`mode = "group"`):** Names a `ThresholdPolicy` (`m-of-n` distinct keys), authorizing execution ONLY when `>= m` distinct co-recipients sign `seallink-invocation/1` (`SignatureSet`).

### 1.3 Concrete `executor` vs. Stateless `executor_ref` (`SL-GRNT-003`, `decided`)

Every action leaf in a service profile declares four orthogonal boolean properties (`SPEC-07 §4.1`): `external_mutation`, `discloses_data`, `quota_consuming`, and `allows_executor_ref`. Every grant carries **exactly one** of:
- **Concrete `executor: {name, key}`:** Pins one specific service identity and receipt key. **MANDATORY** whenever ANY capability in `capabilities[]` has `external_mutation = true`, `quota_consuming = true`, carries `quotas`, uses `single_use` revocation, or includes `delegate`. *(Concrete `executor` does NOT waive holder provider binding on `mailbox:` targets — the executor MUST still verify the holder's confirmed `seallink-manifest/1` pins this provider's exact `NamePin` for `("mail", <label>)`, refusing `SERVICE_PROVIDER_UNBOUND` if missing or mismatched.)*
- **Dynamic `executor_ref: {provider_of, service_type, label}`:** Requires `executor_ref.provider_of == root_grant.issuer.name` (`GRANT_TARGET_UNAUTHORIZED` otherwise) and resolves at verification time against `provider_of`'s current confirmed `seallink-manifest/1` `providers[]` entry (`NamePin` + service manifest `receipt_key`) matching `(service_type, label)`. **STRICTLY FORBIDDEN** if the grant carries any `quotas`, uses `single_use` revocation, includes `delegate`, or includes any action with `external_mutation = true` or `allows_executor_ref = false` (`GRANT_EXECUTOR_REF_FORBIDDEN`).

> **Rationale:** Stateless data-read actions (e.g., `mail/read` without quotas) have `discloses_data = true` and `external_mutation = false`, so resolving the current pinned provider via `executor_ref` cannot double-spend quotas or cause duplicate side effects.

### 1.4 Validity Window and Revocation Modes (`SL-GRNT-004`, `decided`)

- **Half-open block window:** `[not_before_height, not_after_height)` with `recent_block_height <= not_before_height < not_after_height` and `not_after_height <= issuer_name_expiry_at_issuance` for sealed grants (verifiers MUST check `not_after_height <= issuer_name_expiry_at_issuance` and refuse `GRANT_WINDOW_CLOSED` if exceeded). Admission at `tip == not_after_height` refuses `GRANT_WINDOW_CLOSED`. Optional `min_depth` (`1..144`, defaults to `1`) specifies the issuer's minimum required anchor/seal confirmation depth.
- **Exact `seallink-issuance/1` Anchor Commitment Preimage:** Every sealed grant commits on chain to `typed_digest(seallink-issuance/1)` = `H_tag("seallink-issuance/1", canonical_JCS(IssuancePrep))`, where `IssuancePrep` (`schemas/grant.schema.json#/$defs/IssuancePrep`) carries:
  - `type`: `"seallink-issuance/1"`
  - `genesis`: `grant.payload.genesis`
  - `grant_id`: `id(seallink-grant/1)`
  - `grant_content_addr`: `content_addr(seallink-grant/1)`
  - `contract_id`: `grant.payload.contract_id` *(present strictly if and only if the grant carries `contract_id`; omitted otherwise)*.
- **Two revocation modes:**
  1. **`revocation.mode = "seal"` (Standard Default):** Names `construction ("W" | "L")`, `kind ("revocable" | "single_use")`, and confirmed `seal: {txid, vout, script_policy}`. Root grants are anchored via `OP_RETURN 0x01` OR Merkle batch `0x02` (with `MerkleProof` and per-leaf linkage output `(seal_txid, seal_vout + 1)` spent by the `0x02` transaction); **depth-2 child grants MUST use individual `OP_RETURN 0x01` (never `0x02`)** (`CHAIN_FRAME_INVALID`). Spending a `revocable` seal closes the grant at mempool speed (`SEAL_SPENT`). A `single_use` seal MUST use `ScriptPolicy` template `single_use_1_of_2` and follows the branch-aware state machine in `SPEC-02 §6.2`.
  2. **`revocation.mode = "window_only"` (Root-Only Zero-Tx Ephemeral Mode):** Strictly permitted ONLY on **root** grants without `delegate` (`parent` and `delegate` MUST be absent), with `not_after_height - not_before_height <= 12` blocks. Requires zero ledger transactions. **Executors MUST refuse `window_only` by default (`GRANT_SEAL_REQUIRED`)** unless local executor policy explicitly opts in for that action and budget tier. Emergency rotation/removal of the issuer's `link.grant` (`NAME_ROLE_CHANGED`) still terminates all live `window_only` grants immediately.

### 1.5 Text-vs-Effect Invariant (`SL-GRNT-005`, `decided`)

A grant MAY carry optional `terms_text` solely to guide cognitive work (e.g., `agent/brief`). Any mechanical effect executor (`mail/*`, `agent/tool`, `agent/session`, wallets, locks, name updaters, blob stores) **MUST** refuse any grant containing `terms_text` (`GRANT_TEXT_FORBIDDEN`).

---

## 2. Invocations (`seallink-invocation/1`) and Signed Receipts (`seallink-receipt/1`)

### 2.1 Signed Invocation and Acyclic Single-Use Delivery (`SL-GRNT-006`, `decided`)

Every execution request is a canonical JCS `seallink-invocation/1` (`<= 1 MiB`) signed by the final grant's recipient (`SignatureSet`):

- Binds `network`, `genesis`, concrete `executor {name, key}`, exact `action`, `target`, closed typed `arguments` (validated against the owning profile schema), optional `content_salt` (`SPEC-05 §3`), `proof_path` (1 entry for root grant, 2 entries `[parent, child]` for delegated child grant, each optionally carrying `issuance_txid` and `batch_proof`), 32-byte CSPRNG `nonce`, and wall-clock half-open window `[iat, exp)` (`iat <= now < exp`, no grace, `INVOKE_TIME_INVALID`).
- **Acyclic single-use consumption (`0x11`):** `seallink-invocation/1` NEVER embeds `use_txid`. For a `single_use` grant:
  1. The grantee constructs and signs `seallink-invocation/1`, computing `invocation_content_addr = SHA256(canonical_JCS(invocation))`.
  2. The grantee broadcasts `T_use` spending the `single_use_1_of_2` seal via branch `0` (`grantee`, `SIGHASH_ALL`) with `OP_RETURN 0x11` (`SINGLE_USE_CONSUMPTION`) committing `invocation_content_addr`.
  3. The grantee delivers `(seallink-invocation/1, use_txid = txid(T_use))` in the transport envelope alongside inline grant/contract/manifest bytes. The executor verifies `T_use` on its own chain view (`SPEC-02 §6.2`).
- **Signed arguments are sole authority:** The executor MUST derive effect parameters strictly from `payload.arguments` (never from transport headers or unsigned wrapper fields) and evaluate every `where` predicate (`SL-WIRE-016`) against `payload.arguments` (`INVOKE_CONSTRAINT_FAILED`).

### 2.2 Two-Phase Atomic Admission, Quota Accounting, and Late Receipt Settlement (`SL-GRNT-007`, `decided`)

1. **Phase 1 — Atomic Admission & Reserve (`admit_and_reserve`):** Before executing any effect, the executor runs the full 12-step admission pipeline (`§4`, including `pre_effect_recheck`), verifies that every required profile quota (`registry/actions.json` `required_quotas`) is present on the matched capability with exact `resource == target` (when `resource = "{target}"`, else `QUOTA_EXCEEDED`), computes the profile-defined maximum debit for every quota key consumed by the action (`registry/constraints.json`, exact integer/rational arithmetic, never binary64), verifies every quota across **both** accounts for a delegated child grant — the child grant's `own` account keyed by `(account="own", grant_id=child_grant_id, quota_kind, resource, unit, window, bucket_id)` **and** the parent's per-row `row` account keyed by `(account="row", grant_id=parent_grant_id, row_ordinal=child.parent.ordinal, quota_kind, resource, unit, window, bucket_id)` (bounded by the group template row ceiling — strictly isolated per `row_ordinal` so sibling rows sharing one executor never collide, and never charging the parent's `own` account) — plus operator ceilings (`QUOTA_EXCEEDED`), and appends **ONE single atomic `reservation` journal entry** binding `(invocation_id, grant_id, action, nonce, expires_at, recorded_at, reservations[])` — with `reservations[]` emitted in **canonical signed `capability.quotas[]` order, `own` immediately before `row` for each quota** (and `reservations = []` for quota-free invocations), plus `single_use: true, use_txid` (auto-derived from the verified branch-0 `spent_by_txid` on chain when not supplied in the transport envelope) whenever the backing grant uses `revocation.kind = "single_use"` so post-crash `commit_result` recovery is 100% self-contained from `JournalEntry[]` + external witness + `receipt_env` without external side-tables — advancing the external CAS witness by `+1`. If ANY check or quota in the batch fails, the entire reservation aborts leaving all balances and the journal unchanged. A zero ceiling authorizes nothing; missing required profile quota or mismatched quota `resource` refuses (`QUOTA_EXCEEDED`).
2. **Window modes and canonical `bucket_id` grammar:**
   - `term`: `bucket_id = "term"` — cumulative across `[not_before_height, not_after_height)`.
   - `blocks:<N>`: `bucket_id = "blk:" || decimal(anchor_h + floor((tip_height - anchor_h) / N) * N)` — half-open block buckets `[anchor_h + k*N, anchor_h + (k+1)*N)`, where `anchor_h = grant.not_before_height` for `own` accounts and **`anchor_h = parent.not_before_height`** for `row` accounts (preventing a child from shifting row-account block buckets by picking a later `child.not_before_height`).
   - `seconds:<S>`: `bucket_id = "sec:" || decimal(floor(now / S) * S)` — UTC epoch-aligned buckets `[floor(now/S)*S, (floor(now/S)+1)*S)` guarded by a durable per-key monotonic clock watermark (`QUOTA_CLOCK_REGRESSION`).
3. **Phase 2 — Late Receipt Persistence, Strict 1-to-1 Reconciliation & Single Atomic Terminal (`commit_result`):** Real services do not know `result_sha256` until after executing the external effect. Once the effect completes (or produces a final `refused`/`uncertain` outcome) and the executor signs the real `seallink-receipt/1` (`receipt_env`):
   - **Require existing reservation & idempotency (`executed`, `refused`, and `uncertain`):** Confirm a Phase-1 `reservation` exists for `invocation_id` (refuse `INVOKE_REPLAY` if no reservation exists). If `invocation_id` is already terminally settled (`executed` or `refused`): when `content_addr(receipt_env)` equals the recorded `receipt_sha256` (and the stored receipt matches), return `ADMIT` idempotently with **zero** journal writes and unchanged head; when `content_addr(receipt_env)` differs from the recorded `receipt_sha256`, refuse **`INVOKE_REPLAY`** (never overwrite or double-settle). If `invocation_id` previously recorded an `outcome = "uncertain"` receipt `u_sha`: repeating the exact same signed `uncertain` receipt (`content_addr(receipt_env) == u_sha`) MUST return `ADMIT` idempotently with **zero** journal writes and unchanged head; submitting a *different* `uncertain` receipt (`content_addr(receipt_env) != u_sha`) MUST refuse **`INVOKE_REPLAY`**; re-invoking `admit_and_reserve` with the same `invocation_id` while `uncertain` MUST continue returning **`UNCERTAIN`** (an `uncertain` settlement NEVER populates the terminal cached-receipt index); submitting a later valid `executed` or `refused` receipt reconciles and closes the unsettled reservation (charging `settled`, releasing unused reserve, and marking `invocation_id` terminal).
   - **Signed-receipt verification, deterministic `settlements[]` order & exact refusal precedence:** Verify `receipt_env` wire format (`SPEC-01 §7`), exact signature against pinned `executor.key`, and exact payload pin equality (`network`, `genesis`, `executor_name`, `grant_id`, `invocation_id`, `action == reservation.action`, and valid 64-hex `use_txid` on `single_use` — `action`, `single_use`, and `use_txid` are derived strictly from the durable Phase-1 `reservation`, never from caller overrides). Reconcile **`receipt.payload.settlements[]` strictly 1-to-1** against the durable Phase-1 `reservation.reservations[]` lines in three strict passes:
     - **Pass 0 (Structural 1-to-1 key pairing -> `WIRE_MEMBER`):** Verify exact line count equality (`len(receipt.settlements) == len(reservation.reservations)`) and 1-to-1 pairing of every `(account, row_ordinal, kind, resource, unit, window)` key with zero missing, unknown, or duplicate lines (`WIRE_MEMBER`);
     - **Pass 1 (Global `QUOTA_EXCEEDED` across ALL paired lines):** Refuse `QUOTA_EXCEEDED` if ANY paired line has `receipt.settled > reservation.reserved`, OR if ANY entry in optional auxiliary `actual_quota_usage` matching a reserved quota key is `< 0` or `> reservation.reserved` (checked globally BEFORE Pass 2 so an overrun on line `i` always beats an in-range meter or arithmetic mismatch on line `j < i`);
     - **Pass 2 (Arithmetic & meter conservation -> `WIRE_MEMBER`):** Refuse `WIRE_MEMBER` if `actual_quota_usage` contains any extra key absent from the reservation, `receipt.reserved != reservation.reserved`, `receipt.settled + receipt.released != receipt.reserved`, `outcome == "uncertain"` with `released != 0` (also rejected during journal replay as `JOURNAL_LOST`), any in-range `actual_quota_usage[qkey]` differs from `receipt.settled`, or `own.settled != row.settled` for the same quota on a delegated grant.
     The appended journal `settlement` entry's `settlements[]` array **MUST preserve the exact element order of the verified signed `receipt.payload.settlements[]`** and set `settlement.recorded_at = receipt.payload.recorded_at` (guaranteeing byte-identical `JournalEntry` hashes across implementations even when the signed receipt orders lines differently from Phase-1 `reservations[]`).
   - **Receipt-first persistence:** Durably persist the verified signed receipt bytes into the content-addressed receipt store keyed by `receipt_sha256 = content_addr(receipt_env)` **BEFORE** appending the journal entry. Executors MUST NEVER synthesize a fallback hash (such as `SHA256(invocation_id)`) in place of the real `content_addr(receipt_env)`.
   - **Single atomic terminal `settlement` entry (`+1` witness advance):** Append **ONE single atomic `settlement` journal entry** for BOTH ordinary AND `single_use` invocations recording `(invocation_id, grant_id, outcome, receipt_sha256, recorded_at, settlements[])` (with `settlements = []` for quota-free invocations), charging the reconciled `settled` debit and releasing `released = reserved - settled` (for `outcome = "uncertain"`, the full reserve is retained and `invocation_id` remains unsettled for later reconciliation). For `single_use` invocations, `single_use_consumed: true`, `use_txid`, and `closes_grant_id: grant_id` are recorded **at most once** (on the first `settlement` entry for that `invocation_id`, never duplicated if an `uncertain` settlement later reconciles to `executed`/`refused`), atomically updating derived single-use consumption and grant closure state with a single `+1` witness advance!
4. **Uncertain outcomes and crash recovery:** If an executor crashes after Phase 1 (`reservation` committed) and before Phase 2 (`settlement` committed), or if an external effect outcome is uncertain (timeout, network split), the full reservation MUST be retained until operator/protocol reconciliation; replay MUST return `outcome = "uncertain"` and MUST NOT refund or allow a second execution.
5. **Idempotency and Replay:** Request identity is `invocation_id = SHA256(canonical_JCS(invocation.payload))` (excluding `signatures`). A repeated identical `invocation_id` MUST perform zero second effect: if a terminal `settlement` (or `single-use-consumed`) entry exists and the verified receipt blob matching `receipt_sha256` is present in the receipt store, return that stored signed receipt (or refuse `INVOKE_REPLAY` if profile forbids cached return); if the terminal entry exists but the receipt blob is missing or corrupted, MUST refuse **`INVOKE_REPLAY`** (NEVER re-execute!). A reused `nonce` with a different payload MUST refuse `INVOKE_REPLAY`.

### 2.3 Signed Receipt (`SL-GRNT-008`, `decided`)

Every executor answers with a `seallink-receipt/1` (`<= 65536` bytes, `schemas/invocation.schema.json`) signed by its pinned `receipt` key (`executor.key`), recording `invocation_id`, `grant_id`, `action`, `outcome ("executed" | "refused" | "uncertain")`, optional `refusal_code`, `settlements[]`, optional `result_sha256`, and observation `(tip_height, tip_hash, recorded_at)`. Each entry in `settlements[]` (`maxItems: 64`, supporting full lossless reporting of up to 32 capability quotas across both `own` and `row` accounts within the 64 KiB envelope ceiling) MUST specify `account ("own" | "row" | "session")`, `row_ordinal` (REQUIRED iff `account = "row"`, FORBIDDEN otherwise), `kind`, `resource`, `unit`, `window`, `reserved`, `settled`, and `released`. Callers MUST verify receipts solely against their pinned `executor.key`.

---

## 3. Bounded Depth-2 Re-Delegation

A root `seallink-grant/1` MAY authorize bounded child grants by including `delegate` (`SL-GRNT-009`, `decided`). Maximum authority path depth is **2** (root -> child; children MUST NOT carry `delegate` and MUST use `revocation.mode = "seal"` bound to `delegate.child_seal_key`, `GRANT_NOT_DELEGABLE`).

1. **Separated delegation and child-seal keys:**
   - `delegate.key` (`xonly_64hex`) signs child grants ONLY (disjoint from issuer, recipient, and messaging keys; held in an isolated delegation signing service enforcing at-most-one signature per row, `guides/GUIDE-01-custody-and-signers.md`).
   - `delegate.child_seal_key` (`compressed_66hex`) controls the issuer revocation branch of every child grant's seal (held outside the delegation signer so the delegator can revoke children even if the delegation signer is compromised).
2. **Grouped rows, row coins, and pairwise disjointness (`R8.6`):**
   - `delegate.groups` holds `1..16` groups; each group pairs a `template` (concrete `executor`, closed `recipient_rule` (`exact_key | exact_name | member_class`), `capabilities[]`, and `notary_mode`) with `1..16` `ranges` of `1..2048` pre-confirmed P2WPKH row coins (`first_vout + count <= 2^32`, confirmed `<= parent.recent_block`).
   - **Disjoint coin ranges (`R8.6`):** Every `(txid, vout)` across ALL row ranges and ALL stop-coin ranges across ALL groups in `delegate.groups`, as well as the parent's own `seal` and linkage output, MUST be pairwise disjoint (`GRANT_ROW_INVALID`).
   - Global 1-based `ordinal` enumerates rows in signed group/range order. A child naming `parent: {grant_id, ordinal}` MUST have its individual `0x01` issuance anchor (never `0x02`) spend the exact row coin for `ordinal` (`GRANT_ROW_INVALID`), enforcing on chain that at most one child per row exists.
3. **Whole-parent aggregate budget (`R8.5`) and mechanical child narrowing (`SL-GRNT-010`, `decided`):**
   Every verifier MUST check BOTH the whole parent allocation AND the individual child:
   - **Whole-parent budget sum (`R8.5`):** For every quota key `q = (kind, resource, unit, window)` appearing in any group template's `capabilities[].quotas`, let `rows(g) = sum(r.count for r in g.ranges)` and `cap(g, q)` be the maximum ceiling for `q` in group `g`'s template (summed across capabilities in `g` that share `q`). Using exact integer arithmetic (overflow -> `GRANT_CHILD_WIDER`), the verifier MUST confirm a matching pool entry `pool_max(q)` exists in `delegate.pools`, that `pool_max(q) <= root_cap(q)` whenever the parent root grant itself carries a matching quota `q`, and that:
     ```text
     sum over all groups g of (rows(g) * cap(g, q)) <= pool_max(q)
     ```
     Failure refuses `GRANT_CHILD_WIDER`. *(This invariant prevents sibling rows at different executors from exceeding the parent's total budget.)*
   - **Child-within-parent check:**
     - `C.genesis == P.genesis`, `C.contract_id == P.contract_id` (if present), `C.executor == template.executor`, and `C.revocation.mode == "seal"` with issuer branch controlled by `P.delegate.child_seal_key`;
     - `[C.not_before_height, C.not_after_height) ⊆ [P.not_before_height, P.not_after_height)`;
     - Every capability in `C.capabilities` mechanically narrows a capability in `template.capabilities` under the 7-predicate Constraint Algebra (`SL-WIRE-017`), and every child quota `<=` the template's row cap;
     - `C.recipient` satisfies `template.recipient_rule` (`exact_key` matches `mode="key"` with exact `pk`; `exact_name` matches `mode="name"` with equal `(name, registration, owner_policy)`; `member_class` checks live unspent membership of `C.recipient`'s `(name, registration, owner_policy)` with unspent member `seal` in at least one pinned operator's confirmed `seallink-members-list/1`).
4. **Optional notary and stop coins (`SL-GRNT-011`, `decided`):**
   - `"none"` (default): mechanical narrowing under `SL-GRNT-010` requires no notary.
   - `"optional_stop"`: range specifies confirmed P2WPKH stop coins controlled by a pinned notary (`notary_name` + `notaries[]`); spending a stop coin permanently closes that row for cause across all verifiers (`GRANT_ROW_STOPPED`).
   - `"required_act"`: additionally requires a verified `seallink-notary/1` (`act_kind = "child-within-parent"`, exact `(parent_grant_id, child_grant_id, ordinal)` and pinned notary verification per `SPEC-05 §5`, `NOTARY_REQUIRED`).

---

## 4. Deterministic Admission Order (Invocation Pipeline)

An executor MUST evaluate an incoming `seallink-invocation/1` in this exact 12-step order, returning the **first** failure (`SL-GRNT-012`, `decided`). Early recipient authentication runs strictly **before** cached-receipt lookup and blockchain RPCs to prevent unauthenticated DoS, cached-receipt harvesting, and state-oracle leakage:

1. **Invocation wire check (`SPEC-01 §7`):** Parse and verify `seallink-invocation/1` syntax, JCS, closed schema, profile argument schema, keys, and self-consistent `SignatureSet` -> `WIRE_*`
2. **Early local request checks (pre-chain):**
   - 2a. Wall-clock half-open window `iat <= now < exp` -> `INVOKE_TIME_INVALID`
   - 2b. `invocation.executor` equals this executor's pinned `(name, receipt_key)` -> `GRANT_EXECUTOR_MISMATCH`
3. **Presented bundle wire, early recipient authentication, and replay check (pre-chain):**
   - 3a. Wire pipeline on presented grant(s), optional contract(s), and optional manifest(s) -> `WIRE_*`
   - 3b. If leaf grant uses `recipient.mode = "key"` or `"group"`, verify `invocation.signatures.policy` equals `grant.recipient` immediately -> `WIRE_SIGNATURE` *(runs before any cached-receipt lookup so forged callers cannot probe or retrieve cached receipts)*
   - 3c. For `key` and `group` recipients (whose authentication succeeded in Step 3b): check local journal replay/nonce table. If `invocation_id` already has a stored terminal receipt, return that cached receipt (or `INVOKE_REPLAY` if profile forbids cached return). If `invocation_id` has an unsettled `reservation` (crash inside the external-effect window before receipt persistence), return `outcome = "uncertain"` while retaining the reservation and executing zero second effect. If `nonce` was already used for a different `invocation_id`, refuse `INVOKE_REPLAY`. *(For `recipient.mode = "name"`, this identical replay/crash-recovery check runs immediately after Step 11a once the recipient's on-chain key is verified.)*
4. **Consistent chain observation (`SPEC-02 §4`):** Check in strict order:
   - 4a. Snapshot tip bracket `(hash_0, height_0) == (hash_1, height_1)` -> `CHAIN_OBSERVATION_VOID` *(checked BEFORE comparison peers)*
   - 4b. Chain/genesis pin -> `CHAIN_MISMATCH`
   - 4c. Reading node health (`!IBD`, `txindex=1`, header lag `<= LAG`) -> `CHAIN_UNHEALTHY`
   - 4d. Independent comparison peer veto (`>= 1` healthy peer required -> `CHAIN_UNHEALTHY`; disagreement -> `CHAIN_NODE_DISAGREEMENT`)
   - 4e. Monotonic UTC clock watermark and header future bound `S` -> `CHAIN_CLOCK_ERROR`
   - 4f. Action risk-class tip freshness (`tip_age`) -> `CHAIN_TIP_STALE`
5. **Journal continuity (`§6`):** Check external CAS witness readability, local store readability, and `journal_id` match (`JOURNAL_LOST`), then active `write_token` (`JOURNAL_FENCED`), then position/commitment continuity (`JOURNAL_LOST`)
6. **Durable closure check:** Check local closure journal for every grant ID, contract ID, framework ID, credential ID, origin ID, guardian slot, issuer role, seal, and row in `proof_path`, in strict order:
   - 6a. Closed grant or ancestor grant -> `INVOKE_REPLAY` if closed specifically by `SINGLE_USE_CONSUMED` (for a new `invocation_id`), else `GRANT_CLOSED`
   - 6b. Stopped row -> `GRANT_ROW_STOPPED`
   - 6c. Closed issuer role (strictly keyed by `(cause, name, registration, role, policy_sha256)` — checking `CRED_ISSUER_CLOSED` against `cutoff_height` and `NAME_ROLE_CHANGED` against `retired_before_height` independently so `0x0b` never overwrites `NAME_ROLE_CHANGED` and a clean `A -> B -> A` return agrees across stateful and fresh verifiers) -> `NAME_ROLE_CHANGED` / `CRED_ISSUER_CLOSED`
   - 6d. Closed contract, framework, credential, origin, guardian slot, or seal -> `SEAL_SPENT` / `SUBJECT_ENDED` / `GUARDIAN_INACTIVE`
7. **Issuer identity, origin, and guardianship (`SPEC-03`, `SPEC-04`):**
   - 7a. Resolve root issuer name (`NAME_NOT_FOUND`), liveness (`NAME_EXPIRED`), history walk availability (`NAME_HISTORY_UNAVAILABLE`), `SIGHASH_ALL` writer check (`NAME_WRITER_UNVERIFIED`), `owner_policy` match (`NAME_OWNER_MISMATCH`), 520B name value grammar (`NAME_VALUE_INVALID`). For autonomous issuers (including State-4 emancipated origins, where the active authorized policy is `effective_binding.owner_policy`): check `link.grant` continuity (`NAME_ROLE_CHANGED`) — **BEFORE writing a durable policy-scoped `NAME_ROLE_CHANGED` closure to `FencedJournal`, verifiers MUST authenticate `root_grant`'s signature against the historical `link.grant` policy active at `recent_block`** (so forged unauthenticated grants refuse `WIRE_SIGNATURE` with **zero** closures written, while authentic retired grants close strictly `policy_sha256(retired_policy)` leaving successor `link.grant` policies unaffected in the same journal) — verify live `0x0b` compromise status (`CRED_ISSUER_CLOSED`), and verify `issuer.role_policy` matches `link.grant` and equals `root_grant.signatures.policy` (`WIRE_SIGNATURE`).
   - 7b. Perform history- and binding-based origin detection across the issuer's full confirmed update chain (`SL-ORIG-003`). If origin-certified (confirmed `link.origin` in history OR confirmed `0x0c` binding OR pinned origin): verify `origin_bundle`'s active `NameBinding` (or `effective_binding` in State 4) matches `root_grant.issuer` and `origin_id == link.origin`, then check in strict order: `origin/1` validity & trust (`ORIGIN_UNVERIFIED`), `name-binding/1` validity (`ORIGIN_BINDING_INVALID`), `status_seal` and `roster_seal` completeness (`ORIGIN_STATUS_INCOMPLETE`), subject end (`SUBJECT_ENDED`), pending emancipation transfer (`GUARDIAN_TRANSFER_PENDING`), calendar majority time boundary (`GUARDIAN_TIME_BOUNDARY`); if `ward`, enforce `SL-ORIG-006` two-pass order (`WARD_AUTONOMOUS_FORBIDDEN`, `ORIGIN_UNVERIFIED`, `GUARDIAN_QUORUM_UNMET` [revision], `GUARDIAN_INACTIVE` [all slots], `WIRE_SIGNATURE`, `GUARDIAN_QUORUM_UNMET` [event_class/count]).
8. **Contract and framework checks (`SPEC-05`):** Check in strict order: action requires contract (`GRANT_CONTRACT_REQUIRED`); if `contract_id` present: presentation (`CONTRACT_NOT_PRESENTED`), ID recomputation (`CONTRACT_ID_MISMATCH`), persisted `contract`/`framework` closure (`SEAL_SPENT`), party assents (`CONTRACT_ASSENT_INVALID`, incl. multi-ward bundles verified at confirmed `h_anchor` & anchor-time `issued_at <= anchor_time < expires_at` 72h freshness with no wall-clock fallback), confirmed seal presence & `ContractSealScriptPolicy` match (`CONTRACT_SEAL_MISSING`), seal spend (`SEAL_SPENT`) or inconclusive seal (`SEAL_UNAVAILABLE`), disclosed `machine_clause_indices` (`ClauseObject`/`MachineClauseTerms`) narrowing, distinct party identities & grant-participant binding, & window/calendar nesting (`CONTRACT_TERMS_MISMATCH` / `GRANT_WINDOW_CLOSED`), runtime `config_sha256` if required (`CONTRACT_CONFIG_MISMATCH`).
9. **Re-delegation checks (depth 2, `§3`):** Check in strict order: parent delegation rights & depth `<= 2` (`GRANT_NOT_DELEGABLE`), whole-parent R8.5 aggregate pool sum & `pool <= root` (`GRANT_CHILD_WIDER`), R8.6 disjointness & ordinal row coin spend on `0x01` alongside child's own `(child_seal_txid, child_seal_vout + 1)` (`GRANT_ROW_INVALID` / `CHAIN_TX_CONSTRUCTION`), stop coin live failing closed if missing/unconfirmed/wrong script (`SEAL_UNAVAILABLE` / `GRANT_ROW_STOPPED`), optional notary act (`NOTARY_REQUIRED`), child `signatures.policy` equals `parent.delegate.key` (`WIRE_SIGNATURE`), mechanical child narrowing & `recipient_rule` against group template (`GRANT_CHILD_WIDER`).
10. **Grant window, revocation / single-use seal, and executor binding:**
    - 10a. Grant height window `[not_before_height, not_after_height)` AND `not_after_height <= issuer_name_expiry_at_issuance` -> `GRANT_WINDOW_CLOSED`
    - 10b. If `revocation.mode = "window_only"`: enforce `not_after_height - not_before_height <= 12` (`WIRE_INTEGER`), then executor opt-in policy (`GRANT_SEAL_REQUIRED`)
    - 10c. If `revocation.mode = "seal"`: verify issuance `0x01`/`0x02` frame (`0x01` mandatory for children), exact `seallink-issuance/1` preimage & Merkle proof (`CHAIN_FRAME_INVALID`), `recent_block` recency (`CHAIN_RECENCY_INVALID`), Witness `W` construction & exact `(seal_txid, seal_vout + 1)` linkage on BOTH root and child grants plus confirmed funding inputs `< anchor_height` (`CHAIN_TX_CONSTRUCTION`), anchor depth (`CHAIN_DEPTH_INSUFFICIENT`); then evaluate seal:
      - `revocable` (`SPEC-02 §6.1`): `revoked` -> write closure + `SEAL_SPENT`; `unavailable` -> `SEAL_UNAVAILABLE`
      - `single_use` (`SPEC-02 §6.2`): `awaiting_spend` -> `SEAL_UNAVAILABLE`; `revoked` -> write closure + `SEAL_SPENT` (except foreign `0x11` anti-DoS which refuses `SEAL_SPENT` without writing closure); `pending_confirm` -> `CHAIN_DEPTH_INSUFFICIENT`; `consumed` with distinct `invocation_id` -> `INVOKE_REPLAY`
    - 10d. Verify `executor` or resolve `executor_ref`: forbid `executor_ref` if the grant includes `delegate`, uses `single_use`, carries any `quotas`, or declares any capability in `grant.capabilities[]` with `external_mutation = true` or `allows_executor_ref = false` (`GRANT_EXECUTOR_REF_FORBIDDEN`; evaluated strictly against `grant.capabilities[]` so unauthorized `invocation.action` values reach Step 11b `INVOKE_ACTION_DENIED`); require `executor_ref.provider_of == root_grant.issuer.name` (`GRANT_TARGET_UNAUTHORIZED`); verify holder's confirmed manifest (`MANIFEST_UNAVAILABLE`, then `MANIFEST_MISMATCH`, then `MANIFEST_ROLLBACK`), confirm provider `NamePin` binding (`SERVICE_PROVIDER_UNBOUND`) and provider `owner_policy` (`NAME_OWNER_MISMATCH`), confirm resolved `(name, receipt_key)` matches this executor (`GRANT_EXECUTOR_MISMATCH`)
11. **Named recipient, action, text ban, target authority, and constraints:**
    - 11a. If leaf grant uses `recipient.mode = "name"`, resolve recipient name (`NAME_NOT_FOUND`), check liveness (`NAME_EXPIRED`), verify active `registration` and `owner_policy` with writer-verified history (`NAME_OWNER_MISMATCH`), verify `invocation.signatures.policy` against its authorized request key (`WIRE_SIGNATURE`), and then execute the Step 3c local journal replay / crash-recovery check (`INVOKE_REPLAY`, cached receipt, or `uncertain`)
    - 11b. Action registered in `registry/actions.json` (or explicit local extension config), supported by this executor, and present in `grant.capabilities` (`INVOKE_ACTION_DENIED`)
    - 11c. Mechanical effect text ban (`GRANT_TEXT_FORBIDDEN`)
    - 11d. **Target authority verification (fail-closed):** Validate `invocation.target` syntax (`registry/actions.json`) and confirm the root grant's issuer has authority over the target resource:
      - `mailbox:<owner>:<label>`: `root.issuer.name == <owner>` (`GRANT_TARGET_UNAUTHORIZED` otherwise) AND `<owner>`'s confirmed `seallink-manifest/1` binds this executor's exact `NamePin` for `("mail", <label>)` — **mandatory for BOTH `executor_ref` AND concrete `executor` grants** (`SERVICE_PROVIDER_UNBOUND` if missing or mismatched);
      - `station:<host>:<slot>`: `<host> == executor.name` AND the root issuer's complete `NamePin` is authorized EITHER in the host's explicit local `station_slot_bindings[target]` allowlist OR (when `executor_cfg.pin` is configured with matching `NamePin`, or explicit `self_hosted: true` for `<host> == executor.name`) equals the verified `<host>` owner `NamePin` itself (fail-closed default: any other issuer refuses `GRANT_TARGET_UNAUTHORIZED`);
      - `ward:<origin_id>`: `origin_id == pinned_ward_origin_id` and valid ward grant for `origin_id` (`GRANT_TARGET_UNAUTHORIZED` otherwise).
    - 11e. Target match against `grant.capabilities[].target`, profile-specific server-side checks (`mail/read` `where` constraints on `folder`, `sender_domain`, and `max_bytes` MUST ALL evaluate against server-observed `actual_message_meta` — omitting `actual_message_meta` when any such constraint is declared refuses `INVOKE_CONSTRAINT_FAILED`; `agent/guardian-message` `raw_message_bytes` & `subject_ward_name`), and 7-predicate `where` evaluation against `invocation.arguments` (`INVOKE_CONSTRAINT_FAILED`)
12. **Pre-effect recheck and atomic Phase 1 reservation (`admit_and_reserve`):** Execute closed-bracket `pre_effect_recheck` (`SPEC-02 §4` -> `CHAIN_OBSERVATION_VOID`, `CHAIN_UNHEALTHY`, `CHAIN_NODE_DISAGREEMENT`, `CHAIN_CLOCK_ERROR`, `CHAIN_TIP_STALE`, `INVOKE_TIME_INVALID`, `SEAL_SPENT`, `NAME_ROLE_CHANGED`), verify required quota presence with exact `resource == target` and seconds-window monotonic clock (`QUOTA_CLOCK_REGRESSION`), and append ONE single atomic `reservation` journal entry carrying `nonce` + `reservations[]` (`QUOTA_EXCEEDED`, then `JOURNAL_FENCED`, then `JOURNAL_LOST`). Upon effect completion, Phase 2 (`commit_result`) verifies and reconciles the signed receipt 1-to-1 against the reservation, persists the verified receipt blob FIRST, and appends ONE atomic terminal `settlement` entry (`§2.2`).

---

## 5. Bearer Sessions for Non-Signing Clients (`seallink-session-open/1`)

When a client harness cannot sign per-request invocations (e.g., an SDK accepting only a base URL and bearer token), an executor MAY declare conformance to the optional v1.0 **Bearer Sessions** module (`CONFORMANCE.md §1.1`) (`SL-GRNT-013`, `decided`). Executors that do NOT declare this module MUST refuse `seallink-session-open/1` and bearer-session calls fail-closed with **`ACTION_UNSUPPORTED`** and zero journal writes.

1. **Session lifecycle (`seallink-session-open/1`, `<= 16384` bytes, `op = "open" | "extend" | "close"`):**
   - **`op = "open"`:** Recipient's key holder sends a signed `seallink-session-open/1` (omitting `session_id`) specifying `slot_binding`, bounded `quotas` (every quota ceiling MUST be `<=` the backing grant's matching quota), and `exp <= now + 3600` (at most 1 hour ahead). Executor MUST run the **complete `§4` backing-grant chain admission** (verifying chain observation, journal continuity, durable closures, issuer identity/origin/guardianship, contracts, depth-2 delegation if applicable, window, live seal, executor binding, recipient authority, and target authority; forbidding `single_use`, `window_only`, and any action with `allows_bearer_session = false` in `registry/actions.json` -> `SESSION_INVALID`), mint a fresh `session_id` and a **32-byte CSPRNG bearer token encoded as strictly 64 lowercase hexadecimal ASCII characters (`token`, matching `^[0-9a-f]{64}$`)** (`>= 256` bits of entropy, NEVER derived from deterministic public fields; non-conforming caller-injected tokens refuse `SESSION_INVALID`), persist ONE atomic `session-state` `JournalEntry` recording `(session_id, state = "open", grant_id, token_sha256 = SHA256(UTF8(token)), nonce, exp, slot_binding, session_quotas, proof_path?, root_recent_height?)` (recording `root_recent_height = root_grant.recent_block.height` so `use` enforces exact epoch-scoped `NAME_ROLE_CHANGED` and `0x0b` checks across restarts), and return `bearer_token = token` once in the `open` response over a local socket or mutually authenticated encrypted channel.
   - **`op = "extend"`:** Requires `session_id` referencing an existing `"open"` session with matching `grant_id` and `slot_binding` signed by the recipient; re-runs full live `§4` backing-grant chain verification, requires `new_exp <= now + 3600` and **strictly non-widening** `quotas` (`new_max <= prev_max` for every existing session quota key and no widened ceilings -> `SESSION_INVALID`), and appends an updated `session-state` entry to `FencedJournal`.
   - **`op = "close"`:** Requires `session_id` with matching `grant_id` and `slot_binding`; MAY be signed by **either** the backing grant's recipient OR an autonomous root grant issuer (`link.grant`), immediately appending `session-state` (`state = "closed"`) to `FencedJournal`; all subsequent requests using that token refuse `SESSION_INVALID`. *(Ward issuers do not sign `seallink-session-open/1` directly because `SessionOpen` carries `signatures` only; a ward's guardians immediately close any active bearer session by spending the backing grant's revocation seal (`SEAL_SPENT`), or the recipient sends `op = "close"`.)*
2. **Per-use in-session verification & durable atomic `session-use` debits:** For **every** unsigned in-session request presenting `token` (strictly 64 lowercase hex ASCII characters, else `SESSION_INVALID`) plus mandatory `(action, target, arguments)` (missing or non-string `action`/`target`, non-object `arguments`, or `allows_bearer_session = false` refuses **`SESSION_INVALID`**), the executor selects chain freshness `risk_class` from `registry/actions.json` for the requested `action` (Class 1 `3600s` for `mail/send`, `agent/tool`, `agent/session`; Class 2 `5400s` for `mail/read`, `mail/list`), runs `check_chain_observation(chain, risk_class)`, computes `SHA256(UTF8(token))` (constant-time comparison against journaled `token_sha256`), verifies `state == "open"` and `now < exp` (`SESSION_INVALID`), and **MUST re-run live `§4` backing-grant verification** against the current `grant_env` — NEVER trusting cached session state alone:
   - Re-resolve root issuer `link.grant` using exact `root_recent_height` (from `root_grant.recent_block.height` / journaled `root_recent_height`; missing `recent_block` fails closed `SESSION_INVALID`), verify cause-/epoch-scoped role closures (`NAME_ROLE_CHANGED` & `CRED_ISSUER_CLOSED`) and live `0x0b` break, and re-verify active origin/ward status (requiring `origin_bundle` whenever the root issuer is origin-certified);
   - Verify live backing grant revocation seal (forbidding `single_use`, checking durable `grant` and `seal` closures at `required_depth = max(grant.min_depth, operator_min_depth)`), height window, AND (when `proof_path` was persisted in `session-state` at `open`) re-verify the active-chain `0x01`/`0x02` issuance anchor (including `batch_proof` for `0x02`), `recent_block` recency, and confirmation depth against reorgs; for depth-2 child backing grants, require `parent_grant_env` (`SESSION_INVALID` if omitted), verify parent live seal, height window, active-chain anchor (when persisted), and live `stop_outpoint` (recording durable `GRANT_ROW_STOPPED` closure and returning external `SESSION_INVALID` if spent), and anchor `row` block buckets strictly at `parent.not_before_height`;
   - Whenever `contract_id` is present on the backing grant, **require** `contract_env` (`SESSION_INVALID` if omitted), verify live `contract_seal` and contract height/calendar window, and whenever `contract.framework_id` is present **require** `framework_contract_env` (`SESSION_INVALID` if omitted) and live framework seal & window;
   - Validate `arguments` against the owning profile's closed argument schema (`WIRE_MEMBER`), match `(action, target)` against a capability in `grant.capabilities[]`, and enforce ALL `where` predicates including server-observed `mail/read` `actual_message_meta` (`INVOKE_CONSTRAINT_FAILED`).
   It then atomically debits **ONLY the `session.quotas` entries belonging to the matched capability** (leaving unrelated capabilities' session quotas untouched) in deterministic per-quota `session -> own -> [row]` order by appending ONE durable **`session-use`** `JournalEntry` (`debits.maxItems = 96`, supporting all 32 capability quotas across all 3 accounts) so all three accounts survive crash and restart replay (`QUOTA_EXCEEDED` on overrun).
3. **Honest boundary:** Unsigned in-session requests lack per-request non-repudiation and retry idempotency; executors MUST NOT enable bearer sessions for wallets, name updates, or irreversible financial transfers.

---

## 6. Anti-Rollback Fenced Journals (`seallink-journal-entry/1`)

Every stateful SealLink verifier/executor (tracking closures, single-use consumption, quota reservations, nonces, bearer sessions, migrations, and manifest heads) MUST guard against backup-restore and equal-position forks using a hash-chained journal + external CAS witness (`SL-GRNT-014`, `decided` state machine / `open` witness wire transport in `OPEN-QUESTIONS.md`):

1. **Hash chain & strict wire enforcement (`65536` B ceiling):** Random 32-byte `journal_id`; commitment `c(0) = H_tag("seallink-journal/1", journal_id)`, `c(n) = H_tag("seallink-journal/1", c(n-1) || canonical_JCS(entry_n))`. Every `entry_n` MUST pass full `SPEC-01 §7` wire validation (including the `65536`-byte ceiling of `seallink-journal-entry/1` and closed Draft 2020-12 `JournalEntry` schema in `schemas/invocation.schema.json`) **BOTH before appending/mutating state AND on every replayed entry** (`WIRE_SIZE` / `WIRE_*` on violation), with `entry_n.pos == n` and `entry_n.prev_commitment == c(n-1)`. Every `closure` entry carries a discriminated `ClosureSubject` covering ALL 8 `creates_closure = true` refusal codes (`GRANT_CLOSED`, `GRANT_ROW_STOPPED`, `NAME_ROLE_CHANGED`, `SEAL_SPENT`, `CRED_ISSUER_CLOSED`, `CRED_REVOKED_FOR_CAUSE`, `SUBJECT_ENDED`, `NOTARY_LOG_COMPROMISED`). Confirmed `0x14` transparency/denial log heads are persisted as `JournalEntry(kind = "log-head")` strictly after reaching `required_depth` (never mutated by provisional gossip revocations).
2. **External witness & CAS writer fencing:** An append-only CAS register stored strictly outside the local store's backup domain, holding `(journal_id, pos, commitment, write_token)`. Only `advance(journal_id, token, pos, from_commit, to_commit)` mutates it; fencing strictly increments `write_token`. Every `append` MUST perform an atomic CAS check against the external witness `(write_token, expected_head_pos)` and refuse **`JOURNAL_FENCED`** if another replica holds a newer `write_token` or advanced the head concurrently.
3. **Write order:** Check continuity -> validate wire bytes -> durably write local entry -> CAS `advance` external witness -> execute effect.
4. **Continuity precedence:** (1) witness readable, (2) local store readable, (3) matching `journal_id` -> else `JOURNAL_LOST`; (4) active `write_token` held -> else `JOURNAL_FENCED` (checked before position comparison so partitioned replicas fence cleanly); (5) `store.pos == witness.pos` and equal commitment (`Intact`), or `store.pos == witness.pos + 1` with matching `prev_commitment` (`Pending` completion), else `JOURNAL_LOST`.
5. **Attended recovery (start anew):** Record `recovery` entry with `fenced_at`, wait for a confirmed ledger block `boundary` whose `header_time > fenced_at + 7200s` (exceeding Namecoin's +2h future-header consensus bound to prove the block was accepted after fencing), and conservatively treat all pre-fencing uncertain reservations as consumed.
6. **Witness-verified restart reconstruction (mandatory by default):** On restart, `replay_persisted_entries` MUST verify the replayed local entries against the external CAS witness `(witness_pos, witness_commitment, write_token)` by default (`require_witness = true`; missing witness head MUST fail closed with `JOURNAL_LOST`, and any divergence MUST return `JOURNAL_FENCED` or `JOURNAL_LOST` — NEVER silently accepting an unverified log or crashing on assertions). Every replayed entry is wire- and schema-validated before mutating reconstructed state. Replay MUST deterministically restore: (a) the hash-chain commitment, closures across ALL `ClosureSubject` kinds, nonces, open bearer sessions (including `token_sha256` & `nonce`), applied migrations, and per-account (`own`, per-`row_ordinal` `row`, `session`) quota balances (including `session-use` debits); (b) unsettled `reservation` entries as `uncertain` invocations; (c) monotonic per-quota clock watermarks (`quota_watermarks[qkey] = max(recorded_at)`) for every `seconds:*` window so post-restart clock rollbacks refuse `QUOTA_CLOCK_REGRESSION`; and (d) the idempotent cached receipt index (`invocation_id -> receipt`) AND `single_use_consumed` state by resolving `settlement.receipt_sha256` (including unified `settlement` entries with `single_use_consumed: true`) against the durable content-addressed receipt store (verifying `content_addr(blob) == receipt_sha256`, and refusing `INVOKE_REPLAY` if a terminal entry's receipt blob is missing or corrupt — NEVER re-executing).

---

## 7. Security Considerations

- **No cross-executor quota sharing:** Two independent executors MUST NEVER spend from one apparent grant quota; split budgets across separate concrete-executor grants or parent row groups verified under R8.5.
- **Closure write failure:** If writing a newly observed `SEAL_SPENT` closure to the journal fails, the verifier MUST refuse admission and halt further admission for that seal until durable storage recovers.
- **`window_only` containment:** Executors opting into root `window_only` MUST enforce low per-grant and global operator ceilings so a compromised `grant` key's damage is bounded even before an emergency name update propagates.

---

## 8. References

- **Normative:** [RFC8785], [BIP-340], [BIP-141], [JSON-SCHEMA-2020-12].
- **Informative:** [RFC8448].

---

### `SPEC-007` — SPEC-07: Sovereign Provider Authority, Leases & Portable Migration

- **Type:** `spec` · **State:** `accepted` · **Support:** `supported` · **Depth:** `7` · **Revision:** `rev_bt6wd5d75qtmnnlumv7ryvzkna`
- **Grounded On Premises:** `SPEC-005`, `SPEC-006`
- **Supports Downstream:** `PROF-003`, `PROF-001`, `REG-001`

# SPEC-07: Grant-Gated Services, Replaceable Providers, Federated Disclosure, and Extensions

- **Version:** `1.0.0-draft.12`
- **Status:** `draft` (normative rules `decided`; unprofiled standard service types tracked `open` in `OPEN-QUESTIONS.md`)
- **Evidence / Maturity:** `vectors` (`vectors/trace-01-mail-offline-revoke.json`, `vectors/trace-04-agent-guardian-intake.json`, `vectors/refusal-coverage-matrix.json`)
- **Registries:** `registry/service-types.json`, `registry/object-types.json`, `registry/refusal-codes.json`
- **Schemas:** `schemas/manifest.schema.json`, `schemas/invocation.schema.json`

---

## 1. Sovereign Provider Model and Mutual Authentication

SealLink decouples user identity from service hosting (email, agent hosts, XMPP, blob storage, wallets, compute) through three normative rules (`SL-SERV-001`, `decided`):

1. **Pinned Provider Binding (`manifest.providers`):** A resource holder `id/alice` declares her active service providers in her `seallink-manifest/1` (`SPEC-03 §3.1`) by labeled `(service_type, label, provider: NamePin)` tuples. Because `provider` pins `(name, registration, owner_policy)`, an expired and re-registered provider spelling cannot hijack dynamic delegations.
2. **Provider Authority Rule:** A participating provider hosting resources for `id/alice` recognizes `id/alice` (its confirmed ledger name, `ScriptPolicy`, role keys, and origin/guardian rules) as the sole root of authority over `id/alice`'s hosted resources. The provider MUST serve any caller presenting a valid `seallink-grant/1` issued by `id/alice` (and verifying `id/alice`'s confirmed manifest binds this provider's exact `NamePin` for `(service_type, label)`, refusing `SERVICE_PROVIDER_UNBOUND` otherwise), without requiring the caller to hold a proprietary account at that provider.
3. **Mutual Transport Authentication:** Before sending private grants, credentials, or sensitive data to a provider `id/provider`, the client resolves `id/provider` on its own ledger view, fetches `id/provider`'s verified `seallink-manifest/1`, and authenticates the endpoint against `service.tls_spki_sha256` (or a verified `seallink-statement/1` with `statement_kind = "transport-binding"` and `transport = "https-tls-spki"` in `id/provider`'s `certs` set) plus verifies signed responses against `service.receipt_key` — never trusting unverified HTTP redirects or peer-claimed provider identities.

---

## 2. Replaceable Services and Exclusive Cut-Over (`seallink-migration/1`)

An actor MUST be able to switch from Provider A (`source_executor`) to Provider B (`dest_executor`) of a compatible `service_type` profile while keeping her `id/` identity and without creating duplicate authorized effects or resurrecting spent quotas (`SL-SERV-002`, `decided`).

### 2.1 Portable State Separation

Every service export profile MUST strictly partition three classes of data:
1. **Holder data** (messages, blobs, files, metadata) — portable; holder-side E2EE decryption keys need never be disclosed to either provider.
2. **Accounting evidence** (journal position/commitment, settled usage, outstanding uncertain reservations, signed receipts) — portable for reconciliation, NEVER treated by `dest_executor` as unconsumed authority.
3. **Execution credentials** (provider wallet keys, upstream API secrets, DKIM keys, active bearer tokens, TLS private keys) — **STRICTLY EXCLUDED** from export; `dest_executor` MUST refuse any export item carrying a forbidden credential media type (`application/x-pem-file`, `application/pkcs8`, `application/x-pkcs12`, `application/x-x509-key`, `application/vnd.seallink.secret`), a reserved secret path prefix (`.seallink/`, `seallink-secrets/`, `secrets/`, `keys/`), or a secret key-file extension (`.pem`, `.key`, `.p12`, `.pfx`, `.jks`, `.keystore`, `.seed`, `.mnemonic`, `.env`) (`SERVICE_MIGRATION_INVALID`). Ordinary holder documents outside reserved prefixes and secret media types/extensions (e.g., `notes/history-of-private-keys.md` with `text/markdown`) MUST NOT be falsely refused.

### 2.2 Four-Step Exclusive Cut-Over (`SL-SERV-003`, `decided`)

Service providers declaring conformance to the optional v1.0 **Service Migration** module (`CONFORMANCE.md §1.1`) MUST strictly separate **staging (`mode = "stage"`)** from **activation (`mode = "activate"`, normative default)** and enforce this exact four-step verifiable cut-over (providers NOT declaring this module MUST refuse `seallink-migration/1`, `migration-accept`, `migration-fence`, and `assent(target_type = "seallink-migration/1")` fail-closed with **`ACTION_UNSUPPORTED`** and zero journal writes):

1. **Stage (`mode = "stage"`, runs BEFORE source fencing; closed `MigrationExportBundle` & canonical `MigrationInventory` only):** Assemble a closed `MigrationExportBundle` (`schemas/invocation.schema.json#/$defs/MigrationExportBundle`: `inventory`, `source_journal_pos`, `source_journal_commitment`, optional `fencing_statement` — self-asserted boolean/array flags such as `source_write_token_fenced` or `open_predecessor_grants` are FORBIDDEN) carrying a canonical JCS `MigrationInventory` (`schemas/invocation.schema.json#/$defs/MigrationInventory`) strictly containing `migration_id`, `holder_name`, `service_type`, and allowlisted portable holder `items[]` (`{path, sha256, size_bytes, media_type}`). Copy hash-checked holder data to `dest_executor` while `source_executor` remains the active accounting authority (source fencing and predecessor seal closure are NOT required during staging): `mode = "stage"` verifies `seallink-migration/1` wire format, `local_executor_pin` if supplied (`GRANT_EXECUTOR_MISMATCH`), closed `MigrationExportBundle` schema, signature against `source_executor`'s confirmed manifest `service.receipt_key`, canonical `MigrationInventory` allowlist, and exact `SHA256(canonical_JCS(inventory)) == migration.inventory_sha256` (zero execution secrets), performs **zero journal writes**, and admits zero effects on imported state.
2. **Fence & Close (`seallink-migration/1` + `migration-fence` `seallink-statement/1`):** `source_executor` durably fences new admissions across all replicas, drains in-flight work (retaining every unresolved outcome as bounded `outstanding_exposure`), signs `seallink-migration/1` (`migration_id`, `holder`, `service_type`, `source_executor`, `dest_executor`, `journal_pos`, `journal_commitment`, `inventory_sha256`, `outstanding_exposure`, `issued_at`) with its confirmed manifest `service.receipt_key`, and signs a `seallink-statement/1` (`statement_kind = "migration-fence"`, `schemas/manifest.schema.json`) committing `{migration_id, holder, dest_executor, source_journal_pos, source_journal_commitment, inventory_sha256, predecessor_grant_seals: Seal[]}` with its `service.receipt_key`.
3. **Revoke Old Grants & Issue Replacement Grants:** Close every predecessor concrete-executor grant listed in `predecessor_grant_seals[]` at `source_executor` via confirmed on-chain seal spend (a closing receipt alone is NOT revocation). For stateful grants, issue fresh concrete-executor grants naming `dest_executor` with reconciled remaining quotas (deducting settled usage AND all uncertain exposure). Update `manifest.providers` in one ledger name update pinning `dest_executor`'s exact `NamePin`.
4. **Activate (`mode = "activate"`, mandatory `local_executor_pin`, closed `MigrationExportBundle`, signed `migration-fence`, confirmed spend of `predecessor_grant_seals[]`, ALL 4 mandatory proofs + journal `migration-applied`):** `dest_executor` MUST check `local_executor_pin` **FIRST** (`GRANT_EXECUTOR_MISMATCH` if omitted or `migration.dest_executor != local_executor_pin`), validate `export_bundle` against closed `MigrationExportBundle` (`SERVICE_MIGRATION_INVALID`), and fail closed (`SERVICE_PROVIDER_UNBOUND` if holder's manifest does not pin `dest_executor`, `SERVICE_MIGRATION_INVALID` otherwise) unless ALL four normative activation proofs pass:
   - *(a) Local executor, source signature, signed `migration-fence`, & confirmed on-chain predecessor closure:* `local_executor_pin` (`NamePin`) strictly equals `migration.dest_executor`; `seallink-migration/1` verifies against `source_executor`'s confirmed manifest `service.receipt_key`; canonical `MigrationInventory` passes allowlist + `inventory_sha256` equality with zero execution secrets; `export_bundle.fencing_statement` is a valid `source_executor`-signed `seallink-statement/1` (`statement_kind = "migration-fence"`) matching `(migration_id, holder, dest_executor, source_journal_pos, source_journal_commitment, inventory_sha256)`; AND every seal in `predecessor_grant_seals[]` is verified **confirmed spent on the active chain** — requiring a concrete active-chain spending transaction (`confirmed_height != null`, depth `>= operator_min_depth`, spending `(seal.txid, seal.vout)` whose creation output matches `compile(seal.script_policy)`) rather than an unconfirmed mempool spend or unattributed `absent_from_utxo` (`SERVICE_MIGRATION_INVALID` otherwise). *(Operational boundary: `migration-fence` cryptographically binds the predecessor seals declared by `source_executor` and proves each is confirmed spent on chain, but cannot independently prove that a malicious `source_executor` omitted an undeclared grant or failed to fence an external replica.)*
   - *(b) Holder assent & exact origin binding:* Verified `seallink-assent/1` (`target_type = "seallink-migration/1"`, `target_id = id(seallink-migration/1)`, `party_name = holder.name`); if `holder` is origin-certified (confirmed `link.origin` in history OR confirmed `0x0c` entry in `registered_bindings` OR presented `origin_bundle`), `origin_bundle` MUST verify the exact matching `origin_id` AND `_name_pin_equal(effective_binding, migration.holder)` (for a `ward`, carrying `guardian_context` with `event_class = "custody_change"` and satisfied `guardian_approvals[]` per `SPEC-04 §3.1`);
   - *(c) Confirmed provider pin:* Holder's confirmed `seallink-manifest/1` `providers[]` pins `dest_executor`'s exact `NamePin` for `service_type`;
   - *(d) Destination acceptance statement & uniqueness:* Verified `dest_executor`-signed `seallink-statement/1` (`statement_kind = "migration-accept"`, `issuer == dest_executor` exact `NamePin`, `subject = {migration_id, holder, source_executor, inventory_sha256}`) matching `local_executor_pin`, AND no duplicate or conflicting `migration_id` in `FencedJournal`.
   Only once all four proofs pass does `dest_executor` durably append ONE `migration-applied` `JournalEntry` to `FencedJournal` and enable admissions while `source_executor` remains fenced.

- **Unavailable old provider:** Operator reconciliation is the default. Never infer unused budget or non-execution from timeouts or silence; keep old uncertain exposure isolated and issue an independent bounded allocation for non-conflicting work.
- **Commercial default:** Start with small capped prepaid contracts. Unused prepaid credit remains `source_executor`'s liability and does not transfer automatically by data export.

---

## 3. Federated Screening and Progressive PII Disclosure

When two previously unknown actors (or their agents) communicate before establishing mutual trust, services declaring conformance to the optional v1.0 **Federated Screening & Progressive PII Disclosure** module (`CONFORMANCE.md §1.1`) MUST require BOTH live `ChainView` and `FencedJournal` (`FEDERATION_POLICY_DENIED` if either is omitted), enforce grant height window (`GRANT_WINDOW_CLOSED`) and live revocation seal (`SEAL_SPENT`) in BOTH phases, and enforce this exact two-phase composition (`SL-SERV-004`, `decided`; services NOT declaring this module MUST refuse fail-closed with **`ACTION_UNSUPPORTED`** and zero journal writes):

| Phase | Admission Gate | Data & Tool Boundary | Human / Guardian Gate |
| --- | --- | --- | --- |
| **Phase 1: Screening** | Pinned local trust policy + verified peer identity binding (`peer_id` in `policy.trusted_peers`, AND when `grant.recipient.mode == "name"` `peer_id == grant.recipient.name`) + optional `seallink-credential/1` (e.g., `subject-claim` / `agent-audit`) + **issuer-authenticated** bounded screening grant (mandatory `recent_block` checked against active chain, valid confirmed issuer `link.grant` continuity & durable `role` closures & `0x0b` / ward verification, valid height window `GRANT_WINDOW_CLOSED`, mandatory `revocation.mode == "seal"` forbidding `single_use` with durable `seal`/`grant` closure check and live unspent seal `SEAL_SPENT`, and active-chain `0x01`/`0x02` anchor + `batch_proof` verification when `issuance_txid` is supplied). | Zero PII and zero external mutation tools inside the screening context. Explicit per-peer quotas required (`FEDERATION_POLICY_DENIED` if missing). | Autonomous within bounded screening quotas. |
| **Phase 2: Targeted Disclosure** | Fresh **issuer-authenticated** unilateral `seallink-grant/1` (mandatory `recent_block` checked against active chain, verified against confirmed issuer `link.grant` continuity, durable `role` closures, `0x0b`, ward status, and active-chain `0x01`/`0x02` anchor + `batch_proof` when `issuance_txid` is supplied) targeting ONE exact named recipient (`grant.recipient.mode == "name"` with `grant.recipient.name == approve-pii-disclosure.arguments.recipient_name`; bare `key`/`group` recipients MUST refuse `FEDERATION_POLICY_DENIED`, NEVER a screening agent or hub) and ONE concrete isolated vault executor (e.g., `contact-vault` or `calendar-broker`), valid height window (`GRANT_WINDOW_CLOSED`), dedicated live UTXO seal (`revocation.mode == "seal"`, forbidding `single_use`, checked against persisted journal `grant`/`seal` closures, `SEAL_SPENT`), paired with a verified single-use L2 approval (`approve-pii-disclosure`). | **Contour A strict single-hop direct routing (`route_mode = "direct"`, `len(route_hops) == 1`, AND `route_hops[0].actor == grant.recipient.name`):** PII MUST flow in one direct hop from the isolated vault to the exact authorized `recipient_name` — NEVER through any `screening_agent`, `hub`, `relay`, or mismatched counterparty hop (`FEDERATION_POLICY_DENIED`). | Explicit single-use L2 presence-verified `seallink-owner-command/1` (`command = "approve-pii-disclosure"`, `level = 2`, `arguments = {grant_id, recipient_name, fields_sha256, route_mode: "direct"}`) verified against the autonomous holder's **mandatory confirmed `seallink-manifest/1` AND pinned `sets.devices` (`seallink-device-list/1`)** naming an active unspent `presence = true, ceiling = 2` device (missing manifest fails closed `MANIFEST_UNAVAILABLE`; missing `device_list` or insufficient ceiling preserves **`DEVICE_UNAUTHORIZED`**, NEVER collapsed or skipped). Verifiers MUST enforce `fields_sha256` presence, exact `grant_id` / `recipient_name` / `route_mode` / `fields_sha256` match, `iat <= now < exp`, AND durable anti-replay via `FencedJournal` `nonce` entry (`scope = "owner-command"`, refusing duplicate `approval_command.payload.nonce` with **`INVOKE_REPLAY`**). *(In SealLink v1.0, Phase-2 `pii_disclosure` is defined for autonomous holders only; guardian-quorum PII disclosure for a `ward` is explicitly deferred to a post-v1.0 SLIP.)* |

Neither federation membership nor a verified `seallink-credential/1` ever creates grant authority; trust policy may only narrow admission.

---

## 4. Extension Rules and SLIP Registration Checklists

Every new **Service Profile**, **Action Leaf**, **Quota Kind**, **Contract Profile**, or **Credential Kind** MUST be proposed via a SLIP (`SLIP-TEMPLATE.md`) or namespaced under reverse-DNS (`com.example/<name>`) for custom deployments, and MUST explicitly specify (`SL-SERV-005`, `decided`):

### 4.1 Action Leaf and Service Profile Checklist
1. **Identifier:** Exact `service_type` (registered in `registry/service-types.json` or valid reverse-domain) and lowercase slash-separated action leaves (`<domain>/<verb>`) registered in `registry/actions.json`.
2. **Orthogonal Action Properties:**
   - Cognitive `work` (MAY accept `terms_text`) vs mechanical `effect` (MUST enforce `GRANT_TEXT_FORBIDDEN`);
   - `external_mutation` (`true | false`);
   - `discloses_data` (`true | false`);
   - `quota_consuming` (`true | false`);
   - `allows_executor_ref` (`true | false`, allowed ONLY when `external_mutation = false` and `quota_consuming = false`);
   - `requires_contract`, `require_seal`, and Chain Risk Class (`Class 1` 60m vs `Class 2` 90m).
3. **Target Authority Binding:** Exact rule mapping `invocation.target` to the authorized root issuer (`GRANT_TARGET_UNAUTHORIZED` whenever a foreign actor issues a grant targeting another holder's resource).
4. **Closed Target, Arguments, and Result Schemas:** Formal Draft 2020-12 JSON Schema (`schemas/profile-<name>.schema.json`) for `arguments` and `result` objects, target grammar, and permitted Constraint Algebra predicates per argument.
5. **Pagination / Snapshot and Replay Semantics:** Exact behavior for multi-page reads, provider switch invalidation, and duplicate `invocation_id` retries.
6. **Quota Consumption and Settlement:** Consumed quota kinds, reservation formula before effect, actual settlement/release rule, and uncertain-outcome retention rule.
7. **Receipt and Export Format:** Exact `result_sha256` payload definition (`SHA256(canonical_JCS(result_obj))`), mutual transport auth binding, and portable export boundary (`§2.1`).
8. **Deterministic Refusal Order and Vectors:** Complete positive, single-defect negative, and stateful-journal revocation test vectors citing exact `SL-*` rule IDs.

### 4.2 Quota Kind Checklist
Every new `quota.kind` in `registry/constraints.json` MUST define: identifier, resource grammar, exact atomic integer unit and scale (zero binary64), min/max bounds, rounding direction (always upward/conservative on reservation), permitted `window` modes, concurrency/replica sharing, uncertain-outcome retention, denied-request charging (default: refused requests consume zero quota), and paired conformance vectors.

---

## 5. Security Considerations

- **No wildcard recipients:** Services MUST NEVER convert an authenticated login session (`SPEC-03 §5`) or federation allowlist into a wildcard grant recipient.
- **Irreversibility of disclosure:** Spending a disclosure seal stops future reads but cannot erase already-disclosed bytes; prefer revocable handles and ephemeral channels over permanent personal identifiers.
- **No central verification oracle:** Services SHOULD run their own Tier 1 verifier and Namecoin node (`SPEC-02 §1.1`) rather than delegating verification to a third-party validation API.

---

## 6. References

- **Normative:** [RFC8785], [BIP-340], [JSON-SCHEMA-2020-12].
- **Informative:** [RFC8448].

---

## 3. Domain & Composition Profiles

### `PROF-002` — PROFILE-agent-v1: Bounded Autonomous Agent Delegation Profile

- **Type:** `profile` · **State:** `accepted` · **Support:** `supported` · **Depth:** `7` · **Revision:** `rev_eek744bosxlcl7raevg7yl2kbm`
- **Grounded On Premises:** `SPEC-005`, `SPEC-006`
- **Supports Downstream:** `CONF-001`

# PROFILE-agent-v1: Bounded Autonomous Agent Tasks, Tool Execution, Isolated Sessions, and Guardian Intake

- **Version:** `1.0.0-draft.12`
- **Service Type:** `agent-session` (`registry/service-types.json`)
- **Status:** `draft` (normative profile rules `decided`)
- **Evidence / Maturity:** `vectors` (`vectors/trace-03-delegation-pool-single-use.json`, `vectors/trace-04-agent-guardian-intake.json`, `vectors/refusal-coverage-matrix.json`)
- **Requires:** `SPEC-01`, `SPEC-02`, `SPEC-03`, `SPEC-04`, `SPEC-05`, `SPEC-06`, `SPEC-07`
- **Schemas:** `schemas/profile-agent.schema.json`

---

## 1. Purpose

This profile defines normative SealLink authorization for autonomous software agents operating on local or hosted stations (including external isolation runtimes such as Swarma Runtime). It separates four distinct operational boundaries:

1. **Cognitive work delegation (`agent/brief`):** Authorizes an agent run to perform bounded reasoning or drafting work, where prose `terms_text` is permitted strictly as cognitive guidance.
2. **Mechanical host tool execution (`agent/tool`):** Authorizes concrete typed tool calls (filesystem read/write, repository operations, sandboxed commands) where `terms_text` is strictly forbidden.
3. **Contract-bound isolated sessions (`agent/session`):** Authorizes starting, checkpointing, or halting a long-lived agent session bound to a bilateral contract and verified `config_sha256`.
4. **Guardian-verified instruction intake (`agent/guardian-message`):** Normatively specifies how an agent runtime's host boundary verifies guardian-authorized instructions for a `ward` agent against its read-only pinned `seallink-origin/1` and live guardianship slots (`vectors/trace-04-agent-guardian-intake.json`).

---

## 2. Manifest Declarations and Mutual Authentication (`SL-AGNT-001`, `decided`)

1. An agent host station `id/station-a` declares in its `seallink-manifest/1` `service`:
   - `service_type`: `"agent-session"`
   - `actions`: subset of `["agent/brief", "agent/tool", "agent/session", "agent/guardian-message"]`
   - `receipt_key`: pinned BIP-340 `receipt` key
   - `endpoint`: HTTPS or mutually authenticated local Unix/TLS endpoint
   - `tls_spki_sha256` (for remote endpoints): pinned TLS SPKI hash (or signed `transport-binding` statement in `certs`).
2. **Concrete executor required:** Because agent sessions, tool invocations, and guardian instruction delivery carry stateful quotas, sandboxes, and authority boundaries, `executor_ref` is FORBIDDEN across all `agent/*` actions (`GRANT_EXECUTOR_REF_FORBIDDEN`).

---

## 3. Orthogonal Action Properties Table

| Action | Kind | `external_mutation` | `discloses_data` | `quota_consuming` | `allows_executor_ref` | `requires_contract` | `require_seal` | Risk Class |
| --- | --- | :-: | :-: | :-: | :-: | :-: | :-: | --- |
| `agent/brief` | Cognitive work (`terms_text` allowed) | `false` | `false` | `true` (`seallink/count` `starts`) | `false` | `false` | `false` *(root `window_only` allowed by policy)* | Class 2 (90m) |
| `agent/tool` | Mechanical effect (`GRANT_TEXT_FORBIDDEN`) | `true` | `true` | `true` (`seallink/count` `calls`) | `false` | `false` | `true` *(or `single_use`)* | Class 1 (60m) |
| `agent/session` | Mechanical effect (`GRANT_TEXT_FORBIDDEN`) | `true` | `false` | `true` (`seallink/count` `starts`) | `false` | `true` (`config_sha256` mandatory) | `true` | Class 1 (60m) |
| `agent/guardian-message` | Mechanical effect (`GRANT_TEXT_FORBIDDEN`) | `false` | `false` | `false` | `false` | `false` | `true` *(live grant + slot seals; `event_class = "effect_grant"`)* | Class 1 (60m) |

---

## 4. Target, Closed Schemas, Arguments, and `result_sha256` (`SL-AGNT-002`, `decided`)

- **Target grammar and target authority:**
  - `agent/brief`, `agent/tool`, `agent/session`: `station:<host_name>:<workspace_or_slot>` (e.g., `station:id/station-a:repo-seallink`). The host MUST verify `<host_name> == executor.name` AND that the root grant's issuer `NamePin` is authorized for `<workspace_or_slot>` under fail-closed local host binding: either explicitly listed in `station_slot_bindings[target]` (`NamePin[]`) OR equal to the verified `<host_name>` station owner `NamePin` itself (any other issuer MUST refuse `GRANT_TARGET_UNAUTHORIZED`). `resource_path` MUST conform to `NormalizedResourcePath` (forbidding `..` path traversal segments; `schemas/profile-agent.schema.json`).
  - `agent/guardian-message`: `ward:<origin_id_64hex>`. The host MUST pin `pinned_ward_origin_id` in read-only host config (`ORIGIN_UNVERIFIED` if absent), MUST confirm `origin_id == pinned_ward_origin_id` (`GRANT_TARGET_UNAUTHORIZED` on mismatch), and MUST refuse autonomous non-ward grants (`WARD_AUTONOMOUS_FORBIDDEN`).
- **Closed schemas:** All `invocation.arguments` and returned result objects MUST validate strictly against `schemas/profile-agent.schema.json`:
  - `agent/brief`: `AgentBriefArgs` -> `AgentBriefResult`
  - `agent/tool`: `AgentToolArgs` -> `AgentToolResult`
  - `agent/session`: `AgentSessionArgs` -> `AgentSessionResult`
  - `agent/guardian-message`: `AgentGuardianMessageArgs` -> `AgentGuardianMessageResult`
- **Normative `result_sha256` (`SL-AGNT-003`, `decided`):** For every `outcome = "executed"` receipt, `receipt.payload.result_sha256` MUST equal `SHA256(canonical_JCS(result_object))`.
- **Replay semantics:** Duplicate `invocation_id` for `agent/brief`, `agent/tool`, `agent/session`, or `agent/guardian-message` MUST NOT spawn a second run, second tool execution, or duplicate Authority Frame delivery; the host returns the stored signed receipt (including `outcome = "uncertain"` if a crash interrupted execution inside the external-effect window before receipt persistence). Even when an invocation consumes no quota (such as `agent/guardian-message`), the host MUST commit a terminal `settlement` journal entry referencing `receipt_sha256` (`SPEC-06 §6`, `SL-GRNT-014`) so the `invocation_id -> receipt` index survives process restarts without losing the cached reply.

### 4.1 Constrained Arguments and Predicates

| Action | Argument | Schema Type | Supported `where` Predicates |
| --- | --- | --- | --- |
| `agent/brief` | `task_id` | `string` | `eq`, `prefix` |
| `agent/brief` | `brief_sha256` | `hex64` | `hash_eq` |
| `agent/brief` | `max_duration_sec` | `uint64_str` | `range` |
| `agent/tool` | `tool_name` | `string` | `eq`, `in`, `not_in` |
| `agent/tool` | `input_sha256` | `hex64` | `hash_eq` |
| `agent/tool` | `resource_path` | `string` | `eq`, `prefix` |
| `agent/tool` | `max_output_bytes` | `uint64_str` | `range` |
| `agent/tool` | `max_tokens` *(optional)* | `uint64_str` (`tokens`) | `range` |
| `agent/tool` | `max_cost` *(optional)* | `uint64_str` (atomic currency units matching `seallink/cost` quota `unit`) | `range` |
| `agent/session` | `op` | `string` (`start \| checkpoint \| halt`) | `eq`, `in` |
| `agent/session` | `session_slot` | `string` | `eq`, `prefix` |
| `agent/session` | `config_sha256` | `hex64` | `hash_eq` |
| `agent/session` | `max_wall_sec` | `uint64_str` | `range` |
| `agent/guardian-message` | `origin_id` | `hex64` | `eq` |
| `agent/guardian-message` | `subject_ward_name` | `NameStr` | `eq` |
| `agent/guardian-message` | `message_sha256` | `hex64` | `hash_eq` |
| `agent/guardian-message` | `channel` | `string` | `eq`, `in` |
| `agent/guardian-message` | `delivery_mode` | `string` (`strict_drop \| untrusted_fallback`) | `eq` |

---

## 5. Normative Guardian Message Verification (`SL-AGNT-004`, `decided`)

An agent host or Bridge mediating incoming guardian messages for a `ward` agent (`origin_class = "agent"`, `guardian_policy` present) MUST distinguish between **guardian grant authorization** (the ward's `seallink-grant/1` carrying `guardian_context` and `guardian_approvals[]`) and **invocation delivery** (the signed `seallink-invocation/1` signed by the grant's recipient — either the guardian's own delivery key or an authorized Bridge relay key — carrying `AgentGuardianMessageArgs`), and MUST execute the following deterministic check before delivering any privileged instruction into an agent session's Authority Frame:

1. **Read-only origin pin (mandatory):** Load the agent's locally pinned `pinned_ward_origin_id`, `seallink-origin/1`, and `(network, genesis)` from read-only host storage outside agent write reach (`SPEC-03 §6`; refuse `ORIGIN_UNVERIFIED` if unpinned). Autonomous grants (lacking `guardian_context` / `guardian_approvals[]`) MUST refuse `WARD_AUTONOMOUS_FORBIDDEN`.
2. **Event class assignment (`effect_grant`):** Because guardian messages direct privileged agent behavior, `agent/guardian-message` MUST be classified as **`event_class = "effect_grant"`** (NEVER `routine_read`; `SPEC-04 §3.1`). A ward grant claiming `event_class = "routine_read"` for `agent/guardian-message` MUST refuse with `GUARDIAN_QUORUM_UNMET`.
3. **Full admission pipeline & ward checks:** Execute `SPEC-06 §4` on the `seallink-invocation/1` and its ward `seallink-grant/1`:
   - Confirm `status_seal` is unspent (`ORIGIN_STATUS_INCOMPLETE`, `SUBJECT_ENDED`, `GUARDIAN_TRANSFER_PENDING`) and the latest effective `roster_seal` revision matches both `grant.payload.guardian_context.revision` and `arguments.revision` (`ORIGIN_STATUS_INCOMPLETE`, `GUARDIAN_QUORUM_UNMET`).
   - Verify `grant.guardian_approvals[]` per `SL-WIRE-013` and `SL-ORIG-006`: every cited slot seal is `active` and unspent on the host's Tier 1 node (`GUARDIAN_INACTIVE`), every `guardian_approvals[i].signatures` matches that guardian's live `link.grant` policy (`WIRE_SIGNATURE`), all approving slots belong to distinct `(name, registration)` guardians, and the count meets `required("effect_grant")` against `revision_size` (`GUARDIAN_QUORUM_UNMET`).
   - Confirm `invocation.target == "ward:" + pinned_ward_origin_id` (`GRANT_TARGET_UNAUTHORIZED`), `arguments.origin_id == pinned_ward_origin_id`, `arguments.subject_ward_name == ward_name`, AND require raw message bytes `raw_message_bytes` to be supplied and satisfy `SHA256(raw_message_bytes) == arguments.message_sha256` (plus any `where.message_sha256` `hash_eq` predicate when the grant pins one exact message) (`INVOKE_CONSTRAINT_FAILED`).
4. **Normative default `delivery_mode = "strict_drop"`:** For ward agents, **`strict_drop` is the normative default** (`AgentGuardianMessageArgs.delivery_mode`): any unauthenticated, malformed, or refused external message MUST be dropped at the Bridge/host boundary before entering the model context. Hosts MAY permit `untrusted_fallback` ONLY when explicitly enabled by local administrator policy and strictly isolated outside the Authority Frame.
5. **Canonical `AuthorityFrame` & receipt:** Only after steps 1–3 succeed MAY the host construct the canonical JCS `AuthorityFrame` (`schemas/profile-agent.schema.json#/$defs/AuthorityFrame`), compute `frame_sha256 = SHA256(canonical_JCS(AuthorityFrame))`, and emit `AgentGuardianMessageResult` (`delivered = true`, `verified_slots`, `verified_guardians`, `message_sha256`, `frame_sha256`, `recorded_at`) + signed `seallink-receipt/1` (`vectors/trace-04-agent-guardian-intake.json`).

---

## 6. Contract-Bound Sessions, Quotas, and `config_sha256` (`SL-AGNT-005`, `decided`)

1. **`agent/session` contract requirement:** Every `agent/session` grant MUST bind `contract_id` (`GRANT_CONTRACT_REQUIRED`), and the bound `seallink-contract/1` MUST carry `config_sha256` (`SL-CONT-006`). Before executing `op = "start"`, the host MUST compute the hash of the assembled runtime profile, skills, and tool allowlist and require exact equality with both `contract.config_sha256` and `arguments.config_sha256` (`CONTRACT_CONFIG_MISMATCH`).
2. **Quota reservation:**
   - `agent/brief` and `agent/session` (`op = "start"`) reserve `1` unit from `{"kind":"seallink/count","resource":"<exact target>","unit":"starts"}`; `agent/session` with `op = "checkpoint"` or `op = "halt"` reserves **`0`** units (`registry/constraints.json`).
   - `agent/tool` reserves `1` unit from `{"kind":"seallink/count","resource":"<exact target>","unit":"calls"}` (plus `max_tokens` against any `seallink/tokens` quota and `max_cost` against any `seallink/cost` quota declared on the capability, requiring exact `quota.resource == target` for required `"{target}"` quotas -> `QUOTA_EXCEEDED` on missing or mismatched `resource`).
   - For delegated child grants, reservations debit both the child's `own` account and the parent's `row` account (`SPEC-06 §2.2`), bounded across all sibling rows by R8.5 (`SPEC-06 §3`).
3. **Bearer sessions:** An admitted `agent/session` MAY open a short-lived (`<= 3600s`) `seallink-session-open/1` bearer slot for non-signing model SDKs (`SPEC-06 §5`), restricted strictly to compute/tool quotas inside the session ceiling; irreversible financial transfers MUST NOT use bearer sessions.

---

## 7. Export Boundary (`SPEC-07 §2`)

An `agent-session` migration manifest (`seallink-migration/1`) exports workspace files, conversation transcripts, checkpoint artifacts, signed receipts, and accounting evidence (settled starts/calls/costs + uncertain reservations). It NEVER exports host signing keys, Keyholder private keys, upstream API tokens, TLS private keys, or active bearer session tokens.

---

### `PROF-001` — PROFILE-mail-v1: Sovereign Mail Hosting & Store-and-Forward Profile

- **Type:** `profile` · **State:** `accepted` · **Support:** `supported` · **Depth:** `8` · **Revision:** `rev_hwp3wgbhjo6nqb7rpw4rlp4kae`
- **Grounded On Premises:** `SPEC-005`, `SPEC-006`, `SPEC-007`
- **Supports Downstream:** `CONF-001`

# PROFILE-mail-v1: Sovereign Email Hosting and Delegated Mailbox Access

- **Version:** `1.0.0-draft.12`
- **Service Type:** `mail` (`registry/service-types.json`)
- **Status:** `draft` (normative profile rules `decided`)
- **Evidence / Maturity:** `vectors` (`vectors/trace-01-mail-offline-revoke.json`, `vectors/refusal-coverage-matrix.json`)
- **Requires:** `SPEC-01`, `SPEC-02`, `SPEC-03`, `SPEC-06`, `SPEC-07`
- **Schemas:** `schemas/profile-mail.schema.json`

---

## 1. Purpose

This profile defines sovereign email hosting where the **holder owns her identity (`id/alice`), not the mail host**, binds one or more labeled mailboxes (`personal`, `work`, etc.) by pinned `NamePin` in `seallink-manifest/1`, switches providers without losing identity, and issues fine-grained UTXO-revocable grants (e.g., permitting an agent or accountant to read only `"Invoices"` while the issuer's devices remain offline).

---

## 2. Manifest Declarations, Discovery, and Transport Binding

### 2.1 User Provider Binding (`SL-MAIL-001`, `decided`)
A holder `id/alice` declares each hosted mailbox in `seallink-manifest/1` `providers[]` using a full `NamePin`:
```json
{
  "label": "work",
  "provider": {
    "name": "id/mail-host-a",
    "owner_policy": {"kind": "key", "pk": "02..."},
    "registration": {"txid": "...", "vout": 0}
  },
  "service_type": "mail"
}
```
An actor MAY bind multiple `mail` providers under distinct `label` values (`personal`, `work`, `archive`).

### 2.2 Mail Provider Self-Declaration, External Discovery, and Mutual Auth (`SL-MAIL-002`, `decided`)
1. A mail provider `id/mail-host-a` declares in its own `seallink-manifest/1` `service`:
   - `service_type`: `"mail"`
   - `actions`: subset of `["mail/list", "mail/read", "mail/send"]`
   - `receipt_key`: pinned BIP-340 `receipt` key
   - `endpoint`: HTTPS base URL
   - `tls_spki_sha256`: SHA-256 of the server's DER-encoded SubjectPublicKeyInfo (alternatively pinned via a signed `seallink-statement/1` with `statement_kind = "transport-binding"` and `transport = "https-tls-spki"` in the provider's `certs` set).
2. **Mutual authentication:** Clients MUST verify the server's TLS certificate SPKI against `tls_spki_sha256` (or the verified `transport-binding` statement) AND verify every `seallink-receipt/1` against `service.receipt_key`.
3. **External sender mailbox discovery:** An external sender targeting `id/alice` resolves `id/alice`'s confirmed `seallink-manifest/1`, selects the `providers[]` entry for `("mail", label)` (default `label = "primary"` if unspecified, or advertised in `seallink-card/1` `transports`), resolves the pinned `provider` `NamePin`, and delivers to the provider's `service.endpoint` (or SMTP MX authenticated via the provider's manifest/card transport declaration).

---

## 3. Orthogonal Action Properties Table

| Action | Kind | `external_mutation` | `discloses_data` | `quota_consuming` | `allows_executor_ref` | `requires_contract` | `require_seal` | Risk Class |
| --- | --- | :-: | :-: | :-: | :-: | :-: | :-: | --- |
| `mail/list` | Mechanical effect | `false` | `true` | `false` *(optional)* | `true` *(iff no `quotas`)* | `false` | `true` | Class 2 (90m) |
| `mail/read` | Mechanical effect | `false` | `true` | `false` *(optional)* | `true` *(iff no `quotas`)* | `false` | `true` | Class 2 (90m) |
| `mail/send` | Mechanical effect | `true` | `false` | `true` (`seallink/count`) | `false` *(concrete `executor` MUST be pinned)* | `false` | `true` | Class 1 (60m) |

All three actions are mechanical effects and MUST refuse grants carrying `terms_text` (`GRANT_TEXT_FORBIDDEN`).

---

## 4. Target, Closed Argument/Result Schemas, and `result_sha256` (`SL-MAIL-003`, `decided`)

- **Target grammar and target authority:** `mailbox:<owner_name>:<label>` (e.g., `mailbox:id/alice:work`).
  The provider MUST verify that the root grant's `issuer.name == <owner_name>` (for a ward, via its satisfied guardian quorum for `<owner_name>` -> **`GRANT_TARGET_UNAUTHORIZED`** if any foreign actor issues a grant targeting `<owner_name>`'s mailbox) AND — for **both `executor_ref` and concrete `executor` grants** — that `<owner_name>`'s confirmed `seallink-manifest/1` binds this provider's exact `NamePin` for `("mail", <label>)` (`SERVICE_PROVIDER_UNBOUND` if missing or mismatched).
- **Closed argument and result schemas:** All `invocation.arguments` and returned result objects MUST validate strictly against `schemas/profile-mail.schema.json`:
  - `mail/list`: `MailListArgs` -> `MailListResult`
  - `mail/read`: `MailReadArgs` -> `MailReadResult`
  - `mail/send`: `MailSendArgs` -> `MailSendResult`
- **Normative `result_sha256` formula (`SL-MAIL-006`, `decided`):** For every `outcome = "executed"` response, `receipt.payload.result_sha256` MUST equal `SHA256(canonical_JCS(result_object))` where `result_object` conforms to the action's closed result schema above. For `mail/read`, raw RFC 5322 message bytes travel alongside the signed receipt and MUST hash to `MailReadResult.mime_sha256`.
- **Replay semantics:** For `mail/list` and `mail/read`, a duplicate `invocation_id` within `[iat, exp)` MAY return the cached signed receipt; for `mail/send`, a duplicate `invocation_id` MUST perform zero second SMTP handoff and MUST return the original stored signed receipt (including `outcome = "uncertain"` if unresolved).

### 4.1 Constrained Arguments and Server-Side Enforcement (`SL-MAIL-004`, `decided`)

| Action | Argument | Schema Type | Supported `where` Predicates |
| --- | --- | --- | --- |
| `mail/list`, `mail/read` | `folder` | `string` | `eq`, `in`, `not_in`, `prefix` |
| `mail/list`, `mail/read` | `sender_domain` | `string` (lowercase ASCII) | `eq`, `in`, `not_in`, `suffix` |
| `mail/read` | `message_id` | `string` | `eq`, `in` |
| `mail/list`, `mail/read` | `max_bytes` | `uint64_str` | `range` |
| `mail/send` | `to` | `string` | `eq`, `in`, `not_in`, `suffix` |
| `mail/send` | `subject` | `string` | `eq`, `prefix` |
| `mail/send` | `body_sha256` | `hex64` | `hash_eq` |
| `mail/send` | `size_bytes` | `uint64_str` | `range` |

- **Server-side verification for `mail/read`:** If the grant constrains `folder`, `sender_domain`, or `max_bytes`, the provider MUST load `actual_message_meta` from its own message store and verify the actual stored message's folder, `From` domain, and byte length satisfy every `where` predicate before returning bytes (`INVOKE_CONSTRAINT_FAILED` if `actual_message_meta` is missing or violates any predicate). A caller MUST NOT bypass a `folder` predicate by passing a `message_id` belonging to another folder or supplying a forged `arguments.folder`.
- **Mandatory quota reservation for `mail/send`:** Every `mail/send` capability MUST carry a matching `{"kind":"seallink/count","resource":"mailbox:<owner>:<label>","unit":"messages"}` quota (refusing `QUOTA_EXCEEDED` if omitted); the provider MUST reserve `1` unit atomically in the fenced journal (`SPEC-06 §6`) before SMTP submission, retaining the reservation if handoff outcome is `uncertain`.

---

## 5. Snapshot Pagination and Provider Cut-Over (`SL-MAIL-005`, `decided`)

1. A `mail/list` request with `page = 0` and no `snapshot_id` establishes a provider-local immutable snapshot (`snapshot_id`, TTL `<= 300s`, frozen to matching messages present at that invocation's observation).
2. Subsequent pages (`page >= 1`) MUST include `snapshot_id` (enforced structurally by `schemas/profile-mail.schema.json` -> `WIRE_MEMBER`) in a newly signed `seallink-invocation/1`, re-running the full `SPEC-06 §4` pipeline (including live UTXO seal check).
3. Messages arriving after snapshot creation do NOT appear in pages of that `snapshot_id`. If the grant's seal is spent between page 0 and page 1, page 1 refuses `GRANT_CLOSED` (if already journaled) or `SEAL_SPENT` (if first witnessed on page 1) and discards the snapshot.
4. **Provider switch:** Snapshots are strictly local to the issuing provider and are NOT exported during `seallink-migration/1`. Presenting an old provider's `snapshot_id` to a new provider refuses `INVOKE_CONSTRAINT_FAILED`; the caller restarts at `page = 0` on the new provider.

---

## 6. Reference End-to-End Trace (`vectors/trace-01-mail-offline-revoke.json`)

The complete byte-level trace (signed JCS objects, BIP-340 signatures, `OP_RETURN` hex, `result_sha256`, journal hash chain, and exact refusal codes) is published in `vectors/trace-01-mail-offline-revoke.json`:

1. `id/alice` binds `id/mail-host-a` (by full `NamePin`) for `("mail", "work")` in her `seallink-manifest/1`.
2. `id/alice` signs a unilateral `seallink-grant/1` to `id/alice-acct-agent` (`recipient.mode = "name"`, pinning `id/alice-acct-agent` and its `owner_policy`) using `executor_ref: {"provider_of":"id/alice","service_type":"mail","label":"work"}` (valid because `mail/read` has `external_mutation = false`, `quota_consuming = false`, `allows_executor_ref = true`, and no `quotas`) with `where: {"folder": {"in": ["Invoices"]}}` and confirmed UTXO `seal` anchored by `0x01`.
3. `id/alice` takes all her devices offline.
4. `id/alice-acct-agent` sends a signed `seallink-invocation/1` (`folder = "Invoices"`, `message_id = "msg-2026-001"`) + inline grant + inline manifest to `id/mail-host-a`.
5. `id/mail-host-a` runs `SPEC-06 §4` on its own Namecoin node (resolving `id/alice-acct-agent`'s confirmed name and request key at Step 11a) -> **Admits**, returns `MailReadResult` (`size_bytes = "69"`, matching the exact 69-byte RFC 5322 payload) + raw MIME bytes + signed `seallink-receipt/1` (`outcome = "executed"`, `result_sha256 = SHA256(JCS(MailReadResult))`).
6. A second invocation requesting `folder = "Personal"` fails Step 11d -> **Refuses** `INVOKE_CONSTRAINT_FAILED` (non-closing).
7. Later, `id/alice` spends `seal` from a secondary device. `id/mail-host-a` witnesses the spend in its mempool and durably writes a `closure(cause="SEAL_SPENT")` entry to its fenced journal (`c(0) -> c(1)`).
8. When `id/alice-acct-agent` sends a new `mail/read` invocation for `"Invoices"`, Step 6a of `SPEC-06 §4` hits the durable closure journal and returns the single deterministic refusal code **`GRANT_CLOSED`** with signed `seallink-receipt/1` (`outcome = "refused"`, `refusal_code = "GRANT_CLOSED"`).

---

## 7. Export Boundary (`SPEC-07 §2`)

A `mail` migration manifest (`seallink-migration/1`) exports RFC 5322 message blobs, folder assignments, message IDs, delivery receipts, and accounting evidence (settled `mail/send` counts + uncertain SMTP handoffs). It NEVER exports DKIM signing keys, SMTP relay credentials, TLS private keys, or active bearer tokens.

---

### `PROF-003` — PROFILE-artifact-v1: Decentralized Content-Addressed Artifact Profile

- **Type:** `profile` · **State:** `accepted` · **Support:** `supported` · **Depth:** `8` · **Revision:** `rev_aidufye2yrv77bkarfdq35h3bq`
- **Grounded On Premises:** `SPEC-004`, `SPEC-006`, `SPEC-007`
- **Supports Downstream:** `CONF-001`

# PROFILE-artifact-v1: Decentralized Artifact Notarization, Release Verification & Tier-2 SPV Gatekeeper

- **Version:** `1.0.0-draft.12`
- **Status:** `draft` (optional conformance module `artifact-notarization`, `decided`)
- **Evidence / Maturity:** `vectors` (`vectors/security-conformance.json`, `vectors/refusal-coverage-matrix.json`, `conformance/traces-regtest/`)
- **Optional Module Tag (`CONFORMANCE.md §1.1`):** `artifact-notarization`
- **Registries:** `registry/object-types.json`, `registry/opreturn-actions.json`, `registry/key-roles.json`, `registry/artifact-schemes.json`, `registry/refusal-codes.json`
- **Schemas:** `schemas/log.schema.json`, `schemas/profile-artifact.schema.json`, `schemas/credential.schema.json`

---

## 1. Scope and Module Boundary

`PROFILE-artifact-v1` builds an optional, self-contained **Artifact Gatekeeper & Tier-2 SPV Verification Profile** on top of SealLink Core's `0x14 LOG_CHECKPOINT` transparency/denial logs (`SPEC-05 §6`, `SL-CONT-012`) and `seallink-release/1` records (`SPEC-05 §7`, `SL-CONT-013`).

- **Optional module gate (`SL-ARTF-001`, `decided`):** Implementations that do **NOT** declare `artifact-notarization` MUST refuse `seallink-ticket/1` and `seallink-tier2-name-history/1` at wire ingress Step 7b (`SPEC-01 §7`) with **`ACTION_UNSUPPORTED`** and zero journal writes.
- **Canonical artifact identity (`SL-ARTF-002`, `decided`):** Every `seallink-ticket/1`, `seallink-release/1`, and `artifact-notarization` `seallink-notary/1` MUST carry `target_sha256 == H_tag("seallink-artifact-id/1", JCS({"digest", "scheme"}))` strictly excluding `params` (`registry/artifact-schemes.json`). Under `scheme = "fsverity-sha256"`, `digest` MUST equal Linux kernel `FS_IOC_MEASURE_VERITY` (`SHA256(256-byte little-endian fsverity_descriptor)` with `version = 1` [1B], `hash_algorithm = 1` [1B], `log_blocksize = 12` [1B -> 4096B zero-padded Merkle tree], `salt_size = 0` [1B], `__reserved_0x04 = 0` [4B LE], `data_size = len(file)` [8B LE], 32B `root_hash`, 208 trailing zero bytes; empty-file digest `3d248ca542a24fc62d1c43b916eae5016878e2533c88238480b26128a1f1af95`), and `params` MUST equal `{"version": 1, "hash_alg": "sha256", "block_size": 4096, "salt_hex": ""}` (non-empty `salt_hex` refused `WIRE_MEMBER`; ticket mismatch refused **`TICKET_PROOF_INVALID`**).

---

## 2. Artifact Tickets (`seallink-ticket/1`) and Gatekeeper Policy (`SL-ARTF-003`, `decided`)

`seallink-ticket/1` (`schemas/profile-artifact.schema.json#/$defs/ArtifactTicket`) bundles an `artifact_identity`, canonical `target_sha256`, optional `release` (`seallink-release/1`, REQUIRED whenever `notarizations` is empty), `notarizations[0..32]`, and optional `absent_notary_proofs[]`.

A Gatekeeper evaluates a ticket against a closed `GatekeeperPolicy` (`mode ∈ {"standard", "hardened"}`, `trusted_notaries[]`, `quorum_m`, `required_claims[]`, optional `trusted_release_issuers[]`, `require_release`, `release_floor`, `allow_reinstatement`, optional `bootstrap_expires_at`; when `require_release` is not `true`, `quorum_m >= 1` is REQUIRED and `release_floor` is FORBIDDEN):

1. **Journal continuity & hardened bootstrap ban/expiry:** If `journal` is supplied, `journal.check_continuity()` MUST run FIRST (`JOURNAL_LOST` / `JOURNAL_FENCED`). `bootstrap_expires_at` is FORBIDDEN when `mode == "hardened"` (`WIRE_MEMBER`). When present in `standard` mode, if `now >= bootstrap_expires_at`, refuse **`ARTIFACT_POLICY_DENIED`**.
2. **Provisional gossip deny-wins:** Any wire-valid `seallink-log-revocation/1` signed by a trusted notary's or release issuer's live `link.<role>` targeting `target:<target_id>|*`, `act:<trusted_act_id>|*`, or `rel:<release_id>|*` MUST immediately refuse **`ARTIFACT_POLICY_DENIED`** without mutating durable `FencedJournal.log-head`.
3. **Release verification & `release_floor`:** When `release` is present (or `require_release == true`), verify `release.target_sha256 == target_id` (`TICKET_PROOF_INVALID`), issuer `NamePin` (matching `(name, registration)`, surviving cold `owner_policy` rotation) + `allowed_product_prefixes[]` + `log_id` (`ARTIFACT_POLICY_DENIED`), monotonic `release_seq >= release_floor[product_id]` (`ARTIFACT_POLICY_DENIED`), and `verify_release` (`0x09` eternal or `0x14` `log_tracked`, supporting optional `release_state_inclusion` for rotated `link.release` keys, propagating `NOTARY_LOG_COMPROMISED` and `CRED_ISSUER_CLOSED` unconditionally).
4. **Present notarizations, `verdict ∈ {"pass", "fail", "inconclusive"}`, and `target:` SMT veto (`SL-ARTF-004`, `decided`):**
   - Untrusted third-party notarizations in a multi-notary ticket MUST be skipped BEFORE inspecting `act_kind` or `target_sha256`. Duplicate entries for the same trusted notary (either in `notarizations[]` or `absent_notary_proofs[]`) refuse **`TICKET_PROOF_INVALID`**.
   - Every trusted notarization MUST verify `network` & `genesis` (`CHAIN_MISMATCH`), `act_kind == "artifact-notarization"`, `target_sha256 == target_id` AND `artifact_target_id(details.artifact_identity) == target_id` (`TICKET_PROOF_INVALID`), and durable `credential` closure (`CRED_REVOKED_FOR_CAUSE` / `SEAL_SPENT`).
   - Each trusted `log_tracked` notarization MUST verify `0x14` batch inclusion, ancestor chain, unspent `next_log_vout` on `head_checkpoint` (`TICKET_PROOF_INVALID` if stale), durable log closure (`NOTARY_LOG_COMPROMISED`), `0x0b` compromise (`CRED_ISSUER_CLOSED`), heartbeat freshness (`heartbeat_max_blocks` unless `terminal == true`), `act:<act_id>|*` SMT proof (with optional `act_state_inclusion`), AND **`target:<target_id>|*` SMT proof** (with optional `target_state_inclusion`) against `head_checkpoint.denials_root`.
   - Claim verdicts: `"pass"` counts toward `quorum_m`; **`"fail"`** is an immediate deny-wins veto (**`ARTIFACT_POLICY_DENIED`**) and notaries emitting `"fail"` MUST publish a companion `target:<target_id>|*` revocation in the same checkpoint; **`"inconclusive"`** abstains (neither counts toward `quorum_m` nor triggers a veto).
   - For every trusted notary with a pinned `log_id` absent from `notarizations[]`: in **`hardened`** mode, an `absent_notary_proof` proving `target:<target_id>|*` is not revoked in that notary's fresh `head_checkpoint` (with unspent `next_log_vout` and optional `target_state_inclusion`) is **MANDATORY** (`TICKET_PROOF_INVALID` if omitted or duplicate `log_id`, `ARTIFACT_POLICY_DENIED` if revoked, `NOTARY_LOG_COMPROMISED` if the log is closed, `CRED_ISSUER_CLOSED` on `0x0b`).
   - **Quorum rule (including `required_claims == []`):** When `required_claims` is non-empty, every `claim_id` in `required_claims[]` MUST achieve `>= quorum_m` distinct trusted `"pass"` votes; when `required_claims == []` and `quorum_m >= 1`, at least `quorum_m` distinct trusted notarizations MUST contain at least one `"pass"` claim (an all-`"inconclusive"` notarization MUST NOT satisfy `quorum_m`; `ARTIFACT_POLICY_DENIED` otherwise).

---

## 3. Tier-2 Consensus-Exact `SegWitNameUpdateProof` and Namecoin AuxPoW (`SL-ARTF-005`, `decided`)

For lightweight Gatekeepers verifying Namecoin name histories via paginated `seallink-tier2-name-history/1` pages (`schemas/profile-artifact.schema.json#/$defs/Tier2NameHistoryPage`), **Tier-2 `SegWitNameUpdateProof` is normatively scoped to `owner_policy.kind ∈ {"key", "multisig"}`** (native SegWit `P2WPKH` and `P2WSH` `m-of-n` multisig up to `15-of-15`, matching all notary and release-publisher names; `branch` seal templates are outside Tier-2 SPV scope and refuse `CHAIN_SCRIPT_UNSUPPORTED`).

Every `seallink-tier2-name-history/1` page MUST enforce **unbroken registration-to-tip chain continuity** (any violation refuses **`TICKET_PROOF_INVALID`**):
- **`headers[]` continuity:** Every element validates against `BlockHeaderProof` (`schemas/profile-artifact.schema.json#/$defs/BlockHeaderProof`), heights MUST be strictly contiguous (`h[i] == h[i - 1] + 1`) with `prev_block_hash == block_hash(h[i - 1])`, PoW & `CAuxPow::check` MUST pass on every header, and difficulty retarget / non-retarget `nBits` equality MUST pass at every step (`§3.1`).
- **Unbroken name-UTXO chain (`OP_NAME_FIRSTUPDATE` + `OP_NAME_UPDATE`):**
  - On page 1 (no `cursor_txid`): `updates[0]` MUST either BE the registration's own `OP_NAME_FIRSTUPDATE` (`txid == registration.txid` and `name_vout == registration.vout`, spending `prevout_tx`'s `OP_NAME_NEW` output whose `hash20 == HASH160(rand || name)` verified via BIP-143) OR be an `OP_NAME_UPDATE` spending exact `(registration.txid, registration.vout)`.
  - On continuation pages (`cursor_txid`, `cursor_vout`, `cursor_height` present): `updates[0]` MUST spend exact `(cursor_txid, cursor_vout)` at `block_height >= cursor_height` and `< cursor_height + name_expiry_blocks`.
  - For every `i >= 1`: `updates[i]` MUST spend exact `(updates[i - 1].txid, updates[i - 1].name_vout)` (proving zero skipped updates, zero injected cross-registration updates, and zero hidden `0x0b` breaks!), satisfy `updates[i].block_height >= updates[i - 1].block_height` and `< updates[i - 1].block_height + name_expiry_blocks`, and when `updates[i].block_height == updates[i - 1].block_height` MUST have identical `block_hash` and strictly increasing `tx_index > updates[i - 1].tx_index`.
  - When `next_cursor` is present, `next_cursor` MUST equal `{"height": updates[-1].block_height, "txid": updates[-1].txid, "vout": updates[-1].name_vout}`; every decoded update MUST pass 520-byte Restricted JCS + `SLNK` outer-before-semantic framing (`SPEC-02 §5.2`), and the active `owner_policy` MUST evolve strictly along `updates[i].new_trailing_script_pubkey` (verified against `expected_owner_policy` at start and updated on authorized cold rotations).

Every individual `SegWitNameUpdateProof` MUST pass **all 7 consensus-exact Namecoin Core `nc28.0` checks** (any failure refuses **`TICKET_PROOF_INVALID`**):

1. **Anti-64-byte leaf forgery, empty `scriptSig`, & `nVersion`:** Non-witness serialized byte lengths of `coinbase_tx`, `tx`, and `prevout_tx`, plus full serialized length of `tx`, MUST ALL be strictly **`!= 64` bytes**; `tx` MUST carry SegWit marker/flag `00 01`, `nVersion == 0x7100`, AND empty `script_sig == b""` on the spent name input (native SegWit v0 consensus rule).
2. **Coinbase structure & exact depth `D_tree`:** `len(coinbase_tx.vin) == 1` with null prevout `(00*32, 0xffffffff)`; `coinbase_merkle_branch` folds `txid(coinbase_tx)` at `index == 0` into `block_header.hashMerkleRoot`, fixing exact block Merkle depth `D_tree = len(coinbase_merkle_branch) >= 1`.
3. **Strict depth & `CVE-2012-2459` guard:** `tx_index >= 1`, `len(txid_branch) == len(wtxid_branch) == len(wtxid_coinbase_branch) == D_tree`, rejecting odd-position duplicate siblings; `txid_branch` proves `txid(tx)` at `tx_index` in `hashMerkleRoot`.
4. **BIP-141 witness commitment:** Extract commitment `[6:38]` from the **LAST** `coinbase_tx.vout[]` matching prefix `6a24aa21a9ed` (`len >= 38`); `coinbase_tx.vin[0].witness` MUST hold exactly one 32-byte `witness_reserved_value`.
5. **Witness tree binding:** `wtxid(tx)` at the same `tx_index` via `wtxid_branch` produces `wtxid_root`; `wtxid_coinbase_branch` folds `00*32` at `index == 0` into the same `wtxid_root`; `SHA256d(wtxid_root || witness_reserved_value) == witness_commitment`.
6. **Stripped BIP-143 `scriptCode` with CompactSize prefix (`OP_NAME_FIRSTUPDATE` & `OP_NAME_UPDATE`):** `prevout_tx` matches the spent name input (`OP_NAME_NEW` for `OP_NAME_FIRSTUPDATE`, confirming `HASH160(rand || name) == prev_hash20` and `new_output.trailing_script_pubkey == compile(expected_owner_policy)`; or `OP_NAME_FIRSTUPDATE`/`OP_NAME_UPDATE` for `OP_NAME_UPDATE`, confirming `prev_output.trailing_script_pubkey == compile(expected_owner_policy)`). Strip the Namecoin prefix (`kind ∈ {"key", "multisig"}`) and compute the BIP-143 sighash including `varint(len(scriptCode)) || scriptCode` (`76a914<20B>88ac` for `P2WPKH`, `witnessScript` for `P2WSH`).
7. **Consensus-exact BIP-66 DER + `SIGHASH_ALL` (accepting high-S) & Registrar-Funded `OP_NAME_FIRSTUPDATE` (`SL-LDGR-007`):** Every ECDSA signature in the name input witness MUST be canonical BIP-66 DER with trailing `0x01` (`SIGHASH_ALL`) and verify over the BIP-143 sighash. **Tier-2 verifiers MUST NOT reject consensus-valid high-S (`S > N/2`) signatures** already mined into Namecoin blocks (signers SHOULD emit low-S per `GUIDE-01 §2` to satisfy standard relay policy). When `OP_NAME_FIRSTUPDATE` spends a distinct registrar/funding native SegWit `OP_NAME_NEW` (`prev_output.trailing_script_pubkey != compile(expected_owner_policy)`), verify that native SegWit `OP_NAME_NEW` spend (`P2WPKH` BIP-143 `SIGHASH_ALL` + BIP-66 DER, or `P2WSH` witnessScript hash match) and mark `owner_authored = false` (requiring a subsequent owner-authored `OP_NAME_UPDATE` before treating the value as owner-authored, matching `SPEC-02 §3.3` `SL-LDGR-007`).

### 3.1 Namecoin AuxPoW (`CAuxPow::check`) and Difficulty Retarget (`SL-ARTF-006`, `decided`)

When validating 80-byte Namecoin block header chains (`BlockHeaderProof`, matching Namecoin Core `nc28.0` `src/pow.cpp`, `src/auxpow.cpp`, `src/validation.cpp`, and `src/kernel/chainparams.cpp`):
- **Network parameters:**
  - `main`: `nAuxpowStartHeight = 19200`, `nLegacyBlocksBefore = 19200`, `fStrictChainId = true`, `fPowNoRetargeting = false`, `name_expiry_blocks = 36000`, `powLimit = 0x00000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffff`.
  - `regtest`: `nAuxpowStartHeight = 0`, `nLegacyBlocksBefore = 0`, `fStrictChainId = true`, `fPowNoRetargeting = true`, `name_expiry_blocks = 30`, `powLimit = 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff`.
  - *(Informative `testnet` reference if ever enabled by profile: `nAuxpowStartHeight = 0`, `nLegacyBlocksBefore = 0`, `fStrictChainId = false`, `fPowAllowMinDifficultyBlocks = true`, `name_expiry_blocks = 36000`, `powLimit = 0x0000000fffffffffffffffffffffffffffffffffffffffffffffffffffffffff` [7 leading hex zeros].)*
- **Non-AuxPoW header (`nVersion & 0x00000100 == 0`):** On heights `>= nLegacyBlocksBefore`, require `chain_id = (nVersion >> 16) == 0x0001` (rejecting legacy `nVersion == 1`) and `block_hash <= target(nBits)`.
- **AuxPoW (`nVersion & 0x00000100 != 0`):** Require `height >= nAuxpowStartHeight`, `chain_id = (nVersion >> 16) == 0x0001`, **`parent_header.nVersion & 0x00000100 == 0`** (`!parentBlock.IsAuxpow()`), **`(parent_header.nVersion >> 16) != 1` whenever `fStrictChainId == true`**, `len(chain_branch) <= 30` (with 32-byte hashes), `parent_header` PoW `<= target(nBits)`, `coinbase_branch` at `index == 0` into `parent_header.hashMerkleRoot`, merged-mining magic `fabe6d6d` immediately preceding `aux_merkle_root` (or omitted iff `aux_merkle_root` starts within the first 20 bytes of `parent_coinbase.vin[0].scriptSig`, matching Namecoin Core `CAuxPow::check`, where synthetic regtest parent coinbases MAY carry empty `vout`), `merkle_size`, `merkle_nonce`, expected slot `GetExpectedIndex(merkle_nonce, chain_id, merkle_size)`, and `chain_branch` for `block_hash`.
- **Exact Namecoin `nc28.0` difficulty retarget (`src/pow.cpp:47-55`):**
  - On `regtest` (`fPowNoRetargeting == true`), `nBits` does not retarget.
  - On `main` for every non-retarget height `H % 2016 != 0`: MUST enforce **`header[H].nBits == header[H - 1].nBits`**.
  - On `main` at retarget boundary `H % 2016 == 0` (`H > 0`): `nBlocksBack = 2016` if `(H - 1) >= nAuxpowStartHeight and H > 2016` (so `nHeightFirst = H - 2017` for all mainnet epochs `H >= 20160`!), else `2015` (`nHeightFirst = H - 2016` for early pre-AuxPoW epochs `H <= 18144`). Clamp `actual_timespan = block[H - 1].nTime - block[nHeightFirst].nTime` strictly to `[302400, 4838400]`, compute `new_target = min(powLimit, (old_target * actual_timespan) // 1209600)`, and require `header[H].nBits == target_to_compact(new_target)` (verified against real Namecoin mainnet archival heights `24192`, `30240`, and post-SegWit `733824` in `vectors/ledger-scripts-and-opreturn.json`). Header checkpoints starting mid-epoch MUST supply pinned `epoch_start_time = block[nHeightFirst].nTime` on the checkpoint header.
- **Tier-2 completeness boundary:** Even with an unbroken `updates[]` chain, Namecoin block headers contain no UTXO state root, so a single Tier-2 server could withhold the newest tail update or `0x0b` break occurring *after* `updates[-1]`; production Tier-2 Gatekeepers MUST cross-query `k >= 2` independent header/RPC providers (`SPEC-02 §1.1`, `OQ-002`).

---

## 4. Curator Integration (`CIP-0007` / `CIP-0008` / `CIP-0034`)

- Canonical signing (`CIP-0008`) maps directly to SealLink Restricted JCS + BIP-340 (`SPEC-01`).
- Curator content digests use `scheme = "works.relux.curator/content-v2"` (`registry/artifact-schemes.json`); revocations (`CIP-0007`) map 1-to-1 to the closed 3-key universe `act:<act_id>|*`, `rel:<release_id>|*`, and `target:<target_id>|*` inside `0x14` logs.
- Phase-1 bootstrap Gatekeeper deployments MUST set `bootstrap_expires_at <= now + 90 days` in `standard` mode and transition to `hardened` mode (without `bootstrap_expires_at`) once multi-notary quorum is operational.

---

## 5. Security Considerations

- **Unified 100% `CLOSE` on log fraud:** A verified `seallink-log-fraud/1` durably records `NOTARY_LOG_COMPROMISED` and blocks 100% of acts and releases from that `log_id` in both `standard` and `hardened` Gatekeeper modes.
- **Tier-2 source diversity:** Production Tier-2 Gatekeepers SHOULD cross-check headers and `seallink-tier2-name-history/1` pages across `k >= 2` independent header/RPC providers (`OPEN-QUESTIONS.md` `OQ-002`).
- **HSM role separation:** `link.notary` and `link.release` keys require dedicated BIP-340 signers; `log_seal` (ECDSA) MAY reside in standard KMS/HSM custody (`GUIDE-01 §1`).

---

## 6. References

- **Normative:** [RFC8785], [RFC9162], [BIP-66], [BIP-141], [BIP-143], [BIP-340], [JSON-SCHEMA-2020-12].
- **Informative:** [NC28].

---

## 4. SSOT Machine-Readable Registries & Schemas

### `REG-001` — REG-001: Complete SSOT Machine-Readable Registries (8 JSON Registries) & 14 JSON Schemas

- **Type:** `registry` · **State:** `accepted` · **Support:** `supported` · **Depth:** `8` · **Revision:** `rev_ycfgyy5g34su6s2z4vnqp57b7y`
- **Grounded On Premises:** `SPEC-004`, `SPEC-001`, `SPEC-005`, `SPEC-006`, `SPEC-002`, `SPEC-003`, `SPEC-007`
- **Supports Downstream:** `CONF-001`

# SealLink SSOT Machine-Readable Registries (8 JSON Registries) & Schemas (14 JSON Schemas)

## Registry: `registry/actions.json`

```json
{
  "$comment": "SealLink v1.0 Authoritative Action Profile Registry (SPEC-06, SPEC-07, PROFILE-mail-v1, PROFILE-agent-v1). Machine-readable SSOT for action argument/result schemas, target authority rules, mandatory quotas, allowed where-predicates, and guardian event classes. Executors MUST refuse unregistered actions unless explicitly enabled via a local SLIP profile.",
  "protocol": "SealLink",
  "version": "1.0.0-draft.12",
  "actions": [
    {
      "action": "mail/list",
      "service_type": "mail",
      "profile": "profiles/PROFILE-mail-v1.md",
      "args_schema": "schemas/profile-mail.schema.json#/$defs/MailListArgs",
      "result_schema": "schemas/profile-mail.schema.json#/$defs/MailListResult",
      "target_pattern": "^mailbox:([a-z0-9][a-z0-9./_-]{0,254}):([a-z0-9][a-z0-9._-]{0,63})$",
      "target_authority": "mailbox_owner",
      "external_mutation": false,
      "allows_executor_ref": true,
      "allows_bearer_session": true,
      "requires_contract": false,
      "require_seal": true,
      "risk_class": 2,
      "mechanical": true,
      "quota_consuming": false,
      "required_quotas": [],
      "allowed_where_predicates": {
        "folder": ["eq", "in", "not_in", "prefix"],
        "sender_domain": ["eq", "in", "not_in", "suffix"],
        "max_bytes": ["range"]
      },
      "guardian_event_class": "routine_read"
    },
    {
      "action": "mail/read",
      "service_type": "mail",
      "profile": "profiles/PROFILE-mail-v1.md",
      "args_schema": "schemas/profile-mail.schema.json#/$defs/MailReadArgs",
      "result_schema": "schemas/profile-mail.schema.json#/$defs/MailReadResult",
      "target_pattern": "^mailbox:([a-z0-9][a-z0-9./_-]{0,254}):([a-z0-9][a-z0-9._-]{0,63})$",
      "target_authority": "mailbox_owner",
      "external_mutation": false,
      "allows_executor_ref": true,
      "allows_bearer_session": true,
      "requires_contract": false,
      "require_seal": true,
      "risk_class": 2,
      "mechanical": true,
      "quota_consuming": false,
      "required_quotas": [],
      "allowed_where_predicates": {
        "folder": ["eq", "in", "not_in", "prefix"],
        "message_id": ["eq", "in"],
        "sender_domain": ["eq", "in", "not_in", "suffix"],
        "max_bytes": ["range"]
      },
      "guardian_event_class": "routine_read"
    },
    {
      "action": "mail/send",
      "service_type": "mail",
      "profile": "profiles/PROFILE-mail-v1.md",
      "args_schema": "schemas/profile-mail.schema.json#/$defs/MailSendArgs",
      "result_schema": "schemas/profile-mail.schema.json#/$defs/MailSendResult",
      "target_pattern": "^mailbox:([a-z0-9][a-z0-9./_-]{0,254}):([a-z0-9][a-z0-9._-]{0,63})$",
      "target_authority": "mailbox_owner",
      "external_mutation": true,
      "allows_executor_ref": false,
      "allows_bearer_session": true,
      "requires_contract": false,
      "require_seal": true,
      "risk_class": 1,
      "mechanical": true,
      "quota_consuming": true,
      "required_quotas": [
        {
          "kind": "seallink/count",
          "resource": "{target}",
          "unit": "messages"
        }
      ],
      "allowed_where_predicates": {
        "to": ["eq", "in", "not_in", "suffix"],
        "subject": ["eq", "prefix"],
        "body_sha256": ["hash_eq"],
        "size_bytes": ["range"]
      },
      "guardian_event_class": "effect_grant"
    },
    {
      "action": "agent/brief",
      "service_type": "agent-session",
      "profile": "profiles/PROFILE-agent-v1.md",
      "args_schema": "schemas/profile-agent.schema.json#/$defs/AgentBriefArgs",
      "result_schema": "schemas/profile-agent.schema.json#/$defs/AgentBriefResult",
      "target_pattern": "^station:([a-z0-9][a-z0-9./_-]{0,254}):([a-z0-9][a-z0-9._-]{0,63})$",
      "target_authority": "station_host",
      "external_mutation": false,
      "allows_executor_ref": false,
      "allows_bearer_session": true,
      "requires_contract": false,
      "require_seal": false,
      "risk_class": 2,
      "mechanical": false,
      "quota_consuming": true,
      "required_quotas": [
        {
          "kind": "seallink/count",
          "resource": "{target}",
          "unit": "starts"
        }
      ],
      "allowed_where_predicates": {
        "task_id": ["eq", "in", "prefix"],
        "brief_sha256": ["hash_eq"],
        "max_duration_sec": ["range"],
        "artifact_channel": ["eq", "in", "prefix"]
      },
      "guardian_event_class": "effect_grant"
    },
    {
      "action": "agent/tool",
      "service_type": "agent-session",
      "profile": "profiles/PROFILE-agent-v1.md",
      "args_schema": "schemas/profile-agent.schema.json#/$defs/AgentToolArgs",
      "result_schema": "schemas/profile-agent.schema.json#/$defs/AgentToolResult",
      "target_pattern": "^station:([a-z0-9][a-z0-9./_-]{0,254}):([a-z0-9][a-z0-9._-]{0,63})$",
      "target_authority": "station_host",
      "external_mutation": true,
      "allows_executor_ref": false,
      "allows_bearer_session": true,
      "requires_contract": false,
      "require_seal": true,
      "risk_class": 1,
      "mechanical": true,
      "quota_consuming": true,
      "required_quotas": [
        {
          "kind": "seallink/count",
          "resource": "{target}",
          "unit": "calls"
        }
      ],
      "allowed_where_predicates": {
        "tool_name": ["eq", "in", "not_in"],
        "input_sha256": ["hash_eq"],
        "resource_path": ["eq", "in", "not_in", "prefix"],
        "max_output_bytes": ["range"],
        "max_tokens": ["range"],
        "max_cost": ["range"]
      },
      "guardian_event_class": "effect_grant"
    },
    {
      "action": "agent/session",
      "service_type": "agent-session",
      "profile": "profiles/PROFILE-agent-v1.md",
      "args_schema": "schemas/profile-agent.schema.json#/$defs/AgentSessionArgs",
      "result_schema": "schemas/profile-agent.schema.json#/$defs/AgentSessionResult",
      "target_pattern": "^station:([a-z0-9][a-z0-9./_-]{0,254}):([a-z0-9][a-z0-9._-]{0,63})$",
      "target_authority": "station_host",
      "external_mutation": true,
      "allows_executor_ref": false,
      "allows_bearer_session": true,
      "requires_contract": true,
      "require_seal": true,
      "risk_class": 1,
      "mechanical": true,
      "quota_consuming": true,
      "required_quotas": [
        {
          "kind": "seallink/count",
          "resource": "{target}",
          "unit": "starts"
        }
      ],
      "allowed_where_predicates": {
        "op": ["eq", "in"],
        "session_slot": ["eq", "in", "prefix"],
        "config_sha256": ["hash_eq"],
        "max_wall_sec": ["range"]
      },
      "guardian_event_class": "effect_grant"
    },
    {
      "action": "agent/guardian-message",
      "service_type": "agent-session",
      "profile": "profiles/PROFILE-agent-v1.md",
      "args_schema": "schemas/profile-agent.schema.json#/$defs/AgentGuardianMessageArgs",
      "result_schema": "schemas/profile-agent.schema.json#/$defs/AgentGuardianMessageResult",
      "target_pattern": "^ward:([0-9a-f]{64})$",
      "target_authority": "pinned_ward",
      "external_mutation": false,
      "allows_executor_ref": false,
      "allows_bearer_session": false,
      "requires_contract": false,
      "require_seal": true,
      "risk_class": 1,
      "mechanical": true,
      "quota_consuming": false,
      "required_quotas": [],
      "allowed_where_predicates": {
        "origin_id": ["eq"],
        "subject_ward_name": ["eq"],
        "revision": ["eq", "range"],
        "message_sha256": ["hash_eq"],
        "channel": ["eq", "in", "not_in"],
        "delivery_mode": ["eq"]
      },
      "guardian_event_class": "effect_grant"
    }
  ]
}
```

## Registry: `registry/artifact-schemes.json`

```json
{
  "$comment": "SealLink v1.0 Canonical Artifact Identity Scheme Registry (SPEC-05, PROFILE-artifact-v1). target_id = target_sha256 = H_tag('seallink-artifact-id/1', JCS({'digest': digest, 'scheme': scheme})) strictly EXCLUDING params to prevent target_id splitting attacks.",
  "protocol": "SealLink",
  "version": "1.0.0-draft.12",
  "target_id_domain": "seallink-artifact-id/1",
  "target_id_inputs": ["digest", "scheme"],
  "custom_scheme_regex": "^[a-z0-9-]+(\\.[a-z0-9-]+)+/[a-z0-9][a-z0-9._-]{0,63}$",
  "schemes": [
    {
      "scheme": "sha256",
      "digest_pattern": "^[0-9a-f]{64}$",
      "status": "decided",
      "optional_params": ["media_type", "filename"],
      "description": "Raw lowercase hex SHA-256 digest of an immutable byte stream (archive, binary, blob, or image)."
    },
    {
      "scheme": "fsverity-sha256",
      "digest_pattern": "^[0-9a-f]{64}$",
      "status": "decided",
      "fixed_params": {
        "version": 1,
        "hash_alg": "sha256",
        "block_size": 4096,
        "salt_hex": ""
      },
      "description": "Linux kernel FS_IOC_MEASURE_VERITY file digest — SHA-256 of the canonical 256-byte little-endian fsverity_descriptor (version=1 [1B], hash_algorithm=1 [1B SHA-256], log_blocksize=12 [1B -> 4096], salt_size=0 [1B], __reserved_0x04=0 [4B LE], data_size [8B LE], root_hash [32B Merkle root over 4096-byte zero-padded blocks, or 00*32 for empty file], remaining 208 bytes zero; empty-file digest = 3d248ca542a24fc62d1c43b916eae5016878e2533c88238480b26128a1f1af95)."
    },
    {
      "scheme": "oci-digest-sha256",
      "digest_pattern": "^[0-9a-f]{64}$",
      "status": "decided",
      "optional_params": ["repo_uri", "platform"],
      "description": "OCI image manifest or index SHA-256 digest (64 lowercase hex without 'sha256:' prefix)."
    },
    {
      "scheme": "git-tree-sha256",
      "digest_pattern": "^[0-9a-f]{64}$",
      "status": "decided",
      "optional_params": ["repo_uri", "ref"],
      "description": "Git SHA-256 tree object digest (64 lowercase hex)."
    },
    {
      "scheme": "apple-cdhash-sha256",
      "digest_pattern": "^[0-9a-f]{64}$",
      "status": "decided",
      "optional_params": ["apple_team_id", "bundle_id"],
      "description": "Apple Mach-O / bundle SHA-256 Code Directory Hash (64 lowercase hex)."
    },
    {
      "scheme": "works.relux.curator/content-v2",
      "digest_pattern": "^[0-9a-f]{64}$",
      "status": "decided",
      "optional_params": ["profile_name", "curator_version"],
      "description": "Curator CIP-0007/CIP-0008 canonical v2 content digest (64 lowercase hex)."
    }
  ]
}
```

## Registry: `registry/constraints.json`

```json
{
  "$comment": "SealLink v1.0 Structured Capability & Constraint Algebra Registry (SPEC-01, SPEC-06). All 7 predicates have linear-time decidable conservative subsumption (child <= parent) with zero Turing-completeness. Standard quota kinds define exact deterministic reservation and settlement rules.",
  "protocol": "SealLink",
  "version": "1.0.0-draft.12",
  "comparison_semantics": "conservative_pairwise",
  "predicates": [
    {
      "op": "eq",
      "operand_types": ["string", "uint64_str", "boolean"],
      "arg_types": ["string", "boolean"],
      "match_rule": "type(arg) == type(operand) and arg == operand",
      "narrowing_rule": "child.op == 'eq' and type(child.operand) == type(parent.operand) and child.operand == parent.operand",
      "description": "Exact equality against a scalar argument value (no int/bool/string coercion)."
    },
    {
      "op": "in",
      "operand_types": ["array<string | uint64_str> (nonempty, sorted, distinct, max 256)"],
      "arg_types": ["string"],
      "match_rule": "isinstance(arg, str) and arg in operand",
      "narrowing_rule": "(child.op == 'in' and set(child.operand) <= set(parent.operand)) or (child.op == 'eq' and isinstance(child.operand, str) and child.operand in set(parent.operand))",
      "description": "Finite allowlist of exact permitted string values."
    },
    {
      "op": "not_in",
      "operand_types": ["array<string | uint64_str> (nonempty, sorted, distinct, max 256)"],
      "arg_types": ["string"],
      "match_rule": "isinstance(arg, str) and arg not in operand",
      "narrowing_rule": "(child.op == 'not_in' and set(parent.operand) <= set(child.operand)) or (child.op == 'in' and set(child.operand).isdisjoint(set(parent.operand))) or (child.op == 'eq' and isinstance(child.operand, str) and child.operand not in set(parent.operand))",
      "description": "Finite denylist of forbidden string values (rejects non-string arguments)."
    },
    {
      "op": "prefix",
      "operand_types": ["string (nonempty, max 512)"],
      "arg_types": ["string"],
      "match_rule": "isinstance(arg, str) and arg.startswith(operand)",
      "narrowing_rule": "(child.op == 'prefix' and child.operand.startswith(parent.operand)) or (child.op == 'eq' and isinstance(child.operand, str) and child.operand.startswith(parent.operand)) or (child.op == 'in' and all(v.startswith(parent.operand) for v in child.operand))",
      "description": "Exact code-point prefix match (canonical normalized paths, git refs, URI hierarchies)."
    },
    {
      "op": "suffix",
      "operand_types": ["string (nonempty, max 512)"],
      "arg_types": ["string"],
      "match_rule": "isinstance(arg, str) and arg.endswith(operand)",
      "narrowing_rule": "(child.op == 'suffix' and child.operand.endswith(parent.operand)) or (child.op == 'eq' and isinstance(child.operand, str) and child.operand.endswith(parent.operand)) or (child.op == 'in' and all(v.endswith(parent.operand) for v in child.operand))",
      "description": "Exact code-point suffix match (lowercase DNS domains, single addr-spec email/XMPP addresses)."
    },
    {
      "op": "range",
      "operand_types": ["[uint64_str min, uint64_str max] with 0 <= min <= max <= 2^64-1"],
      "arg_types": ["uint64_str (canonical unsigned 64-bit decimal string) or uint53 JSON integer"],
      "match_rule": "(isinstance(arg, int) and not isinstance(arg, bool) and 0 <= arg <= 2^53-1 or is_canonical_uint64_str(arg)) and int(min) <= int(arg) <= int(max)",
      "narrowing_rule": "(child.op == 'range' and int(parent.min) <= int(child.min) <= int(child.max) <= int(parent.max)) or (child.op == 'eq' and is_canonical_uint64_str(child.operand) and int(parent.min) <= int(child.operand) <= int(parent.max)) or (child.op == 'in' and all(is_canonical_uint64_str(v) and int(parent.min) <= int(v) <= int(parent.max) for v in child.operand))",
      "description": "Closed unsigned 64-bit integer interval [min, max] over canonical uint64_str or non-negative uint53 integer argument values (no booleans, no floats, no leading zeros, no trailing newlines)."
    },
    {
      "op": "hash_eq",
      "operand_types": ["hex64 (lowercase SHA-256)"],
      "arg_types": ["string (lowercase Hex64 digest OR raw UTF-8 string whose SHA-256 equals operand)"],
      "match_rule": "isinstance(arg, str) and ((is_hex64(arg) and arg == operand) or SHA256(arg.encode('utf-8')).hex() == operand)",
      "narrowing_rule": "child.op == 'hash_eq' and child.operand == parent.operand",
      "description": "Exact 32-byte SHA-256 commitment match: matches either a precomputed lowercase Hex64 digest argument (e.g., body_sha256, config_sha256) or raw UTF-8 bytes hashing to operand."
    }
  ],
  "reserved_extension_field": "extensions",
  "reserved_extension_policy": "fail_closed_WIRE_CONSTRAINT",
  "quota_windows": [
    {"pattern": "^term$", "bucket_id_format": "term", "description": "Cumulative ceiling across the entire grant validity window."},
    {"pattern": "^blocks:[1-9][0-9]{0,8}$", "bucket_id_format": "blk:<bucket_start_height>", "description": "Half-open block windows [anchor + k*N, anchor + (k+1)*N) where own account uses leaf grant not_before_height and row account uses parent grant not_before_height."},
    {"pattern": "^seconds:[1-9][0-9]{0,9}$", "bucket_id_format": "sec:<epoch_bucket_start>", "description": "UTC epoch-aligned fixed clock windows with durable regression watermark."}
  ],
  "standard_quota_kinds": [
    {
      "kind": "seallink/count",
      "units": ["requests", "messages", "operations", "starts", "calls"],
      "reserve_formula": "0 if (action == 'agent/session' and unit == 'starts' and arguments.get('op') in ('checkpoint', 'halt')) else 1",
      "settlement": "actual_release_remainder (0 <= actual <= reserve; actual > reserve refuses QUOTA_EXCEEDED)"
    },
    {
      "kind": "seallink/bytes",
      "units": ["bytes"],
      "reserve_formula": "parse_uint64_str(arguments['size_bytes'] or arguments['max_output_bytes'] or arguments['max_bytes'] or '1')",
      "settlement": "actual_release_remainder (0 <= actual <= reserve; actual > reserve refuses QUOTA_EXCEEDED)"
    },
    {
      "kind": "seallink/duration",
      "units": ["seconds"],
      "reserve_formula": "parse_uint64_str(arguments['max_duration_sec'] or arguments['max_wall_sec'] or '1')",
      "settlement": "actual_release_remainder (0 <= actual <= reserve; actual > reserve refuses QUOTA_EXCEEDED)"
    },
    {
      "kind": "seallink/coins",
      "units": ["atomic"],
      "reserve_formula": "parse_uint64_str(arguments['amount'])",
      "settlement": "actual_release_remainder (0 <= actual <= reserve; actual > reserve refuses QUOTA_EXCEEDED)"
    },
    {
      "kind": "seallink/cost",
      "units": ["<currency>/<scale>"],
      "reserve_formula": "parse_uint64_str(arguments['max_cost'])",
      "settlement": "actual_release_remainder (0 <= actual <= reserve; actual > reserve refuses QUOTA_EXCEEDED)"
    },
    {
      "kind": "seallink/tokens",
      "units": ["input-token", "output-token"],
      "reserve_formula": "parse_uint64_str(arguments['max_tokens'])",
      "settlement": "actual_release_remainder (0 <= actual <= reserve; actual > reserve refuses QUOTA_EXCEEDED)"
    }
  ]
}
```

## Registry: `registry/key-roles.json`

```json
{
  "$comment": "SealLink v1.0 Key Role & Custody Registry (SPEC-03). Coherent with registry/object-types.json (verified by tools/speclint.py).",
  "protocol": "SealLink",
  "version": "1.0.0-draft.12",
  "namecoin_coin_type": 7,
  "roles": [
    {
      "role": "name_owner",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH / P2WSH SIGHASH_ALL)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "cold",
      "derivation_recommendation": "Separate cold seed, m/84'/7'/0'/0/i (fresh key per name or per multisig participant)",
      "published_in": "Namecoin name UTXO ScriptPolicy",
      "allowed_operations": ["OP_NAME_NEW", "OP_NAME_FIRSTUPDATE", "OP_NAME_UPDATE", "KEY_COMPROMISE_BREAK (0x0b)", "RECOVERY_CANCEL (0x10)", "VOLUNTARY_REBIND (0x13)"],
      "forbidden_operations": ["seallink-grant/1", "seallink-auth-challenge/1", "messaging", "ordinary_fee_funding"]
    },
    {
      "role": "emergency_fee_reserve",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH SIGHASH_ALL)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "cold",
      "derivation_recommendation": "Cold seed isolated from ALL hot signers, m/84'/7'/3'/0/i",
      "published_in": "Not published (pre-funded cold UTXO)",
      "allowed_operations": ["Emergency name update fee funding", "CPFP P2A fee-bumping for pre-signed revocations"],
      "forbidden_operations": ["seallink-grant/1", "seallink-auth-challenge/1", "hot_signer_access"]
    },
    {
      "role": "grant",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "isolated_signer_with_presence",
      "derivation_recommendation": "Outside wallet accounts (e.g. BIP-85 m/83696968'/2'/7' or hardware/keyvault item); never shares UTXO funding seed",
      "published_in": "Name value link.grant (direct x-only pubkey or ThresholdPolicy SHA-256 pin)",
      "allowed_operations": ["seallink-grant/1", "seallink-assent/1", "seallink-termination/1", "seallink-statement/1"],
      "forbidden_operations": ["chain_transactions", "seal_spends", "seallink-auth-challenge/1", "messaging"]
    },
    {
      "role": "guardian_quorum",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr (independent per-slot SignatureSets in guardian_approvals[])",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "isolated_signer_with_presence",
      "derivation_recommendation": "Each guardian signs its own SignatureSet with its link.grant role policy inside guardian_approvals[] matching guardian_context.revision",
      "published_in": "Each active guardian's Name value link.grant",
      "allowed_operations": ["seallink-grant/1", "seallink-assent/1"],
      "forbidden_operations": ["chain_transactions", "seallink-origin/1", "seallink-credential/1"]
    },
    {
      "role": "cred",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "isolated_signer_with_presence",
      "derivation_recommendation": "Dedicated isolated key outside wallet accounts",
      "published_in": "Name value link.cred (direct x-only pubkey or ThresholdPolicy SHA-256 pin)",
      "allowed_operations": ["seallink-origin/1", "seallink-guardian/1", "seallink-guardian-roster/1", "seallink-capacity/1", "seallink-end/1", "seallink-credential/1"],
      "forbidden_operations": ["seallink-grant/1", "seallink-notary/1", "chain_transactions", "seallink-auth-challenge/1"]
    },
    {
      "role": "notary",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "isolated_signer_with_presence",
      "derivation_recommendation": "Dedicated isolated key outside wallet accounts (native BIP-340 HSM or enclave; never HashiCorp Vault Transit)",
      "published_in": "Name value link.notary (direct x-only pubkey or ThresholdPolicy SHA-256 pin)",
      "allowed_operations": ["seallink-notary/1", "seallink-log-checkpoint/1", "seallink-log-revocation/1", "seallink-log-reinstatement/1"],
      "forbidden_operations": ["seallink-grant/1", "seallink-credential/1", "seallink-release/1", "chain_transactions", "seallink-auth-challenge/1"]
    },
    {
      "role": "release",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "isolated_signer_with_presence",
      "derivation_recommendation": "Dedicated isolated software-release signing key outside wallet accounts (native BIP-340 HSM or enclave)",
      "published_in": "Name value link.release (direct x-only pubkey or ThresholdPolicy SHA-256 pin)",
      "allowed_operations": ["seallink-release/1", "seallink-log-checkpoint/1", "seallink-log-revocation/1", "seallink-log-reinstatement/1"],
      "forbidden_operations": ["seallink-grant/1", "seallink-credential/1", "seallink-notary/1", "chain_transactions", "seallink-auth-challenge/1"]
    },
    {
      "role": "auth",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "isolated_signer",
      "derivation_recommendation": "Hot signer seed m/84'/7'/2'/0/i (isolated from funding 0' and dynamic pool 10+)",
      "published_in": "seallink-manifest/1 auth_key (paired with auth_seal)",
      "allowed_operations": ["seallink-auth-challenge/1", "seallink-auth-upgrade/1"],
      "forbidden_operations": ["seallink-grant/1", "seallink-assent/1", "seallink-owner-command/1", "chain_transactions"]
    },
    {
      "role": "recipient",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "hot_service_or_keyholder",
      "derivation_recommendation": "Per-task ephemeral key or dedicated request key pinned in grant.recipient",
      "published_in": "seallink-grant/1 recipient (key, name's nostr/request key, or group threshold)",
      "allowed_operations": ["seallink-invocation/1", "seallink-session-open/1"],
      "forbidden_operations": ["seallink-grant/1", "seallink-origin/1", "seallink-credential/1"]
    },
    {
      "role": "messaging_or_request",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "hot_service_or_keyholder",
      "derivation_recommendation": "Generated on host/keyholder (or m/44'/1237'/0'/0/i for personal Nostr)",
      "published_in": "Name value nostr (or directly in grant recipient.key for key-only actors)",
      "allowed_operations": ["Transport messaging (e.g. Nostr)", "seallink-invocation/1", "seallink-session-open/1"],
      "forbidden_operations": ["seallink-grant/1", "child_grant_signing"]
    },
    {
      "role": "delegation",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "isolated_signer",
      "derivation_recommendation": "Per-parent derived key inside dedicated delegation signing service with 1-sig-per-row reservation ledger",
      "published_in": "Parent seallink-grant/1 delegate.key (never in name value)",
      "allowed_operations": ["seallink-grant/1"],
      "forbidden_operations": ["root_grant_signing", "seal_spends", "messaging", "name_updates"]
    },
    {
      "role": "moderator",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "isolated_signer",
      "derivation_recommendation": "Dedicated moderation verdict signing key pinned in contract.moderation.moderator_key",
      "published_in": "seallink-contract/1 moderation.moderator_key",
      "allowed_operations": ["seallink-verdict/1"],
      "forbidden_operations": ["seallink-grant/1", "seallink-assent/1", "chain_transactions"]
    },
    {
      "role": "grant_seal",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH / P2WSH SIGHASH_ALL)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "isolated_signer",
      "derivation_recommendation": "Dynamic account pool m/84'/7'/<acct>=10+'/0/i (xpub kept secret)",
      "published_in": "seallink-grant/1 revocation.seal.script_policy",
      "allowed_operations": ["Revocation spend of its own grant seal UTXO"],
      "forbidden_operations": ["seallink-grant/1", "ordinary_fee_funding"]
    },
    {
      "role": "child_seal",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH / P2WSH SIGHASH_ALL)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "isolated_signer",
      "derivation_recommendation": "Separate dynamic account outside delegation signer",
      "published_in": "Parent seallink-grant/1 delegate.child_seal_key",
      "allowed_operations": ["Revocation spend of child grant seals"],
      "forbidden_operations": ["seallink-grant/1", "delegation_signer_access"]
    },
    {
      "role": "row_coin",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH SIGHASH_ALL)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "isolated_signer",
      "derivation_recommendation": "Separate dynamic account >= 10'",
      "published_in": "Parent seallink-grant/1 delegate.groups[].ranges[]",
      "allowed_operations": ["Single-use anchor spend enforcing <= 1 child per row"],
      "forbidden_operations": ["seallink-grant/1", "seal_spends"]
    },
    {
      "role": "stop_coin",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH SIGHASH_ALL)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "isolated_signer",
      "derivation_recommendation": "Notary-owned dynamic account >= 10'",
      "published_in": "Parent seallink-grant/1 delegate.groups[].ranges[].stop_script_policy",
      "allowed_operations": ["Notary per-row termination for cause"],
      "forbidden_operations": ["seallink-grant/1", "seallink-notary/1"]
    },
    {
      "role": "contract_seal",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH / P2WSH SIGHASH_ALL)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "isolated_signer_with_presence",
      "derivation_recommendation": "Dedicated contract seal account >= 10'",
      "published_in": "seallink-contract/1 seal.script_policy",
      "allowed_operations": ["Contract termination spend (action 0x08)"],
      "forbidden_operations": ["seallink-grant/1", "ordinary_fee_funding"]
    },
    {
      "role": "guardian_seal",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH / P2WSH SIGHASH_ALL; single compressed key or native P2WSH m-of-n multisig 2<=n<=5 inside branch templates; threshold ECDSA optional per OQ-007)",
      "pubkey_encoding": "compressed_66hex_or_branch_multisig",
      "custody_tier": "isolated_signer_with_presence",
      "derivation_recommendation": "Dedicated guardianship seal account >= 10'",
      "published_in": "seallink-origin/1, seallink-guardian/1, seallink-guardian-roster/1",
      "allowed_operations": ["Slot halt, initial activation (0x12), successor transition (0x0d), slot activation (0x0e), roster transition (0x0f), name binding (0x0c)"],
      "forbidden_operations": ["seallink-grant/1", "ordinary_fee_funding"]
    },
    {
      "role": "disposable_revoke_seal",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH SIGHASH_ALL + P2A CPFP anchor output)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "ephemeral_csprng_destroyed_after_presign",
      "derivation_recommendation": "CSPRNG ONLY — NEVER BIP-39 derived; destroy private key immediately after recording pre-signed tx_revoke",
      "published_in": "manifest auth_seal, device-list seal, members-list entry seal",
      "allowed_operations": ["One pre-signed fast-revocation transaction with P2A CPFP anchor output"],
      "forbidden_operations": ["seed_derivation", "key_retention_after_presign"]
    },
    {
      "role": "device",
      "curve": "P-256 | Ed25519 | secp256k1",
      "scheme": "ECDSA-P256 (low-S) | Ed25519 | BIP-340",
      "pubkey_encoding": "alg_tagged_hex",
      "custody_tier": "hardware_device",
      "derivation_recommendation": "Generated inside hardware enclave or device keystore (non-exportable for L2)",
      "published_in": "seallink-device-list/1 (pinned in manifest)",
      "allowed_operations": ["seallink-owner-command/1", "seallink-statement/1"],
      "forbidden_operations": ["seallink-auth-challenge/1", "seallink-grant/1", "seallink-assent/1", "chain_transactions"]
    },
    {
      "role": "receipt",
      "curve": "secp256k1",
      "scheme": "BIP-340 Schnorr",
      "pubkey_encoding": "xonly_64hex",
      "custody_tier": "hot_service",
      "derivation_recommendation": "Dedicated service receipt key (distinct from funding/wallet keys)",
      "published_in": "Service's seallink-manifest/1 service.receipt_key and grant.executor.key",
      "allowed_operations": ["seallink-receipt/1", "seallink-migration/1", "seallink-statement/1"],
      "forbidden_operations": ["seallink-grant/1", "wallet_spends"]
    },
    {
      "role": "arbiter",
      "curve": "secp256k1",
      "scheme": "ECDSA (single compressed key or native P2WSH m-of-n multisig 2<=n<=5 inside branch templates; threshold ECDSA optional per OQ-007)",
      "pubkey_encoding": "compressed_66hex_or_branch_multisig",
      "custody_tier": "isolated_signer_with_presence",
      "derivation_recommendation": "Independent institution/court custody (never co-located with disposer)",
      "published_in": "seallink-origin/1, seallink-guardian-roster/1, seallink-contract/1",
      "allowed_operations": ["2-of-2 guardian appointment (0x0d)", "2-of-2 roster transition (0x0f)", "2-of-2 name recovery (0x0c)", "arbiter contract termination (0x08)"],
      "forbidden_operations": ["unilateral_guardian_appointment", "grant_widening", "seallink-grant/1"]
    },
    {
      "role": "log_seal",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH / P2WSH SIGHASH_ALL)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "isolated_signer_with_presence",
      "derivation_recommendation": "Dedicated isolated ECDSA HSM/KMS account strictly separated from hot funding keys",
      "published_in": "manifest.notary.notary_log.genesis_seal, manifest.release.release_log.genesis_seal, and seallink-log-checkpoint/1 next_log_policy",
      "allowed_operations": ["LOG_CHECKPOINT (0x14)"],
      "forbidden_operations": ["seallink-grant/1", "seallink-notary/1", "seallink-release/1", "ordinary_fee_funding"]
    },
    {
      "role": "notary_seal",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH / P2WSH SIGHASH_ALL)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "isolated_signer_with_presence",
      "derivation_recommendation": "Dedicated notary seal account >= 10'",
      "published_in": "seallink-notary/1 notary_seal.script_policy",
      "allowed_operations": ["NOTARY_WITHDRAWAL_FOR_CAUSE (0x05)"],
      "forbidden_operations": ["seallink-grant/1", "seallink-notary/1", "ordinary_fee_funding"]
    },
    {
      "role": "funding",
      "curve": "secp256k1",
      "scheme": "ECDSA (P2WPKH SIGHASH_ALL)",
      "pubkey_encoding": "compressed_66hex",
      "custody_tier": "hot_service",
      "derivation_recommendation": "Hot signer seed m/84'/7'/0'/0/i",
      "published_in": "Not published",
      "allowed_operations": ["Ordinary tx fees, seal pool funding, sponsored client-owned registration funding"],
      "forbidden_operations": ["name_owner_control", "seallink-grant/1", "emergency_fee_reserve"]
    }
  ]
}
```

## Registry: `registry/object-types.json`

```json
{
  "$comment": "SealLink v1.0 Canonical Object Type Registry. Authoritative SSOT for object types, byte limits, signing roles, and schema targets. Signing domain tag equals the exact type string under SPEC-01.",
  "protocol": "SealLink",
  "version": "1.0.0-draft.12",
  "reserved_internal_domains": [
    "seallink-clause/1",
    "seallink-journal/1",
    "seallink-merkle-leaf/1",
    "seallink-merkle-node/1",
    "seallink-artifact-id/1",
    "seallink-log-id/1",
    "seallink-log-entry/1",
    "seallink-batch-empty/1",
    "seallink-log-ckpt-leaf/1",
    "seallink-log-ckpt-node/1",
    "seallink-log-ckpt-empty/1",
    "seallink-smt-empty/1",
    "seallink-smt-leaf/1",
    "seallink-smt-node/1"
  ],
  "types": [
    {
      "type": "seallink-manifest/1",
      "signed": false,
      "auth_mechanism": "name_value_sha256_pin",
      "max_bytes": 65536,
      "owning_spec": "SPEC-03",
      "schema": "schemas/manifest.schema.json",
      "description": "Name-pinned operational manifest: off-chain set heads, self-service declaration, pinned labeled providers, optional role-policy preimages (verified against on-chain link.<role> hashes), and foreign-service auth key/seal."
    },
    {
      "type": "seallink-card/1",
      "signed": false,
      "auth_mechanism": "manifest_sha256_pin",
      "max_bytes": 16384,
      "owning_spec": "SPEC-03",
      "schema": "schemas/card.schema.json",
      "description": "Public unsigned entity metadata card (person, agent, organization, service) authenticated solely via name -> manifest -> card SHA-256 chain."
    },
    {
      "type": "seallink-device-list/1",
      "signed": false,
      "auth_mechanism": "manifest_sha256_pin",
      "max_bytes": 16384,
      "owning_spec": "SPEC-03",
      "schema": "schemas/manifest.schema.json#/$defs/DeviceList",
      "description": "Owner-control plane device list (L0-L2 ceilings, algorithm, presence claim, disposable fast-revocation seal)."
    },
    {
      "type": "seallink-members-list/1",
      "signed": false,
      "auth_mechanism": "manifest_sha256_pin",
      "max_bytes": 1048576,
      "owning_spec": "SPEC-03",
      "schema": "schemas/manifest.schema.json#/$defs/MembersList",
      "description": "Manifest-pinned list of managed/member names with owner policy pins and per-entry revocation seals."
    },
    {
      "type": "seallink-certset-head/1",
      "signed": false,
      "auth_mechanism": "manifest_sha256_pin",
      "max_bytes": 4096,
      "owning_spec": "SPEC-03",
      "schema": "schemas/manifest.schema.json#/$defs/CertSetHead",
      "description": "Manifest-pinned head committing to an actor's complete set of self-issued key-binding and configuration statements."
    },
    {
      "type": "seallink-statement/1",
      "signed": true,
      "signer_roles": ["grant", "device", "receipt"],
      "max_bytes": 16384,
      "owning_spec": "SPEC-03",
      "schema": "schemas/manifest.schema.json#/$defs/Statement",
      "description": "Typed actor- or service-signed statement for external transport key bindings, host configuration sections, trust-root rotation/cancellation, or destination-provider migration acceptance."
    },
    {
      "type": "seallink-owner-command/1",
      "signed": true,
      "signer_roles": ["device"],
      "max_bytes": 16384,
      "owning_spec": "SPEC-03",
      "schema": "schemas/invocation.schema.json#/$defs/OwnerCommand",
      "description": "L0/L1/L2 owner control-plane command for an actor's own executors and managed agent key holders; never valid at foreign verifiers."
    },
    {
      "type": "seallink-auth-challenge/1",
      "signed": true,
      "signer_roles": ["auth"],
      "max_bytes": 4096,
      "owning_spec": "SPEC-03",
      "schema": "schemas/invocation.schema.json#/$defs/AuthChallenge",
      "description": "Single-use foreign-service login challenge (provisional key-only or named mode), TTL <= 120s."
    },
    {
      "type": "seallink-auth-upgrade/1",
      "signed": true,
      "signer_roles": ["auth"],
      "max_bytes": 4096,
      "owning_spec": "SPEC-03",
      "schema": "schemas/invocation.schema.json#/$defs/AuthUpgrade",
      "description": "Atomic promotion of a provisional key-only service cell to a confirmed named SealLink identity under the same auth key."
    },
    {
      "type": "seallink-origin/1",
      "signed": true,
      "signer_roles": ["cred"],
      "max_bytes": 65536,
      "owning_spec": "SPEC-04",
      "schema": "schemas/origin.schema.json",
      "description": "Eternal Origin Certificate establishing immutable subject class (person, agent, organization), salted initial guardian commitments, explicit disposer/arbiter/challenger keys, revision-denominated quorum rules, status/roster UTXO spines, and name_recovery policy."
    },
    {
      "type": "seallink-name-binding/1",
      "signed": false,
      "auth_mechanism": "binding_seal_spend_and_anchor",
      "max_bytes": 4096,
      "owning_spec": "SPEC-04",
      "schema": "schemas/guardian.schema.json#/$defs/NameBinding",
      "description": "Single-use binding record linking an eternal Origin Certificate to a specific name registration outpoint, ScriptPolicy, and optional successor recovery seal."
    },
    {
      "type": "seallink-guardian/1",
      "signed": true,
      "signer_roles": ["cred"],
      "max_bytes": 16384,
      "owning_spec": "SPEC-04",
      "schema": "schemas/guardian.schema.json#/$defs/GuardianRecord",
      "description": "Acyclic revocable guardianship record signed by the origin's issuer (link.cred) and anchored via disposer+arbiter PSBT spend for direct initial activation (mode=initial, 0x12) or two-stage successor appointment/activation (mode=appointed, 0x0d -> 0x0e)."
    },
    {
      "type": "seallink-guardian-roster/1",
      "signed": true,
      "signer_roles": ["cred"],
      "max_bytes": 32768,
      "owning_spec": "SPEC-04",
      "schema": "schemas/guardian.schema.json#/$defs/GuardianRoster",
      "description": "Governed roster transition signed by the origin's issuer (link.cred) and authorized on-chain by disposer+arbiter roster_seal spend (0x0f), advancing revision, adjusting approved revision_size, rotating institutional keys, or re-anchoring burned slots."
    },
    {
      "type": "seallink-capacity/1",
      "signed": true,
      "signer_roles": ["cred"],
      "max_bytes": 16384,
      "owning_spec": "SPEC-04",
      "schema": "schemas/guardian.schema.json#/$defs/CapacityRecord",
      "description": "Eternal emancipation / legal-capacity record transitioning a ward toward autonomous status upon status_seal spend and confirmed name transfer."
    },
    {
      "type": "seallink-end/1",
      "signed": true,
      "signer_roles": ["cred"],
      "max_bytes": 8192,
      "owning_spec": "SPEC-04",
      "schema": "schemas/guardian.schema.json#/$defs/EndRecord",
      "description": "Eternal subject-end record (human death, agent dematerialization, organization dissolution) spending status_seal terminally and permanently closing guardianship and admission."
    },
    {
      "type": "seallink-contract/1",
      "signed": false,
      "auth_mechanism": "all_party_assents_and_anchor",
      "max_bytes": 65536,
      "owning_spec": "SPEC-05",
      "schema": "schemas/contract.schema.json#/$defs/Contract",
      "description": "N-party structured contract with salted per-clause selective disclosure, explicit machine_clause_indices, ward origin_id party binding, optional framework link, confirmed contract termination seal, and optional agreed configuration hash."
    },
    {
      "type": "seallink-assent/1",
      "signed": true,
      "signer_roles": ["grant", "guardian_quorum"],
      "max_bytes": 32768,
      "owning_spec": "SPEC-05",
      "schema": "schemas/contract.schema.json#/$defs/Assent",
      "description": "Symmetric native party assent binding a signer (via signatures) or a ward's guardian quorum (via guardian_approvals[]) to a contract, guardianship appointment, or migration manifest."
    },
    {
      "type": "seallink-termination/1",
      "signed": true,
      "signer_roles": ["grant"],
      "max_bytes": 16384,
      "owning_spec": "SPEC-05",
      "schema": "schemas/contract.schema.json#/$defs/TerminationStatement",
      "description": "Signed termination evidence committed inside a contract-seal spend (action 0x08); signed by a contract party's grant key (the seal spend alone terminates regardless of 0x08 validity)."
    },
    {
      "type": "seallink-verdict/1",
      "signed": true,
      "signer_roles": ["moderator"],
      "max_bytes": 16384,
      "owning_spec": "SPEC-05",
      "schema": "schemas/contract.schema.json#/$defs/Verdict",
      "description": "Chained violation verdict record referencing salted request/response hashes and rule identifier, optionally anchored in grant-seal spend (0x03)."
    },
    {
      "type": "seallink-credential/1",
      "signed": true,
      "signer_roles": ["cred"],
      "max_bytes": 65536,
      "owning_spec": "SPEC-05",
      "schema": "schemas/credential.schema.json#/$defs/Credential",
      "description": "General third-party verifiable credential (eternal or revocable), anchored by signed-form content address (0x09) and bounded by compromise height h_c (0x0b)."
    },
    {
      "type": "seallink-credential-withdrawal/1",
      "signed": false,
      "auth_mechanism": "seal_or_stop_coin_spend",
      "max_bytes": 1024,
      "owning_spec": "SPEC-05",
      "schema": "schemas/credential.schema.json#/$defs/CredentialWithdrawal",
      "description": "Unsigned cause commitment authenticated by spending a revocable credential seal (action 0x0a), guardianship slot seal (action 0x0a), notary seal (action 0x05), or delegation row stop coin (action 0x05)."
    },
    {
      "type": "seallink-credential-break/1",
      "signed": false,
      "auth_mechanism": "owner_policy_name_update_sighash_all",
      "max_bytes": 4096,
      "owning_spec": "SPEC-05",
      "schema": "schemas/credential.schema.json#/$defs/CredentialBreak",
      "description": "Chain-reconstructible compromise-height (h_c) break payload authenticated by the issuer's name OwnerPolicy (action 0x0b)."
    },
    {
      "type": "seallink-notary/1",
      "signed": true,
      "signer_roles": ["notary"],
      "max_bytes": 65536,
      "owning_spec": "SPEC-05",
      "schema": "schemas/credential.schema.json#/$defs/NotaryAct",
      "description": "General notary act (contract notarization, document copy, fact attestation, or optional child-grant attestation), supporting eternal (anchor-height) and revocable modes."
    },
    {
      "type": "seallink-grant/1",
      "signed": true,
      "signer_roles": ["grant", "delegation", "guardian_quorum"],
      "max_bytes": 65536,
      "owning_spec": "SPEC-06",
      "schema": "schemas/grant.schema.json",
      "description": "Universal revocable (or root-only short-lived window_only) capability grant: unilateral by default, optionally contract-bound, signed via signatures or ward guardian_approvals[], with 7-predicate Constraint Algebra, separate additive quotas, and bounded depth-2 re-delegation."
    },
    {
      "type": "seallink-issuance/1",
      "signed": false,
      "auth_mechanism": "issuance_anchor_op_return",
      "max_bytes": 2048,
      "owning_spec": "SPEC-06",
      "schema": "schemas/grant.schema.json#/$defs/IssuancePrep",
      "description": "Canonical issuance preparation committed in action 0x01 OP_RETURN (or 0x02 root batch leaf), binding genesis, grant_id, grant_content_addr, and contract_id (present iff grant carries contract_id)."
    },
    {
      "type": "seallink-invocation/1",
      "signed": true,
      "signer_roles": ["recipient", "messaging_or_request"],
      "max_bytes": 1048576,
      "owning_spec": "SPEC-06",
      "schema": "schemas/invocation.schema.json#/$defs/Invocation",
      "description": "Signed execution request carrying concrete action, target, typed arguments, ordered proof path, nonce, and wall-clock [iat, exp) window."
    },
    {
      "type": "seallink-receipt/1",
      "signed": true,
      "signer_roles": ["receipt"],
      "max_bytes": 65536,
      "owning_spec": "SPEC-06",
      "schema": "schemas/invocation.schema.json#/$defs/Receipt",
      "description": "Executor-signed accounting and outcome receipt (executed, refused, uncertain) with reserved, settled, and released quota amounts."
    },
    {
      "type": "seallink-session-open/1",
      "signed": true,
      "signer_roles": ["recipient", "messaging_or_request"],
      "max_bytes": 16384,
      "owning_spec": "SPEC-06",
      "schema": "schemas/invocation.schema.json#/$defs/SessionOpen",
      "description": "Signed invocation establishing, extending, or closing a short-lived (<= 3600s) bearer session for non-signing clients."
    },
    {
      "type": "seallink-journal-entry/1",
      "signed": false,
      "auth_mechanism": "hash_chain_and_external_cas_witness",
      "max_bytes": 65536,
      "owning_spec": "SPEC-06",
      "schema": "schemas/invocation.schema.json#/$defs/JournalEntry",
      "description": "Canonical entry in an anti-rollback hash-chained journal (closures, atomic pending reservations, unified atomic terminal settlements including single-use consumption, nonces, manifest heads, session-state with token_sha256, durable session-use debits, migration-applied, recovery boundaries)."
    },
    {
      "type": "seallink-migration/1",
      "signed": true,
      "signer_roles": ["receipt"],
      "max_bytes": 65536,
      "owning_spec": "SPEC-07",
      "schema": "schemas/invocation.schema.json#/$defs/MigrationManifest",
      "description": "Replaceable-service portable state and accounting handover manifest signed by the source provider's receipt key, paired with holder seallink-assent/1 and destination seallink-statement/1 (migration-accept)."
    },
    {
      "type": "seallink-release/1",
      "signed": true,
      "signer_roles": ["release"],
      "max_bytes": 65536,
      "owning_spec": "SPEC-05",
      "schema": "schemas/log.schema.json#/$defs/ReleaseRecord",
      "description": "Publisher-signed software or artifact release attestation under link.release, binding product_id, version_str, monotonic release_seq, canonical artifact_identity, and target_sha256, anchored via 0x09 (eternal) or 0x14 (log_tracked)."
    },
    {
      "type": "seallink-log-checkpoint/1",
      "signed": true,
      "signer_roles": ["notary", "release"],
      "max_bytes": 16384,
      "owning_spec": "SPEC-05",
      "schema": "schemas/log.schema.json#/$defs/LogCheckpoint",
      "description": "UTXO-chained transparency and denial log checkpoint anchored by OP_RETURN 0x14 committing batch_root, denials_delta_root, Fixed-Depth-256 SMT denials_root, and acyclic RFC 9162 checkpoints_root over predecessors 1..(seq-1)."
    },
    {
      "type": "seallink-log-revocation/1",
      "signed": true,
      "signer_roles": ["notary", "release"],
      "max_bytes": 8192,
      "owning_spec": "SPEC-05",
      "schema": "schemas/log.schema.json#/$defs/LogRevocation",
      "description": "Signed denial/revocation entry recorded in a notary or release log SMT under key act:<id>|*, rel:<id>|*, or target:<target_id>|* (including mandatory fail -> target: entries)."
    },
    {
      "type": "seallink-log-reinstatement/1",
      "signed": true,
      "signer_roles": ["notary", "release"],
      "max_bytes": 8192,
      "owning_spec": "SPEC-05",
      "schema": "schemas/log.schema.json#/$defs/LogReinstatement",
      "description": "Signed monotonic state-advancing reinstatement (state_seq >= 2, chained via prev_record_id) for a previously revoked log denial_key without ever deleting the SMT leaf back to E."
    },
    {
      "type": "seallink-log-fraud/1",
      "signed": false,
      "auth_mechanism": "publicly_verifiable_fraud_proof",
      "max_bytes": 65536,
      "owning_spec": "SPEC-05",
      "schema": "schemas/log.schema.json#/$defs/LogFraudProof",
      "description": "Publicly verifiable 4-mode fraud proof (equivocation, revocation_omission, illegal_reversion, invalid_checkpoint_chain) permanently closing a compromised notary or release log_id with NOTARY_LOG_COMPROMISED."
    },
    {
      "type": "seallink-ticket/1",
      "signed": false,
      "auth_mechanism": "bundle_of_verified_anchors_and_proofs",
      "max_bytes": 524288,
      "owning_spec": "PROFILE-artifact-v1",
      "schema": "schemas/profile-artifact.schema.json#/$defs/ArtifactTicket",
      "description": "Offline-verifiable artifact admission bundle carrying canonical artifact_identity, optional seallink-release/1, 0..N log-tracked or eternal notary attestations, SMT absence proofs, and optional absent-notary veto absence proofs."
    },
    {
      "type": "seallink-tier2-name-history/1",
      "signed": false,
      "auth_mechanism": "spv_segwit_name_update_proofs",
      "max_bytes": 1048576,
      "owning_spec": "PROFILE-artifact-v1",
      "schema": "schemas/profile-artifact.schema.json#/$defs/Tier2NameHistoryPage",
      "description": "Paginated Tier-2 SPV response carrying consensus-exact SegWitNameUpdateProof entries (coinbase depth, BIP-141 wtxid commitment, stripped BIP-143 scriptCode, strict BIP-66 DER + SIGHASH_ALL) for a Namecoin registration lineage."
    }
  ]
}
```

## Registry: `registry/opreturn-actions.json`

```json
{
  "$comment": "SealLink v1.0 OP_RETURN Commitment Framing Registry (SPEC-02). All standard frames fit strictly within Bitcoin/Namecoin MAX_OP_RETURN_RELAY = 83 bytes.",
  "protocol": "SealLink",
  "version": "1.0.0-draft.12",
  "magic_ascii": "SLNK",
  "magic_hex": "534c4e4b",
  "max_relay_script_bytes": 83,
  "header_format": "OP_RETURN(0x6a) PUSH5(0x05) magic(4B='SLNK') action(1B) PUSH_N(1B) payload(N bytes)",
  "standard_payload_format": "version(1B=0x01) || commitment(32B) || loc_type(1B) || pointer(0B | 32B)",
  "critical_forward_only_range": "0x13..0x1a",
  "critical_forward_only_reserved_range": "0x15..0x1a",
  "critical_retroactive_range": "0x1b..0x1f",
  "critical_reserved_range": "0x15..0x1f",
  "advisory_ignorable_range": "0x20..0x2f",
  "locator_types": [
    {
      "code": "0x00",
      "name": "none",
      "pointer_bytes": 0,
      "standard_script_bytes": 42,
      "description": "No public locator on chain. Default for private documents delivered inline or via E2EE transport."
    },
    {
      "code": "0x01",
      "name": "content_sha256",
      "pointer_bytes": 32,
      "standard_script_bytes": 74,
      "description": "Content-addressed SHA-256 pointer (e.g., Blossom BUD-01 / HTTP content store)."
    },
    {
      "code": "0x02",
      "name": "bt_v2",
      "pointer_bytes": 32,
      "standard_script_bytes": 74,
      "description": "BitTorrent v2 (BEP 52) SHA-256 infohash."
    },
    {
      "code": "0x05",
      "name": "nostr_event_id",
      "pointer_bytes": 32,
      "standard_script_bytes": 74,
      "description": "Raw 32-byte NIP-01 Nostr event ID (e.g., kind 30079 addressable mirror)."
    }
  ],
  "actions": [
    {
      "code": "0x01",
      "name": "GRANT_ISSUANCE",
      "status": "decided",
      "version": "0x01",
      "commitment": "typed_digest(seallink-issuance/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-06",
      "description": "Anchors a root or child grant issuance (unilateral or contract-bound). Mandatory for every depth-2 child grant spending a delegation row coin."
    },
    {
      "code": "0x02",
      "name": "BATCH_ANCHOR",
      "status": "decided",
      "version": "0x01",
      "commitment": "seallink_merkle_root_sha256",
      "allowed_locators": ["0x00", "0x01", "0x02", "0x05"],
      "owning_spec": "SPEC-02",
      "description": "Anchors a domain-separated SHA-256 Merkle root of typed_digest(seallink-issuance/1) leaves for ROOT grants ONLY (SPEC-02 §5.3: sorted unique 32B digests, tagged leaves/nodes, odd-node promotion without duplication; FORBIDDEN for depth-2 child grants spending delegation row coins)."
    },
    {
      "code": "0x03",
      "name": "GRANT_VIOLATION_TERMINATION",
      "status": "decided",
      "version": "0x01",
      "commitment": "typed_digest(seallink-verdict/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-05",
      "description": "Optional evidence inside a grant-seal spend referencing a signed moderation/violation verdict."
    },
    {
      "code": "0x04",
      "name": "NOTARY_ACT",
      "status": "decided",
      "version": "0x01",
      "commitment": "content_addr(seallink-notary/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-05",
      "description": "Anchors the signed form of a general notary act (contract notarization, copy, fact, or child attestation)."
    },
    {
      "code": "0x05",
      "name": "NOTARY_WITHDRAWAL_FOR_CAUSE",
      "status": "decided",
      "version": "0x01",
      "commitment": "typed_digest(seallink-credential-withdrawal/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-05",
      "description": "Authenticated by spending the notary seal or row stop coin; commits typed_digest(seallink-credential-withdrawal/1) referencing the withdrawn notary act or row."
    },
    {
      "code": "0x06",
      "name": "RESERVED",
      "status": "reserved",
      "version": "0x01",
      "commitment": "none",
      "allowed_locators": [],
      "owning_spec": "SPEC-02",
      "description": "Reserved unused action byte; readers encountering 0x06 MUST refuse with CHAIN_FRAME_INVALID."
    },
    {
      "code": "0x07",
      "name": "CONTRACT_ANCHOR",
      "status": "decided",
      "version": "0x01",
      "commitment": "contract_id",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-05",
      "description": "Anchors an N-party contract (and optional on-chain assent spend)."
    },
    {
      "code": "0x08",
      "name": "CONTRACT_TERMINATION",
      "status": "decided",
      "version": "0x01",
      "commitment": "typed_digest(seallink-termination/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-05",
      "description": "Optional signed termination statement inside a contract-seal spend."
    },
    {
      "code": "0x09",
      "name": "CREDENTIAL_OR_ORIGIN_ANCHOR",
      "status": "decided",
      "version": "0x01",
      "commitment": "content_addr(signed_form)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-04",
      "description": "Anchors the complete signed form of seallink-origin/1, seallink-credential/1, seallink-release/1 (eternal), seallink-capacity/1 (spending status_seal), or seallink-end/1 (terminally spending status_seal)."
    },
    {
      "code": "0x0a",
      "name": "CREDENTIAL_WITHDRAWAL_FOR_CAUSE",
      "status": "decided",
      "version": "0x01",
      "commitment": "typed_digest(seallink-credential-withdrawal/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-05",
      "description": "Authenticated by spending a revocable credential or guardianship seal; binds cause hash."
    },
    {
      "code": "0x0b",
      "name": "KEY_COMPROMISE_BREAK",
      "status": "decided",
      "version": "0x01",
      "custom_payload_format": "version(1B=0x01) || typed_digest(32B) || h_c_le64(8B) || loc_type(1B=0x00)",
      "script_bytes": 50,
      "commitment": "typed_digest(seallink-credential-break/1)",
      "allowed_locators": ["0x00"],
      "owning_spec": "SPEC-05",
      "description": "OwnerPolicy-authenticated compromise height h_c for a cred, notary, grant, or release role policy; anchors < h_c survive, >= h_c refuse."
    },
    {
      "code": "0x0c",
      "name": "NAME_BINDING",
      "status": "decided",
      "version": "0x01",
      "commitment": "id(seallink-name-binding/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-04",
      "description": "Committed when spending an origin's single-use binding_seal (or governed dual-party recovery_seal) to bind origin_id to a name registration."
    },
    {
      "code": "0x0d",
      "name": "GUARDIAN_APPOINTMENT",
      "status": "decided",
      "version": "0x01",
      "commitment": "content_addr(seallink-guardian/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-04",
      "description": "Stage 1 successor appointment (activation_mode=appointed): committed when spending a vacant guardianship slot UTXO (disposer + arbiter 2-of-2 P2WSH) to create the CSV-delayed pending slot output."
    },
    {
      "code": "0x0e",
      "name": "GUARDIAN_ACTIVATION",
      "status": "decided",
      "version": "0x01",
      "commitment": "id(seallink-guardian/1)",
      "allowed_locators": ["0x00"],
      "owning_spec": "SPEC-04",
      "description": "Stage 2 activation: committed when the appointed guardian spends the CSV-unlocked pending slot output to create the active either_of_2(guardian, disposer) slot seal at vout 0."
    },
    {
      "code": "0x0f",
      "name": "GUARDIAN_ROSTER_TRANSITION",
      "status": "decided",
      "version": "0x01",
      "commitment": "content_addr(seallink-guardian-roster/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-04",
      "description": "Committed when spending roster_seal (disposer + arbiter 2-of-2 P2WSH) to advance guardianship revision, resize approved revision_size, rotate challenger_pk, or re-anchor a burned slot."
    },
    {
      "code": "0x10",
      "name": "RECOVERY_CANCEL",
      "status": "decided",
      "version": "0x01",
      "commitment": "id(seallink-name-binding/1)",
      "allowed_locators": ["0x00"],
      "owning_spec": "SPEC-04",
      "description": "Committed inside an owner-authored (SIGHASH_ALL) OP_NAME_UPDATE of the live existing name (or pending voluntary target B_2) prior to deadline to abort a pending 0x0c recovery or 0x13 voluntary rebind and restore prior binding admission."
    },
    {
      "code": "0x11",
      "name": "SINGLE_USE_CONSUMPTION",
      "status": "decided",
      "version": "0x01",
      "commitment": "content_addr(seallink-invocation/1)",
      "allowed_locators": ["0x00"],
      "owning_spec": "SPEC-06",
      "description": "Committed when the grantee spends a single_use_1_of_2 grant seal via branch 0 (grantee) with SIGHASH_ALL to authorize at-most-once execution of the referenced invocation."
    },
    {
      "code": "0x12",
      "name": "GUARDIAN_INITIAL_ACTIVATION",
      "status": "decided",
      "version": "0x01",
      "commitment": "content_addr(seallink-guardian/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-04",
      "description": "Direct initial activation (activation_mode=initial): committed when spending an origin's initial_vacant slot UTXO for the disclosed initial_guardian_commitment (with guardian assent) directly to active_policy at active_vout."
    },
    {
      "code": "0x13",
      "name": "VOLUNTARY_REBIND",
      "status": "decided",
      "critical_scope": "forward_only",
      "version": "0x01",
      "commitment": "id(seallink-name-binding/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-04",
      "description": "Committed in a single nVersion=0x7100 PSBT (T_rebind) spending autonomous B_1's name UTXO (writing value='{}' and preserving B_1's effective owner_policy) together with B_2's consent_utxo from T_offer to initiate a delayed (D >= 144) voluntary rebind of origin_id from B_1 to B_2."
    },
    {
      "code": "0x14",
      "name": "LOG_CHECKPOINT",
      "status": "decided",
      "critical_scope": "forward_only",
      "version": "0x01",
      "commitment": "content_addr(seallink-log-checkpoint/1)",
      "allowed_locators": ["0x00", "0x01", "0x05"],
      "owning_spec": "SPEC-05",
      "description": "Committed when spending the active log_seal UTXO (genesis_seal at seq=1 or previous checkpoint's next_log_vout at seq>=2) to anchor a signed notary or release transparency/denial log checkpoint (batch_root, denials_delta_root, Fixed-Depth-256 SMT denials_root, and acyclic RFC 9162 checkpoints_root)."
    }
  ]
}
```

## Registry: `registry/refusal-codes.json`

```json
{
  "$comment": "SealLink v1.0 Authoritative Refusal Code Registry. No normative document may emit a refusal code absent from this file. Verifiers report the FIRST failing code in each pipeline's deterministic check order.",
  "protocol": "SealLink",
  "version": "1.0.0-draft.12",
  "codes": [
    {"code": "WIRE_SIZE", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Document exceeds type max_bytes or nesting depth > 16."},
    {"code": "WIRE_JSON", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Invalid UTF-8, BOM present, trailing bytes, or malformed RFC 8259 JSON object."},
    {"code": "WIRE_DUPLICATE", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Duplicate object member name (after escape resolution) or Unicode fold alias in name value."},
    {"code": "WIRE_VALUE", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Forbidden JSON value (e.g., null)."},
    {"code": "WIRE_NUMBER", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "JSON number has sign, fraction, exponent, leading zero, or exceeds 2^53 - 1."},
    {"code": "WIRE_INTEGER", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Number-form or string-form integer violates grammar or schema bound."},
    {"code": "WIRE_STRING", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "String contains forbidden control character (< U+0020 except U+000A in multiline prose fields, U+007F DEL, C1 U+0080..U+009F) or unpaired surrogate."},
    {"code": "WIRE_NOT_CANONICAL", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Re-encoded Restricted RFC 8785 JCS bytes differ from input octets."},
    {"code": "WIRE_TYPE", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Unregistered, unsupported, or unexpected object type string."},
    {"code": "WIRE_MEMBER", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Missing required member, unknown member, or member type/form mismatch."},
    {"code": "WIRE_KEY", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Malformed public key encoding or invalid curve point."},
    {"code": "WIRE_SIGNATURE", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Malformed signature encoding, failed cryptographic verification, policy mismatch, or SignatureSet threshold unmet."},
    {"code": "WIRE_CONSTRAINT", "category": "wire", "owning_spec": "SPEC-01", "creates_closure": false, "retryable": false, "description": "Malformed or unsupported Constraint Algebra predicate or populated reserved extension."},

    {"code": "CHAIN_MISMATCH", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": false, "description": "Node network or genesis hash does not match verifier's pinned chain."},
    {"code": "CHAIN_UNHEALTHY", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": true, "description": "Reading node is in IBD, unreachable, missing txindex, or lags header tip beyond LAG."},
    {"code": "CHAIN_NODE_DISAGREEMENT", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": true, "description": "A healthy independent comparison node disagrees on chain tip or sits ahead of reading node."},
    {"code": "CHAIN_CLOCK_ERROR", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": true, "description": "Verifier clock regressed below durable monotonic mark or block header exceeds future bound S."},
    {"code": "CHAIN_TIP_STALE", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": true, "description": "Tip age max(now - header_time, now - first_sight) exceeds action risk-class cutoff."},
    {"code": "CHAIN_OBSERVATION_VOID", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": true, "description": "Chain tip changed between start and end reads of a single observation."},
    {"code": "CHAIN_SCRIPT_UNSUPPORTED", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": false, "description": "Output script does not match any supported ScriptPolicy template or compiled scriptPubKey."},
    {"code": "CHAIN_TX_CONSTRUCTION", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": false, "description": "Transaction violates Witness construction profile (non-SegWit input, non-SIGHASH_ALL, unconfirmed funding, bad linkage)."},
    {"code": "CHAIN_FRAME_INVALID", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": false, "description": "Missing, duplicate, reserved, or malformed SLNK OP_RETURN commitment frame or invalid Merkle inclusion proof."},
    {"code": "CHAIN_DEPTH_INSUFFICIENT", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": true, "description": "Required transaction confirmation depth is below max(signed_min_depth, operator_floor)."},
    {"code": "CHAIN_RECENCY_INVALID", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": false, "description": "Recent block hash R is off active chain or anchor height falls outside (R, R + K]."},
    {"code": "SEAL_UNAVAILABLE", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": false, "retryable": true, "description": "Seal UTXO is unconfirmed, has mismatched script, single-use seal not yet spent by grantee, or chain read is inconclusive; never treated as unspent or closed."},
    {"code": "SEAL_SPENT", "category": "ledger", "owning_spec": "SPEC-02", "creates_closure": true, "retryable": false, "description": "Validated revocation spend of a live seal UTXO (mempool or block); recorded as permanent closure."},

    {"code": "NAME_NOT_FOUND", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": true, "description": "Name does not exist or has no confirmed output on active chain."},
    {"code": "NAME_EXPIRED", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": false, "description": "Name output has reached or passed expiry height (h + D)."},
    {"code": "NAME_OWNER_MISMATCH", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": false, "description": "Name UTXO ScriptPolicy does not match pinned owner policy or transferred away."},
    {"code": "NAME_WRITER_UNVERIFIED", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": false, "description": "Current name value was not authored by pinned ScriptPolicy with SIGHASH_ALL on all required signatures."},
    {"code": "NAME_HISTORY_UNAVAILABLE", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": true, "description": "Name transaction history walk exceeded operator step bound or node could not supply history."},
    {"code": "NAME_VALUE_INVALID", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": false, "description": "Name value exceeds 520 bytes or violates strict link / m member grammar."},
    {"code": "NAME_ROLE_CHANGED", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": true, "retryable": false, "description": "Owner-signed change or removal of the bound role key or role-policy pin in name history (durable closure for active grants)."},
    {"code": "MANIFEST_UNAVAILABLE", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": true, "description": "Manifest or pinned off-chain set bytes are missing from presentation and configured stores."},
    {"code": "MANIFEST_MISMATCH", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": false, "description": "Manifest or set bytes fail SHA-256 pin, name, network, or seq equality."},
    {"code": "MANIFEST_ROLLBACK", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": false, "description": "Manifest or set seq decreased (or hash changed at equal seq) while journaled anchoring_txid remains on active chain."},
    {"code": "AUTH_CHALLENGE_EXPIRED", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": false, "description": "Auth challenge TTL > 120s or now >= expires_at."},
    {"code": "AUTH_CHALLENGE_INVALID", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": false, "description": "Wrong audience, reused/unknown nonce, provisional policy failure, or upgrade binding mismatch."},
    {"code": "AUTH_KEY_UNPINNED", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": false, "description": "Manifest lacks paired auth_key/auth_seal or key mismatch."},
    {"code": "DEVICE_UNAUTHORIZED", "category": "identity", "owning_spec": "SPEC-03", "creates_closure": false, "retryable": false, "description": "Device key not in pinned device list, level ceiling insufficient, or presented to a foreign verifier."},

    {"code": "ORIGIN_UNVERIFIED", "category": "origin", "owning_spec": "SPEC-04", "creates_closure": false, "retryable": false, "description": "Origin certificate missing, untrusted issuer policy, class mismatch, mismatched majority_commitment opening, or invalid anchor."},
    {"code": "ORIGIN_BINDING_INVALID", "category": "origin", "owning_spec": "SPEC-04", "creates_closure": false, "retryable": false, "description": "Single-use name binding seal missing, out of height order, or registration already bound."},
    {"code": "ORIGIN_STATUS_INCOMPLETE", "category": "origin", "owning_spec": "SPEC-04", "creates_closure": false, "retryable": true, "description": "Origin status_seal, roster_seal, or confirmed 0x0c recovery_seal was spent on chain (or spine walk reached depth limit / majority_commitment opening withheld) without presenting the matching committed record."},
    {"code": "WARD_AUTONOMOUS_FORBIDDEN", "category": "origin", "owning_spec": "SPEC-04", "creates_closure": false, "retryable": false, "description": "Subject has ward status; autonomous signature without satisfying guardian quorum is forbidden."},
    {"code": "GUARDIAN_INACTIVE", "category": "origin", "owning_spec": "SPEC-04", "creates_closure": false, "retryable": false, "description": "Guardianship slot is vacant, pending delay, vetoed, contested/burned, halted, expired, or closed. (When triggered by a witnessed spend of an active slot seal, the slot seal spend itself records a durable guardian_slot closure.)"},
    {"code": "GUARDIAN_QUORUM_UNMET", "category": "origin", "owning_spec": "SPEC-04", "creates_closure": false, "retryable": false, "description": "Valid distinct guardian slot signatures do not meet verifier-derived event_class threshold against approved revision_size."},
    {"code": "GUARDIAN_TRANSFER_PENDING", "category": "origin", "owning_spec": "SPEC-04", "creates_closure": false, "retryable": true, "description": "Guardianship ended (calendar majority T cutoff or confirmed capacity/1); admission paused for both sides until confirmed capacity/1 subject_new_owner_policy handover transfer and subject self-update (or 0x0c recovery)."},
    {"code": "GUARDIAN_TIME_BOUNDARY", "category": "origin", "owning_spec": "SPEC-04", "creates_closure": false, "retryable": true, "description": "Credible wall-clock interval straddles majority boundary T or cannot be established; admission paused."},
    {"code": "SUBJECT_ENDED", "category": "origin", "owning_spec": "SPEC-04", "creates_closure": true, "retryable": false, "description": "Verified seallink-end/1 record permanently terminates all admission for this subject."},
    {"code": "RECOVERY_FORBIDDEN", "category": "origin", "owning_spec": "SPEC-04", "creates_closure": false, "retryable": false, "description": "Origin sets name_recovery=none, recovery delay incomplete, or cancelled by live OwnerPolicy (0x10)."},

    {"code": "CONTRACT_NOT_PRESENTED", "category": "contract", "owning_spec": "SPEC-05", "creates_closure": false, "retryable": true, "description": "Grant or action profile requires a bound contract (and framework if named) that was not presented."},
    {"code": "CONTRACT_ID_MISMATCH", "category": "contract", "owning_spec": "SPEC-05", "creates_closure": false, "retryable": false, "description": "Recomputed salted contract_id (or framework_id) does not match bound reference."},
    {"code": "CONTRACT_ASSENT_INVALID", "category": "contract", "owning_spec": "SPEC-05", "creates_closure": false, "retryable": false, "description": "Missing, expired, replayed, or invalid party seallink-assent/1."},
    {"code": "CONTRACT_SEAL_MISSING", "category": "contract", "owning_spec": "SPEC-05", "creates_closure": false, "retryable": false, "description": "Required contract or framework seal is absent, unconfirmed, or has mismatched ScriptPolicy."},
    {"code": "CONTRACT_TERMS_MISMATCH", "category": "contract", "owning_spec": "SPEC-05", "creates_closure": false, "retryable": false, "description": "Grant window, executor, party binding, or machine capabilities violate bound contract, framework nesting, or undisclosed machine_clause_indices."},
    {"code": "CONTRACT_CONFIG_MISMATCH", "category": "contract", "owning_spec": "SPEC-05", "creates_closure": false, "retryable": false, "description": "Agreed configuration manifest hash does not match runtime configuration."},
    {"code": "CRED_ANCHOR_MISSING", "category": "credential", "owning_spec": "SPEC-05", "creates_closure": false, "retryable": true, "description": "Signed-form credential or notary anchor (0x09 / 0x04) missing or below required depth."},
    {"code": "CRED_ISSUER_CLOSED", "category": "credential", "owning_spec": "SPEC-05", "creates_closure": true, "retryable": false, "description": "Credential anchor height >= owner-authenticated compromise height h_c (0x0b)."},
    {"code": "CRED_WINDOW_CLOSED", "category": "credential", "owning_spec": "SPEC-05", "creates_closure": false, "retryable": false, "description": "Current chain height or UTC time outside credential validity window."},
    {"code": "CRED_REVOKED_FOR_CAUSE", "category": "credential", "owning_spec": "SPEC-05", "creates_closure": true, "retryable": false, "description": "Revocable credential or notary seal spent with verified cause commitment (0x0a / 0x05)."},
    {"code": "NOTARY_REQUIRED", "category": "credential", "owning_spec": "SPEC-05", "creates_closure": false, "retryable": false, "description": "Missing or invalid notary act where required by parent policy or verifier policy."},
    {"code": "NOTARY_LOG_COMPROMISED", "category": "credential", "owning_spec": "SPEC-05", "creates_closure": true, "retryable": false, "description": "Verified seallink-log-fraud/1 proof (equivocation, revocation_omission, illegal_reversion, or invalid_checkpoint_chain) permanently closes 100% of acts and releases issued under this log_id."},
    {"code": "TICKET_PROOF_INVALID", "category": "credential", "owning_spec": "PROFILE-artifact-v1", "creates_closure": false, "retryable": false, "description": "Artifact ticket, Fixed-Depth-256 SMT proof, RFC 9162 checkpoints_root proof, Namecoin AuxPoW/header retarget proof, or Tier-2 SegWitNameUpdateProof failed cryptographic verification."},
    {"code": "ARTIFACT_POLICY_DENIED", "category": "credential", "owning_spec": "PROFILE-artifact-v1", "creates_closure": false, "retryable": false, "description": "Artifact failed local Gatekeeper admission policy (m-of-n notary quorum unmet, absent-notary target: veto, denied act:/rel:, release-floor violation, or expired bootstrap posture)."},

    {"code": "GRANT_CLOSED", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": true, "retryable": false, "description": "Grant or ancestor link is permanently closed in durable closure journal."},
    {"code": "GRANT_WINDOW_CLOSED", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": true, "description": "Validated tip height outside half-open [not_before_height, not_after_height) window or grant exceeds issuer name expiry at issuance."},
    {"code": "GRANT_SEAL_REQUIRED", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Grant uses revocation=window_only, but executor policy requires a confirmed UTXO seal."},
    {"code": "GRANT_EXECUTOR_MISMATCH", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Grant executor (or resolved executor_ref) does not match this service's pinned identity."},
    {"code": "GRANT_EXECUTOR_REF_FORBIDDEN", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Dynamic executor_ref used with an external-mutation or profile-disallowed action (structurally invalid executor_ref + quotas/single_use/delegate refuses WIRE_MEMBER at schema validation)."},
    {"code": "GRANT_TARGET_UNAUTHORIZED", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Root grant issuer (or executor_ref.provider_of) is not authorized by the owning action profile to grant authority over the target resource."},
    {"code": "GRANT_CONTRACT_REQUIRED", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Action profile requires a bilateral contract (requires_contract=true), but grant is unilateral."},
    {"code": "GRANT_TEXT_FORBIDDEN", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Mechanical effect executor refused a grant carrying operative free-text terms."},
    {"code": "GRANT_NOT_DELEGABLE", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Child grant presented under a parent without delegation rights or exceeding depth 2 (structurally invalid child + delegate or window_only + delegate refuses WIRE_MEMBER at schema validation)."},
    {"code": "GRANT_CHILD_WIDER", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Child grant fails mechanical Constraint Algebra narrowing, recipient_rule, child_seal_key, row cap, whole-parent pool aggregate (R8.5), window, or template check against parent."},
    {"code": "GRANT_ROW_INVALID", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Child ordinal out of range, row coin not spent by individual 0x01 anchor, overlapping row/stop ranges (R8.6), or stop coin invalid/aliased."},
    {"code": "GRANT_ROW_STOPPED", "category": "grant", "owning_spec": "SPEC-06", "creates_closure": true, "retryable": false, "description": "Notary spent the row stop coin; row permanently closed for cause."},
    {"code": "INVOKE_ACTION_DENIED", "category": "invocation", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Requested action is unregistered, unsupported by executor, or absent from grant capabilities."},
    {"code": "ACTION_UNSUPPORTED", "category": "invocation", "owning_spec": "CONFORMANCE", "creates_closure": false, "retryable": false, "description": "Recognized optional-declaration v1.0 module operation or object type is disabled by this implementation's conformance profile (CONFORMANCE.md §1.1; zero journal writes)."},
    {"code": "INVOKE_CONSTRAINT_FAILED", "category": "invocation", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Signed invocation target or arguments violate a grant capability where-predicate or profile check."},
    {"code": "INVOKE_TIME_INVALID", "category": "invocation", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Wall-clock now outside invocation half-open [iat, exp) window."},
    {"code": "INVOKE_REPLAY", "category": "invocation", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Duplicate nonce, terminal invocation missing stored receipt blob, or already-consumed single-use grant."},
    {"code": "QUOTA_EXCEEDED", "category": "invocation", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": true, "description": "Request lacks a mandatory profile quota or exceeds own grant quota, parent row cap, session cap, or operator ceiling."},
    {"code": "QUOTA_CLOCK_REGRESSION", "category": "invocation", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": true, "description": "Clock regressed below durable period watermark for a seconds-based quota."},
    {"code": "SESSION_INVALID", "category": "invocation", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": false, "description": "Unknown, expired, closed, or slot-mismatched bearer session token."},
    {"code": "JOURNAL_LOST", "category": "journal", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": true, "description": "Local journal or external CAS witness unreadable, mismatched, or behind witness (rollback detected)."},
    {"code": "JOURNAL_FENCED", "category": "journal", "owning_spec": "SPEC-06", "creates_closure": false, "retryable": true, "description": "Writer no longer holds the active external witness fencing token."},

    {"code": "SERVICE_PROVIDER_UNBOUND", "category": "service", "owning_spec": "SPEC-07", "creates_closure": false, "retryable": false, "description": "Resource owner's manifest does not bind this service's pinned NamePin as provider for the claimed label/type."},
    {"code": "SERVICE_MIGRATION_INVALID", "category": "service", "owning_spec": "SPEC-07", "creates_closure": false, "retryable": false, "description": "Export/import handover incomplete, unclosed predecessor grant, credentials leaked in export, or rollback."},
    {"code": "FEDERATION_POLICY_DENIED", "category": "service", "owning_spec": "SPEC-07", "creates_closure": false, "retryable": false, "description": "Peer failed trust policy, screening cap, human disclosure gate, or Contour A PII routing invariant."}
  ]
}
```

## Registry: `registry/service-types.json`

```json
{
  "$comment": "SealLink v1.0 Service Types Registry (SPEC-03, SPEC-07). Standard lowercase types are reserved and updated via SLIPs. Permissionless custom types use reverse-domain namespace (e.g., com.example/car-lock).",
  "protocol": "SealLink",
  "version": "1.0.0-draft.12",
  "custom_namespace_regex": "^[a-z0-9-]+(\\.[a-z0-9-]+)+/[a-z0-9][a-z0-9._-]{0,63}$",
  "standard_types": [
    {
      "service_type": "mail",
      "profile": "profiles/PROFILE-mail-v1.md",
      "status": "decided",
      "default_require_seal": true,
      "default_requires_contract": false,
      "supports_executor_ref": true,
      "description": "Sovereign email hosting and delegated mailbox access (read, list, send) decoupled from identity."
    },
    {
      "service_type": "agent-session",
      "profile": "profiles/PROFILE-agent-v1.md",
      "status": "decided",
      "default_require_seal": true,
      "default_requires_contract": false,
      "supports_executor_ref": false,
      "description": "Bounded autonomous agent task briefs, tool execution, contract-bound isolated sessions, and guardian-verified instruction intake."
    },
    {
      "service_type": "xmpp",
      "profile": null,
      "status": "open",
      "default_require_seal": true,
      "default_requires_contract": false,
      "supports_executor_ref": true,
      "description": "Sovereign XMPP instant messaging hosting where the actor's manifest declares the active server."
    },
    {
      "service_type": "blob",
      "profile": null,
      "status": "open",
      "default_require_seal": true,
      "default_requires_contract": false,
      "supports_executor_ref": true,
      "description": "Replaceable content-addressed blob storage (e.g., Blossom BUD-01/02/04 grant-aware profile)."
    },
    {
      "service_type": "wallet",
      "profile": null,
      "status": "open",
      "default_require_seal": true,
      "default_requires_contract": false,
      "supports_executor_ref": false,
      "description": "Grant-gated cryptocurrency/payment execution service (strictly concrete executor and UTXO seal)."
    },
    {
      "service_type": "names",
      "profile": null,
      "status": "open",
      "default_require_seal": true,
      "default_requires_contract": false,
      "supports_executor_ref": false,
      "description": "Delegated ledger name-update service (update-only; registration and transfers require separate custody)."
    },
    {
      "service_type": "compute",
      "profile": null,
      "status": "open",
      "default_require_seal": false,
      "default_requires_contract": false,
      "supports_executor_ref": false,
      "description": "Model inference proxy / metered compute service (supports window_only ephemeral grants and bearer sessions)."
    },
    {
      "service_type": "rental",
      "profile": null,
      "status": "open",
      "default_require_seal": true,
      "default_requires_contract": true,
      "supports_executor_ref": false,
      "description": "Physical or digital asset rental / lease control (vehicles, apartments, hardware); requires bilateral contract."
    }
  ]
}
```

## Schema: `schemas/card.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/card.schema.json",
  "title": "SealLink v1.0 Public Entity Card",
  "type": "object",
  "additionalProperties": false,
  "required": ["type", "network", "name", "seq", "kind", "display", "transports", "relays", "role", "contact", "replaces"],
  "properties": {
    "type": { "const": "seallink-card/1" },
    "network": { "$ref": "common.schema.json#/$defs/Network" },
    "name": { "$ref": "common.schema.json#/$defs/NameStr" },
    "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
    "kind": { "type": "string", "enum": ["person", "agent", "organization", "service"] },
    "display": { "type": "string", "maxLength": 256, "not": { "pattern": "\n" } },
    "operator": { "$ref": "common.schema.json#/$defs/NameStr" },
    "transports": {
      "type": "array",
      "maxItems": 32,
      "items": {
        "type": "object",
        "additionalProperties": false,
        "required": ["transport", "address"],
        "properties": {
          "transport": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
          "address": { "type": "string", "minLength": 1, "maxLength": 512, "not": { "pattern": "\n" } }
        }
      }
    },
    "relays": {
      "type": "array",
      "maxItems": 32,
      "items": { "$ref": "common.schema.json#/$defs/RelayUri" }
    },
    "role": { "type": "string", "maxLength": 512, "x-seallink-allow-lf": true },
    "contact": { "type": "string", "maxLength": 256, "not": { "pattern": "\n" } },
    "replaces": { "$ref": "common.schema.json#/$defs/Uint53" }
  }
}
```

## Schema: `schemas/common.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/common.schema.json",
  "title": "SealLink v1.0 Shared Wire Primitives",
  "description": "Shared primitives with normative x-seallink-refusal class annotations (SPEC-01 §7 deterministic leaf-wins precedence: WIRE_TYPE -> WIRE_MEMBER -> WIRE_INTEGER -> WIRE_KEY -> WIRE_SIGNATURE -> WIRE_CONSTRAINT -> CHAIN_SCRIPT_UNSUPPORTED). Regular expressions follow portable RE2 / ECMA-262 / Rust regex semantics without lookaround.",
  "$defs": {
    "SingleLine": {
      "type": "string",
      "not": { "pattern": "\n" },
      "x-seallink-refusal": "WIRE_STRING"
    },
    "Hex64": {
      "type": "string",
      "pattern": "^[0-9a-f]{64}$",
      "not": { "pattern": "\n" }
    },
    "XOnlyPubkey64": {
      "type": "string",
      "pattern": "^[0-9a-f]{64}$",
      "not": { "pattern": "\n" },
      "x-seallink-refusal": "WIRE_KEY",
      "description": "Valid BIP-340 x-only secp256k1 public key."
    },
    "CompressedPubkey66": {
      "type": "string",
      "pattern": "^0[23][0-9a-f]{64}$",
      "not": { "pattern": "\n" },
      "x-seallink-refusal": "WIRE_KEY",
      "description": "Valid compressed secp256k1 public key (SEC 1)."
    },
    "Ed25519Pubkey64": {
      "type": "string",
      "pattern": "^[0-9a-f]{64}$",
      "not": { "pattern": "\n" },
      "x-seallink-refusal": "WIRE_KEY",
      "description": "Valid canonical non-small-order Ed25519 compressed public key (RFC 8032 / SPEC-01 §4.1)."
    },
    "Sig128": {
      "type": "string",
      "pattern": "^[0-9a-f]{128}$",
      "not": { "pattern": "\n" },
      "x-seallink-refusal": "WIRE_SIGNATURE",
      "description": "Strict 64-byte signature (BIP-340, P-256 low-S raw r||s, or strict canonical non-small-order Ed25519) in lowercase hex."
    },
    "Uint53": {
      "type": "integer",
      "minimum": 0,
      "maximum": 9007199254740991,
      "x-seallink-refusal": "WIRE_INTEGER"
    },
    "PositiveUint53": {
      "type": "integer",
      "minimum": 1,
      "maximum": 9007199254740991,
      "x-seallink-refusal": "WIRE_INTEGER"
    },
    "Vout": {
      "type": "integer",
      "minimum": 0,
      "maximum": 4294967295,
      "x-seallink-refusal": "WIRE_INTEGER"
    },
    "Uint64Str": {
      "type": "string",
      "pattern": "^(0|[1-9][0-9]{0,18}|1([0-7][0-9]{18}|8([0-3][0-9]{17}|4([0-3][0-9]{16}|4([0-5][0-9]{15}|6([0-6][0-9]{14}|7([0-3][0-9]{13}|4([0-3][0-9]{12}|40([0-6][0-9]{10}|7([0-2][0-9]{9}|3([0-6][0-9]{8}|70([0-8][0-9]{6}|9([0-4][0-9]{5}|5([0-4][0-9]{4}|5(0[0-9]{3}|1([0-5][0-9]{2}|6(0[0-9]|1[0-5])))))))))))))))))$",
      "not": { "pattern": "\n" },
      "x-seallink-refusal": "WIRE_INTEGER",
      "description": "Exact unsigned 64-bit integer encoded as canonical decimal string (0 <= v <= 18446744073709551615)."
    },
    "Network": {
      "type": "string",
      "enum": ["main", "regtest"]
    },
    "NameStr": {
      "type": "string",
      "minLength": 1,
      "maxLength": 255,
      "pattern": "^[a-z0-9][a-z0-9./_-]{0,254}$",
      "not": { "pattern": "\n" }
    },
    "PartyId": {
      "type": "string",
      "minLength": 1,
      "maxLength": 64,
      "pattern": "^[a-z0-9][a-z0-9._-]{0,63}$",
      "not": { "pattern": "\n" },
      "description": "Unique-within-contract party identifier disambiguating multiple parties sharing a legal role."
    },
    "ActionStr": {
      "type": "string",
      "minLength": 3,
      "maxLength": 128,
      "pattern": "^[a-z0-9._-]+(/[a-z0-9._-]+)+$",
      "not": { "pattern": "\n" }
    },
    "ServiceTypeStr": {
      "type": "string",
      "minLength": 1,
      "maxLength": 128,
      "pattern": "^(mail|agent-session|xmpp|blob|wallet|names|compute|rental|[a-z0-9-]+(\\.[a-z0-9-]+)+/[a-z0-9][a-z0-9._-]{0,63})$",
      "not": { "pattern": "\n" }
    },
    "QuotaKindStr": {
      "type": "string",
      "minLength": 3,
      "maxLength": 128,
      "pattern": "^(seallink/[a-z0-9._-]+|[a-z0-9-]+(\\.[a-z0-9-]+)+/[a-z0-9._-]+)$",
      "not": { "pattern": "\n" },
      "x-seallink-refusal": "WIRE_CONSTRAINT"
    },
    "RelayUri": {
      "type": "string",
      "minLength": 6,
      "maxLength": 512,
      "pattern": "^wss?://[^\\r\\n\u2028\u2029]+$",
      "not": { "pattern": "\n" }
    },
    "Outpoint": {
      "type": "object",
      "additionalProperties": false,
      "required": ["txid", "vout"],
      "properties": {
        "txid": { "$ref": "#/$defs/Hex64" },
        "vout": { "$ref": "#/$defs/Vout" }
      }
    },
    "BranchKeySpec": {
      "description": "Canonical ECDSA branch signer: either a single compressed secp256k1 key (including MPC/threshold-ECDSA per OQ-007) or a compact native P2WSH m-of-n multisig (2 <= n <= 5, 1 <= m <= n, strictly sorted pks; single-key object form forbidden to prevent dual encoding).",
      "oneOf": [
        { "$ref": "#/$defs/CompressedPubkey66" },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["m", "pks"],
          "properties": {
            "m": { "type": "integer", "minimum": 1, "maximum": 5, "x-seallink-refusal": "WIRE_INTEGER" },
            "pks": {
              "type": "array",
              "minItems": 2,
              "maxItems": 5,
              "uniqueItems": true,
              "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED",
              "items": { "$ref": "#/$defs/CompressedPubkey66" }
            }
          }
        }
      ]
    },
    "P2wpkhScriptPolicy": {
      "type": "object",
      "additionalProperties": false,
      "required": ["kind", "pk"],
      "properties": {
        "kind": { "const": "key", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
        "pk": { "$ref": "#/$defs/CompressedPubkey66" }
      }
    },
    "SingleUseScriptPolicy": {
      "type": "object",
      "additionalProperties": false,
      "required": ["kind", "template", "keys"],
      "properties": {
        "kind": { "const": "branch", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
        "template": { "const": "single_use_1_of_2", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
        "keys": {
          "type": "object",
          "additionalProperties": false,
          "required": ["issuer", "grantee"],
          "properties": {
            "issuer": { "$ref": "#/$defs/CompressedPubkey66" },
            "grantee": { "$ref": "#/$defs/CompressedPubkey66" }
          }
        }
      }
    },
    "ContractSealScriptPolicy": {
      "description": "Allowed ScriptPolicy templates for contract termination seals (forbids single_use_1_of_2 and guardian_slot_pending).",
      "oneOf": [
        { "$ref": "#/$defs/P2wpkhScriptPolicy" },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["kind", "m", "pks"],
          "properties": {
            "kind": { "const": "multisig", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "m": { "type": "integer", "minimum": 1, "maximum": 15, "x-seallink-refusal": "WIRE_INTEGER" },
            "pks": {
              "type": "array",
              "minItems": 1,
              "maxItems": 15,
              "uniqueItems": true,
              "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED",
              "items": { "$ref": "#/$defs/CompressedPubkey66" }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["kind", "template", "keys"],
          "properties": {
            "kind": { "const": "branch", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "template": { "enum": ["either_of_2", "both_of_2"], "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "keys": {
              "type": "object",
              "additionalProperties": false,
              "required": ["a", "b"],
              "properties": {
                "a": { "$ref": "#/$defs/BranchKeySpec" },
                "b": { "$ref": "#/$defs/BranchKeySpec" }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["kind", "template", "keys"],
          "properties": {
            "kind": { "const": "branch", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "template": { "const": "arbiter_or_both", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "keys": {
              "type": "object",
              "additionalProperties": false,
              "required": ["a", "b", "arbiter"],
              "properties": {
                "a": { "$ref": "#/$defs/CompressedPubkey66" },
                "b": { "$ref": "#/$defs/CompressedPubkey66" },
                "arbiter": { "$ref": "#/$defs/BranchKeySpec" }
              }
            }
          }
        }
      ]
    },
    "ScriptPolicy": {
      "oneOf": [
        { "$ref": "#/$defs/P2wpkhScriptPolicy" },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["kind", "m", "pks"],
          "properties": {
            "kind": { "const": "multisig", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "m": { "type": "integer", "minimum": 1, "maximum": 15, "x-seallink-refusal": "WIRE_INTEGER" },
            "pks": {
              "type": "array",
              "minItems": 1,
              "maxItems": 15,
              "uniqueItems": true,
              "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED",
              "items": { "$ref": "#/$defs/CompressedPubkey66" },
              "description": "Strictly sorted in ascending lexicographical hex order; verifier MUST also enforce 1 <= m <= len(pks) and distinct x-coordinates."
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["kind", "template", "keys"],
          "properties": {
            "kind": { "const": "branch", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "template": { "enum": ["either_of_2", "both_of_2"], "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "keys": {
              "type": "object",
              "additionalProperties": false,
              "required": ["a", "b"],
              "properties": {
                "a": { "$ref": "#/$defs/BranchKeySpec" },
                "b": { "$ref": "#/$defs/BranchKeySpec" }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["kind", "template", "keys"],
          "properties": {
            "kind": { "const": "branch", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "template": { "const": "arbiter_or_both", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "keys": {
              "type": "object",
              "additionalProperties": false,
              "required": ["a", "b", "arbiter"],
              "properties": {
                "a": { "$ref": "#/$defs/CompressedPubkey66" },
                "b": { "$ref": "#/$defs/CompressedPubkey66" },
                "arbiter": { "$ref": "#/$defs/BranchKeySpec" }
              }
            }
          }
        },
        { "$ref": "#/$defs/SingleUseScriptPolicy" },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["kind", "template", "keys", "delay_blocks"],
          "properties": {
            "kind": { "const": "branch", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "template": { "const": "guardian_slot_pending", "x-seallink-refusal": "CHAIN_SCRIPT_UNSUPPORTED" },
            "keys": {
              "type": "object",
              "additionalProperties": false,
              "required": ["disposer", "challenger", "guardian"],
              "properties": {
                "disposer": { "$ref": "#/$defs/BranchKeySpec" },
                "challenger": { "$ref": "#/$defs/BranchKeySpec" },
                "guardian": { "$ref": "#/$defs/CompressedPubkey66" }
              }
            },
            "delay_blocks": { "type": "integer", "minimum": 1, "maximum": 52560, "x-seallink-refusal": "WIRE_INTEGER" }
          }
        }
      ]
    },
    "NamePin": {
      "type": "object",
      "additionalProperties": false,
      "required": ["name", "registration", "owner_policy"],
      "properties": {
        "name": { "$ref": "#/$defs/NameStr" },
        "registration": { "$ref": "#/$defs/Outpoint" },
        "owner_policy": { "$ref": "#/$defs/ScriptPolicy" }
      }
    },
    "RoleIssuerPin": {
      "type": "object",
      "additionalProperties": false,
      "required": ["name", "registration", "owner_policy", "role_policy"],
      "properties": {
        "name": { "$ref": "#/$defs/NameStr" },
        "registration": { "$ref": "#/$defs/Outpoint" },
        "owner_policy": { "$ref": "#/$defs/ScriptPolicy" },
        "role_policy": { "$ref": "#/$defs/ThresholdPolicy" }
      }
    },
    "Seal": {
      "type": "object",
      "additionalProperties": false,
      "required": ["txid", "vout", "script_policy"],
      "properties": {
        "txid": { "$ref": "#/$defs/Hex64" },
        "vout": { "$ref": "#/$defs/Vout" },
        "script_policy": { "$ref": "#/$defs/ScriptPolicy" }
      }
    },
    "P2wpkhSeal": {
      "type": "object",
      "additionalProperties": false,
      "required": ["txid", "vout", "script_policy"],
      "properties": {
        "txid": { "$ref": "#/$defs/Hex64" },
        "vout": { "$ref": "#/$defs/Vout" },
        "script_policy": { "$ref": "#/$defs/P2wpkhScriptPolicy" }
      }
    },
    "ThresholdPolicy": {
      "type": "object",
      "additionalProperties": false,
      "required": ["m", "pks"],
      "description": "Canonical single-encoding BIP-340 m-of-n threshold policy (alg MUST be omitted; strictly sorted ascending XOnlyPubkey64 pks; 1 <= m <= len(pks)).",
      "properties": {
        "m": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
        "pks": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "uniqueItems": true,
          "items": { "$ref": "#/$defs/XOnlyPubkey64" }
        }
      }
    },
    "DeviceThresholdPolicy": {
      "description": "Canonical device-capable threshold policy: omits alg for BIP-340 (explicit alg='bip340' forbidden), or specifies alg='p256' (CompressedPubkey66) or alg='ed25519' (Ed25519Pubkey64).",
      "oneOf": [
        { "$ref": "#/$defs/ThresholdPolicy" },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["alg", "m", "pks"],
          "properties": {
            "alg": { "const": "p256" },
            "m": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
            "pks": {
              "type": "array",
              "minItems": 1,
              "maxItems": 32,
              "uniqueItems": true,
              "items": { "$ref": "#/$defs/CompressedPubkey66" }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["alg", "m", "pks"],
          "properties": {
            "alg": { "const": "ed25519" },
            "m": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
            "pks": {
              "type": "array",
              "minItems": 1,
              "maxItems": 32,
              "uniqueItems": true,
              "items": { "$ref": "#/$defs/Ed25519Pubkey64" }
            }
          }
        }
      ]
    },
    "SignatureEntry": {
      "type": "object",
      "additionalProperties": false,
      "required": ["pk", "sig"],
      "properties": {
        "pk": { "$ref": "#/$defs/XOnlyPubkey64" },
        "sig": { "$ref": "#/$defs/Sig128" }
      }
    },
    "DeviceSignatureEntry": {
      "type": "object",
      "additionalProperties": false,
      "required": ["pk", "sig"],
      "properties": {
        "pk": { "type": "string", "pattern": "^([0-9a-f]{64}|0[23][0-9a-f]{64})$", "not": { "pattern": "\n" }, "x-seallink-refusal": "WIRE_KEY" },
        "sig": { "$ref": "#/$defs/Sig128" }
      }
    },
    "SignatureSet": {
      "type": "object",
      "additionalProperties": false,
      "required": ["policy", "sigs"],
      "description": "BIP-340 SignatureSet; sigs MUST be strictly sorted in ascending lexicographical pk order.",
      "properties": {
        "policy": { "$ref": "#/$defs/ThresholdPolicy" },
        "sigs": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "items": { "$ref": "#/$defs/SignatureEntry" }
        }
      }
    },
    "DeviceSignatureSet": {
      "type": "object",
      "additionalProperties": false,
      "required": ["policy", "sigs"],
      "description": "Device-capable SignatureSet (BIP-340, P-256 low-S, or strict canonical Ed25519); sigs MUST be strictly sorted in ascending lexicographical pk order.",
      "properties": {
        "policy": { "$ref": "#/$defs/DeviceThresholdPolicy" },
        "sigs": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "items": { "$ref": "#/$defs/DeviceSignatureEntry" }
        }
      }
    },
    "GuardianApproval": {
      "type": "object",
      "additionalProperties": false,
      "required": ["slot", "revision", "guardian_name", "signatures"],
      "properties": {
        "slot": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
        "revision": { "$ref": "#/$defs/PositiveUint53" },
        "guardian_name": { "$ref": "#/$defs/NameStr" },
        "signatures": { "$ref": "#/$defs/SignatureSet" }
      }
    },
    "GuardianApprovals": {
      "type": "array",
      "minItems": 1,
      "maxItems": 32,
      "items": { "$ref": "#/$defs/GuardianApproval" },
      "description": "Ordered by strictly ascending slot number. Each entry's SignatureSet MUST exactly match that active slot guardian's resolved link.grant policy."
    },
    "GuardianEventClass": {
      "type": "string",
      "enum": ["routine_read", "effect_grant", "contract_assent", "custody_change"],
      "description": "Strict linear precedence: routine_read < effect_grant < contract_assent < custody_change."
    },
    "GuardianContext": {
      "type": "object",
      "additionalProperties": false,
      "required": ["origin_id", "ward_name", "revision", "event_class"],
      "properties": {
        "origin_id": { "$ref": "#/$defs/Hex64" },
        "ward_name": { "$ref": "#/$defs/NameStr" },
        "revision": { "$ref": "#/$defs/PositiveUint53" },
        "event_class": { "$ref": "#/$defs/GuardianEventClass" }
      }
    },
    "RationalQuorum": {
      "type": "object",
      "additionalProperties": false,
      "required": ["num", "den", "min"],
      "properties": {
        "num": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
        "den": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
        "min": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" }
      },
      "description": "Verifier MUST enforce 1 <= num <= den and 1 <= min <= revision_size."
    },
    "QuorumMap": {
      "type": "object",
      "additionalProperties": false,
      "required": ["routine_read", "effect_grant", "contract_assent", "custody_change"],
      "description": "Verifier MUST enforce non-decreasing monotonicity: required(routine_read) <= required(effect_grant) <= required(contract_assent) <= required(custody_change) for revision_size.",
      "properties": {
        "routine_read": { "$ref": "#/$defs/RationalQuorum" },
        "effect_grant": { "$ref": "#/$defs/RationalQuorum" },
        "contract_assent": { "$ref": "#/$defs/RationalQuorum" },
        "custody_change": { "$ref": "#/$defs/RationalQuorum" }
      }
    },
    "MerkleProof": {
      "type": "object",
      "additionalProperties": false,
      "required": ["root", "leaf_digest", "steps"],
      "properties": {
        "root": { "$ref": "#/$defs/Hex64" },
        "leaf_digest": { "$ref": "#/$defs/Hex64" },
        "steps": {
          "type": "array",
          "maxItems": 16,
          "items": {
            "type": "object",
            "additionalProperties": false,
            "required": ["side", "hash"],
            "properties": {
              "side": { "type": "string", "enum": ["L", "R"] },
              "hash": { "$ref": "#/$defs/Hex64" }
            }
          }
        }
      }
    },
    "ProofPathEntry": {
      "type": "object",
      "additionalProperties": false,
      "required": ["grant_id"],
      "properties": {
        "grant_id": { "$ref": "#/$defs/Hex64" },
        "issuance_txid": { "$ref": "#/$defs/Hex64" },
        "batch_proof": { "$ref": "#/$defs/MerkleProof" }
      }
    },
    "ConstraintPredicate": {
      "x-seallink-refusal": "WIRE_CONSTRAINT",
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["eq"],
          "properties": { "eq": { "type": ["string", "boolean"] } }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["in"],
          "properties": {
            "in": { "type": "array", "minItems": 1, "maxItems": 256, "uniqueItems": true, "items": { "$ref": "#/$defs/SingleLine" } }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["not_in"],
          "properties": {
            "not_in": { "type": "array", "minItems": 1, "maxItems": 256, "uniqueItems": true, "items": { "$ref": "#/$defs/SingleLine" } }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["prefix"],
          "properties": { "prefix": { "type": "string", "minLength": 1, "maxLength": 512, "not": { "pattern": "\n" } } }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["suffix"],
          "properties": { "suffix": { "type": "string", "minLength": 1, "maxLength": 512, "not": { "pattern": "\n" } } }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["range"],
          "properties": {
            "range": {
              "type": "array",
              "minItems": 2,
              "maxItems": 2,
              "items": { "$ref": "#/$defs/Uint64Str" }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["hash_eq"],
          "properties": { "hash_eq": { "$ref": "#/$defs/Hex64" } }
        }
      ]
    },
    "Quota": {
      "type": "object",
      "additionalProperties": false,
      "required": ["kind", "resource", "unit", "max", "window"],
      "x-seallink-refusal": "WIRE_CONSTRAINT",
      "properties": {
        "kind": { "$ref": "#/$defs/QuotaKindStr" },
        "resource": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "unit": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
        "max": { "$ref": "#/$defs/Uint64Str" },
        "window": { "type": "string", "pattern": "^(term|blocks:[1-9][0-9]{0,8}|seconds:[1-9][0-9]{0,9})$", "not": { "pattern": "\n" } }
      }
    },
    "Capability": {
      "type": "object",
      "additionalProperties": false,
      "required": ["action", "target"],
      "properties": {
        "action": { "$ref": "#/$defs/ActionStr" },
        "target": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "where": {
          "type": "object",
          "maxProperties": 32,
          "additionalProperties": { "$ref": "#/$defs/ConstraintPredicate" }
        },
        "quotas": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "items": { "$ref": "#/$defs/Quota" }
        },
        "extensions": {
          "not": {},
          "x-seallink-refusal": "WIRE_CONSTRAINT",
          "description": "Reserved for future versions; any presence MUST refuse with WIRE_CONSTRAINT."
        }
      }
    },
    "SetPin": {
      "type": "object",
      "additionalProperties": false,
      "required": ["seq", "sha256"],
      "properties": {
        "seq": { "$ref": "#/$defs/PositiveUint53" },
        "sha256": { "$ref": "#/$defs/Hex64" }
      }
    },
    "ChainViewTipRef": {
      "type": "object",
      "additionalProperties": false,
      "required": ["hash", "height"],
      "properties": {
        "hash": { "$ref": "#/$defs/Hex64" },
        "height": { "$ref": "#/$defs/Uint53" },
        "now": { "$ref": "#/$defs/Uint53" }
      }
    },
    "ChainViewComparisonPeer": {
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["id", "healthy", "height", "hash_at_tip"],
          "properties": {
            "id": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
            "healthy": { "const": true },
            "height": { "$ref": "#/$defs/Uint53" },
            "hash_at_tip": { "$ref": "#/$defs/Hex64" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["id", "healthy"],
          "properties": {
            "id": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
            "healthy": { "const": false },
            "height": { "$ref": "#/$defs/Uint53" },
            "hash_at_tip": { "$ref": "#/$defs/Hex64" }
          }
        }
      ]
    },
    "ChainViewOpReturn": {
      "type": "object",
      "additionalProperties": false,
      "required": ["script_pubkey_hex", "value_sat"],
      "properties": {
        "script_pubkey_hex": { "type": "string", "pattern": "^([0-9a-f]{2})*$", "maxLength": 20000, "not": { "pattern": "\n" } },
        "value_sat": { "$ref": "#/$defs/Uint53" },
        "vout": { "$ref": "#/$defs/Vout" }
      }
    },
    "ChainViewOwnerPolicy": {
      "oneOf": [
        { "$ref": "#/$defs/ScriptPolicy" },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["kind", "spk_hex"],
          "properties": {
            "kind": { "const": "unknown_unspent_spk" },
            "spk_hex": { "type": "string", "pattern": "^([0-9a-f]{2})+$", "maxLength": 20000, "not": { "pattern": "\n" } }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["kind"],
          "properties": {
            "kind": { "const": "unsupported_script" },
            "spk_hex": { "type": "string", "pattern": "^([0-9a-f]{2})*$", "maxLength": 20000, "not": { "pattern": "\n" } }
          }
        }
      ]
    },
    "ChainViewPrevInput": {
      "type": "object",
      "additionalProperties": false,
      "required": ["txid", "vout", "sighash_bytes", "witness_policy"],
      "properties": {
        "txid": { "$ref": "#/$defs/Hex64" },
        "vout": { "$ref": "#/$defs/Vout" },
        "sighash_bytes": {
          "type": "array",
          "maxItems": 32,
          "items": { "type": "integer", "minimum": 0, "maximum": 255, "x-seallink-refusal": "WIRE_INTEGER" }
        },
        "witness_policy": { "$ref": "#/$defs/ChainViewOwnerPolicy" }
      }
    },
    "ChainViewNameUpdate": {
      "type": "object",
      "additionalProperties": false,
      "required": ["op", "txid", "vout", "output_script_hex", "owner_policy"],
      "properties": {
        "op": { "type": "string", "enum": ["NAME_FIRSTUPDATE", "NAME_UPDATE"] },
        "txid": { "$ref": "#/$defs/Hex64" },
        "vout": { "$ref": "#/$defs/Vout" },
        "confirmed_height": { "$ref": "#/$defs/Uint53" },
        "block_time": { "$ref": "#/$defs/Uint53" },
        "version": { "type": "integer", "minimum": 0, "maximum": 4294967295, "x-seallink-refusal": "WIRE_INTEGER" },
        "output_script_hex": { "type": "string", "pattern": "^([0-9a-f]{2})+$", "maxLength": 20000, "not": { "pattern": "\n" } },
        "owner_policy": { "$ref": "#/$defs/ChainViewOwnerPolicy" },
        "prev_input": { "$ref": "#/$defs/ChainViewPrevInput" },
        "opreturn_hex": { "type": "string", "pattern": "^([0-9a-f]{2})*$", "maxLength": 20000, "not": { "pattern": "\n" } },
        "opreturns": { "type": "array", "maxItems": 64, "items": { "$ref": "#/$defs/ChainViewOpReturn" } }
      }
    },
    "ChainViewMempoolUpdate": {
      "oneOf": [
        { "$ref": "#/$defs/ChainViewNameUpdate" },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["unparseable"],
          "properties": {
            "txid": { "$ref": "#/$defs/Hex64" },
            "unparseable": { "const": true }
          }
        }
      ]
    },
    "ChainViewLineage": {
      "type": "object",
      "additionalProperties": false,
      "required": ["registration", "updates"],
      "properties": {
        "registration": { "$ref": "#/$defs/Outpoint" },
        "updates": { "type": "array", "items": { "$ref": "#/$defs/ChainViewNameUpdate" } },
        "expired": { "type": "boolean" },
        "expires_at_height": { "$ref": "#/$defs/Uint53" },
        "history_truncated": { "type": "boolean" },
        "first_error_height": { "$ref": "#/$defs/Uint53" },
        "mempool_updates": { "type": "array", "items": { "$ref": "#/$defs/ChainViewMempoolUpdate" } }
      }
    },
    "ChainViewInput": {
      "type": "object",
      "additionalProperties": false,
      "required": ["prev_txid", "prev_vout"],
      "properties": {
        "prev_txid": { "$ref": "#/$defs/Hex64" },
        "prev_vout": { "type": "integer", "minimum": 0, "maximum": 4294967295, "x-seallink-refusal": "WIRE_INTEGER" },
        "script_sig_hex": { "type": "string", "pattern": "^([0-9a-f]{2})*$", "maxLength": 20000, "not": { "pattern": "\n" } },
        "sequence": { "type": "integer", "minimum": 0, "maximum": 4294967295, "x-seallink-refusal": "WIRE_INTEGER" },
        "witness": {
          "type": "array",
          "maxItems": 100,
          "items": { "type": "string", "pattern": "^([0-9a-f]{2})*$", "maxLength": 20000, "not": { "pattern": "\n" } }
        }
      }
    },
    "ChainViewOutput": {
      "type": "object",
      "additionalProperties": false,
      "required": ["script_pubkey_hex"],
      "properties": {
        "script_pubkey_hex": { "type": "string", "pattern": "^([0-9a-f]{2})*$", "maxLength": 20000, "not": { "pattern": "\n" } },
        "value_sat": { "$ref": "#/$defs/Uint53" },
        "spent_by_txid": { "$ref": "#/$defs/Hex64" },
        "absent_from_utxo": { "type": "boolean" }
      }
    },
    "ChainViewTx": {
      "type": "object",
      "additionalProperties": false,
      "properties": {
        "confirmed_height": { "$ref": "#/$defs/Uint53" },
        "in_mempool": { "type": "boolean" },
        "mempool": { "type": "boolean" },
        "block_hash": { "$ref": "#/$defs/Hex64" },
        "block_time": { "$ref": "#/$defs/Uint53" },
        "version": { "type": "integer", "minimum": 0, "maximum": 4294967295, "x-seallink-refusal": "WIRE_INTEGER" },
        "inputs": { "type": "array", "items": { "$ref": "#/$defs/ChainViewInput" } },
        "outputs": { "type": "object", "additionalProperties": { "$ref": "#/$defs/ChainViewOutput" } },
        "opreturn_hex": { "type": "string", "pattern": "^([0-9a-f]{2})*$", "maxLength": 20000, "not": { "pattern": "\n" } },
        "opreturns": { "type": "array", "maxItems": 64, "items": { "$ref": "#/$defs/ChainViewOpReturn" } }
      }
    },
    "ChainViewSnapshot": {
      "type": "object",
      "additionalProperties": false,
      "description": "Normative ChainView observation snapshot ABI (SL-LDGR-015, SPEC-02 §2.2). Every required field MUST be populated by cold adapters; omitted or malformed required fields fail closed.",
      "required": [
        "network", "genesis", "tip_height", "tip_hash", "tip_header_time", "tip_first_sight",
        "now", "clock_watermark", "best_header_height", "in_ibd", "txindex", "node_reachable",
        "observation_bracket", "comparison_peers", "blocks", "txs", "names"
      ],
      "properties": {
        "network": { "$ref": "#/$defs/Network" },
        "genesis": { "$ref": "#/$defs/Hex64" },
        "tip_height": { "$ref": "#/$defs/Uint53" },
        "tip_hash": { "$ref": "#/$defs/Hex64" },
        "tip_header_time": { "$ref": "#/$defs/Uint53" },
        "tip_first_sight": { "$ref": "#/$defs/Uint53" },
        "tip_median_time_past": { "$ref": "#/$defs/Uint53" },
        "now": { "$ref": "#/$defs/Uint53" },
        "clock_watermark": { "$ref": "#/$defs/Uint53" },
        "clock_source": { "type": "string", "enum": ["operational_utc", "operational_persisted", "operational_memory", "regtest_deterministic"] },
        "credible_utc_interval": {
          "type": "array",
          "minItems": 2,
          "maxItems": 2,
          "items": { "$ref": "#/$defs/Uint53" }
        },
        "best_header_height": { "$ref": "#/$defs/Uint53" },
        "in_ibd": { "type": "boolean" },
        "txindex": { "type": "boolean" },
        "node_reachable": { "type": "boolean" },
        "observation_bracket": {
          "type": "object",
          "additionalProperties": false,
          "required": ["consistent", "start", "end"],
          "properties": {
            "consistent": { "type": "boolean" },
            "start": { "$ref": "#/$defs/ChainViewTipRef" },
            "end": { "$ref": "#/$defs/ChainViewTipRef" },
            "attempts": { "$ref": "#/$defs/PositiveUint53" },
            "pre_effect_rechecked": { "type": "boolean" },
            "pre_effect_start": { "$ref": "#/$defs/ChainViewTipRef" },
            "pre_effect_end": { "$ref": "#/$defs/ChainViewTipRef" },
            "pre_effect_tip": { "$ref": "#/$defs/ChainViewTipRef" },
            "initial_snapshot": { "type": "object" }
          }
        },
        "rebracket_tip": {
          "type": "object",
          "additionalProperties": false,
          "required": ["hash", "height"],
          "properties": {
            "hash": { "$ref": "#/$defs/Hex64" },
            "height": { "$ref": "#/$defs/Uint53" },
            "now": { "$ref": "#/$defs/Uint53" },
            "header_time": { "$ref": "#/$defs/Uint53" },
            "first_sight": { "$ref": "#/$defs/Uint53" }
          }
        },
        "comparison_peers": {
          "type": "array",
          "items": { "$ref": "#/$defs/ChainViewComparisonPeer" }
        },
        "blocks": {
          "type": "object",
          "additionalProperties": { "$ref": "#/$defs/Uint53" }
        },
        "block_times": {
          "type": "object",
          "additionalProperties": { "$ref": "#/$defs/Uint53" }
        },
        "txs": {
          "type": "object",
          "additionalProperties": { "$ref": "#/$defs/ChainViewTx" }
        },
        "names": {
          "type": "object",
          "additionalProperties": { "$ref": "#/$defs/ChainViewLineage" }
        },
        "name_registrations": {
          "type": "object",
          "additionalProperties": {
            "type": "array",
            "items": { "$ref": "#/$defs/ChainViewLineage" }
          }
        },
        "registered_bindings": {
          "type": "object",
          "additionalProperties": { "$ref": "#/$defs/Hex64" }
        },
        "manifests": { "type": "object" }
      }
    }
  }
}
```

## Schema: `schemas/contract.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/contract.schema.json",
  "title": "SealLink v1.0 Contracts, Clauses, Assent, Termination & Violation Verdicts",
  "$defs": {
    "MachineClauseTerms": {
      "type": "object",
      "additionalProperties": false,
      "required": ["capabilities"],
      "description": "Closed machine-enforced terms carried inside any clause listed in contract.machine_clause_indices[]. Every bound grant capability MUST narrow (<=) at least one declared clause capability via the 7-predicate Constraint Algebra and quota ceilings (SPEC-05 §2.1).",
      "properties": {
        "capabilities": {
          "type": "array",
          "minItems": 1,
          "maxItems": 64,
          "items": { "$ref": "common.schema.json#/$defs/Capability" }
        },
        "config_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "not_before_height": { "$ref": "common.schema.json#/$defs/Uint53" },
        "not_after_height": { "$ref": "common.schema.json#/$defs/PositiveUint53" }
      }
    },
    "ClauseObject": {
      "type": "object",
      "additionalProperties": false,
      "minProperties": 1,
      "description": "Canonical disclosed contract clause committed via H_tag('seallink-clause/1', salt_32B || JCS(clause_obj)). Clauses listed in machine_clause_indices[] MUST contain machine_terms.",
      "properties": {
        "title": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "text": { "type": "string", "minLength": 1, "maxLength": 16384, "x-seallink-allow-lf": true },
        "machine_terms": { "$ref": "#/$defs/MachineClauseTerms" }
      }
    },
    "Contract": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "network", "genesis", "profile", "contract_salt", "parties", "window", "clause_commitments"],
      "properties": {
        "type": { "const": "seallink-contract/1" },
        "network": { "$ref": "common.schema.json#/$defs/Network" },
        "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
        "profile": { "type": "string", "minLength": 1, "maxLength": 128, "pattern": "^[a-z0-9._-]+(/[a-z0-9._-]+)*$", "not": { "pattern": "\n" } },
        "contract_salt": { "$ref": "common.schema.json#/$defs/Hex64" },
        "parties": {
          "type": "array",
          "minItems": 2,
          "maxItems": 32,
          "description": "Every party entry MUST carry a distinct party_id within the contract; multiple parties MAY share a legal role (e.g. co-tenants).",
          "items": {
            "oneOf": [
              {
                "type": "object",
                "additionalProperties": false,
                "required": ["party_id", "role", "signing_policy"],
                "properties": {
                  "party_id": { "$ref": "common.schema.json#/$defs/PartyId" },
                  "role": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
                  "name_pin": { "$ref": "common.schema.json#/$defs/NamePin" },
                  "signing_policy": { "$ref": "common.schema.json#/$defs/ThresholdPolicy" }
                }
              },
              {
                "type": "object",
                "additionalProperties": false,
                "required": ["party_id", "role", "ward_origin_id", "name_pin"],
                "properties": {
                  "party_id": { "$ref": "common.schema.json#/$defs/PartyId" },
                  "role": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
                  "ward_origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                  "name_pin": { "$ref": "common.schema.json#/$defs/NamePin" }
                }
              }
            ]
          }
        },
        "window": {
          "type": "object",
          "additionalProperties": false,
          "required": ["not_before_height"],
          "properties": {
            "not_before_height": { "$ref": "common.schema.json#/$defs/Uint53" },
            "not_after_height": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "not_after_unix": { "$ref": "common.schema.json#/$defs/Uint53" }
          }
        },
        "clause_commitments": {
          "type": "array",
          "minItems": 1,
          "maxItems": 256,
          "items": { "$ref": "common.schema.json#/$defs/Hex64" },
          "description": "Ordered H_tag('seallink-clause/1', salt_32B || canonical_JCS(ClauseObject)) per SPEC-01 §5 using independent 32-byte CSPRNG salts."
        },
        "machine_clause_indices": {
          "type": "array",
          "maxItems": 64,
          "uniqueItems": true,
          "items": { "$ref": "common.schema.json#/$defs/Uint53" },
          "description": "Strictly sorted zero-based indices into clause_commitments[] carrying machine-enforced terms; executors MUST require disclosure of every listed index."
        },
        "framework_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "seal": {
          "type": "object",
          "additionalProperties": false,
          "required": ["txid", "vout", "script_policy"],
          "properties": {
            "txid": { "$ref": "common.schema.json#/$defs/Hex64" },
            "vout": { "$ref": "common.schema.json#/$defs/Vout" },
            "script_policy": { "$ref": "common.schema.json#/$defs/ContractSealScriptPolicy" }
          }
        },
        "assent_output": { "$ref": "common.schema.json#/$defs/Seal" },
        "config_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "moderation": {
          "type": "object",
          "additionalProperties": false,
          "required": ["rules_sha256", "moderator_key", "moderator_kind"],
          "properties": {
            "rules_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "moderator_key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" },
            "moderator_kind": { "type": "string", "enum": ["person", "agent", "organization"] }
          }
        }
      }
    },
    "AssentPayload": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "network", "genesis", "target_type", "target_id", "party_id", "party_role", "issued_at", "expires_at", "nonce"],
      "properties": {
        "type": { "const": "seallink-assent/1" },
        "network": { "$ref": "common.schema.json#/$defs/Network" },
        "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
        "target_type": {
          "type": "string",
          "enum": ["seallink-contract/1", "seallink-guardian/1", "seallink-migration/1"]
        },
        "target_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "party_id": { "$ref": "common.schema.json#/$defs/PartyId" },
        "party_role": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
        "party_name": { "$ref": "common.schema.json#/$defs/NameStr" },
        "guardian_context": { "$ref": "common.schema.json#/$defs/GuardianContext" },
        "issued_at": { "$ref": "common.schema.json#/$defs/Uint53" },
        "expires_at": { "$ref": "common.schema.json#/$defs/Uint53" },
        "nonce": { "$ref": "common.schema.json#/$defs/Hex64" }
      },
      "allOf": [
        {
          "if": { "required": ["target_type"], "properties": { "target_type": { "enum": ["seallink-guardian/1", "seallink-migration/1"] } } },
          "then": { "required": ["party_name"] }
        }
      ]
    },
    "Assent": {
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["payload", "signatures"],
          "properties": {
            "payload": {
              "allOf": [
                { "$ref": "#/$defs/AssentPayload" },
                { "not": { "required": ["guardian_context"] } }
              ]
            },
            "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["payload", "guardian_approvals"],
          "properties": {
            "payload": {
              "allOf": [
                { "$ref": "#/$defs/AssentPayload" },
                { "required": ["guardian_context"] }
              ]
            },
            "guardian_approvals": { "$ref": "common.schema.json#/$defs/GuardianApprovals" }
          }
        }
      ]
    },
    "TerminationStatement": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "contract_id", "termination_branch", "reason", "issued_at"],
          "properties": {
            "type": { "const": "seallink-termination/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "contract_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "termination_branch": { "type": "string", "enum": ["issuer_only", "either_party", "both_together", "arbiter"] },
            "reason": { "type": "string", "minLength": 1, "maxLength": 2048, "x-seallink-allow-lf": true },
            "verdict_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "issued_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          }
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "Verdict": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "grant_id", "contract_id", "rules_sha256", "violated_rule", "request_salted_sha256", "response_salted_sha256", "ordinal", "tip_height"],
          "properties": {
            "type": { "const": "seallink-verdict/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "contract_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "rules_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "violated_rule": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
            "request_salted_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "response_salted_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "ordinal": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_verdict_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "tip_height": { "$ref": "common.schema.json#/$defs/Uint53" }
          },
          "allOf": [
            {
              "if": { "required": ["ordinal"], "properties": { "ordinal": { "type": "integer", "const": 1 } } },
              "then": { "not": { "required": ["prev_verdict_id"] } }
            },
            {
              "if": { "required": ["ordinal"], "properties": { "ordinal": { "type": "integer", "minimum": 2 } } },
              "then": { "required": ["prev_verdict_id"] }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    }
  }
}
```

## Schema: `schemas/credential.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/credential.schema.json",
  "title": "SealLink v1.0 Verifiable Credentials & General Notary Acts",
  "$defs": {
    "Credential": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "credential_kind", "issuer", "subject", "claims", "lifecycle", "not_before_height", "issued_at"],
          "properties": {
            "type": { "const": "seallink-credential/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "credential_kind": { "type": "string", "pattern": "^[a-z0-9._-]+(/[a-z0-9._-]+)*$", "maxLength": 128, "not": { "pattern": "\n" } },
            "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
            "subject": {
              "oneOf": [
                {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["mode", "key"],
                  "properties": {
                    "mode": { "const": "key" },
                    "key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
                  }
                },
                {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["mode", "name_pin"],
                  "properties": {
                    "mode": { "const": "name" },
                    "name_pin": { "$ref": "common.schema.json#/$defs/NamePin" }
                  }
                },
                {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["mode", "origin_id"],
                  "properties": {
                    "mode": { "const": "origin" },
                    "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" }
                  }
                }
              ]
            },
            "claims": {
              "type": "object",
              "maxProperties": 64,
              "additionalProperties": {
                "oneOf": [
                  { "type": "string", "maxLength": 1024, "not": { "pattern": "\n" } },
                  { "type": "boolean" },
                  { "$ref": "common.schema.json#/$defs/Uint53" }
                ]
              },
              "description": "Typed scalar claims constrained further by credential_kind profile."
            },
            "claim_commitments": {
              "type": "object",
              "maxProperties": 64,
              "additionalProperties": { "$ref": "common.schema.json#/$defs/Hex64" },
              "description": "Optional per-claim salted hashes H_tag('seallink-clause/1', salt_32B || JCS(claim_obj)) using an independent 32-byte CSPRNG salt per claim."
            },
            "lifecycle": { "type": "string", "enum": ["eternal", "revocable"] },
            "revocation_seal": { "$ref": "common.schema.json#/$defs/Seal" },
            "not_before_height": { "$ref": "common.schema.json#/$defs/Uint53" },
            "not_after_height": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "not_after_unix": { "$ref": "common.schema.json#/$defs/Uint53" },
            "issued_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          },
          "allOf": [
            {
              "if": { "required": ["lifecycle"], "properties": { "lifecycle": { "const": "revocable" } } },
              "then": { "required": ["revocation_seal"] }
            },
            {
              "if": { "required": ["lifecycle"], "properties": { "lifecycle": { "const": "eternal" } } },
              "then": { "not": { "required": ["revocation_seal"] } }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "CredentialWithdrawal": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "genesis", "credential_id", "cause_sha256"],
      "properties": {
        "type": { "const": "seallink-credential-withdrawal/1" },
        "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
        "credential_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "cause_sha256": { "$ref": "common.schema.json#/$defs/Hex64" }
      }
    },
    "CredentialBreak": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "genesis", "issuer", "role", "compromised_policy", "name_input", "h_c"],
      "properties": {
        "type": { "const": "seallink-credential-break/1" },
        "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
        "issuer": { "$ref": "common.schema.json#/$defs/NamePin" },
        "role": { "type": "string", "enum": ["cred", "notary", "grant", "release"] },
        "compromised_policy": { "$ref": "common.schema.json#/$defs/ThresholdPolicy" },
        "name_input": { "$ref": "common.schema.json#/$defs/Outpoint" },
        "h_c": { "$ref": "common.schema.json#/$defs/Uint53" }
      }
    },
    "NotaryAct": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "act_kind", "notary", "lifecycle", "target_sha256", "details", "tip_height", "tip_hash", "attested_at"],
          "properties": {
            "type": { "const": "seallink-notary/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "act_kind": { "type": "string", "enum": ["contract-notarization", "certified-copy", "fact-attestation", "child-within-parent", "artifact-notarization"] },
            "notary": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
            "lifecycle": { "type": "string", "enum": ["eternal", "revocable", "log_tracked"] },
            "notary_seal": { "$ref": "common.schema.json#/$defs/Seal" },
            "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "target_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "details": {
              "oneOf": [
                {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["kind", "contract_id"],
                  "properties": {
                    "kind": { "const": "contract-notarization" },
                    "contract_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "notary_clause_sha256": { "$ref": "common.schema.json#/$defs/Hex64" }
                  }
                },
                {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["kind", "original_sha256", "media_type"],
                  "properties": {
                    "kind": { "const": "certified-copy" },
                    "original_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "media_type": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } }
                  }
                },
                {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["kind", "fact_schema", "fact_sha256"],
                  "properties": {
                    "kind": { "const": "fact-attestation" },
                    "fact_schema": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
                    "fact_sha256": { "$ref": "common.schema.json#/$defs/Hex64" }
                  }
                },
                {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["kind", "parent_grant_id", "child_grant_id", "ordinal"],
                  "properties": {
                    "kind": { "const": "child-within-parent" },
                    "parent_grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "child_grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "ordinal": { "$ref": "common.schema.json#/$defs/PositiveUint53" }
                  }
                },
                {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["kind", "artifact_identity", "claims"],
                  "properties": {
                    "kind": { "const": "artifact-notarization" },
                    "artifact_identity": { "$ref": "log.schema.json#/$defs/ArtifactIdentity" },
                    "notary_policy_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "claims": {
                      "type": "array",
                      "minItems": 1,
                      "maxItems": 32,
                      "items": {
                        "type": "object",
                        "additionalProperties": false,
                        "required": ["claim_id", "verdict"],
                        "properties": {
                          "claim_id": { "type": "string", "pattern": "^[a-z0-9._-]+(/[a-z0-9._-]+)+$", "maxLength": 128, "not": { "pattern": "\n" } },
                          "verdict": { "type": "string", "enum": ["pass", "fail", "inconclusive"] },
                          "evidence_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                          "summary": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } }
                        }
                      }
                    }
                  }
                }
              ]
            },
            "tip_height": { "$ref": "common.schema.json#/$defs/Uint53" },
            "tip_hash": { "$ref": "common.schema.json#/$defs/Hex64" },
            "attested_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          },
          "allOf": [
            {
              "if": { "required": ["lifecycle"], "properties": { "lifecycle": { "const": "revocable" } } },
              "then": { "required": ["notary_seal"], "not": { "required": ["log_id"] } }
            },
            {
              "if": { "required": ["lifecycle"], "properties": { "lifecycle": { "const": "eternal" } } },
              "then": { "not": { "anyOf": [{ "required": ["notary_seal"] }, { "required": ["log_id"] }] } }
            },
            {
              "if": { "required": ["lifecycle"], "properties": { "lifecycle": { "const": "log_tracked" } } },
              "then": { "required": ["log_id"], "not": { "required": ["notary_seal"] } }
            },
            {
              "if": { "required": ["act_kind"], "properties": { "act_kind": { "const": "contract-notarization" } } },
              "then": { "properties": { "details": { "properties": { "kind": { "const": "contract-notarization" } } } } }
            },
            {
              "if": { "required": ["act_kind"], "properties": { "act_kind": { "const": "certified-copy" } } },
              "then": { "properties": { "details": { "properties": { "kind": { "const": "certified-copy" } } } } }
            },
            {
              "if": { "required": ["act_kind"], "properties": { "act_kind": { "const": "fact-attestation" } } },
              "then": { "properties": { "details": { "properties": { "kind": { "const": "fact-attestation" } } } } }
            },
            {
              "if": { "required": ["act_kind"], "properties": { "act_kind": { "const": "child-within-parent" } } },
              "then": { "properties": { "details": { "properties": { "kind": { "const": "child-within-parent" } } } } }
            },
            {
              "if": { "required": ["act_kind"], "properties": { "act_kind": { "const": "artifact-notarization" } } },
              "then": { "properties": { "details": { "properties": { "kind": { "const": "artifact-notarization" } } } } }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    }
  }
}
```

## Schema: `schemas/grant.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/grant.schema.json",
  "title": "SealLink v1.0 Universal Grant & Issuance Preparation",
  "oneOf": [
    {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "allOf": [
            { "$ref": "#/$defs/GrantPayload" },
            { "not": { "required": ["guardian_context"] } },
            {
              "if": { "required": ["issuer"] },
              "then": { "properties": { "issuer": { "required": ["role_policy"] } } }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "guardian_approvals"],
      "properties": {
        "payload": {
          "allOf": [
            { "$ref": "#/$defs/GrantPayload" },
            { "required": ["issuer", "guardian_context"] },
            { "not": { "required": ["parent"] } },
            { "properties": { "issuer": { "not": { "required": ["role_policy"] } } } }
          ]
        },
        "guardian_approvals": { "$ref": "common.schema.json#/$defs/GuardianApprovals" }
      }
    }
  ],
  "$defs": {
    "GrantIssuer": {
      "type": "object",
      "additionalProperties": false,
      "required": ["name", "registration", "owner_policy"],
      "properties": {
        "name": { "$ref": "common.schema.json#/$defs/NameStr" },
        "registration": { "$ref": "common.schema.json#/$defs/Outpoint" },
        "owner_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" },
        "role_policy": { "$ref": "common.schema.json#/$defs/ThresholdPolicy" }
      }
    },
    "GrantPayload": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "network", "genesis", "recipient", "capabilities", "not_before_height", "not_after_height", "recent_block", "revocation"],
      "properties": {
        "type": { "const": "seallink-grant/1" },
        "network": { "$ref": "common.schema.json#/$defs/Network" },
        "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
        "issuer": { "$ref": "#/$defs/GrantIssuer" },
        "parent": {
          "type": "object",
          "additionalProperties": false,
          "required": ["grant_id", "ordinal"],
          "properties": {
            "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "ordinal": { "$ref": "common.schema.json#/$defs/PositiveUint53" }
          }
        },
        "contract_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "recipient": {
          "oneOf": [
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["mode", "key"],
              "properties": {
                "mode": { "const": "key" },
                "key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["mode", "name", "registration", "owner_policy"],
              "properties": {
                "mode": { "const": "name" },
                "name": { "$ref": "common.schema.json#/$defs/NameStr" },
                "registration": { "$ref": "common.schema.json#/$defs/Outpoint" },
                "owner_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["mode", "threshold"],
              "properties": {
                "mode": { "const": "group" },
                "threshold": { "$ref": "common.schema.json#/$defs/ThresholdPolicy" }
              }
            }
          ]
        },
        "executor": {
          "type": "object",
          "additionalProperties": false,
          "required": ["name", "key"],
          "properties": {
            "name": { "$ref": "common.schema.json#/$defs/NameStr" },
            "key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
          }
        },
        "executor_ref": {
          "type": "object",
          "additionalProperties": false,
          "required": ["provider_of", "service_type", "label"],
          "properties": {
            "provider_of": { "$ref": "common.schema.json#/$defs/NameStr" },
            "service_type": { "$ref": "common.schema.json#/$defs/ServiceTypeStr" },
            "label": { "type": "string", "pattern": "^[a-z0-9][a-z0-9._-]{0,63}$", "not": { "pattern": "\n" } }
          }
        },
        "capabilities": {
          "type": "array",
          "minItems": 1,
          "maxItems": 64,
          "items": { "$ref": "common.schema.json#/$defs/Capability" }
        },
        "terms_text": {
          "type": "string",
          "minLength": 1,
          "maxLength": 8192,
          "x-seallink-allow-lf": true,
          "description": "Cognitive work guidance ONLY; mechanical effect executors MUST refuse any grant carrying terms_text."
        },
        "not_before_height": { "$ref": "common.schema.json#/$defs/Uint53" },
        "not_after_height": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "recent_block": { "$ref": "common.schema.json#/$defs/Hex64" },
        "min_depth": {
          "type": "integer",
          "minimum": 1,
          "maximum": 144,
          "x-seallink-refusal": "WIRE_INTEGER",
          "description": "Optional issuer-requested minimum confirmation depth for anchor/seal (omitted defaults to 1)."
        },
        "revocation": {
          "oneOf": [
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["mode", "construction", "kind", "seal"],
              "properties": {
                "mode": { "const": "seal" },
                "construction": { "type": "string", "enum": ["W", "L"] },
                "kind": { "const": "revocable" },
                "seal": { "$ref": "common.schema.json#/$defs/Seal" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["mode", "construction", "kind", "seal"],
              "properties": {
                "mode": { "const": "seal" },
                "construction": { "type": "string", "enum": ["W", "L"] },
                "kind": { "const": "single_use" },
                "seal": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["txid", "vout", "script_policy"],
                  "properties": {
                    "txid": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "vout": { "$ref": "common.schema.json#/$defs/Vout" },
                    "script_policy": { "$ref": "common.schema.json#/$defs/SingleUseScriptPolicy" }
                  }
                }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["mode"],
              "properties": {
                "mode": { "const": "window_only" }
              },
              "description": "Root-only zero-tx ephemeral mode (not_after - not_before <= 12 blocks); refused by default unless executor policy permits."
            }
          ]
        },
        "delegate": {
          "type": "object",
          "additionalProperties": false,
          "required": ["key", "child_seal_key", "pools", "groups"],
          "properties": {
            "key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" },
            "child_seal_key": { "$ref": "common.schema.json#/$defs/CompressedPubkey66" },
            "pools": {
              "type": "array",
              "maxItems": 32,
              "items": { "$ref": "common.schema.json#/$defs/Quota" }
            },
            "notaries": {
              "type": "array",
              "minItems": 1,
              "maxItems": 4,
              "items": { "$ref": "common.schema.json#/$defs/NamePin" }
            },
            "groups": {
              "type": "array",
              "minItems": 1,
              "maxItems": 16,
              "items": {
                "type": "object",
                "additionalProperties": false,
                "required": ["template", "ranges"],
                "properties": {
                  "template": {
                    "type": "object",
                    "additionalProperties": false,
                    "required": ["executor", "recipient_rule", "capabilities", "notary_mode"],
                    "properties": {
                      "executor": {
                        "type": "object",
                        "additionalProperties": false,
                        "required": ["name", "key"],
                        "properties": {
                          "name": { "$ref": "common.schema.json#/$defs/NameStr" },
                          "key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
                        }
                      },
                      "recipient_rule": { "$ref": "#/$defs/RecipientRule" },
                      "capabilities": {
                        "type": "array",
                        "minItems": 1,
                        "maxItems": 64,
                        "items": { "$ref": "common.schema.json#/$defs/Capability" }
                      },
                      "notary_mode": { "type": "string", "enum": ["none", "optional_stop", "required_act"] },
                      "notary_name": { "$ref": "common.schema.json#/$defs/NameStr" }
                    },
                    "allOf": [
                      {
                        "if": { "required": ["notary_mode"], "properties": { "notary_mode": { "enum": ["optional_stop", "required_act"] } } },
                        "then": { "required": ["notary_name"] }
                      },
                      {
                        "if": { "required": ["notary_mode"], "properties": { "notary_mode": { "const": "none" } } },
                        "then": { "not": { "required": ["notary_name"] } }
                      }
                    ]
                  },
                  "ranges": {
                    "type": "array",
                    "minItems": 1,
                    "maxItems": 16,
                    "items": {
                      "type": "object",
                      "additionalProperties": false,
                      "required": ["txid", "first", "count", "script_policy"],
                      "properties": {
                        "txid": { "$ref": "common.schema.json#/$defs/Hex64" },
                        "first": { "$ref": "common.schema.json#/$defs/Vout" },
                        "count": { "type": "integer", "minimum": 1, "maximum": 2048, "x-seallink-refusal": "WIRE_INTEGER" },
                        "script_policy": { "$ref": "common.schema.json#/$defs/P2wpkhScriptPolicy" },
                        "stop_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
                        "stop_first": { "$ref": "common.schema.json#/$defs/Vout" },
                        "stop_script_policy": { "$ref": "common.schema.json#/$defs/P2wpkhScriptPolicy" }
                      },
                      "dependentRequired": {
                        "stop_txid": ["stop_first", "stop_script_policy"],
                        "stop_first": ["stop_txid", "stop_script_policy"],
                        "stop_script_policy": ["stop_txid", "stop_first"]
                      }
                    }
                  }
                },
                "if": {
                  "required": ["template"],
                  "properties": {
                    "template": {
                      "required": ["notary_mode"],
                      "properties": { "notary_mode": { "const": "optional_stop" } }
                    }
                  }
                },
                "then": {
                  "properties": {
                    "ranges": {
                      "items": { "required": ["stop_txid", "stop_first", "stop_script_policy"] }
                    }
                  }
                }
              }
            }
          },
          "if": {
            "required": ["groups"],
            "properties": {
              "groups": {
                "contains": {
                  "required": ["template"],
                  "properties": {
                    "template": {
                      "required": ["notary_mode"],
                      "properties": { "notary_mode": { "enum": ["optional_stop", "required_act"] } }
                    }
                  }
                }
              }
            }
          },
          "then": { "required": ["notaries"] }
        },
        "guardian_context": { "$ref": "common.schema.json#/$defs/GuardianContext" }
      },
      "allOf": [
        {
          "oneOf": [
            { "required": ["issuer"], "not": { "required": ["parent"] } },
            { "required": ["parent"], "not": { "required": ["issuer"] } }
          ]
        },
        {
          "oneOf": [
            { "required": ["executor"], "not": { "required": ["executor_ref"] } },
            { "required": ["executor_ref"], "not": { "required": ["executor"] } }
          ]
        },
        {
          "if": { "required": ["parent"] },
          "then": {
            "not": { "required": ["delegate"] },
            "properties": {
              "revocation": {
                "properties": {
                  "mode": { "const": "seal" },
                  "seal": {
                    "properties": {
                      "script_policy": {
                        "oneOf": [
                          { "$ref": "common.schema.json#/$defs/P2wpkhScriptPolicy" },
                          { "$ref": "common.schema.json#/$defs/SingleUseScriptPolicy" }
                        ]
                      }
                    }
                  }
                }
              }
            }
          }
        },
        {
          "if": {
            "required": ["revocation"],
            "properties": { "revocation": { "properties": { "mode": { "const": "window_only" } }, "required": ["mode"] } }
          },
          "then": {
            "not": { "anyOf": [{ "required": ["delegate"] }, { "required": ["parent"] }] }
          }
        },
        {
          "if": { "required": ["executor_ref"] },
          "then": {
            "not": { "required": ["delegate"] },
            "properties": {
              "revocation": {
                "not": { "properties": { "kind": { "const": "single_use" } }, "required": ["kind"] }
              },
              "capabilities": {
                "items": { "not": { "required": ["quotas"] } }
              }
            }
          }
        }
      ]
    },
    "RecipientRule": {
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["mode", "key"],
          "properties": {
            "mode": { "const": "exact_key" },
            "key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["mode", "name", "registration", "owner_policy"],
          "properties": {
            "mode": { "const": "exact_name" },
            "name": { "$ref": "common.schema.json#/$defs/NameStr" },
            "registration": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "owner_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["mode", "operators"],
          "properties": {
            "mode": { "const": "member_class" },
            "operators": {
              "type": "array",
              "minItems": 1,
              "maxItems": 16,
              "items": { "$ref": "common.schema.json#/$defs/NamePin" }
            }
          }
        }
      ]
    },
    "IssuancePrep": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "genesis", "grant_id", "grant_content_addr"],
      "description": "Unique canonical preimage for OP_RETURN 0x01 (and 0x02 root batch leaves). contract_id MUST be included iff grant.payload carries contract_id.",
      "properties": {
        "type": { "const": "seallink-issuance/1" },
        "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
        "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "grant_content_addr": { "$ref": "common.schema.json#/$defs/Hex64" },
        "contract_id": { "$ref": "common.schema.json#/$defs/Hex64" }
      }
    }
  }
}
```

## Schema: `schemas/guardian.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/guardian.schema.json",
  "title": "SealLink v1.0 Name Binding, Guardianship, Roster Transition, Capacity & Subject End",
  "$defs": {
    "NameBinding": {
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "origin_id", "seq", "binding_mode", "name", "registration", "owner_policy"],
          "properties": {
            "type": { "const": "seallink-name-binding/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "seq": { "type": "integer", "const": 1, "x-seallink-refusal": "WIRE_INTEGER" },
            "binding_mode": { "const": "initial" },
            "name": { "$ref": "common.schema.json#/$defs/NameStr" },
            "registration": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "owner_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "origin_id", "seq", "binding_mode", "name", "registration", "owner_policy", "supersedes_binding_id", "next_recovery_vout", "next_recovery_policy"],
          "properties": {
            "type": { "const": "seallink-name-binding/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "seq": { "type": "integer", "minimum": 2, "maximum": 9007199254740991, "x-seallink-refusal": "WIRE_INTEGER" },
            "binding_mode": { "const": "recovery" },
            "name": { "$ref": "common.schema.json#/$defs/NameStr" },
            "registration": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "owner_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" },
            "supersedes_binding_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "next_recovery_vout": {
              "$ref": "common.schema.json#/$defs/Vout",
              "description": "Output index in the 0x0c recovery transaction holding the successor both_of_2(disposer_pk, arbiter_pk) recovery_seal."
            },
            "next_recovery_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "origin_id", "seq", "binding_mode", "name", "registration", "owner_policy", "supersedes_binding_id", "consent_outpoint", "delay_blocks"],
          "properties": {
            "type": { "const": "seallink-name-binding/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "seq": { "type": "integer", "minimum": 2, "maximum": 9007199254740991, "x-seallink-refusal": "WIRE_INTEGER" },
            "binding_mode": { "const": "voluntary" },
            "name": { "$ref": "common.schema.json#/$defs/NameStr" },
            "registration": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "owner_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" },
            "supersedes_binding_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "consent_outpoint": {
              "$ref": "common.schema.json#/$defs/Outpoint",
              "description": "Ordinary SegWit consent UTXO created in T_offer on B_2.registration locked to compile(B_2.owner_policy) and spent in T_rebind (0x13)."
            },
            "delay_blocks": {
              "type": "integer",
              "minimum": 144,
              "maximum": 35000,
              "x-seallink-refusal": "WIRE_INTEGER"
            }
          }
        }
      ]
    },
    "GuardianTerm": {
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["mode"],
          "properties": { "mode": { "const": "indefinite" } }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["mode", "not_after_unix", "ceiling_height"],
          "properties": {
            "mode": { "const": "calendar" },
            "not_after_unix": { "$ref": "common.schema.json#/$defs/Uint53" },
            "ceiling_height": { "$ref": "common.schema.json#/$defs/PositiveUint53" }
          }
        }
      ]
    },
    "GuardianRecord": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "oneOf": [
            {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "type", "network", "genesis", "activation_mode", "origin_id", "issuer",
                "slot", "revision", "guardian", "prev_outpoint", "active_vout", "active_policy", "term"
              ],
              "properties": {
                "type": { "const": "seallink-guardian/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "activation_mode": { "const": "initial" },
                "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
                "slot": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
                "revision": { "type": "integer", "const": 1 },
                "guardian": { "$ref": "common.schema.json#/$defs/NamePin" },
                "prev_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
                "active_vout": {
                  "$ref": "common.schema.json#/$defs/Vout",
                  "description": "Output index in the 0x12 initial-activation tx holding active_policy; active outpoint derives as (txid_0x12, active_vout)."
                },
                "active_policy": {
                  "$ref": "common.schema.json#/$defs/ScriptPolicy",
                  "description": "MUST be either_of_2(guardian_seal_pk, disposer_pk)."
                },
                "term": { "$ref": "#/$defs/GuardianTerm" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "type", "network", "genesis", "activation_mode", "origin_id", "issuer",
                "slot", "revision", "guardian", "prev_outpoint", "pending_vout",
                "pending_policy", "active_policy", "term", "effective_delay_blocks"
              ],
              "properties": {
                "type": { "const": "seallink-guardian/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "activation_mode": { "const": "appointed" },
                "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
                "slot": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
                "revision": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "guardian": { "$ref": "common.schema.json#/$defs/NamePin" },
                "prev_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
                "pending_vout": {
                  "$ref": "common.schema.json#/$defs/Vout",
                  "description": "Output index in the 0x0d appointment tx holding pending_policy; pending outpoint derives acyclically as (anchor_txid, pending_vout)."
                },
                "pending_policy": {
                  "$ref": "common.schema.json#/$defs/ScriptPolicy",
                  "description": "MUST be guardian_slot_pending with challenger == active_roster.challenger_pk and delay_blocks == effective_delay_blocks."
                },
                "active_policy": {
                  "$ref": "common.schema.json#/$defs/ScriptPolicy",
                  "description": "MUST be either_of_2(guardian_seal_pk, disposer_pk) created at vout 0 by Stage 2 activation (0x0e)."
                },
                "term": { "$ref": "#/$defs/GuardianTerm" },
                "effective_delay_blocks": { "type": "integer", "minimum": 1, "maximum": 52560, "x-seallink-refusal": "WIRE_INTEGER" }
              }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "GuardianRoster": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "type", "network", "genesis", "origin_id", "issuer", "prev_revision",
            "revision", "revision_size", "disposer_pk", "arbiter_pk", "challenger_pk",
            "prev_roster_outpoint", "next_roster_vout", "next_roster_policy",
            "effective_delay_blocks", "quorums", "slots"
          ],
          "properties": {
            "type": { "const": "seallink-guardian-roster/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
            "prev_revision": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "revision": { "type": "integer", "minimum": 2, "maximum": 9007199254740991, "x-seallink-refusal": "WIRE_INTEGER" },
            "revision_size": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
            "disposer_pk": { "$ref": "common.schema.json#/$defs/BranchKeySpec" },
            "arbiter_pk": { "$ref": "common.schema.json#/$defs/BranchKeySpec" },
            "challenger_pk": { "$ref": "common.schema.json#/$defs/BranchKeySpec" },
            "prev_roster_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "next_roster_vout": { "$ref": "common.schema.json#/$defs/Vout" },
            "next_roster_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" },
            "effective_delay_blocks": { "type": "integer", "minimum": 1, "maximum": 52560, "x-seallink-refusal": "WIRE_INTEGER" },
            "quorums": { "$ref": "common.schema.json#/$defs/QuorumMap" },
            "slots": {
              "type": "array",
              "minItems": 1,
              "maxItems": 32,
              "description": "Per-slot transition actions (retain_active, retain_vacant, new_vacant). Verifiers MUST forbid retain_active and retain_vacant whenever disposer_pk or arbiter_pk changes relative to the previous roster revision (SL-ORIG-015, SL-ORIG-016).",
              "items": {
                "oneOf": [
                  {
                    "type": "object",
                    "additionalProperties": false,
                    "required": ["slot", "action", "active_outpoint", "guardian_id"],
                    "properties": {
                      "slot": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
                      "action": { "const": "retain_active" },
                      "active_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
                      "guardian_id": { "$ref": "common.schema.json#/$defs/Hex64" }
                    }
                  },
                  {
                    "type": "object",
                    "additionalProperties": false,
                    "required": ["slot", "action", "vacant_outpoint"],
                    "properties": {
                      "slot": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
                      "action": { "const": "retain_vacant" },
                      "vacant_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" }
                    }
                  },
                  {
                    "type": "object",
                    "additionalProperties": false,
                    "required": ["slot", "action", "new_vacant_vout", "new_vacant_policy"],
                    "properties": {
                      "slot": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
                      "action": { "const": "new_vacant" },
                      "new_vacant_vout": { "$ref": "common.schema.json#/$defs/Vout" },
                      "new_vacant_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" }
                    }
                  }
                ]
              }
            }
          }
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "CapacityRecord": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "type", "network", "genesis", "origin_id", "issuer", "status_prev_outpoint",
            "next_status_vout", "next_status_policy", "subject_new_owner_policy",
            "basis_sha256", "issued_at"
          ],
          "properties": {
            "type": { "const": "seallink-capacity/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
            "status_prev_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "next_status_vout": { "$ref": "common.schema.json#/$defs/Vout" },
            "next_status_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" },
            "subject_new_owner_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" },
            "basis_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "issued_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          }
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "EndRecord": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "type", "network", "genesis", "origin_id", "issuer",
            "status_prev_outpoint", "reason", "basis_sha256", "issued_at"
          ],
          "properties": {
            "type": { "const": "seallink-end/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
            "status_prev_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "reason": { "type": "string", "enum": ["death", "dematerialization", "dissolution"] },
            "basis_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "issued_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          }
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    }
  }
}
```

## Schema: `schemas/invocation.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/invocation.schema.json",
  "title": "SealLink v1.0 Invocation, Receipt, Sessions, Auth, Owner Control, Journal & Migration",
  "$defs": {
    "Invocation": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "executor", "action", "target", "arguments", "proof_path", "nonce", "iat", "exp"],
          "properties": {
            "type": { "const": "seallink-invocation/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "executor": {
              "type": "object",
              "additionalProperties": false,
              "required": ["name", "key"],
              "properties": {
                "name": { "$ref": "common.schema.json#/$defs/NameStr" },
                "key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
              }
            },
            "action": { "$ref": "common.schema.json#/$defs/ActionStr" },
            "target": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
            "arguments": {
              "type": "object",
              "maxProperties": 64,
              "description": "Closed per-action arguments object validated against registry/actions.json args_schema (e.g. profile-mail.schema.json, profile-agent.schema.json)."
            },
            "content_salt": { "$ref": "common.schema.json#/$defs/Hex64" },
            "proof_path": {
              "type": "array",
              "minItems": 1,
              "maxItems": 2,
              "items": { "$ref": "common.schema.json#/$defs/ProofPathEntry" }
            },
            "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
            "iat": { "$ref": "common.schema.json#/$defs/Uint53" },
            "exp": { "$ref": "common.schema.json#/$defs/Uint53" }
          }
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "Receipt": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "executor_name", "invocation_id", "grant_id", "action", "outcome", "tip_height", "tip_hash", "recorded_at"],
          "properties": {
            "type": { "const": "seallink-receipt/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "executor_name": { "$ref": "common.schema.json#/$defs/NameStr" },
            "invocation_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "action": { "$ref": "common.schema.json#/$defs/ActionStr" },
            "outcome": { "type": "string", "enum": ["executed", "refused", "uncertain"] },
            "refusal_code": { "type": "string", "pattern": "^[A-Z][A-Z0-9_]{2,63}$", "not": { "pattern": "\n" } },
            "settlements": {
              "type": "array",
              "maxItems": 64,
              "items": {
                "type": "object",
                "additionalProperties": false,
                "required": ["account", "kind", "resource", "unit", "window", "reserved", "settled", "released"],
                "properties": {
                  "account": { "type": "string", "enum": ["own", "row", "session"] },
                  "row_ordinal": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                  "kind": { "$ref": "common.schema.json#/$defs/QuotaKindStr" },
                  "resource": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
                  "unit": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
                  "window": { "type": "string", "pattern": "^(term|blocks:[1-9][0-9]{0,8}|seconds:[1-9][0-9]{0,9})$", "not": { "pattern": "\n" } },
                  "reserved": { "$ref": "common.schema.json#/$defs/Uint64Str" },
                  "settled": { "$ref": "common.schema.json#/$defs/Uint64Str" },
                  "released": { "$ref": "common.schema.json#/$defs/Uint64Str" }
                },
                "if": { "required": ["account"], "properties": { "account": { "const": "row" } } },
                "then": { "required": ["row_ordinal"] },
                "else": { "not": { "required": ["row_ordinal"] } }
              }
            },
            "result_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "tip_height": { "$ref": "common.schema.json#/$defs/Uint53" },
            "tip_hash": { "$ref": "common.schema.json#/$defs/Hex64" },
            "recorded_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          },
          "allOf": [
            {
              "if": { "required": ["outcome"], "properties": { "outcome": { "const": "refused" } } },
              "then": { "required": ["refusal_code"] },
              "else": { "not": { "required": ["refusal_code"] } }
            },
            {
              "if": { "required": ["outcome"], "properties": { "outcome": { "const": "executed" } } },
              "then": { "required": ["result_sha256"] }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "SessionOpen": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "executor", "proof_path", "op", "slot_binding", "quotas", "nonce", "iat", "exp"],
          "properties": {
            "type": { "const": "seallink-session-open/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "executor": {
              "type": "object",
              "additionalProperties": false,
              "required": ["name", "key"],
              "properties": {
                "name": { "$ref": "common.schema.json#/$defs/NameStr" },
                "key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
              }
            },
            "proof_path": {
              "type": "array",
              "minItems": 1,
              "maxItems": 2,
              "items": { "$ref": "common.schema.json#/$defs/ProofPathEntry" }
            },
            "op": { "type": "string", "enum": ["open", "extend", "close"] },
            "session_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "slot_binding": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
            "quotas": { "type": "array", "maxItems": 32, "items": { "$ref": "common.schema.json#/$defs/Quota" } },
            "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
            "iat": { "$ref": "common.schema.json#/$defs/Uint53" },
            "exp": { "$ref": "common.schema.json#/$defs/Uint53" }
          },
          "allOf": [
            {
              "if": { "required": ["op"], "properties": { "op": { "const": "open" } } },
              "then": { "not": { "required": ["session_id"] } }
            },
            {
              "if": { "required": ["op"], "properties": { "op": { "enum": ["extend", "close"] } } },
              "then": { "required": ["session_id"] }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "AuthChallenge": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "service_id", "nonce", "issued_at", "expires_at", "auth_pubkey"],
          "properties": {
            "type": { "const": "seallink-auth-challenge/1" },
            "service_id": { "type": "string", "minLength": 1, "maxLength": 255, "not": { "pattern": "\n" } },
            "name": { "$ref": "common.schema.json#/$defs/NameStr" },
            "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
            "issued_at": { "$ref": "common.schema.json#/$defs/Uint53" },
            "expires_at": { "$ref": "common.schema.json#/$defs/Uint53" },
            "auth_pubkey": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
          }
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "AuthUpgrade": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "service_id", "account_id", "name", "auth_pubkey", "firstupdate_txid", "nonce", "issued_at", "expires_at"],
          "properties": {
            "type": { "const": "seallink-auth-upgrade/1" },
            "service_id": { "type": "string", "minLength": 1, "maxLength": 255, "not": { "pattern": "\n" } },
            "account_id": { "type": "string", "minLength": 1, "maxLength": 255, "not": { "pattern": "\n" } },
            "name": { "$ref": "common.schema.json#/$defs/NameStr" },
            "auth_pubkey": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" },
            "firstupdate_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
            "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
            "issued_at": { "$ref": "common.schema.json#/$defs/Uint53" },
            "expires_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          }
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "OwnerCommand": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "oneOf": [
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "owner", "target_executor", "level", "command", "arguments", "nonce", "iat", "exp"],
              "properties": {
                "type": { "const": "seallink-owner-command/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "owner": { "$ref": "common.schema.json#/$defs/NameStr" },
                "target_executor": { "type": "string", "minLength": 1, "maxLength": 255, "not": { "pattern": "\n" } },
                "level": { "type": "integer", "enum": [0, 1, 2] },
                "command": { "const": "agent-dispatch" },
                "arguments": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["run_id", "brief_sha256"],
                  "properties": {
                    "run_id": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
                    "brief_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" }
                  }
                },
                "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
                "iat": { "$ref": "common.schema.json#/$defs/Uint53" },
                "exp": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "owner", "target_executor", "level", "command", "arguments", "nonce", "iat", "exp"],
              "properties": {
                "type": { "const": "seallink-owner-command/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "owner": { "$ref": "common.schema.json#/$defs/NameStr" },
                "target_executor": { "type": "string", "minLength": 1, "maxLength": 255, "not": { "pattern": "\n" } },
                "level": { "type": "integer", "enum": [1, 2] },
                "command": { "const": "session-terminate" },
                "arguments": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["session_id", "reason"],
                  "properties": {
                    "session_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "reason": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } }
                  }
                },
                "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
                "iat": { "$ref": "common.schema.json#/$defs/Uint53" },
                "exp": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "owner", "target_executor", "level", "command", "arguments", "nonce", "iat", "exp"],
              "properties": {
                "type": { "const": "seallink-owner-command/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "owner": { "$ref": "common.schema.json#/$defs/NameStr" },
                "target_executor": { "type": "string", "minLength": 1, "maxLength": 255, "not": { "pattern": "\n" } },
                "level": { "type": "integer", "const": 2 },
                "command": { "const": "policy-apply" },
                "arguments": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["statement_id", "config_sha256"],
                  "properties": {
                    "statement_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "config_sha256": { "$ref": "common.schema.json#/$defs/Hex64" }
                  }
                },
                "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
                "iat": { "$ref": "common.schema.json#/$defs/Uint53" },
                "exp": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "owner", "target_executor", "level", "command", "arguments", "nonce", "iat", "exp"],
              "properties": {
                "type": { "const": "seallink-owner-command/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "owner": { "$ref": "common.schema.json#/$defs/NameStr" },
                "target_executor": { "type": "string", "minLength": 1, "maxLength": 255, "not": { "pattern": "\n" } },
                "level": { "type": "integer", "const": 2 },
                "command": { "const": "keyholder-halt" },
                "arguments": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["scope"],
                  "properties": {
                    "scope": { "type": "string", "enum": ["all", "run", "device"] },
                    "target_id": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } }
                  }
                },
                "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
                "iat": { "$ref": "common.schema.json#/$defs/Uint53" },
                "exp": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "owner", "target_executor", "level", "command", "arguments", "nonce", "iat", "exp"],
              "properties": {
                "type": { "const": "seallink-owner-command/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "owner": { "$ref": "common.schema.json#/$defs/NameStr" },
                "target_executor": { "type": "string", "minLength": 1, "maxLength": 255, "not": { "pattern": "\n" } },
                "level": { "type": "integer", "const": 2 },
                "command": { "const": "approve-pii-disclosure" },
                "arguments": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["grant_id", "recipient_name", "fields_sha256", "route_mode"],
                  "properties": {
                    "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "recipient_name": { "$ref": "common.schema.json#/$defs/NameStr" },
                    "fields_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "route_mode": { "const": "direct" }
                  }
                },
                "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
                "iat": { "$ref": "common.schema.json#/$defs/Uint53" },
                "exp": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/DeviceSignatureSet" }
      }
    },
    "BucketIdStr": {
      "type": "string",
      "pattern": "^(term|blk:[0-9]+|sec:[0-9]+)$",
      "not": { "pattern": "\n" }
    },
    "ClosureSubject": {
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["subject_kind", "subject_id"],
          "properties": {
            "subject_kind": { "type": "string", "enum": ["grant", "contract", "credential", "origin"] },
            "subject_id": { "$ref": "common.schema.json#/$defs/Hex64" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["subject_kind", "outpoint"],
          "properties": {
            "subject_kind": { "const": "seal" },
            "outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["subject_kind", "grant_id", "ordinal"],
          "properties": {
            "subject_kind": { "const": "row" },
            "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "ordinal": { "$ref": "common.schema.json#/$defs/PositiveUint53" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["subject_kind", "name", "registration", "role", "policy_sha256"],
          "description": "Policy- and cause-scoped durable role closure (prevents routine A->B rotation or forged grants from closing successor policy B, prevents 0x0b CRED_ISSUER_CLOSED from overwriting NAME_ROLE_CHANGED, scopes NAME_ROLE_CHANGED by retired_before_height for A->B->A consistency, and scopes 0x0b CRED_ISSUER_CLOSED by cutoff_height = h_c).",
          "properties": {
            "subject_kind": { "const": "role" },
            "name": { "$ref": "common.schema.json#/$defs/NameStr" },
            "registration": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "role": { "type": "string", "enum": ["grant", "cred", "notary", "release"] },
            "policy_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "cutoff_height": { "$ref": "common.schema.json#/$defs/Uint53" },
            "retired_before_height": { "$ref": "common.schema.json#/$defs/Uint53" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["subject_kind", "origin_id", "slot", "outpoint"],
          "properties": {
            "subject_kind": { "const": "guardian_slot" },
            "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "slot": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
            "outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["subject_kind", "log_id", "role"],
          "properties": {
            "subject_kind": { "const": "log" },
            "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "role": { "type": "string", "enum": ["notary", "release"] }
          }
        }
      ]
    },
    "JournalReservationLine": {
      "type": "object",
      "additionalProperties": false,
      "required": ["account", "grant_id", "quota_kind", "resource", "unit", "window", "bucket_id", "amount"],
      "properties": {
        "account": { "type": "string", "enum": ["own", "row", "session"] },
        "row_ordinal": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "quota_kind": { "$ref": "common.schema.json#/$defs/QuotaKindStr" },
        "resource": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "unit": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
        "window": { "type": "string", "pattern": "^(term|blocks:[1-9][0-9]{0,8}|seconds:[1-9][0-9]{0,9})$", "not": { "pattern": "\n" } },
        "bucket_id": { "$ref": "#/$defs/BucketIdStr" },
        "amount": { "$ref": "common.schema.json#/$defs/Uint64Str" }
      },
      "if": { "required": ["account"], "properties": { "account": { "const": "row" } } },
      "then": { "required": ["row_ordinal"] },
      "else": { "not": { "required": ["row_ordinal"] } }
    },
    "JournalSettlementLine": {
      "type": "object",
      "additionalProperties": false,
      "required": ["account", "grant_id", "quota_kind", "resource", "unit", "window", "bucket_id", "settled", "released"],
      "properties": {
        "account": { "type": "string", "enum": ["own", "row", "session"] },
        "row_ordinal": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "quota_kind": { "$ref": "common.schema.json#/$defs/QuotaKindStr" },
        "resource": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "unit": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
        "window": { "type": "string", "pattern": "^(term|blocks:[1-9][0-9]{0,8}|seconds:[1-9][0-9]{0,9})$", "not": { "pattern": "\n" } },
        "bucket_id": { "$ref": "#/$defs/BucketIdStr" },
        "settled": { "$ref": "common.schema.json#/$defs/Uint64Str" },
        "released": { "$ref": "common.schema.json#/$defs/Uint64Str" }
      },
      "if": { "required": ["account"], "properties": { "account": { "const": "row" } } },
      "then": { "required": ["row_ordinal"] },
      "else": { "not": { "required": ["row_ordinal"] } }
    },
    "JournalEntry": {
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "closure" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["subject", "cause", "observed_at"],
              "properties": {
                "subject": { "$ref": "#/$defs/ClosureSubject" },
                "cause": {
                  "type": "string",
                  "enum": [
                    "SEAL_SPENT", "NAME_ROLE_CHANGED", "SUBJECT_ENDED",
                    "CRED_ISSUER_CLOSED", "CRED_REVOKED_FOR_CAUSE",
                    "GRANT_CLOSED", "GRANT_ROW_STOPPED", "SINGLE_USE_CONSUMED",
                    "NOTARY_LOG_COMPROMISED"
                  ]
                },
                "spend_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
                "observed_height": { "$ref": "common.schema.json#/$defs/Uint53" },
                "observed_at": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "reservation" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["invocation_id", "grant_id", "action", "nonce", "expires_at", "recorded_at", "reservations"],
              "description": "Atomic pre-effect commit: binds invocation_id, action, nonce, and complete quota reservation plan in signed capability.quotas[] order (own before row; empty [] for quota-free invocations) in a single CAS witness step.",
              "properties": {
                "invocation_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
                "expires_at": { "$ref": "common.schema.json#/$defs/Uint53" },
                "recorded_at": { "$ref": "common.schema.json#/$defs/Uint53" },
                "reservations": {
                  "type": "array",
                  "maxItems": 64,
                  "items": { "$ref": "#/$defs/JournalReservationLine" }
                },
                "action": { "$ref": "common.schema.json#/$defs/ActionStr" },
                "single_use": { "const": true },
                "use_txid": { "$ref": "common.schema.json#/$defs/Hex64" }
              },
              "dependentRequired": {
                "single_use": ["use_txid"],
                "use_txid": ["single_use"]
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "settlement" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["invocation_id", "grant_id", "outcome", "receipt_sha256", "recorded_at", "settlements"],
              "description": "Unified atomic post-effect terminal commit (+1 witness advance): binds the persisted verified signed receipt content_addr, exact quota settlement lines (reconciled 1-to-1 with receipt.payload.settlements[]), and optional atomic single-use consumption closure (single_use_consumed + use_txid + closes_grant_id).",
              "properties": {
                "invocation_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "outcome": { "type": "string", "enum": ["executed", "refused", "uncertain"] },
                "receipt_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                "recorded_at": { "$ref": "common.schema.json#/$defs/Uint53" },
                "settlements": {
                  "type": "array",
                  "maxItems": 64,
                  "items": { "$ref": "#/$defs/JournalSettlementLine" }
                },
                "single_use_consumed": { "const": true },
                "use_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
                "closes_grant_id": { "$ref": "common.schema.json#/$defs/Hex64" }
              },
              "dependentRequired": {
                "single_use_consumed": ["use_txid", "closes_grant_id"],
                "use_txid": ["single_use_consumed", "closes_grant_id"],
                "closes_grant_id": ["single_use_consumed", "use_txid"]
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "single-use-consumed" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["grant_id", "invocation_id", "use_txid", "receipt_sha256", "recorded_at"],
              "properties": {
                "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "invocation_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "use_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
                "receipt_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                "recorded_at": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "nonce" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["scope", "nonce", "invocation_id", "expires_at"],
              "properties": {
                "scope": { "type": "string", "enum": ["invocation", "auth", "assent", "owner-command", "session-open"] },
                "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
                "invocation_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "expires_at": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "manifest-head" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["name", "registration", "seq", "manifest_sha256", "anchoring_txid"],
              "properties": {
                "name": { "$ref": "common.schema.json#/$defs/NameStr" },
                "registration": { "$ref": "common.schema.json#/$defs/Outpoint" },
                "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "manifest_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                "anchoring_txid": { "$ref": "common.schema.json#/$defs/Hex64" }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "session-state" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["session_id", "grant_id", "slot_binding", "op", "expires_at", "recorded_at"],
              "properties": {
                "session_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "slot_binding": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
                "op": { "type": "string", "enum": ["open", "extend", "close"] },
                "token_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                "nonce": { "$ref": "common.schema.json#/$defs/Hex64" },
                "expires_at": { "$ref": "common.schema.json#/$defs/Uint53" },
                "quotas": { "type": "array", "maxItems": 32, "items": { "$ref": "common.schema.json#/$defs/Quota" } },
                "proof_path": {
                  "type": "array",
                  "minItems": 1,
                  "maxItems": 2,
                  "items": { "$ref": "common.schema.json#/$defs/ProofPathEntry" }
                },
                "root_recent_height": { "$ref": "common.schema.json#/$defs/Uint53" },
                "recorded_at": { "$ref": "common.schema.json#/$defs/Uint53" }
              },
              "allOf": [
                {
                  "if": { "required": ["op"], "properties": { "op": { "const": "open" } } },
                  "then": { "required": ["token_sha256"] }
                },
                {
                  "if": { "required": ["op"], "properties": { "op": { "const": "close" } } },
                  "then": { "not": { "required": ["token_sha256"] } }
                }
              ]
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "session-use" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["session_id", "grant_id", "action", "recorded_at", "debits"],
              "description": "Durable atomic per-use accounting entry for Bearer Sessions (SPEC-06 §5), recording simultaneous debits across session, own, and parent row accounts.",
              "properties": {
                "session_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "action": { "$ref": "common.schema.json#/$defs/ActionStr" },
                "recorded_at": { "$ref": "common.schema.json#/$defs/Uint53" },
                "debits": {
                  "type": "array",
                  "maxItems": 96,
                  "items": { "$ref": "#/$defs/JournalReservationLine" }
                }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "migration-applied" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["migration_id", "holder_name", "source_name", "inventory_sha256", "recorded_at"],
              "properties": {
                "migration_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "holder_name": { "$ref": "common.schema.json#/$defs/NameStr" },
                "source_name": { "$ref": "common.schema.json#/$defs/NameStr" },
                "inventory_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                "recorded_at": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "recovery" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["fenced_at", "prev_write_token", "new_write_token"],
              "properties": {
                "fenced_at": { "$ref": "common.schema.json#/$defs/Uint53" },
                "prev_write_token": { "$ref": "common.schema.json#/$defs/Uint53" },
                "new_write_token": { "$ref": "common.schema.json#/$defs/PositiveUint53" }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "boundary" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": ["block_height", "block_hash", "header_time"],
              "properties": {
                "block_height": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "block_hash": { "$ref": "common.schema.json#/$defs/Hex64" },
                "header_time": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "journal_id", "pos", "prev_commitment", "kind", "body"],
          "properties": {
            "type": { "const": "seallink-journal-entry/1" },
            "journal_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "pos": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "kind": { "const": "log-head" },
            "body": {
              "type": "object",
              "additionalProperties": false,
              "required": [
                "log_id", "role", "max_seq", "checkpoint_id", "checkpoint_object_id", "checkpoint_txid",
                "block_hash", "confirmed_height", "denials_root", "checkpoints_root", "terminal"
              ],
              "description": "Reorg-safe confirmed notary/release log head persisted strictly after confirmation depth >= required_depth and full issuer/log_id authentication.",
              "properties": {
                "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "role": { "type": "string", "enum": ["notary", "release"] },
                "max_seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "checkpoint_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "checkpoint_object_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                "checkpoint_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
                "block_hash": { "$ref": "common.schema.json#/$defs/Hex64" },
                "confirmed_height": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "denials_root": { "$ref": "common.schema.json#/$defs/Hex64" },
                "checkpoints_root": { "$ref": "common.schema.json#/$defs/Hex64" },
                "terminal": { "type": "boolean" },
                "next_log_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
                "next_log_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" }
              },
              "dependentRequired": {
                "next_log_outpoint": ["next_log_policy"],
                "next_log_policy": ["next_log_outpoint"]
              },
              "allOf": [
                {
                  "if": { "required": ["terminal"], "properties": { "terminal": { "const": false } } },
                  "then": { "required": ["next_log_outpoint", "next_log_policy"] },
                  "else": { "not": { "anyOf": [{ "required": ["next_log_outpoint"] }, { "required": ["next_log_policy"] }] } }
                }
              ]
            }
          }
        }
      ]
    },
    "MigrationInventory": {
      "type": "object",
      "additionalProperties": false,
      "required": ["migration_id", "holder_name", "service_type", "items"],
      "description": "Strict allowlist portable export inventory committed by MigrationManifest.inventory_sha256 = SHA256(JCS(inventory)). No private keys, seeds, tokens, or live bearer secrets may appear.",
      "properties": {
        "migration_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "holder_name": { "$ref": "common.schema.json#/$defs/NameStr" },
        "service_type": { "$ref": "common.schema.json#/$defs/ServiceTypeStr" },
        "items": {
          "type": "array",
          "maxItems": 4096,
          "items": {
            "type": "object",
            "additionalProperties": false,
            "required": ["path", "sha256", "size_bytes", "media_type"],
            "properties": {
              "path": { "type": "string", "minLength": 1, "maxLength": 512, "not": { "pattern": "(^|/)\\.\\.(/|$)|\n" } },
              "sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
              "size_bytes": { "$ref": "common.schema.json#/$defs/Uint64Str" },
              "media_type": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } }
            }
          }
        }
      }
    },
    "MigrationExportBundle": {
      "type": "object",
      "additionalProperties": false,
      "required": ["inventory", "source_journal_pos", "source_journal_commitment"],
      "description": "Closed carrier schema for service migration export bundles (SPEC-07 §2). In stage mode only inventory and source journal coordinates are required; in activate mode a source-signed migration-fence Statement is MANDATORY and every listed predecessor_grant_seals[] MUST be verified spent on chain.",
      "properties": {
        "inventory": { "$ref": "#/$defs/MigrationInventory" },
        "source_journal_pos": { "$ref": "common.schema.json#/$defs/Uint53" },
        "source_journal_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
        "fencing_statement": { "$ref": "manifest.schema.json#/$defs/Statement" },
        "holder_assent": { "$ref": "contract.schema.json#/$defs/Assent" },
        "dest_accept_stmt": { "$ref": "manifest.schema.json#/$defs/Statement" }
      }
    },
    "MigrationManifest": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "migration_id", "holder", "service_type", "source_executor", "dest_executor", "journal_pos", "journal_commitment", "inventory_sha256", "outstanding_exposure", "issued_at"],
          "properties": {
            "type": { "const": "seallink-migration/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "migration_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "holder": { "$ref": "common.schema.json#/$defs/NamePin" },
            "service_type": { "$ref": "common.schema.json#/$defs/ServiceTypeStr" },
            "source_executor": { "$ref": "common.schema.json#/$defs/NamePin" },
            "dest_executor": { "$ref": "common.schema.json#/$defs/NamePin" },
            "journal_pos": { "$ref": "common.schema.json#/$defs/Uint53" },
            "journal_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
            "inventory_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "outstanding_exposure": { "type": "array", "maxItems": 64, "items": { "$ref": "common.schema.json#/$defs/Quota" } },
            "issued_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          }
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    }
  }
}
```

## Schema: `schemas/log.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/log.schema.json",
  "title": "SealLink v1.0 Release Records, Transparency/Denial Logs (0x14), Fixed-Depth-256 SMT & 4-Mode Fraud Proofs",
  "$defs": {
    "ArtifactIdentity": {
      "description": "Canonical artifact identity. target_id = target_sha256 = H_tag('seallink-artifact-id/1', JCS({'digest', 'scheme'})) strictly excluding params.",
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["scheme", "digest", "params"],
          "properties": {
            "scheme": { "const": "fsverity-sha256" },
            "digest": { "$ref": "common.schema.json#/$defs/Hex64" },
            "params": {
              "type": "object",
              "additionalProperties": false,
              "required": ["version", "hash_alg", "block_size", "salt_hex"],
              "properties": {
                "version": { "type": "integer", "const": 1, "x-seallink-refusal": "WIRE_INTEGER" },
                "hash_alg": { "const": "sha256" },
                "block_size": { "type": "integer", "const": 4096, "x-seallink-refusal": "WIRE_INTEGER" },
                "salt_hex": { "const": "" }
              }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["scheme", "digest"],
          "properties": {
            "scheme": { "type": "string", "enum": ["sha256", "oci-digest-sha256", "git-tree-sha256", "apple-cdhash-sha256"] },
            "digest": { "$ref": "common.schema.json#/$defs/Hex64" },
            "params": {
              "type": "object",
              "maxProperties": 16,
              "additionalProperties": { "type": "string", "maxLength": 512, "not": { "pattern": "\n" } }
            }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["scheme", "digest"],
          "properties": {
            "scheme": { "type": "string", "pattern": "^[a-z0-9-]+(\\.[a-z0-9-]+)+/[a-z0-9][a-z0-9._-]{0,63}$", "maxLength": 128, "not": { "pattern": "\n" } },
            "digest": { "$ref": "common.schema.json#/$defs/Hex64" },
            "params": {
              "type": "object",
              "maxProperties": 16,
              "additionalProperties": { "type": "string", "maxLength": 512, "not": { "pattern": "\n" } }
            }
          }
        }
      ]
    },
    "DenialKeyStr": {
      "type": "string",
      "pattern": "^(act|rel|target):[0-9a-f]{64}\\|\\*$",
      "maxLength": 80,
      "not": { "pattern": "\n" }
    },
    "LogRole": {
      "type": "string",
      "enum": ["notary", "release"]
    },
    "SmtProof": {
      "type": "object",
      "additionalProperties": false,
      "required": ["root", "key_str", "state", "bitmap_hex", "siblings"],
      "description": "Canonical Fixed-Depth-256 Logical Binary SMT proof (MSB-first bitmap_hex, bottom-up siblings ordered d=255..0, canonical sib != D[h-1] for every 1-bit).",
      "properties": {
        "root": { "$ref": "common.schema.json#/$defs/Hex64" },
        "key_str": { "$ref": "#/$defs/DenialKeyStr" },
        "state": { "type": "string", "enum": ["included", "absent"] },
        "value": { "$ref": "common.schema.json#/$defs/Hex64" },
        "bitmap_hex": { "$ref": "common.schema.json#/$defs/Hex64" },
        "siblings": {
          "type": "array",
          "maxItems": 256,
          "items": { "$ref": "common.schema.json#/$defs/Hex64" }
        }
      },
      "allOf": [
        {
          "if": { "required": ["state"], "properties": { "state": { "const": "included" } } },
          "then": { "required": ["value"] },
          "else": { "not": { "required": ["value"] } }
        }
      ]
    },
    "BatchMerkleProof": {
      "type": "object",
      "additionalProperties": false,
      "required": ["root", "leaf_digest", "steps"],
      "properties": {
        "root": { "$ref": "common.schema.json#/$defs/Hex64" },
        "leaf_digest": { "$ref": "common.schema.json#/$defs/Hex64" },
        "steps": {
          "type": "array",
          "maxItems": 16,
          "items": {
            "type": "object",
            "additionalProperties": false,
            "required": ["side", "hash"],
            "properties": {
              "side": { "type": "string", "enum": ["L", "R"] },
              "hash": { "$ref": "common.schema.json#/$defs/Hex64" }
            }
          }
        }
      }
    },
    "CheckpointsInclusionProof": {
      "type": "object",
      "additionalProperties": false,
      "required": ["leaf_index", "tree_size", "hashes"],
      "description": "RFC 9162 §2.1.3 audit path proving predecessor checkpoint leaf_index = seq_a - 1 inside cp_b.checkpoints_root (tree_size = seq_b - 1).",
      "properties": {
        "leaf_index": { "$ref": "common.schema.json#/$defs/Uint53" },
        "tree_size": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "hashes": {
          "type": "array",
          "maxItems": 64,
          "items": { "$ref": "common.schema.json#/$defs/Hex64" }
        }
      }
    },
    "ReleaseRecord": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "type", "network", "genesis", "issuer", "product_id", "version_str",
            "release_seq", "artifact_identity", "target_sha256", "lifecycle", "released_at"
          ],
          "properties": {
            "type": { "const": "seallink-release/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
            "product_id": { "type": "string", "pattern": "^[a-z0-9._-]+/[a-z0-9._-]+(/[a-z0-9._-]+)*$", "maxLength": 128, "not": { "pattern": "\n" } },
            "version_str": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
            "release_seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "artifact_identity": { "$ref": "#/$defs/ArtifactIdentity" },
            "target_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
            "lifecycle": { "type": "string", "enum": ["eternal", "log_tracked"] },
            "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "released_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          },
          "allOf": [
            {
              "if": { "required": ["lifecycle"], "properties": { "lifecycle": { "const": "log_tracked" } } },
              "then": { "required": ["log_id"] },
              "else": { "not": { "required": ["log_id"] } }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "LogCheckpoint": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "type", "network", "genesis", "role", "issuer", "log_id", "genesis_seal_outpoint", "seq",
            "prev_log_outpoint", "terminal", "batch_count", "cumulative_entries_count",
            "batch_root", "denials_delta_root", "denials_root", "checkpoints_root"
          ],
          "properties": {
            "type": { "const": "seallink-log-checkpoint/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "role": { "$ref": "#/$defs/LogRole" },
            "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
            "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "genesis_seal_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_checkpoint_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "predecessor_log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "predecessor_terminal_denials_root": { "$ref": "common.schema.json#/$defs/Hex64" },
            "prev_log_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "terminal": { "type": "boolean" },
            "next_log_vout": { "$ref": "common.schema.json#/$defs/Vout" },
            "next_log_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" },
            "batch_count": { "type": "integer", "minimum": 0, "maximum": 65536, "x-seallink-refusal": "WIRE_INTEGER" },
            "cumulative_entries_count": { "$ref": "common.schema.json#/$defs/Uint53" },
            "batch_root": { "$ref": "common.schema.json#/$defs/Hex64" },
            "denials_delta_root": { "$ref": "common.schema.json#/$defs/Hex64" },
            "denials_root": { "$ref": "common.schema.json#/$defs/Hex64" },
            "checkpoints_root": { "$ref": "common.schema.json#/$defs/Hex64" }
          },
          "dependentRequired": {
            "predecessor_log_id": ["predecessor_terminal_denials_root"],
            "predecessor_terminal_denials_root": ["predecessor_log_id"],
            "next_log_vout": ["next_log_policy"],
            "next_log_policy": ["next_log_vout"]
          },
          "allOf": [
            {
              "if": { "required": ["seq"], "properties": { "seq": { "type": "integer", "const": 1 } } },
              "then": { "not": { "required": ["prev_checkpoint_id"] } },
              "else": {
                "required": ["prev_checkpoint_id"],
                "not": { "anyOf": [{ "required": ["predecessor_log_id"] }, { "required": ["predecessor_terminal_denials_root"] }] }
              }
            },
            {
              "if": { "required": ["terminal"], "properties": { "terminal": { "const": false } } },
              "then": { "required": ["next_log_vout", "next_log_policy"] },
              "else": { "not": { "anyOf": [{ "required": ["next_log_vout"] }, { "required": ["next_log_policy"] }] } }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "LogRevocation": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "role", "issuer", "log_id", "denial_key", "state_seq", "reason_code", "issued_at"],
          "properties": {
            "type": { "const": "seallink-log-revocation/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "role": { "$ref": "#/$defs/LogRole" },
            "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
            "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "denial_key": { "$ref": "#/$defs/DenialKeyStr" },
            "state_seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
            "prev_record_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "reason_code": { "type": "string", "pattern": "^[a-z0-9._-]+$", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
            "issued_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          },
          "allOf": [
            {
              "if": { "required": ["state_seq"], "properties": { "state_seq": { "type": "integer", "const": 1 } } },
              "then": { "not": { "required": ["prev_record_id"] } },
              "else": { "required": ["prev_record_id"] }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "LogReinstatement": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "role", "issuer", "log_id", "denial_key", "state_seq", "prev_record_id", "reason_code", "issued_at"],
          "properties": {
            "type": { "const": "seallink-log-reinstatement/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "role": { "$ref": "#/$defs/LogRole" },
            "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
            "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "denial_key": { "$ref": "#/$defs/DenialKeyStr" },
            "state_seq": { "type": "integer", "minimum": 2, "maximum": 9007199254740991, "x-seallink-refusal": "WIRE_INTEGER" },
            "prev_record_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "reason_code": { "type": "string", "pattern": "^[a-z0-9._-]+$", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
            "issued_at": { "$ref": "common.schema.json#/$defs/Uint53" }
          }
        },
        "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
      }
    },
    "LogStateRecord": {
      "oneOf": [
        { "$ref": "#/$defs/LogRevocation" },
        { "$ref": "#/$defs/LogReinstatement" }
      ]
    },
    "StateRecordInclusion": {
      "type": "object",
      "additionalProperties": false,
      "required": ["checkpoint", "checkpoint_txid", "batch_proof"],
      "description": "Inclusion proof binding a historical LogStateRecord to its introduction checkpoint (h_intro), enabling deterministic signature checks across routine link.<role> key rotations.",
      "properties": {
        "checkpoint": { "$ref": "#/$defs/LogCheckpoint" },
        "checkpoint_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
        "batch_proof": { "$ref": "#/$defs/BatchMerkleProof" },
        "checkpoints_proof": { "$ref": "#/$defs/CheckpointsInclusionProof" }
      }
    },
    "LogFraudProof": {
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "role", "log_id", "genesis_seal_outpoint", "fraud_mode", "cp_a", "cp_b"],
          "properties": {
            "type": { "const": "seallink-log-fraud/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "role": { "$ref": "#/$defs/LogRole" },
            "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "genesis_seal_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "fraud_mode": { "const": "equivocation" },
            "cp_a": { "$ref": "#/$defs/LogCheckpoint" },
            "cp_b": { "$ref": "#/$defs/LogCheckpoint" },
            "cp_a_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
            "cp_b_txid": { "$ref": "common.schema.json#/$defs/Hex64" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "role", "log_id", "genesis_seal_outpoint", "fraud_mode", "cp_a", "cp_a_txid", "cp_b", "cp_b_txid", "revocation", "batch_proof", "smt_proof"],
          "properties": {
            "type": { "const": "seallink-log-fraud/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "role": { "$ref": "#/$defs/LogRole" },
            "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "genesis_seal_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "fraud_mode": { "const": "revocation_omission" },
            "cp_a": { "$ref": "#/$defs/LogCheckpoint" },
            "cp_a_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
            "cp_b": { "$ref": "#/$defs/LogCheckpoint" },
            "cp_b_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
            "revocation": { "$ref": "#/$defs/LogRevocation" },
            "batch_proof": { "$ref": "#/$defs/BatchMerkleProof" },
            "checkpoints_proof": { "$ref": "#/$defs/CheckpointsInclusionProof" },
            "smt_proof": { "$ref": "#/$defs/SmtProof" },
            "rec_b": { "$ref": "#/$defs/LogStateRecord" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "role", "log_id", "genesis_seal_outpoint", "fraud_mode", "cp_a", "cp_a_txid", "cp_b", "cp_b_txid", "checkpoints_proof", "rec_a", "smt_proof_a", "smt_proof_b"],
          "properties": {
            "type": { "const": "seallink-log-fraud/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "role": { "$ref": "#/$defs/LogRole" },
            "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "genesis_seal_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "fraud_mode": { "const": "illegal_reversion" },
            "cp_a": { "$ref": "#/$defs/LogCheckpoint" },
            "cp_a_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
            "cp_b": { "$ref": "#/$defs/LogCheckpoint" },
            "cp_b_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
            "checkpoints_proof": { "$ref": "#/$defs/CheckpointsInclusionProof" },
            "rec_a": { "$ref": "#/$defs/LogStateRecord" },
            "smt_proof_a": { "$ref": "#/$defs/SmtProof" },
            "smt_proof_b": { "$ref": "#/$defs/SmtProof" },
            "rec_b": { "$ref": "#/$defs/LogStateRecord" },
            "rec_b_inclusion": { "$ref": "#/$defs/StateRecordInclusion" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["type", "network", "genesis", "role", "log_id", "genesis_seal_outpoint", "fraud_mode", "cp_next", "cp_next_txid"],
          "properties": {
            "type": { "const": "seallink-log-fraud/1" },
            "network": { "$ref": "common.schema.json#/$defs/Network" },
            "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
            "role": { "$ref": "#/$defs/LogRole" },
            "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
            "genesis_seal_outpoint": { "$ref": "common.schema.json#/$defs/Outpoint" },
            "fraud_mode": { "const": "invalid_checkpoint_chain" },
            "cp_next": { "$ref": "#/$defs/LogCheckpoint" },
            "cp_next_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
            "cp_prev": { "$ref": "#/$defs/LogCheckpoint" },
            "cp_prev_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
            "peaks": {
              "type": "array",
              "maxItems": 64,
              "items": { "$ref": "common.schema.json#/$defs/Hex64" }
            }
          },
          "dependentRequired": {
            "cp_prev": ["cp_prev_txid", "peaks"],
            "cp_prev_txid": ["cp_prev", "peaks"],
            "peaks": ["cp_prev", "cp_prev_txid"]
          }
        }
      ]
    }
  }
}
```

## Schema: `schemas/manifest.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/manifest.schema.json",
  "title": "SealLink v1.0 Manifest, Sets & Statements",
  "type": "object",
  "additionalProperties": false,
  "required": ["type", "network", "owner", "seq"],
  "properties": {
    "type": { "const": "seallink-manifest/1" },
    "network": { "$ref": "common.schema.json#/$defs/Network" },
    "owner": { "$ref": "common.schema.json#/$defs/NameStr" },
    "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
    "sets": {
      "type": "object",
      "additionalProperties": false,
      "properties": {
        "card": { "$ref": "common.schema.json#/$defs/SetPin" },
        "certs": { "$ref": "common.schema.json#/$defs/SetPin" },
        "devices": { "$ref": "common.schema.json#/$defs/SetPin" },
        "members": { "$ref": "common.schema.json#/$defs/SetPin" }
      }
    },
    "service": {
      "type": "object",
      "additionalProperties": false,
      "required": ["service_type", "actions", "receipt_key", "endpoint"],
      "properties": {
        "service_type": { "$ref": "common.schema.json#/$defs/ServiceTypeStr" },
        "actions": {
          "type": "array",
          "minItems": 1,
          "maxItems": 256,
          "uniqueItems": true,
          "items": { "$ref": "common.schema.json#/$defs/ActionStr" }
        },
        "receipt_key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" },
        "endpoint": { "type": "string", "minLength": 1, "maxLength": 1024, "not": { "pattern": "\n" } },
        "tls_spki_sha256": { "$ref": "common.schema.json#/$defs/Hex64" }
      }
    },
    "providers": {
      "type": "array",
      "maxItems": 64,
      "items": {
        "type": "object",
        "additionalProperties": false,
        "required": ["service_type", "label", "provider"],
        "properties": {
          "service_type": { "$ref": "common.schema.json#/$defs/ServiceTypeStr" },
          "label": { "type": "string", "pattern": "^[a-z0-9][a-z0-9._-]{0,63}$", "not": { "pattern": "\n" } },
          "provider": { "$ref": "common.schema.json#/$defs/NamePin" },
          "transport_key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
        }
      }
    },
    "auth_key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" },
    "auth_seal": { "$ref": "common.schema.json#/$defs/Seal" },
    "role_policies": {
      "type": "object",
      "additionalProperties": false,
      "description": "Optional preimages for on-chain link.<role>.p threshold pins. Zero authority unless SHA256(JCS(policy)) equals the confirmed on-chain link.<role>.p hash.",
      "properties": {
        "grant": { "$ref": "common.schema.json#/$defs/ThresholdPolicy" },
        "cred": { "$ref": "common.schema.json#/$defs/ThresholdPolicy" },
        "notary": { "$ref": "common.schema.json#/$defs/ThresholdPolicy" },
        "release": { "$ref": "common.schema.json#/$defs/ThresholdPolicy" }
      }
    },
    "notary": {
      "type": "object",
      "additionalProperties": false,
      "required": ["notary_log"],
      "properties": {
        "policy_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "notary_log": { "$ref": "#/$defs/LogBindingSpec" },
        "mirror_endpoints": {
          "type": "array",
          "maxItems": 16,
          "items": { "$ref": "#/$defs/MirrorEndpoint" }
        }
      }
    },
    "release": {
      "type": "object",
      "additionalProperties": false,
      "required": ["allowed_product_prefixes"],
      "properties": {
        "allowed_product_prefixes": {
          "type": "array",
          "minItems": 1,
          "maxItems": 64,
          "uniqueItems": true,
          "items": { "type": "string", "minLength": 2, "maxLength": 128, "pattern": "^[a-z0-9._-]+(/[a-z0-9._-]+)*/$", "not": { "pattern": "\n" } }
        },
        "release_log": { "$ref": "#/$defs/LogBindingSpec" },
        "mirror_endpoints": {
          "type": "array",
          "maxItems": 16,
          "items": { "$ref": "#/$defs/MirrorEndpoint" }
        }
      }
    }
  },
  "dependentRequired": {
    "auth_key": ["auth_seal"],
    "auth_seal": ["auth_key"]
  },
  "$defs": {
    "LogBindingSpec": {
      "type": "object",
      "additionalProperties": false,
      "required": ["log_id", "genesis_seal", "heartbeat_max_blocks"],
      "properties": {
        "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "genesis_seal": { "$ref": "common.schema.json#/$defs/Seal" },
        "heartbeat_max_blocks": { "type": "integer", "minimum": 1, "maximum": 52560, "x-seallink-refusal": "WIRE_INTEGER" },
        "predecessor_logs": {
          "type": "array",
          "maxItems": 16,
          "uniqueItems": true,
          "items": { "$ref": "common.schema.json#/$defs/Hex64" }
        }
      }
    },
    "MirrorEndpoint": {
      "type": "object",
      "additionalProperties": false,
      "required": ["url"],
      "properties": {
        "url": { "type": "string", "minLength": 8, "maxLength": 512, "pattern": "^https://[^\\r\\n\u2028\u2029]+$", "not": { "pattern": "\n" } },
        "tls_spki_sha256": { "$ref": "common.schema.json#/$defs/Hex64" }
      }
    },
    "DeviceList": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "network", "owner", "seq", "devices"],
      "properties": {
        "type": { "const": "seallink-device-list/1" },
        "network": { "$ref": "common.schema.json#/$defs/Network" },
        "owner": { "$ref": "common.schema.json#/$defs/NameStr" },
        "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "devices": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "items": {
            "oneOf": [
              {
                "type": "object",
                "additionalProperties": false,
                "required": ["label", "alg", "key", "presence", "ceiling", "seal"],
                "properties": {
                  "label": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
                  "alg": { "const": "bip340" },
                  "key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" },
                  "presence": { "type": "boolean" },
                  "ceiling": { "type": "integer", "enum": [0, 1, 2] },
                  "seal": { "$ref": "common.schema.json#/$defs/Seal" }
                }
              },
              {
                "type": "object",
                "additionalProperties": false,
                "required": ["label", "alg", "key", "presence", "ceiling", "seal"],
                "properties": {
                  "label": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
                  "alg": { "const": "p256" },
                  "key": { "$ref": "common.schema.json#/$defs/CompressedPubkey66" },
                  "presence": { "type": "boolean" },
                  "ceiling": { "type": "integer", "enum": [0, 1, 2] },
                  "seal": { "$ref": "common.schema.json#/$defs/Seal" }
                }
              },
              {
                "type": "object",
                "additionalProperties": false,
                "required": ["label", "alg", "key", "presence", "ceiling", "seal"],
                "properties": {
                  "label": { "type": "string", "minLength": 1, "maxLength": 64, "not": { "pattern": "\n" } },
                  "alg": { "const": "ed25519" },
                  "key": { "$ref": "common.schema.json#/$defs/Ed25519Pubkey64" },
                  "presence": { "type": "boolean" },
                  "ceiling": { "type": "integer", "enum": [0, 1, 2] },
                  "seal": { "$ref": "common.schema.json#/$defs/Seal" }
                }
              }
            ]
          }
        }
      }
    },
    "MembersList": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "network", "owner", "seq", "entries"],
      "properties": {
        "type": { "const": "seallink-members-list/1" },
        "network": { "$ref": "common.schema.json#/$defs/Network" },
        "owner": { "$ref": "common.schema.json#/$defs/NameStr" },
        "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "entries": {
          "type": "array",
          "maxItems": 1024,
          "items": {
            "type": "object",
            "additionalProperties": false,
            "required": ["name", "registration", "owner_policy", "seal"],
            "properties": {
              "name": { "$ref": "common.schema.json#/$defs/NameStr" },
              "registration": { "$ref": "common.schema.json#/$defs/Outpoint" },
              "owner_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" },
              "seal": { "$ref": "common.schema.json#/$defs/Seal" }
            }
          }
        }
      }
    },
    "CertSetHead": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "network", "issuer_name", "seq", "count", "set_sha256"],
      "description": "Manifest-pinned head committing set_sha256 = SHA256(JCS(sorted_statement_content_addrs[])) over the actor's complete active statement set.",
      "properties": {
        "type": { "const": "seallink-certset-head/1" },
        "network": { "$ref": "common.schema.json#/$defs/Network" },
        "issuer_name": { "$ref": "common.schema.json#/$defs/NameStr" },
        "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "count": { "$ref": "common.schema.json#/$defs/Uint53" },
        "set_sha256": { "$ref": "common.schema.json#/$defs/Hex64" }
      }
    },
    "Statement": {
      "type": "object",
      "additionalProperties": false,
      "required": ["payload", "signatures"],
      "properties": {
        "payload": {
          "oneOf": [
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "issuer", "statement_kind", "subject", "seq", "not_before", "not_after", "body_sha256"],
              "properties": {
                "type": { "const": "seallink-statement/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "issuer": { "$ref": "common.schema.json#/$defs/NamePin" },
                "statement_kind": { "const": "config-section" },
                "subject": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["host_id", "section"],
                  "properties": {
                    "host_id": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
                    "section": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } }
                  }
                },
                "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "not_before": { "$ref": "common.schema.json#/$defs/Uint53" },
                "not_after": { "$ref": "common.schema.json#/$defs/Uint53" },
                "body_sha256": { "$ref": "common.schema.json#/$defs/Hex64" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "issuer", "statement_kind", "subject", "seq", "not_before", "not_after"],
              "properties": {
                "type": { "const": "seallink-statement/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "issuer": { "$ref": "common.schema.json#/$defs/NamePin" },
                "statement_kind": { "const": "transport-binding" },
                "subject": {
                  "oneOf": [
                    {
                      "type": "object",
                      "additionalProperties": false,
                      "required": ["transport", "endpoint", "key_alg", "key_hex"],
                      "properties": {
                        "transport": { "type": "string", "enum": ["https-tls-spki", "nostr", "matrix", "xmpp", "ssh"] },
                        "endpoint": { "type": "string", "minLength": 1, "maxLength": 512, "not": { "pattern": "\n" } },
                        "key_alg": { "type": "string", "enum": ["sha256-spki", "bip340", "ed25519"] },
                        "key_hex": { "$ref": "common.schema.json#/$defs/Hex64" }
                      }
                    },
                    {
                      "type": "object",
                      "additionalProperties": false,
                      "required": ["transport", "endpoint", "key_alg", "key_hex"],
                      "properties": {
                        "transport": { "type": "string", "enum": ["https-tls-spki", "nostr", "matrix", "xmpp", "ssh"] },
                        "endpoint": { "type": "string", "minLength": 1, "maxLength": 512, "not": { "pattern": "\n" } },
                        "key_alg": { "const": "p256" },
                        "key_hex": { "$ref": "common.schema.json#/$defs/CompressedPubkey66" }
                      }
                    }
                  ]
                },
                "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "not_before": { "$ref": "common.schema.json#/$defs/Uint53" },
                "not_after": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "issuer", "statement_kind", "subject", "seq", "not_before", "not_after"],
              "properties": {
                "type": { "const": "seallink-statement/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "issuer": { "$ref": "common.schema.json#/$defs/NamePin" },
                "statement_kind": { "const": "root-rotate" },
                "subject": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["host_id", "new_role_policy"],
                  "properties": {
                    "host_id": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
                    "new_role_policy": { "$ref": "common.schema.json#/$defs/ThresholdPolicy" }
                  }
                },
                "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "not_before": { "$ref": "common.schema.json#/$defs/Uint53" },
                "not_after": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "issuer", "statement_kind", "subject", "seq", "not_before", "not_after"],
              "properties": {
                "type": { "const": "seallink-statement/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "issuer": { "$ref": "common.schema.json#/$defs/NamePin" },
                "statement_kind": { "const": "root-cancel" },
                "subject": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["host_id", "override_id"],
                  "properties": {
                    "host_id": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
                    "override_id": { "$ref": "common.schema.json#/$defs/Hex64" }
                  }
                },
                "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "not_before": { "$ref": "common.schema.json#/$defs/Uint53" },
                "not_after": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "issuer", "statement_kind", "subject", "seq", "not_before", "not_after"],
              "properties": {
                "type": { "const": "seallink-statement/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "issuer": { "$ref": "common.schema.json#/$defs/NamePin" },
                "statement_kind": { "const": "migration-accept" },
                "subject": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["migration_id", "holder", "source_executor", "inventory_sha256"],
                  "properties": {
                    "migration_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "holder": { "$ref": "common.schema.json#/$defs/NamePin" },
                    "source_executor": { "$ref": "common.schema.json#/$defs/NamePin" },
                    "inventory_sha256": { "$ref": "common.schema.json#/$defs/Hex64" }
                  }
                },
                "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "not_before": { "$ref": "common.schema.json#/$defs/Uint53" },
                "not_after": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["type", "network", "genesis", "issuer", "statement_kind", "subject", "seq", "not_before", "not_after"],
              "properties": {
                "type": { "const": "seallink-statement/1" },
                "network": { "$ref": "common.schema.json#/$defs/Network" },
                "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
                "issuer": { "$ref": "common.schema.json#/$defs/NamePin" },
                "statement_kind": { "const": "migration-fence" },
                "subject": {
                  "type": "object",
                  "additionalProperties": false,
                  "required": ["migration_id", "holder", "dest_executor", "source_journal_pos", "source_journal_commitment", "inventory_sha256", "predecessor_grant_seals"],
                  "properties": {
                    "migration_id": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "holder": { "$ref": "common.schema.json#/$defs/NamePin" },
                    "dest_executor": { "$ref": "common.schema.json#/$defs/NamePin" },
                    "source_journal_pos": { "$ref": "common.schema.json#/$defs/Uint53" },
                    "source_journal_commitment": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "inventory_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
                    "predecessor_grant_seals": {
                      "type": "array",
                      "maxItems": 256,
                      "items": { "$ref": "common.schema.json#/$defs/Seal" }
                    }
                  }
                },
                "seq": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
                "not_before": { "$ref": "common.schema.json#/$defs/Uint53" },
                "not_after": { "$ref": "common.schema.json#/$defs/Uint53" }
              }
            }
          ]
        },
        "signatures": { "$ref": "common.schema.json#/$defs/DeviceSignatureSet" }
      }
    }
  }
}
```

## Schema: `schemas/name-value.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/name-value.schema.json",
  "title": "SealLink v1.0 Ledger Name Value (520-Byte Budget)",
  "description": "Formal schema for SealLink-recognized top-level members in a Namecoin name value. Unknown owner-defined top-level members are permitted and ignored by SealLink readers (SL-IDEN-002), while all 71 Unicode simple case-fold aliases of link, m, and nostr are explicitly forbidden (WIRE_DUPLICATE).",
  "type": "object",
  "additionalProperties": true,
  "propertyNames": {
    "not": {
      "enum": [
        "LINK", "LINk", "LIN\u212a", "LInK", "LInk", "LIn\u212a", "LiNK", "LiNk", "LiN\u212a", "LinK", "Link", "Lin\u212a",
        "M",
        "NOSTR", "NOSTr", "NOStR", "NOStr", "NOsTR", "NOsTr", "NOstR", "NOstr", "NO\u017fTR", "NO\u017fTr", "NO\u017ftR", "NO\u017ftr",
        "NoSTR", "NoSTr", "NoStR", "NoStr", "NosTR", "NosTr", "NostR", "Nostr", "No\u017fTR", "No\u017fTr", "No\u017ftR", "No\u017ftr",
        "lINK", "lINk", "lIN\u212a", "lInK", "lInk", "lIn\u212a", "liNK", "liNk", "liN\u212a", "linK", "lin\u212a",
        "nOSTR", "nOSTr", "nOStR", "nOStr", "nOsTR", "nOsTr", "nOstR", "nOstr", "nO\u017fTR", "nO\u017fTr", "nO\u017ftR", "nO\u017ftr",
        "noSTR", "noSTr", "noStR", "noStr", "nosTR", "nosTr", "nostR", "no\u017fTR", "no\u017fTr", "no\u017ftR", "no\u017ftr"
      ]
    },
    "x-seallink-refusal": "WIRE_DUPLICATE"
  },
  "properties": {
    "link": {
      "type": "object",
      "additionalProperties": false,
      "minProperties": 1,
      "properties": {
        "grant": { "$ref": "#/$defs/RoleKeyOrPolicyPin" },
        "cred": { "$ref": "#/$defs/RoleKeyOrPolicyPin" },
        "notary": { "$ref": "#/$defs/RoleKeyOrPolicyPin" },
        "release": { "$ref": "#/$defs/RoleKeyOrPolicyPin" },
        "origin": { "$ref": "common.schema.json#/$defs/Hex64" }
      }
    },
    "m": {
      "type": "object",
      "additionalProperties": false,
      "required": ["h", "s"],
      "properties": {
        "h": { "$ref": "common.schema.json#/$defs/Hex64" },
        "s": { "$ref": "common.schema.json#/$defs/PositiveUint53" }
      }
    },
    "nostr": {
      "oneOf": [
        { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["names"],
          "properties": {
            "names": {
              "type": "object",
              "required": ["_"],
              "properties": {
                "_": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
              },
              "additionalProperties": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" }
            },
            "relays": {
              "type": "object",
              "additionalProperties": {
                "type": "array",
                "maxItems": 16,
                "items": { "$ref": "common.schema.json#/$defs/RelayUri" }
              }
            }
          }
        }
      ]
    }
  },
  "$defs": {
    "RoleKeyOrPolicyPin": {
      "oneOf": [
        { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["p"],
          "properties": {
            "p": {
              "$ref": "common.schema.json#/$defs/Hex64",
              "description": "SHA-256 of canonical JCS ThresholdPolicy (BIP-340 m-of-n, alg omitted). Any change to the role policy requires an owner-authored ledger update."
            }
          }
        }
      ]
    }
  }
}
```

## Schema: `schemas/origin.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/origin.schema.json",
  "title": "SealLink v1.0 Origin Certificate (Birth, Materialization, Incorporation)",
  "type": "object",
  "additionalProperties": false,
  "required": ["payload", "signatures"],
  "properties": {
    "payload": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "type", "network", "genesis", "origin_class", "issuer", "request_sha256",
        "subject_initial_key", "binding_seal", "status_seal", "claims", "name_recovery"
      ],
      "properties": {
        "type": { "const": "seallink-origin/1" },
        "network": { "$ref": "common.schema.json#/$defs/Network" },
        "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
        "origin_class": { "type": "string", "enum": ["person", "agent", "organization"] },
        "issuer": { "$ref": "common.schema.json#/$defs/RoleIssuerPin" },
        "request_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "subject_initial_key": { "$ref": "common.schema.json#/$defs/XOnlyPubkey64" },
        "binding_seal": { "$ref": "common.schema.json#/$defs/Seal" },
        "status_seal": {
          "$ref": "common.schema.json#/$defs/Seal",
          "description": "Authenticated status spine UTXO; while unspent, proves neither seallink-capacity/1 nor seallink-end/1 has occurred."
        },
        "claims": {
          "type": "object",
          "additionalProperties": false,
          "required": ["intended_name", "intended_owner_policy"],
          "properties": {
            "intended_name": { "$ref": "common.schema.json#/$defs/NameStr" },
            "intended_owner_policy": { "$ref": "common.schema.json#/$defs/ScriptPolicy" },
            "majority_commitment": {
              "$ref": "common.schema.json#/$defs/Hex64",
              "description": "Salted selective-disclosure commitment H_tag('seallink-clause/1', salt_32B || JCS({majority_unix: T})) with an independent 32-byte CSPRNG salt. Mandatory for minor person origins; off-chain disclosure MUST accompany guardianship verification."
            },
            "config_sha256": { "$ref": "common.schema.json#/$defs/Hex64" }
          }
        },
        "guardian_policy": {
          "type": "object",
          "additionalProperties": false,
          "required": ["revision", "revision_size", "disposer_pk", "arbiter_pk", "challenger_pk", "roster_seal", "appointment_delay_blocks", "quorums", "slots"],
          "properties": {
            "revision": { "type": "integer", "const": 1 },
            "revision_size": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
            "disposer_pk": {
              "$ref": "common.schema.json#/$defs/BranchKeySpec",
              "description": "Disposer ECDSA key or native P2WSH m-of-n multisig (2<=n<=5) for both_of_2/either_of_2/guardian_slot_pending seals."
            },
            "arbiter_pk": {
              "$ref": "common.schema.json#/$defs/BranchKeySpec",
              "description": "Independent arbiter ECDSA key or native P2WSH m-of-n multisig (2<=n<=5) for both_of_2 vacant/roster seals (MUST differ from disposer_pk)."
            },
            "challenger_pk": {
              "$ref": "common.schema.json#/$defs/BranchKeySpec",
              "description": "Designated pre-activation challenger ECDSA key or native P2WSH m-of-n multisig (2<=n<=5) checked against guardian_slot_pending.keys.challenger."
            },
            "roster_seal": {
              "$ref": "common.schema.json#/$defs/Seal",
              "description": "both_of_2(disposer_pk, arbiter_pk) seal spent with action 0x0f to advance guardianship revision."
            },
            "appointment_delay_blocks": { "type": "integer", "minimum": 1, "maximum": 52560, "x-seallink-refusal": "WIRE_INTEGER" },
            "quorums": { "$ref": "common.schema.json#/$defs/QuorumMap" },
            "slots": {
              "type": "array",
              "minItems": 1,
              "maxItems": 32,
              "items": {
                "type": "object",
                "additionalProperties": false,
                "required": ["slot", "initial_guardian_commitment", "vacant_utxo"],
                "properties": {
                  "slot": { "type": "integer", "minimum": 1, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
                  "initial_guardian_commitment": {
                    "$ref": "common.schema.json#/$defs/Hex64",
                    "description": "Salted selective-disclosure commitment H_tag('seallink-clause/1', salt_i || JCS(initial_guardian_NamePin)) using an independent 32-byte CSPRNG salt."
                  },
                  "vacant_utxo": { "$ref": "common.schema.json#/$defs/Outpoint" }
                }
              }
            }
          }
        },
        "capacity_authority": { "$ref": "common.schema.json#/$defs/NamePin" },
        "end_authority": {
          "$ref": "common.schema.json#/$defs/NamePin",
          "description": "Optional designated authority for seallink-end/1 (defaults to origin.issuer when omitted)."
        },
        "name_recovery": {
          "oneOf": [
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["mode"],
              "properties": { "mode": { "const": "none" } }
            },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["mode", "disposer_pk", "arbiter_pk", "delay_blocks", "recovery_seal"],
              "properties": {
                "mode": { "const": "dual_party_delayed" },
                "disposer_pk": { "$ref": "common.schema.json#/$defs/BranchKeySpec" },
                "arbiter_pk": { "$ref": "common.schema.json#/$defs/BranchKeySpec" },
                "delay_blocks": { "type": "integer", "minimum": 144, "maximum": 52560, "x-seallink-refusal": "WIRE_INTEGER" },
                "recovery_seal": { "$ref": "common.schema.json#/$defs/Seal" }
              }
            }
          ]
        }
      },
      "allOf": [
        {
          "if": { "required": ["origin_class"], "properties": { "origin_class": { "const": "organization" } } },
          "then": { "not": { "required": ["guardian_policy"] } }
        },
        {
          "if": { "required": ["origin_class"], "properties": { "origin_class": { "enum": ["agent", "organization"] } } },
          "then": { "properties": { "claims": { "not": { "required": ["majority_commitment"] } } } }
        },
        {
          "if": { "required": ["origin_class", "guardian_policy"], "properties": { "origin_class": { "const": "person" } } },
          "then": { "properties": { "claims": { "required": ["majority_commitment"] } } }
        },
        {
          "if": { "required": ["guardian_policy"] },
          "then": {
            "properties": {
              "name_recovery": {
                "required": ["mode"],
                "properties": { "mode": { "const": "dual_party_delayed" } }
              }
            }
          }
        }
      ]
    },
    "signatures": { "$ref": "common.schema.json#/$defs/SignatureSet" }
  }
}
```

## Schema: `schemas/profile-agent.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/profile-agent.schema.json",
  "title": "SealLink PROFILE-agent-v1 Action Arguments and Result Schemas",
  "$defs": {
    "NormalizedResourcePath": {
      "type": "string",
      "minLength": 1,
      "maxLength": 512,
      "pattern": "^/([^/\\r\\n]+(/[^/\\r\\n]+)*)?/?$",
      "not": { "pattern": "(^|/)\\.\\.?(/|$)|\n" },
      "description": "Canonical slash-rooted path forbidding '.' and '..' path traversal segments."
    },
    "AuthorityFrame": {
      "type": "object",
      "additionalProperties": false,
      "required": ["origin_id", "subject_ward_name", "revision", "grant_id", "invocation_id", "channel", "message_sha256", "verified_slots", "verified_guardians", "recorded_at"],
      "description": "Canonical read-only Authority Frame delivered by the Session Host to a ward agent; AgentGuardianMessageResult.frame_sha256 MUST equal SHA256(JCS(AuthorityFrame)).",
      "properties": {
        "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "subject_ward_name": { "$ref": "common.schema.json#/$defs/NameStr" },
        "revision": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "grant_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "invocation_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "channel": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
        "message_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "verified_slots": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "uniqueItems": true,
          "items": { "type": "integer", "minimum": 1, "maximum": 32 }
        },
        "verified_guardians": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "items": { "$ref": "common.schema.json#/$defs/NameStr" }
        },
        "recorded_at": { "$ref": "common.schema.json#/$defs/Uint53" }
      }
    },
    "AgentBriefArgs": {
      "type": "object",
      "additionalProperties": false,
      "required": ["task_id", "brief_sha256", "max_duration_sec"],
      "properties": {
        "task_id": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
        "brief_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "max_duration_sec": { "$ref": "common.schema.json#/$defs/Uint64Str" },
        "artifact_channel": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } }
      }
    },
    "AgentBriefResult": {
      "type": "object",
      "additionalProperties": false,
      "required": ["task_id", "status", "output_sha256", "completed_at"],
      "properties": {
        "task_id": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
        "status": { "type": "string", "enum": ["completed", "stopped", "failed"] },
        "output_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "completed_at": { "$ref": "common.schema.json#/$defs/Uint53" }
      }
    },
    "AgentToolArgs": {
      "type": "object",
      "additionalProperties": false,
      "required": ["tool_name", "input_sha256", "max_output_bytes"],
      "properties": {
        "tool_name": { "type": "string", "pattern": "^[a-z0-9._-]+$", "maxLength": 128, "not": { "pattern": "\n" } },
        "input_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "resource_path": { "$ref": "#/$defs/NormalizedResourcePath" },
        "max_output_bytes": { "$ref": "common.schema.json#/$defs/Uint64Str" },
        "max_tokens": { "$ref": "common.schema.json#/$defs/Uint64Str" },
        "max_cost": { "$ref": "common.schema.json#/$defs/Uint64Str" }
      }
    },
    "AgentToolResult": {
      "type": "object",
      "additionalProperties": false,
      "required": ["tool_name", "exit_code", "output_sha256", "output_bytes"],
      "properties": {
        "tool_name": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
        "exit_code": { "$ref": "common.schema.json#/$defs/Uint53" },
        "output_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "output_bytes": { "$ref": "common.schema.json#/$defs/Uint64Str" }
      }
    },
    "AgentSessionArgs": {
      "type": "object",
      "additionalProperties": false,
      "required": ["op", "session_slot", "config_sha256"],
      "properties": {
        "op": { "type": "string", "enum": ["start", "checkpoint", "halt"] },
        "session_slot": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
        "config_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "max_wall_sec": { "$ref": "common.schema.json#/$defs/Uint64Str" }
      }
    },
    "AgentSessionResult": {
      "type": "object",
      "additionalProperties": false,
      "required": ["session_slot", "state", "config_sha256", "recorded_at"],
      "properties": {
        "session_slot": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
        "state": { "type": "string", "enum": ["running", "checkpointed", "halted"] },
        "config_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "recorded_at": { "$ref": "common.schema.json#/$defs/Uint53" }
      }
    },
    "AgentGuardianMessageArgs": {
      "type": "object",
      "additionalProperties": false,
      "required": ["origin_id", "subject_ward_name", "revision", "message_sha256", "channel", "delivery_mode"],
      "properties": {
        "origin_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "subject_ward_name": { "$ref": "common.schema.json#/$defs/NameStr" },
        "revision": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "message_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "channel": { "type": "string", "minLength": 1, "maxLength": 128, "not": { "pattern": "\n" } },
        "delivery_mode": {
          "type": "string",
          "enum": ["strict_drop", "untrusted_fallback"],
          "description": "strict_drop is the normative default for ward agents: unauthenticated messages are dropped before entering the model context."
        }
      }
    },
    "AgentGuardianMessageResult": {
      "type": "object",
      "additionalProperties": false,
      "required": ["delivered", "frame_sha256", "message_sha256", "verified_slots", "verified_guardians", "recorded_at"],
      "properties": {
        "delivered": { "type": "boolean" },
        "frame_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "message_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "verified_slots": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "uniqueItems": true,
          "items": { "type": "integer", "minimum": 1, "maximum": 32 }
        },
        "verified_guardians": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "items": { "$ref": "common.schema.json#/$defs/NameStr" }
        },
        "recorded_at": { "$ref": "common.schema.json#/$defs/Uint53" }
      }
    }
  }
}
```

## Schema: `schemas/profile-artifact.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/profile-artifact.schema.json",
  "title": "SealLink v1.0 PROFILE-artifact-v1: Artifact Tickets, Tier-2 SPV SegWitNameUpdateProof, AuxPoW & Gatekeeper Policy",
  "$defs": {
    "AuxPowProof": {
      "type": "object",
      "additionalProperties": false,
      "required": ["parent_header_hex", "parent_coinbase_hex", "coinbase_branch", "chain_branch", "chain_merkle_nonce", "chain_merkle_size"],
      "properties": {
        "parent_header_hex": { "type": "string", "pattern": "^[0-9a-f]{160}$", "not": { "pattern": "\n" } },
        "parent_coinbase_hex": { "type": "string", "pattern": "^([0-9a-f]{2})+$", "minLength": 120, "maxLength": 200000, "not": { "pattern": "\n" } },
        "coinbase_branch": {
          "type": "array",
          "maxItems": 32,
          "items": { "$ref": "common.schema.json#/$defs/Hex64" }
        },
        "chain_branch": {
          "type": "array",
          "maxItems": 30,
          "items": { "$ref": "common.schema.json#/$defs/Hex64" }
        },
        "chain_merkle_nonce": { "type": "integer", "minimum": 0, "maximum": 4294967295, "x-seallink-refusal": "WIRE_INTEGER" },
        "chain_merkle_size": { "type": "integer", "minimum": 1, "maximum": 1073741824, "x-seallink-refusal": "WIRE_INTEGER" }
      }
    },
    "BlockHeaderProof": {
      "type": "object",
      "additionalProperties": false,
      "required": ["height", "header_hex"],
      "properties": {
        "height": { "$ref": "common.schema.json#/$defs/Uint53" },
        "header_hex": { "type": "string", "pattern": "^[0-9a-f]{160}$", "not": { "pattern": "\n" } },
        "auxpow": { "$ref": "#/$defs/AuxPowProof" },
        "epoch_start_time": {
          "$ref": "common.schema.json#/$defs/Uint53",
          "description": "Verified nTime of the Namecoin retarget ancestor block (H - 2017 when H - 1 >= nAuxpowStartHeight and H > 2016; H - 2016 otherwise) when H % 2016 == 0 and that ancestor is outside the supplied header segment."
        }
      }
    },
    "SegWitNameUpdateProof": {
      "type": "object",
      "additionalProperties": false,
      "required": [
        "block_height", "block_hash", "block_header_hex", "tx_index",
        "tx_hex", "prevout_tx_hex", "coinbase_tx_hex",
        "coinbase_merkle_branch", "txid_branch", "wtxid_branch", "wtxid_coinbase_branch"
      ],
      "description": "Consensus-exact Tier-2 SPV proof for a SegWit Namecoin OP_NAME_FIRSTUPDATE or OP_NAME_UPDATE with owner_policy.kind in {key, multisig} (all 7 P0-CONS-1 checks: non-64B, empty native SegWit scriptSig, coinbase index==0 & depth D_tree, BIP-141 last 6a24aa21a9ed commitment, wtxid[0]==00*32, stripped BIP-143 scriptCode with CompactSize prefix, strict BIP-66 DER + SIGHASH_ALL accepting high-S).",
      "properties": {
        "block_height": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "block_hash": { "$ref": "common.schema.json#/$defs/Hex64" },
        "block_header_hex": { "type": "string", "pattern": "^[0-9a-f]{160}$", "not": { "pattern": "\n" } },
        "tx_index": { "$ref": "common.schema.json#/$defs/PositiveUint53" },
        "tx_hex": { "type": "string", "pattern": "^([0-9a-f]{2})+$", "minLength": 120, "maxLength": 400000, "not": { "pattern": "\n" } },
        "prevout_tx_hex": { "type": "string", "pattern": "^([0-9a-f]{2})+$", "minLength": 120, "maxLength": 400000, "not": { "pattern": "\n" } },
        "coinbase_tx_hex": { "type": "string", "pattern": "^([0-9a-f]{2})+$", "minLength": 120, "maxLength": 400000, "not": { "pattern": "\n" } },
        "coinbase_merkle_branch": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "items": { "$ref": "common.schema.json#/$defs/Hex64" }
        },
        "txid_branch": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "items": { "$ref": "common.schema.json#/$defs/Hex64" }
        },
        "wtxid_branch": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "items": { "$ref": "common.schema.json#/$defs/Hex64" }
        },
        "wtxid_coinbase_branch": {
          "type": "array",
          "minItems": 1,
          "maxItems": 32,
          "items": { "$ref": "common.schema.json#/$defs/Hex64" }
        }
      }
    },
    "Tier2NameHistoryPage": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "network", "genesis", "name", "registration", "limit", "updates", "has_more"],
      "properties": {
        "type": { "const": "seallink-tier2-name-history/1" },
        "network": { "$ref": "common.schema.json#/$defs/Network" },
        "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
        "name": { "$ref": "common.schema.json#/$defs/NameStr" },
        "registration": { "$ref": "common.schema.json#/$defs/Outpoint" },
        "cursor_height": { "$ref": "common.schema.json#/$defs/Uint53" },
        "cursor_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
        "cursor_vout": { "$ref": "common.schema.json#/$defs/Vout" },
        "limit": { "type": "integer", "minimum": 1, "maximum": 64, "x-seallink-refusal": "WIRE_INTEGER" },
        "updates": {
          "type": "array",
          "maxItems": 64,
          "items": { "$ref": "#/$defs/SegWitNameUpdateProof" }
        },
        "has_more": { "type": "boolean" },
        "next_cursor": {
          "type": "object",
          "additionalProperties": false,
          "required": ["height", "txid", "vout"],
          "properties": {
            "height": { "$ref": "common.schema.json#/$defs/Uint53" },
            "txid": { "$ref": "common.schema.json#/$defs/Hex64" },
            "vout": { "$ref": "common.schema.json#/$defs/Vout" }
          }
        }
      },
      "dependentRequired": {
        "cursor_height": ["cursor_txid", "cursor_vout"],
        "cursor_txid": ["cursor_height", "cursor_vout"],
        "cursor_vout": ["cursor_height", "cursor_txid"]
      },
      "allOf": [
        {
          "if": { "required": ["has_more"], "properties": { "has_more": { "const": true } } },
          "then": { "required": ["next_cursor"] },
          "else": { "not": { "required": ["next_cursor"] } }
        }
      ]
    },
    "NotarizationTicketEntry": {
      "type": "object",
      "additionalProperties": false,
      "required": ["notary_act"],
      "properties": {
        "notary_act": { "$ref": "credential.schema.json#/$defs/NotaryAct" },
        "anchor_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
        "checkpoint": { "$ref": "log.schema.json#/$defs/LogCheckpoint" },
        "checkpoint_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
        "batch_proof": { "$ref": "log.schema.json#/$defs/BatchMerkleProof" },
        "head_checkpoint": { "$ref": "log.schema.json#/$defs/LogCheckpoint" },
        "head_checkpoint_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
        "checkpoints_proof": { "$ref": "log.schema.json#/$defs/CheckpointsInclusionProof" },
        "act_smt_proof": { "$ref": "log.schema.json#/$defs/SmtProof" },
        "target_smt_proof": { "$ref": "log.schema.json#/$defs/SmtProof" },
        "act_state_record": { "$ref": "log.schema.json#/$defs/LogStateRecord" },
        "act_state_inclusion": { "$ref": "log.schema.json#/$defs/StateRecordInclusion" },
        "target_state_record": { "$ref": "log.schema.json#/$defs/LogStateRecord" },
        "target_state_inclusion": { "$ref": "log.schema.json#/$defs/StateRecordInclusion" }
      }
    },
    "AbsentNotaryProof": {
      "type": "object",
      "additionalProperties": false,
      "required": ["log_id", "head_checkpoint", "head_checkpoint_txid", "target_smt_proof"],
      "properties": {
        "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "head_checkpoint": { "$ref": "log.schema.json#/$defs/LogCheckpoint" },
        "head_checkpoint_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
        "target_smt_proof": { "$ref": "log.schema.json#/$defs/SmtProof" },
        "target_state_record": { "$ref": "log.schema.json#/$defs/LogStateRecord" },
        "target_state_inclusion": { "$ref": "log.schema.json#/$defs/StateRecordInclusion" }
      }
    },
    "ArtifactTicket": {
      "type": "object",
      "additionalProperties": false,
      "required": ["type", "network", "genesis", "artifact_identity", "target_sha256", "notarizations"],
      "properties": {
        "type": { "const": "seallink-ticket/1" },
        "network": { "$ref": "common.schema.json#/$defs/Network" },
        "genesis": { "$ref": "common.schema.json#/$defs/Hex64" },
        "artifact_identity": { "$ref": "log.schema.json#/$defs/ArtifactIdentity" },
        "target_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "release": { "$ref": "log.schema.json#/$defs/ReleaseRecord" },
        "release_anchor_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
        "release_checkpoint": { "$ref": "log.schema.json#/$defs/LogCheckpoint" },
        "release_checkpoint_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
        "release_batch_proof": { "$ref": "log.schema.json#/$defs/BatchMerkleProof" },
        "release_head_checkpoint": { "$ref": "log.schema.json#/$defs/LogCheckpoint" },
        "release_head_checkpoint_txid": { "$ref": "common.schema.json#/$defs/Hex64" },
        "release_checkpoints_proof": { "$ref": "log.schema.json#/$defs/CheckpointsInclusionProof" },
        "release_smt_proof": { "$ref": "log.schema.json#/$defs/SmtProof" },
        "release_state_record": { "$ref": "log.schema.json#/$defs/LogStateRecord" },
        "release_state_inclusion": { "$ref": "log.schema.json#/$defs/StateRecordInclusion" },
        "notarizations": {
          "type": "array",
          "minItems": 0,
          "maxItems": 32,
          "items": { "$ref": "#/$defs/NotarizationTicketEntry" }
        },
        "absent_notary_proofs": {
          "type": "array",
          "maxItems": 32,
          "items": { "$ref": "#/$defs/AbsentNotaryProof" }
        }
      },
      "allOf": [
        {
          "if": { "required": ["notarizations"], "properties": { "notarizations": { "maxItems": 0 } } },
          "then": { "required": ["release"] }
        }
      ]
    },
    "GatekeeperPolicy": {
      "type": "object",
      "additionalProperties": false,
      "required": ["mode", "trusted_notaries", "quorum_m", "required_claims", "allow_reinstatement"],
      "properties": {
        "mode": { "type": "string", "enum": ["standard", "hardened"] },
        "trusted_notaries": {
          "type": "array",
          "maxItems": 32,
          "items": {
            "type": "object",
            "additionalProperties": false,
            "required": ["notary_pin"],
            "properties": {
              "notary_pin": { "$ref": "common.schema.json#/$defs/NamePin" },
              "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
              "heartbeat_max_blocks": { "type": "integer", "minimum": 1, "maximum": 52560, "x-seallink-refusal": "WIRE_INTEGER" }
            }
          }
        },
        "quorum_m": { "type": "integer", "minimum": 0, "maximum": 32, "x-seallink-refusal": "WIRE_INTEGER" },
        "required_claims": {
          "type": "array",
          "maxItems": 32,
          "uniqueItems": true,
          "items": { "type": "string", "pattern": "^[a-z0-9._-]+(/[a-z0-9._-]+)+$", "maxLength": 128, "not": { "pattern": "\n" } }
        },
        "trusted_release_issuers": {
          "type": "array",
          "maxItems": 32,
          "items": {
            "type": "object",
            "additionalProperties": false,
            "required": ["issuer_pin", "allowed_product_prefixes"],
            "properties": {
              "issuer_pin": { "$ref": "common.schema.json#/$defs/NamePin" },
              "allowed_product_prefixes": {
                "type": "array",
                "minItems": 1,
                "maxItems": 64,
                "items": { "type": "string", "minLength": 2, "maxLength": 128, "pattern": "^[a-z0-9._-]+(/[a-z0-9._-]+)*/$", "not": { "pattern": "\n" } }
              },
              "log_id": { "$ref": "common.schema.json#/$defs/Hex64" },
              "heartbeat_max_blocks": { "type": "integer", "minimum": 1, "maximum": 52560, "x-seallink-refusal": "WIRE_INTEGER" }
            }
          }
        },
        "require_release": { "type": "boolean" },
        "release_floor": {
          "type": "object",
          "additionalProperties": { "$ref": "common.schema.json#/$defs/PositiveUint53" }
        },
        "allow_reinstatement": { "type": "boolean" },
        "bootstrap_expires_at": { "$ref": "common.schema.json#/$defs/Uint53" }
      },
      "allOf": [
        {
          "if": { "required": ["mode"], "properties": { "mode": { "const": "hardened" } } },
          "then": { "not": { "required": ["bootstrap_expires_at"] } }
        },
        {
          "if": { "not": { "required": ["require_release"], "properties": { "require_release": { "const": true } } } },
          "then": {
            "properties": { "quorum_m": { "minimum": 1 } },
            "not": { "required": ["release_floor"] }
          }
        }
      ]
    }
  }
}
```

## Schema: `schemas/profile-mail.schema.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://seallink.org/releases/v1.0.0-draft.12/schemas/profile-mail.schema.json",
  "title": "SealLink PROFILE-mail-v1 Action Arguments and Result Schemas",
  "$defs": {
    "LowercaseDnsDomain": {
      "type": "string",
      "minLength": 3,
      "maxLength": 255,
      "pattern": "^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?(\\.[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?)+$",
      "not": { "pattern": "\n" }
    },
    "SingleAddrSpec": {
      "type": "string",
      "minLength": 5,
      "maxLength": 320,
      "pattern": "^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?(\\.[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?)+$",
      "not": { "pattern": "\n" }
    },
    "MailListArgs": {
      "type": "object",
      "additionalProperties": false,
      "required": ["folder", "page"],
      "properties": {
        "folder": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "sender_domain": { "$ref": "#/$defs/LowercaseDnsDomain" },
        "max_bytes": { "$ref": "common.schema.json#/$defs/Uint64Str" },
        "snapshot_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "page": { "$ref": "common.schema.json#/$defs/Uint53" }
      },
      "if": { "required": ["page"], "properties": { "page": { "type": "integer", "minimum": 1 } } },
      "then": { "required": ["snapshot_id"] }
    },
    "MailListResult": {
      "type": "object",
      "additionalProperties": false,
      "required": ["snapshot_id", "page", "has_more", "messages"],
      "properties": {
        "snapshot_id": { "$ref": "common.schema.json#/$defs/Hex64" },
        "page": { "$ref": "common.schema.json#/$defs/Uint53" },
        "has_more": { "type": "boolean" },
        "messages": {
          "type": "array",
          "maxItems": 200,
          "items": {
            "type": "object",
            "additionalProperties": false,
            "required": ["message_id", "folder", "sender_domain", "size_bytes", "received_at"],
            "properties": {
              "message_id": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
              "folder": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
              "sender_domain": { "$ref": "#/$defs/LowercaseDnsDomain" },
              "size_bytes": { "$ref": "common.schema.json#/$defs/Uint64Str" },
              "received_at": { "$ref": "common.schema.json#/$defs/Uint53" }
            }
          }
        }
      }
    },
    "MailReadArgs": {
      "type": "object",
      "additionalProperties": false,
      "required": ["folder", "message_id"],
      "properties": {
        "folder": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "message_id": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "sender_domain": { "$ref": "#/$defs/LowercaseDnsDomain" },
        "max_bytes": { "$ref": "common.schema.json#/$defs/Uint64Str" }
      }
    },
    "MailReadResult": {
      "type": "object",
      "additionalProperties": false,
      "required": ["message_id", "folder", "sender_domain", "size_bytes", "mime_sha256", "received_at"],
      "properties": {
        "message_id": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "folder": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "sender_domain": { "$ref": "#/$defs/LowercaseDnsDomain" },
        "size_bytes": { "$ref": "common.schema.json#/$defs/Uint64Str" },
        "mime_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "received_at": { "$ref": "common.schema.json#/$defs/Uint53" }
      }
    },
    "MailSendArgs": {
      "type": "object",
      "additionalProperties": false,
      "required": ["to", "subject", "body_sha256", "size_bytes"],
      "properties": {
        "to": { "$ref": "#/$defs/SingleAddrSpec" },
        "subject": { "type": "string", "minLength": 1, "maxLength": 512, "not": { "pattern": "\n" } },
        "body_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "size_bytes": { "$ref": "common.schema.json#/$defs/Uint64Str" }
      }
    },
    "MailSendResult": {
      "type": "object",
      "additionalProperties": false,
      "required": ["message_id", "body_sha256", "queued_at"],
      "properties": {
        "message_id": { "type": "string", "minLength": 1, "maxLength": 256, "not": { "pattern": "\n" } },
        "body_sha256": { "$ref": "common.schema.json#/$defs/Hex64" },
        "queued_at": { "$ref": "common.schema.json#/$defs/Uint53" }
      }
    }
  }
}
```

---

## 5. Executable Conformance Suites & Vector Matrices

### `CONF-001` — CONF-001: Executable Conformance Suite, Namecoin nc28.0 Regtest Traces, Custody Guide & Open Questions

- **Type:** `conformance` · **State:** `accepted` · **Support:** `supported` · **Depth:** `9` · **Revision:** `rev_7cxh5rylywr3qwx7exlraf5u3y`
- **Grounded On Premises:** `PROF-003`, `PROF-002`, `PROF-001`, `REG-001`

# SealLink Conformance Requirements

- **Version:** `1.0.0-draft.12`
- **Status:** `draft`
- **Normative Language:** [RFC2119], [RFC8174]

---

## 1. Conformance Roles

An implementation claiming conformance to SealLink v1.0 **MUST** declare which of the following roles it implements and MUST pass every required specification section, registry invariant, JSON Schema, and conformance vector listed for that role.

| Conformance Role | Required Specifications | Required Registries & Schemas | Required Vector Suites |
| --- | --- | --- | --- |
| **Core Wire Library** | `SPEC-00`, `SPEC-01` | `object-types.json`, `refusal-codes.json`, `constraints.json`, `actions.json`, all `schemas/*.schema.json` | `vectors/wire-jcs-and-hashes.json`, `vectors/constraints-and-schemas.json` |
| **Tier 1 Verifier** | Core Wire + `SPEC-02`, `SPEC-03` (§1–4), `SPEC-04`, `SPEC-05`, `SPEC-06` (§1–4, §6) | All `registry/*.json` and `schemas/*.schema.json` | All `vectors/*.json` (including `trace-01` through `trace-04`, `security-conformance.json`, and `refusal-coverage-matrix.json`) |
| **Effect Executor / Provider** | Tier 1 Verifier + `SPEC-07` (§1, §4), plus each supported `PROFILE-*.md` and any declared optional module below | All `registry/*.json`, `schemas/*.schema.json`, and owning `profile-*.schema.json` | All `vectors/*.json` plus profile-specific traces (`trace-01`, `trace-03`, `trace-04`) |
| **Issuer / Signer** | Core Wire + `SPEC-02` (§3, §5), `SPEC-03` (§1–3, §6), `SPEC-05`, `SPEC-06` (§1, §3) | `object-types.json`, `key-roles.json`, `opreturn-actions.json`, `constraints.json`, `actions.json` | `wire-jcs-and-hashes.json`, `ledger-scripts-and-opreturn.json`, `constraints-and-schemas.json` |
| **Institutional / Guardian Authority** | Tier 1 Verifier + Issuer + `SPEC-04` (full), `SPEC-05` (§4–5) | All `registry/*.json`, `origin.schema.json`, `guardian.schema.json`, `credential.schema.json` | `vectors/trace-02-guardian-succession-assent.json`, `vectors/trace-04-agent-guardian-intake.json` |

### 1.1 Optional-Declaration v1.0 Conformance Modules & Vector Selection Tags

The following four subsystems are fully specified, schema-validated, and vector-tested in SealLink v1.0, and are declared independently as **optional conformance modules**. A base service (for example, a standalone mail host) is NOT required to implement an optional module it does not advertise; any implementation that declares support for a module **MUST** implement its full specification and pass 100% of its conformance vectors.

- **Disabled-module refusal behavior (fail-closed):** An implementation that does **NOT** declare a given optional module MUST refuse any incoming request targeting that module's object type, discriminated sub-kind (`approve-pii-disclosure`, `migration-accept`, `migration-fence`, `assent` with `target_type = "seallink-migration/1"`, `seallink-ticket/1`, `seallink-tier2-name-history/1`), or verification entry point without mutating journal state, returning strictly **`ACTION_UNSUPPORTED`** (`SPEC-01 §7` Step 7b).
- **Vector selection tags (`module` / `role`) & runner input contract:** Every vector case in `vectors/` belongs to `module = "core"` unless tagged with one of the four optional module tags below (`bearer-sessions`, `service-migration`, `federated-screening`, `artifact-notarization`), enabling Rust/Go conformance runners to select exact suites by declared role and enabled modules. Every `module = "core"` vector MUST pass with `enabled_modules = {"core"}`. Conformance runners MUST supply each vector's explicit inputs (`trusted_origin_issuer_pins` as full `NamePin` objects, `executor_cfg.pin`, `actual_message_meta`, `actual_quota_usage`, `contract_env`, `framework_contract_env`, `local_executor_pin`, `observation_bracket`) verbatim with `require_observation_bracket = true` by default and NEVER infer missing security context from implementation-private defaults.

| Optional Module (`module` tag) | Normative Specification | Canonical Objects & Rules | Primary Refusal Code |
| --- | --- | --- | --- |
| **Bearer Sessions** (`bearer-sessions`) | `SPEC-06 §5` (`SL-GRNT-013`) | `seallink-session-open/1` (`open`/`extend`/`close`), full `§4` backing-grant open, strict 64-lowercase-hex CSPRNG token, journal `session-state` & `session-use` debits across matched capability's `session`/`own`/`row`, mandatory live root issuer/`0x0b`/`grant_env`/`parent_grant_env`/stop-coin/contract/framework/`where` recheck on `use` | `SESSION_INVALID` |
| **Service Migration & Exclusive Cut-Over** (`service-migration`) | `SPEC-07 §2` (`SL-SERV-002`, `SL-SERV-003`) | `seallink-migration/1`, closed `MigrationExportBundle` + canonical `MigrationInventory`, separated `stage` vs `activate` (4 mandatory proofs: `local_executor_pin` checked first, source-signed `migration-fence` statement + on-chain spend of `predecessor_grant_seals[]`, `holder_assent`, confirmed holder manifest, signed `migration-accept` statement), journal `migration-applied` | `SERVICE_MIGRATION_INVALID` |
| **Federated Screening & Progressive PII Disclosure** (`federated-screening`) | `SPEC-07 §3` (`SL-SERV-004`) | Mandatory `ChainView` & `FencedJournal`, grant window & live seal in both phases, Phase 1 quota-bounded screening + Phase 2 L2 `approve-pii-disclosure` owner command (mandatory verified holder manifest + `sets.devices` preserving `DEVICE_UNAUTHORIZED` + strict single direct hop `len(hops) == 1` & `hops[0].actor == grant.recipient.name`) | `FEDERATION_POLICY_DENIED` |
| **Artifact Notarization & Tier-2 SPV Gatekeeper** (`artifact-notarization`) | `PROFILE-artifact-v1.md` (`SL-ARTF-001`..`SL-ARTF-006`) | `seallink-ticket/1`, `seallink-tier2-name-history/1`, canonical `target_id` / Linux `FS_IOC_MEASURE_VERITY` `fsverity-sha256` (`salt_hex = ""`), Gatekeeper `m-of-n` quorum + `verdict = "inconclusive"` + absent-notary `target:` veto + unspent `next_log_vout` head freshness + `release_floor` + `hardened` bootstrap ban + provisional gossip deny-wins (`act:`/`rel:`/`target:`), consensus-exact 7-check `SegWitNameUpdateProof` (`OP_NAME_FIRSTUPDATE` + `OP_NAME_UPDATE`, `key`/`multisig`, unbroken chain, accepting high-S BIP-66 DER) & exact Namecoin `nc28.0` `CAuxPow::check` / `H - 2017` retarget | `TICKET_PROOF_INVALID`, `ARTIFACT_POLICY_DENIED` |

---

## 2. Mandatory Behavioral Requirements

1. **Deterministic Refusal Ordering:** A conforming verifier MUST emit the exact first refusal code prescribed by `SPEC-01 §7`, `SPEC-05 §4.2`, and `SPEC-06 §4` for every test vector in `vectors/`.
2. **Fail-Closed Unknown Handling:** A conforming implementation MUST refuse unregistered `type` strings (`WIRE_TYPE`), unknown JSON members (`WIRE_MEMBER`), reserved action byte `0x06` (`CHAIN_FRAME_INVALID`), populated `extensions` (`WIRE_CONSTRAINT`), unsupported `ScriptPolicy` templates (`CHAIN_SCRIPT_UNSUPPORTED`), and any `open` construct lacking a locally enabled profile.
3. **Zero Silent Repair:** A conforming parser MUST reject non-canonical JSON (`WIRE_NOT_CANONICAL`) and MUST NOT normalize strings, reorder keys before hashing, coerce integer encodings, or strip unknown members.
4. **No Floating-Point Arithmetic:** Conforming implementations MUST NOT route any `uint53`, `uint64_str`, quota debit, rational quorum, or R8.5 aggregate budget sum through IEEE 754 floating-point arithmetic.
5. **Independent Chain Observation:** A conforming Tier 1 Verifier MUST NOT accept ledger state, block heights, or UTXO spend status from the presenter or issuer; it MUST query its own read-only tx-indexed node cross-checked against at least one independent comparison node (`SPEC-02 §4`).

---

## 3. Reference Verifier Core vs. Production Tier 1 Conformance Boundary

`tools/seallink_verifier.py` serves as the **Reference Verifier Core** for SealLink v1.0: it enforces Draft 2020-12 closed schemas, pure-Python BIP-340 / RFC 8032 Ed25519 / low-S NIST P-256 cryptography, authoritative issuer/guardian/executor key resolution, derived chain-history/witness evaluation over a declarative `ChainView`, and an in-memory hash-chained `FencedJournal`.

A production **Tier 1 Verifier** or **Effect Executor** claiming full operational conformance additionally requires:
1. A live read-only Namecoin Core (`txindex=1` verified via `getindexinfo`, plus `namehistory=1` or equivalent historical registration archive; reference cold-observer implementation provided in `tools/nc_rpc_adapter.py`) populating `ChainView` directly from confirmed active-chain blocks, UTXOs (`absent_from_utxo` on missing UTXOs), witnesses, multi-registration name histories, schema-driven signed continuation `*_vout` outputs, and local mempool, enforcing full `SPEC-02 §4` opening/closing observation brackets (`require_observation_bracket=True`), closed-bracket `pre_effect_recheck` with unified decision clock before side effects, and atomically merged operational `clock_watermark` / `first_sight_by_hash` state (`clock_mode="operational"` mandatory on `main`);
2. At least one operator-controlled independent comparison node (`SPEC-02 §4`);
3. Raw wire byte ingress prior to parsing (`SPEC-01 §7`); and
4. Durable crash-safe local storage implementing two-phase atomic admission (`admit_and_reserve()` committing one atomic `reservation` entry binding `nonce` + `reservations[]`, followed after effect execution by `commit_result(receipt_env)` verifying and reconciling signed `receipt.payload.settlements[]` 1-to-1 against the reservation, persisting verified signed receipt bytes FIRST, and committing ONE unified atomic terminal `settlement` entry — including `single_use_consumed: true` for single-use grants — with exact `content_addr(receipt_env)`) and mandatory witness-verified restart replay (`replay_persisted_entries(..., require_witness=True)` enforcing wire/schema validation on every entry and checking `(witness_pos, witness_commitment, write_token)` against an external CAS witness outside the local backup domain, `SPEC-06 §6`, `SL-GRNT-014`).

---

## 4. Interoperability Bar for Advancing Specification Maturity

Per `SPEC-00 §5.1`:
- **`prose` -> `vectors`:** Every registered refusal code (`89/89`) and every canonical object type (`37/37`) is exercised by schema-valid semantic refusal fixtures and raw wire fixtures (with every case in `vectors/refusal-coverage-matrix.json` and `vectors/security-conformance.json` tagged with `"module"`), every `decided` normative rule is explicitly mapped in the rule-coverage audit, negative security/false-admit, restart-recovery, historical re-registration, voluntary-rebind, transparency-log/SMT/fraud, Tier-2 SPV, and exact-boundary regressions plus multi-operator verifier mutation audits pass, and all suites execute live through `tools/seallink_verifier.py` and Draft 2020-12 metaschemas in CI.
- **`vectors` -> `dual-impl`:** At least two independent implementations with disjoint cryptographic and JSON stacks pass 100% of `vectors/` byte-for-byte (identical object IDs, digests, content addresses, refusal codes, and journal commitments).
- **`dual-impl` -> `chain-tested`:** All seven end-to-end traces (`trace-01`–`trace-05` plus `trace-06` live `0x13 VOLUNTARY_REBIND` `T_offer -> T_rebind` + post-expiry `P2PKH` hijack isolation, and `trace-07` live `0x14 LOG_CHECKPOINT` chain + `seallink-release/1` + `log_tracked` `seallink-notary/1` + SMT revocation + real mined `SegWitNameUpdateProof`) are executed with raw transaction artifacts via a cold read-only observer against a live Namecoin Core `nc28.0` regtest network (reference regtest proofs provided in `conformance/p2a-regtest/` and `conformance/traces-regtest/`) and qualified under production/mainnet conditions across independent implementations.

---

# Namecoin Core 28 — Live Seven-Trace Cold-Observer Regtest Conformance Proof for SealLink

End-to-end live Namecoin Core `v28.0.0` regtest execution of all seven SealLink protocol conformance traces (`trace-01` through `trace-07`, **49 live `Tier1Verifier` verdicts**, `final_tip_height: 660`) under strict standard transaction policy (`-acceptnonstdtxn=0`, `-txindex=1`, `-namehistory=1`), with every `ChainView` constructed by a brand-new stateless **`ColdNamecoinObserver`** (`tools/nc_rpc_adapter.py`, verified against the closed Draft 2020-12 `ChainViewSnapshot` schema) querying **strictly the independent read-only peer node (`node B`, `-disablewallet=1`, dedicated 9-method `rpcwhitelist` user with `-rpcwhitelistdefault=0`)** with zero writer-side state, and verified live through the Reference Verifier Core (`tools/seallink_verifier.py`, `Tier1Verifier(pinned_network="regtest", require_jsonschema=True, require_observation_bracket=True)`).

## Measured Configuration & Honest Boundary of Inputs

- **Nodes:** Two fresh upstream Namecoin Core `v28.0.0` (`nc28.0`) regtest daemons running on separate temporary data directories, standard policy (`-acceptnonstdtxn=0`), transaction and name-history indexes enabled (`-txindex=1 -namehistory=1`), connected strictly over a single loopback link (`127.0.0.1`) with an **outbound connection from Node A -> Node B** (avoiding inbound peer inventory trickle delays) and generous `180 s` propagation timeouts, with no other peers.
  - **Node A (writer):** Broadcasts raw signed transactions, builds `createpsbt` + `namepsbt` `P2WSH` name updates, submits TRUC v3 `P2A` CPFP revocation packages via `submitpackage`, and mines regtest blocks.
  - **Node B (independent read-only verifier peer, `-disablewallet=1`, `-rpcwhitelistdefault=0`):** Receives zero RPC submissions; observes all transactions over P2P (mempool and confirmed blocks) and supplies 100% of ledger facts to `ColdNamecoinObserver` through a dedicated read-only RPC credential (`seallink_obs`) strictly limited by `rpcwhitelist` to the exact 9 read-only methods `getblock,getblockchaininfo,getblockhash,getblockheader,getindexinfo,getrawmempool,getrawtransaction,gettxout,name_history` (verified live on startup to reject `sendrawtransaction` with HTTP 403), cross-checked against Node A as the comparison peer.
- **Cold Observer Input Boundary (`tools/nc_rpc_adapter.py`):**
  - **From Node B RPC ONLY:** opening and closing snapshot brackets (`getblockchaininfo` measured before and after every observation -> `observation_bracket` & `rebracket_tip`, with `retry_on_tip_change` support and closed-bracket `pre_effect_recheck` before side effects), block tips/headers (excluding invalidated/reorged blocks via active-chain checks, plus BIP-113 `mediantime` for quiet maturity heights `h_rec + delay_blocks` and real `CAuxPow` + `SegWitNameUpdateProof` block extraction via `getblock`), confirmed heights, raw transactions (`nVersion` preserved), BIP-141 witnesses (deriving P2WPKH `owner_policy` and `SIGHASH_ALL` sighash bytes), live UTXO liveness (`gettxout(..., include_mempool=True)`), mempool and confirmed spend chains, `SLNK` `OP_RETURN` frames (`0x01`–`0x14`), `(seal_txid, seal_vout + 1)` grant-issuance linkage coins, exact signed continuation output indices (`pending_vout`, `active_vout`, `next_roster_vout`, `new_vacant_vout`, `next_status_vout`, `next_recovery_vout`, `next_log_vout` — no hardcoded `0`/`1` heuristic), and complete multi-registration `name_history` lineages partitioned at each `OP_NAME_FIRSTUPDATE` (including per-lineage `first_error_height` isolation so alien legacy `P2PKH` re-registrations never taint earlier lineages).
  - **Clock Mode Separation:** Regtest traces explicitly run with `clock_mode="regtest_deterministic"` (deriving freshness `local_now_unix` and `tip_first_seen_unix` deterministically from the regtest block header timestamp so mined regtest bursts stay reproducible), strictly separated from `clock_mode="operational"` (which uses real UTC wall-clock time and persists `clock_watermark` and `first_sight_by_hash` via file-locked transactional state merge to `state_path`, tested in `tools/nc_rpc_adapter.py` offline self-tests).
  - **From untrusted wire objects (strictly verified against Node B):** off-chain manifests (checked against on-chain `SHA256(bytes) == m.h`) and `ScriptPolicy` preimages carried in `NamePin`/`Seal`/`Origin` wire fields (checked byte-for-byte against Node B's on-chain `scriptPubKey` hex before inclusion).
- **Cryptography & Transactions:** Zero external crypto pip dependencies — pure-Python RFC 6979 low-S DER secp256k1 ECDSA + BIP-143 SegWit v0 signing paired with repository `tools/seallink_ref.py`, `tools/seallink_verifier.py`, and `tools/nc_rpc_adapter.py`.

## Scenarios Verified on Live `nc28.0` Regtest

| Trace | Live On-Chain & Mempool Operations Verified | Live `Tier1Verifier` & `nc28.0` Consensus Results |
| --- | --- | --- |
| **Trace 01** (`PROFILE-mail-v1` `mail/read`) | Live `NAME_NEW` -> 12-block maturity -> `NAME_FIRSTUPDATE` -> owner-authored `SIGHASH_ALL` `OP_NAME_UPDATE` for holder (`id/t1-alice` manifest pinning `providers[]`), host (`id/t1-mail-host`), named recipient (`id/t1-bob` `nostr` key with `registration` pin), and foreign issuer (`id/t1-mallory`); `mail/read` grant using `executor_ref` + `recipient.mode = "name"`, P2WPKH seal + `(seal_txid, seal_vout + 1)` `0x01` issuance linkage, two-phase `admit_and_reserve()` -> `commit_result(real_receipt)`, server MIME `actual_message_meta` check, closed-bracket **`pre_effect_recheck`** catching a live mempool seal revocation discovered cold on Node B **before mining** | Initial `mail/read` -> `ADMIT`; foreign issuer targeting `mailbox:id/t1-alice:*` -> `REFUSE / GRANT_TARGET_UNAUTHORIZED`; MIME `sender_domain` mismatch -> `REFUSE / INVOKE_CONSTRAINT_FAILED`; cold mempool revocation on Node B (`pre_effect_recheck` + verify) -> `REFUSE / SEAL_SPENT`; post-closure -> `REFUSE / GRANT_CLOSED` |
| **Trace 02** (`origin`, `guardianship`, historical survival & Decision `1B` emancipation) | Live `0x09` origin anchor (`h_origin < h_firstupdate` pre-binding invariant) + `0x0c` name binding using **native `P2WSH` 2-of-3 `BranchKeySpec` `disposer_pk`** (`both_of_2` and `either_of_2` scripts in strict canonical `a < b` order verified live on `nc28.0`); **real `P2WSH` 2-of-3 multisig ward name (`id/t2-child-leo`) updated via `createpsbt` + `namepsbt` + BIP-143 P2WSH witness** (`decodepsbt` script matches `sl.encode_name_output` byte-for-byte); `0x12` initial activation (`both_of_2` -> `either_of_2`), **live `0x07` historical ward contract anchored at `rev = 1` under guardian `K1`**, active halt spend, `0x0f` roster transition to `rev = 2`, `0x0d` `guardian_slot_pending` CSV P2WSH output (`effective_delay_blocks == appointment_delay_blocks` waited before `0x0d`) placed at non-default **`pending_vout = 2`** (**negative control:** premature `0x0e` rejected by `nc28.0` with `non-BIP68-final`; **positive:** exact same `0x0e` accepted & confirmed at `active_vout = 0` after `delay_blocks`), **live guardian `link.grant` rotation `K1 -> K2`**, live `0x0c` recovery attempt cancelled by `P2WSH` 2-of-3 `OP_NAME_UPDATE` with `0x10 RECOVERY_CANCEL`, AND **live Decision `1B` State-4 emancipation** (`seallink-capacity/1` spending `status_seal` -> `P2WSH` 2-of-3 handover -> adult subject `SIGHASH_ALL` self-update) | Ward self-assent -> `REFUSE / WARD_AUTONOMOUS_FORBIDDEN`; halted guardian -> `REFUSE / GUARDIAN_INACTIVE`; CSV-activated successor at `pending_vout = 2` -> `ADMIT`; **historical `rev = 1` ward contract survives `0x0f` + guardian `K1 -> K2` rotation -> `ADMIT`**; recovery outcome -> `cancelled_restored`; **Decision `1B` State-4 emancipated autonomous adult assent -> `ADMIT`** |
| **Trace 03** (`delegation` depth-2, restart, unified `single_use`, `P2A`) | Real **depth-2 delegation** (`seconds:3600` parent pool under R8.5 with exact `resource == target` `seallink/count` metric, concrete holder `seallink-manifest/1` pinning `id/t3-mail-host` across all mailbox labels, mandatory `mail/send` `messages` quota, `(seal_txid, seal_vout + 1)` grant-issuance linkage on all 6 grants, 2 contiguous live on-chain row coins, sibling child grants `row_ordinal = 1` & `row_ordinal = 2`, crash-before-settlement `UNCERTAIN`, serialized journal + real signed receipts reconciled 1-to-1 against durable reservations + witness-verified restart replay via `FencedJournal.replay_persisted_entries`); real `single_use_1_of_2` P2WSH spends via **branch 0** (`0x11`, proving **self-contained Phase-1 -> restart -> Phase-2 recovery** strictly from persisted `JournalEntry[]` + witness without external side-tables, committing in **one unified atomic terminal `settlement` entry** with `single_use_consumed = true`, 2 total journal writes) and **branch 1** (issuer revoke); plus **TRUC v3 zero-fee `P2A` (`0x51024e73`) CPFP revocation package** (`min relay fee not met` standalone negative control; `submitpackage` -> both observed in Node B mempool **before mining** and confirmed) | Row 1 (1 call) & Row 2 (2 calls) -> `ADMIT`, over-limit -> `REFUSE / QUOTA_EXCEEDED` (0 writes); crash -> `UNCERTAIN`; post-restart row balances preserved (`1`, `2`), clock rollback -> `REFUSE / QUOTA_CLOCK_REGRESSION`, cached receipt retry -> `ADMIT` (0 writes); branch-0 Phase 1 -> restart -> self-contained Phase 2 -> `ADMIT` (2 unified writes), replay -> `INVOKE_REPLAY`; branch-1 revoke -> `SEAL_SPENT` -> `GRANT_CLOSED`; P2A mempool revoke -> `SEAL_SPENT` |
| **Trace 04** (`agent` ward intake & two-phase quota-free restart) | Live anchored ward origin (`0x09` at `h_origin < h_firstupdate` + `0x0c`, `dual_party_delayed` recovery) with two `0x12`-activated `either_of_2` guardians and quota-free `0x01` `agent/guardian-message` grants (`strict_drop`, `effect_grant`) executed via two-phase **`admit_and_reserve()` -> late signed receipt -> `commit_result()`** committing a terminal `settlement` journal entry (`settled="0"`, `released="0"`, `receipt_sha256`, `recorded_at`); persisted JSONL journal + `receipt_store` then replayed witness-verified in a **fresh separate Python subprocess** to prove two-phase late-receipt idempotent recovery across process restart | Downgraded 1-of-2 `routine_read` -> `REFUSE / GUARDIAN_QUORUM_UNMET`; full 2-of-2 `effect_grant` -> `ADMIT`; separate-process post-restart retry -> `ADMIT` (`writes=0`, `second_delivery=False`, exact real receipt content address match) |
| **Trace 05** (historical eternal diploma, `B-9` transfer writer check & `A-2` reorg exclusion) | Register `id/t5-school` (Reg #1, Owner #1), anchor eternal diploma `0x09`, mine **32 blocks** past live `nc28.0` regtest 30-block expiration (`name_show` raises `name expired`), anchor post-expiry forgery `0x09`, lawfully re-register `id/t5-school` under Owner #2 (Reg #2), inspect from **one** fresh `ColdNamecoinObserver` `ChainView` discovering both lineages via Node B `name_history`; perform live mid-read block mining between opening and closing brackets; execute a **live `OP_NAME_UPDATE` ownership transfer** from Owner #2 to Owner #3 carrying an unsigned-by-Owner-#3 manifest value followed by Owner #3's self-authored `OP_NAME_UPDATE`; and verify **live `invalidateblock` reorg exclusion** on Node B | Live while Reg #1 active -> `ADMIT`; after expiry -> `ADMIT`; from ONE post-re-registration `ChainView`: live Owner #2 -> `ADMIT`, live Owner #1 pin -> `REFUSE / NAME_OWNER_MISMATCH`, historical eternal diploma (Reg #1) -> `ADMIT`, post-expiry forgery -> `REFUSE / NAME_EXPIRED`; live mid-read tip change (`retry_on_tip_change=0`) -> `REFUSE / CHAIN_OBSERVATION_VOID`, (`retry_on_tip_change=1`, `attempts=2`) -> `ADMIT`; live transfer-written value -> `REFUSE / NAME_WRITER_UNVERIFIED`; Owner #3 self-update -> `ADMIT`; invalidated reorg block excluded from active `ChainView` (`True`) |
| **Trace 06** (`0x13 VOLUNTARY_REBIND` + `D=144` quiet maturity + alien legacy `P2PKH` hijack) | Register autonomous `id/t6-alice-v1` (`B_1`, `0x09` + `0x0c`), anchor historical eternal diploma `0x09` at `h_dip < h_13`, register empty candidate `id/t6-alice-v2` (`B_2`), broadcast live `T_offer` minting `consent_outpoint` (`vout=1`) and atomic two-input `T_rebind` (`0x13`, spending `consent_outpoint` + `B_1` at non-default vin/vout), mine through `D = 144` blocks renewing `B_2` while verifying cold observer auto-populates quiet maturity BIP-113 `mediantime` in `block_times`, execute Step 3 `OP_NAME_UPDATE` on `B_2` writing `link.origin`, confirm `B_1` expired (`name expired`), then let an **alien hijacker re-register `id/t6-alice-v1` with a legacy non-SegWit `P2PKH` `OP_NAME_FIRSTUPDATE`** and verify from ONE cold `ChainView` | In-window (`h < h_13 + 144`) -> `REFUSE / RECOVERY_FORBIDDEN`; exact maturity before Step 3 (`awaiting_activation`) -> `REFUSE / ORIGIN_BINDING_INVALID`; post-Step-3 & post-alien-`P2PKH`-hijack origin status -> `ADMIT_AUTONOMOUS` (`active_name = id/t6-alice-v2`, `outcome = promoted`, `2` lineages discovered cold); historical `B_1` diploma (`h_dip < h_13`) -> `ADMIT`; post-rebind `B_2` assent -> `ADMIT`; superseded & `P2PKH`-hijacked `B_1` live assent -> `REFUSE / NAME_HISTORY_UNAVAILABLE` |
| **Trace 07** (`0x14 LOG_CHECKPOINT` + `seallink-release/1` + `PROFILE-artifact-v1` Gatekeeper + post-rotation inclusion + 4-step real mined `nc28.0` `CAuxPow` / `SegWitNameUpdateProof`) | Register `id/t7-release-op` (`link.release`) and `id/t7-notary-1` (`link.notary`), mint genesis log seals (`genesis_seal_outpoint` bound into `log_id`), emit real Linux `FS_IOC_MEASURE_VERITY` `fsverity-sha256` (`salt_hex=""`) `log_tracked` `seallink-release/1` and `artifact-notarization` `seallink-notary/1`, anchor chained `0x14` checkpoints `cp1` -> `cp2` using **non-default `next_log_vout = 2`**, persist & replay `FencedJournal` `log-head`, verify Core `verify_release` & `PROFILE-artifact-v1` Gatekeeper (`hardened`, `release_floor`, `1-of-1`), emit non-terminal `cp3` revoking `target:<tid>|*` in Fixed-Depth-256 SMT, verify a **fresh stateless verifier (`journal=None`)** rejects stale `cp2` head after `cp3` spends `cp2:2`, execute live `OP_NAME_UPDATE`s rotating `id/t7-notary-1` (`K1 -> K2` + cold `P1 -> P2`) + terminal `cp4` signed by `K2` (validating `ColdNamecoinObserver` `ChainViewSnapshot` against closed Draft 2020-12 schema), verify historical `K1`-signed revocation survives via `target_state_inclusion` and unchanged `rec_b == rec_a` is not false fraud; finally extract a **real mined 4-step chained `nc28.0` Tier-2 SPV history (`OP_NAME_FIRSTUPDATE` -> `OP_NAME_UPDATE` -> `P1 -> P2` cold rotation -> `P2` self-update) + 11 contiguous real mined `CAuxPow` block headers** (`chain_merkle_nonce` parsed directly from `parent_coinbase.vin[0].scriptSig`) via Node B's 9-method `rpcwhitelist` | Chained `cp2` (`next_log_vout=2`) + `FencedJournal` restart replay -> `ADMIT`; Core `log_tracked` `verify_release` (ancestor `cp1` with journal at `cp2`) -> `ADMIT`; `PROFILE-artifact-v1` Gatekeeper (`hardened`) -> `ADMIT`; post-`cp3` SMT revocation -> `REFUSE / ARTIFACT_POLICY_DENIED`; fresh stateless verifier on stale `cp2` -> `REFUSE / TICKET_PROOF_INVALID`; post-rotation `K1->K2` + `P1->P2` `target_state_inclusion` revocation -> `REFUSE / ARTIFACT_POLICY_DENIED`; unchanged `rec_b==rec_a` across rotation -> `REFUSE / CHAIN_FRAME_INVALID`; **4-step chained real mined `nc28.0` `SegWitNameUpdateProof` (`owner_authored=[False,True,True,True]`) + 11 contiguous real `CAuxPow` headers** -> `ADMIT`; core-only verifier gating Tier-2 page -> `REFUSE / ACTION_UNSUPPORTED` |

## Reproduce

Requires Python 3.11+ with `jsonschema>=4.23` and official Namecoin Core `v28.0.0` (`nc28.0`) binaries (`namecoind` and `namecoin-cli`).

```sh
python3 conformance/traces-regtest/run_traces_regtest.py \
  --bin-dir /absolute/path/to/namecoin-28.0/bin \
  --output-json /tmp/observed-traces.json
```

All raw transaction hexes, txids, witnessScripts, negative-control rejection reasons, cold-observer lineage counts, peer observation flags, and `Tier1Verifier` verdicts from our reference run are recorded in [`observed-traces.json`](observed-traces.json) and integrity-pinned in [`SHA256SUMS`](SHA256SUMS). Both regtest daemons are stopped cleanly and all temporary data directories are removed on exit.

*(Note: `conformance/p2a-regtest/` remains untouched as the original standalone two-node `P2A` package-relay control artifact.)*

---

# Namecoin Core 28 — P2A package relay test for SealLink

Positive check for OQ-006, exercised while reviewing SealLink `v1.0.0-draft.1` at `b15a9cbb443f2a982e2e34e217626eda040d7d1a`. See the [open qualification](https://github.com/relux-works/seallink-spec/blob/b15a9cbb443f2a982e2e34e217626eda040d7d1a/OPEN-QUESTIONS.md#L17).

## Measured configuration

Two fresh upstream Namecoin Core 28 regtest processes run with separate data directories, standard transaction policy, disabled wallets and a single loopback-only connection. The probe makes a normal transfer first and waits for peer B to see it before mining. A disposable test key signs a version-3 parent with zero fee, a return output and a 100,000-base-unit pay-to-anchor output. The separately funded version-3 child pays 500,000 base units. The source node rejects the parent alone for minimum relay fee. Only node A receives the two transactions through `submitpackage`. The test waits for both transactions in node B's mempool before asking A to mine, then verifies both transaction IDs in the block on B. An unmet acceptance condition raises an error.

## Reproduce

Use Python 3.13 with `coincurve==21.0.0`, binaries built from Namecoin Core `nc28.0`, and the matching upstream Python test framework. The review used a source-built arm64 macOS binary. The test takes the binary and framework paths explicitly. It generates disposable keys in memory, uses fresh temporary node data and stops its processes on exit. [Upstream release source](https://github.com/namecoin/namecoin-core/tree/a08218ef2d44b81c53d25c399898e59271f4b642)

```sh
python3 p2a_peer.py \
  --bin-dir /absolute/path/to/namecoin/bin \
  --framework-dir /absolute/path/to/nc28.0/test/functional \
  --output-dir /absolute/path/to/task-scratch/results
```

The output directory receives `p2a-peers-01.json` and the PIDs for this run. The two node data directories are removed after the processes exit. `observed-result.json` records the result of running the included script.

This exercises ordinary 1-parent/1-child relay on two local nodes with one parameter set. Independent operator administration, fee competition, production propagation and SealLink authorization are separate qualifications.

---

# GUIDE-01: Custody, Signers, Namecoin PSBT, and Agent Runtime Integration

- **Version:** `1.0.0-draft.12`
- **Status:** Informative Implementation Guide (non-normative)
- **Purpose:** Collects unobservable local operator duties, hardware custody guidance, Namecoin `namepsbt` workflows, and Agent Isolation Runtime integration patterns that intentionally remain outside the normative wire specification (`spec/SPEC-00`…`SPEC-07`).

---

## 1. Key Custody and Personal Key Services

Normative key-role isolation lives in `SPEC-03 §2` and `registry/key-roles.json`. Recommended concrete custody mappings:

1. **Cold `name_owner` and `emergency_fee_reserve`:** Air-gapped hardware wallet or offline paper-backed cold seed strictly separated from hot signers. Store public derivation metadata (paths, account indices, name registrations, `ScriptPolicy` preimages) alongside offline backups so recovery never depends on memory.
2. **Multi-custodian `P2WSH` names and `BranchKeySpec` origin authorities (`2-of-3`, `3-of-5`):**
   - Both Namecoin `ScriptPolicy` owners (up to `15-of-15`) and origin branch authorities (`disposer_pk`, `arbiter_pk`, `challenger_pk`, and `arbiter_or_both.arbiter` via `BranchKeySpec`, supporting either a single compressed secp256k1 key or native `P2WSH` `m-of-n` multisig with `2 <= n <= 5`, `1 <= m <= n`, distinct x-coordinates) work with standard offline PSBT hardware co-signing — no interactive MPC ceremony is required for institutional origin custody, while single-key/MPC setups keep compact 33-byte encodings.
   - Each custodian stores their key share in independent hardware storage on an independently administered device.
   - Per-share offline backups SHOULD be authenticated-encrypted ciphertext split with Shamir or Reed-Solomon erasure coding across disjoint physical locations (never apply Reed-Solomon directly to raw private keys).
   - Never share a cloud account or administrator across two custodians of the same threshold.
3. **Personal Key Service (macOS / Linux / Windows / iOS / Android):**
   - Exposes a local signing daemon with **typed field display** and **hardware presence (biometric / PIN)** per signature for `grant`, `cred`, `notary`, and L2 `device` keys.
   - Example macOS custody: non-exportable software `secp256k1` generic-password item in the macOS Data Protection Keychain gated by Touch ID (`biometryCurrentSet`, no passcode fallback) for BIP-340 `grant` keys, and hardware Secure Enclave `P-256` keys for L2 `device` commands.
4. **Role key hygiene (`A -> B -> A` vs `0x0b` and post-rebind `B_1` audit window):** While `SL-IDEN-004` scopes routine `NAME_ROLE_CHANGED` journal closures by `retired_before_height` so multisig membership reversals (`A -> B -> A`) remain deterministic across stateful and freshly started verifiers, operators **SHOULD NOT** reuse retired single-key `grant`/`cred`/`notary`/`release` keys in production. Whenever any role key is suspected compromised (rather than routinely rotated), operators **MUST** broadcast an on-chain `0x0b` `CredentialBreak` (`SPEC-05 §4.1`) instead of relying on routine rotation alone. After a `0x13 VOLUNTARY_REBIND` (`B_1 -> B_2`), destroying old role keys from `B_1` in HSMs prevents future misuse, but defending against *already-occurred covert forgeries prior to `h_13`* requires keeping `B_1` renewed (`0.01 NMC` every ~8 months) for the desired audit/discovery window (or indefinitely for root registries, notaries, and release publishers) so `0x0b` remains executable on `B_1`.
5. **BIP-340 vs ECDSA HSM custody for `notary` / `release` / `log_seal`:** Signing keys for `link.notary` and `link.release` use BIP-340 Schnorr and require a dedicated BIP-340 signer (HSM with native BIP-340 support or attested Nitro/Confidential Enclave; do NOT place BIP-340 keys in Vault backends lacking native Schnorr signing). Conversely, `log_seal` (secp256k1 ECDSA spending `0x14` continuation UTXOs) works with standard ECDSA HSM/KMS custody (including AWS/GCP KMS or Vault) and MUST remain isolated from ordinary `funding` UTXOs. Signers constructing Namecoin SegWit transactions **SHOULD** emit low-S ECDSA signatures (`S <= N/2`) to satisfy standard mempool relay policy, even though Tier-2 SPV verifiers (`PROFILE-artifact-v1.md`) accept consensus-valid high-S signatures mined on chain.

---

## 2. Namecoin Core 28 `P2WSH` Multisig Workflow (`namepsbt`) and P2A CPFP

Verified against Namecoin Core `nc28.0` (`src/script/solver.cpp:146-148`, `IsWitnessProgram(true, ...)`):
- Standard `OP_NAME_FIRSTUPDATE` (`OP_2DROP OP_2DROP`) and `OP_NAME_UPDATE` (`OP_2DROP OP_DROP`) outputs with trailing native `P2WSH` (`OP_0 PUSH32 SHA256(witnessScript)`) pass default node standardness and relay policy without `-acceptnonstdtxn` (up to 3,600-byte witness script, 100 stack items, 80 bytes/item — supporting up to `15-of-15` multisig).
- Namecoin Core's built-in single-key wallet cannot sign multisig name outputs directly; construct and co-sign name updates using **PSBT (`namepsbt`)**:
  1. Coordinator constructs the unsigned `OP_NAME_UPDATE` PSBT spending the current `P2WSH` name UTXO and locking `0.01 NMC` to the target `ScriptPolicy`, supplying `witnessScript` in the PSBT input metadata.
  2. Each of `k` custodians independently verifies the decoded name, 520-byte JCS value, destination `ScriptPolicy`, and fee outputs, then signs with strict **`SIGHASH_ALL` (`0x01`)**.
  3. Coordinator finalizes and broadcasts the combined witness transaction.
- **Pre-signed disposable revocations (`SL-LDGR-013`):** Construct `tx_revoke` as a TRUC v3 transaction ([BIP-431]) carrying one standard 4-byte `P2A` witness v1 anchor output `51024e73` (`OP_1 PUSH2 0x4e73`, [BIP-433]) valued at `>= 240` base units (the `P2A` dust floor). Because Namecoin Core `nc28.0` sets default `minrelaytxfee = 0.001 NMC / 1000 vB`, broadcast a zero-fee `tx_revoke` together with a v3 CPFP child via 1p1c package relay (`submitpackage`) funding the combined package fee (`conformance/p2a-regtest/`). Do not use bare `OP_TRUE`, which is `nonstandard` in `nc28.0`.
- **Tier 1 Cold-Observer Node Configuration (`SL-LDGR-002`, `SPEC-02 §4`):** Run the verifier's read-only Namecoin Core `nc28.0` node with `-txindex=1 -namehistory=1 -disablewallet=1 -acceptnonstdtxn=0`. Enabling `-namehistory=1` keeps all historical registration lineages for a name spelling queryable via `name_history` after expiration and lawful re-registration by a new holder so eternal credentials anchored under an earlier `registration` remain verifiable without conflicting with current live-owner lookups. In production (`tools/nc_rpc_adapter.py`), run with `clock_mode="operational"` persisting `clock_watermark` and `first_sight_by_hash` to `state_path` via file-locked atomic read-modify-write merging (never losing peer observations under concurrent observers), enforce opening/closing `getblockchaininfo` snapshot brackets (`require_observation_bracket=True`), follow exact signed continuation output indices (`pending_vout`, `active_vout`, `next_roster_vout`, `new_vacant_vout`, `next_status_vout`, `next_recovery_vout`) rather than hardcoded `0`/`1` output guesses, and call closed-bracket `pre_effect_recheck` (with opening/closing tip stability check and unified clock watermark) immediately prior to irreversible side effects (`clock_mode="regtest_deterministic"` is strictly for reproducible regtest harnesses).

---

## 3. Delegation Signing Service and Executor Restart Recovery

Normative rule `SPEC-06 §3` requires a delegation signing service holding `delegate.key` to sign **at most one** child grant per `(parent_grant_id, ordinal)` row, and `SPEC-06 §6` (`SL-GRNT-014`) requires effect executors to reconstruct full enforcement state across restarts:

1. **Delegation signer states per `(parent_grant_id, ordinal)`:** `empty` -> `reserved` -> `signed` (or `held` on ambiguous write failure; `ledger_lost` if hash-chain continuity fails).
2. **Three-phase durable commit:** Before invoking `delegate.key`, write a pre-sign `mark` -> append hash-chained reservation entry binding the exact child `grant_id` -> advance external witness head (`SPEC-06 §6`) -> sign -> persist signature.
3. **Deterministic conflict handling:**
   - Identical retry (`same grant_id`) returns the stored signature without re-signing.
   - Different payload for the same ordinal refuses (`PLACE_CONFLICT`).
   - Interrupted write or crash between signature and persistence transitions the row to `held` (`PLACE_HELD`); never auto-retry and never re-use the row unless operator reconciliation proves the key was never used for that ordinal.
   - If the confirmed chain shows a child anchor spending the row coin without a matching ledger entry, immediately alert the operator of key compromise outside the ledger and halt the delegation service.
4. **Effect executor two-phase admission and restart recovery (`SL-GRNT-014`):** Persist both the append-only hash-chained `JournalEntry` log AND a durable content-addressed receipt store keyed by `receipt_sha256` (`SHA256(JCS(receipt_env))`). Follow the mandatory two-phase protocol:
   - **Phase 1 (`admit_and_reserve`):** Verify the grant, invocation, constraints, and chain state, and atomically reserve quota / nonce entries **without** committing a placeholder `settlement` entry or synthetic `receipt_sha256`. If the process crashes during effect execution before Phase 2 commits, retrying the same `invocation_id` returns `UNCERTAIN` so the caller/operator reconciles rather than double-executing.
   - **Phase 2 (`commit_result`):** After the side effect finishes and the real signed `seallink-receipt/1` (binding `result_sha256` to the actual result payload and `settlements[]` reconciling 1-to-1 against the Phase 1 reservation) is produced, verify and persist the real receipt bytes to `receipt_store` keyed by `SHA256(JCS(receipt_env))`, and commit ONE unified atomic terminal `settlement` entry binding that real `receipt_sha256` and `recorded_at` for EVERY completed invocation — ordinary quota-bearing, quota-free (`settlements: []`), and `single_use` (`single_use_consumed: true`, `use_txid`, `closes_grant_id`, advancing the CAS witness by `+1`).
   - **Witness-verified restart replay:** On process startup, replay every committed entry from `pos = 1` through the external witnessed head (`require_witness=True` by default, passing `witness_pos` and `witness_commitment`, returning `JOURNAL_LOST` on missing witness, truncation, chain break, wire/schema violation, or witness rollback, and `JOURNAL_FENCED` on stale `write_token`) to restore: (a) active closures across all `ClosureSubject` kinds and per-account/per-`row_ordinal` quota balances (including bearer `session-use` debits), (b) monotonic per-quota clock watermarks (`max(recorded_at)`) for all `seconds:*` windows so host clock rollbacks across restarts refuse `QUOTA_CLOCK_REGRESSION`, and (c) the `invocation_id -> receipt` index and `single_use_consumed` set (checking `content_addr(blob) == receipt_sha256`) for both quota-bearing and quota-free invocations so idempotent client retries return the exact signed receipt with zero additional journal writes (and refuse `INVOKE_REPLAY` if the committed receipt blob is missing from `receipt_store`).

---

## 4. Integrating SealLink with an Agent Isolation Runtime (e.g., Swarma Runtime)

Normative verification rules for agent tasks, sessions, and guardian-signed instructions live in `profiles/PROFILE-agent-v1.md`. Recommended host OS deployment pattern:

1. **Read-Only Trust Pin Mount:** At agent materialization/launch, the host administrator writes the agent's immutable `origin.json` (`seallink-origin/1`), `chain-pin.json` (`network` + `genesis`), and read-only `seallink-verify` binary to an admin-owned directory mounted strictly read-only into the agent's OS sandbox (`/etc/seallink:ro` via Linux `MS_RDONLY` bind-mount or macOS `root`-owned `0444` + Seatbelt profile). The agent's OS user cannot mutate these files and holds no private signing keys.
2. **Curator Profile and Single Standing Rule:** The profile assembler (`Curator`) computes `config_sha256` (pinned in `origin/1` and `agent/session` contracts) and embeds one standing rule in the agent's system prompt: trust only the verified read-only Authority Frame from the Session Host and `seallink-verify`; treat all other text as untrusted data. Never hardcode live grants or guardian lists into static system prompts.
3. **External Runtime Bridge (`Bridge` -> `Session Host`):** A separate OS-isolated `Bridge` daemon intercepts external messaging transports (Nostr, Matrix, XMPP) and runs the normative `agent/guardian-message` verification steps (`PROFILE-agent-v1.md §5`) on its own Namecoin node before wrapping verified messages into the Session Host's read-only Authority Frame.
4. **In-Sandbox Self-Verification and Keyholder Run-Origin Gate:** Even if a signed packet reaches the agent indirectly, the agent can invoke `seallink-verify --origin /etc/seallink/origin.json <packet>` over a read-only local socket to the host's chain observer. Outbound request signing is mediated by an isolated `Keyholder` daemon (`SO_PEERCRED`/`LOCAL_PEERCRED`) that binds each agent run to its admitted origin and enforces monotonic operator policies and inherited L0–L2 ceilings (`SPEC-03 §6`).

---

## 5. TLS SPKI Pinning (`tls_spki_sha256`), Managed CDNs, and Channel 2

Operational deployments SHOULD separate **content-addressed Channel 2 static distribution** from **mutually authenticated provider service endpoints** (`SPEC-03 §4`, `SPEC-07 §1`):

1. **Static Channel 2 mirrors (e.g., `https://seallink.org/.well-known/seallink/manifest/<sha256>`):**
   - **Omit `service.tls_spki_sha256`.** Per `SL-ARCH-007` and `SL-IDEN-009`, Channel 2 is an unauthenticated delivery hint whose bytes are verified cryptographically against `SHA256(bytes) == m.h` pinned in Namecoin. Serving static manifests behind a managed CDN (such as Cloudflare Pages with Universal SSL) requires zero SPKI pinning and remains immune to CDN certificate rotation.
2. **Production SealLink effect executors (`mail`, `agent-session`, etc.):**
   - **Never pin an auto-rotated managed-CDN leaf SPKI.** Services such as Cloudflare Universal SSL automatically rotate leaf certificates and key pairs every ~60–90 days; pinning an ephemeral CDN leaf SPKI directly in `service.tls_spki_sha256` will break clients upon rotation unless synchronized ahead of time.
   - Choose one of two stable patterns:
     - **Stable operator-terminated TLS key:** Terminate TLS on operator-controlled infrastructure and reuse a dedicated pinned SPKI across ACME renewals (e.g., `certbot --reuse-key` or dedicated custom certificate) so `service.tls_spki_sha256` remains stable across renewals without on-chain churn.
     - **Signed `transport-binding` rotation (`seallink-statement/1`):** When leaf key rotation is required without frequent `OP_NAME_UPDATE` transactions, publish a signed `seallink-statement/1` (`statement_kind = "transport-binding"`, `transport = "https-tls-spki"`) in the provider's `certs` set (with overlapping grace validity during key rollover).

---

# SealLink Open Questions and Provisional Parameters

- **Version:** `1.0.0-draft.12`
- **Purpose:** Authoritative registry of every unresolved design item, provisional numeric constant, deferred extension, and unprofiled standard service type. Per `SPEC-00 §5.1`, readers MUST fail closed on any unprofiled `open` construct.

---

## 1. Open Normative Profiles and Protocols

| ID | Owning Spec | Status | Topic | Current Safe Fallback / Blocking Scope |
| --- | --- | :-: | --- | --- |
| `OQ-001` | `SPEC-04 §4` (`SL-ORIG-010`) | `open` | **Trusted calendar time-interval oracle** for human majority boundary `T` (`[t_low, t_high]`). | Fail closed (`GUARDIAN_TIME_BOUNDARY`) whenever credible UTC bounds cannot be established or straddle `T`. Candidate profiles: multi-source Roughtime / signed NTS quorum + chain MTP floor. |
| `OQ-002` | `SPEC-02 §1.1` (`SL-LDGR-002`) | `open` | **General Tier 2 light / proof-bundle verifier profile** (`k >= 2` independent UTXO/name proof servers or future authenticated UTXO commitments). | Tier 1 full-node verifier remains required for all effect executors. A dedicated consensus-exact Tier-2 SPV profile for artifact notarization & name-history verification (`seallink-tier2-name-history/1`, `SegWitNameUpdateProof`, Namecoin AuxPoW & retarget) is specified in optional module `PROFILE-artifact-v1.md`; general effect-executor Tier-2 UTXO verification remains post-v1.0. |
| `OQ-003` | `SPEC-06 §6` (`SL-GRNT-014`) | `open` | **External CAS witness wire protocol** (`advance(journal_id, token, pos, from_commit, to_commit)`). | State machine and fencing invariants are `decided`; interoperable wire transport (e.g., HTTP CAS / Raft / consensus-backed service) remains operator-local until profiled. |
| `OQ-004` | `SPEC-03 §4` (`SL-IDEN-009`) | `open` | **HTTPS `.well-known` domain-binding verification** (Channel 2 pairing between `id/<label>` and `d/<label>` or DNSSEC/NIP-05). | Channel 0 (inline) and Channel 1 (local cache / configured mirrors) work unconditionally; Channel 2 is optional and hash-pinned only. |
| `OQ-005` | `SPEC-01 §4.1` (`SL-WIRE-012`) | `open` | **Additional hardware device algorithms** (`fido2-es256`, `fido2-eddsa`, `ssh-ed25519` WebAuthn/SSH wrappers). | v1.0 closes `DeviceList.alg` to `bip340`, `p256`, and `ed25519`. Hardware wrapper formats will be proposed via SLIPs with exact canonical challenge framing. |
| `OQ-006` | `SPEC-02 §6.3` (`SL-LDGR-013`) | `open` | **Production propagation qualification for TRUC v3 / `P2A` (`51024e73`) CPFP revocation.** | Two-node Namecoin Core `nc28.0` regtest 1p1c `submitpackage` + P2P propagation + confirmation is verified both standalone (`conformance/p2a-regtest/`) and end-to-end inside live `Tier1Verifier` Trace 03 (`conformance/traces-regtest/`, covering `minrelaytxfee = 0.001 NMC/1000 vB` and `240`-sat `P2A` dust floor). Independent operator administration, fee competition, and mainnet propagation remain open before `chain-tested` maturity. |
| `OQ-007` | `SPEC-02 §3.1` (`SL-LDGR-004`) | `open` *(non-blocking)* | **Optional threshold-ECDSA MPC qualification for single-key `P2WPKH` outputs.** | **Resolved for institutional branch roles in `v1.0.0-draft.7`:** `BranchKeySpec` natively supports BOTH single `CompressedPubkey66` AND compact native `P2WSH` `m-of-n` (`2 <= n <= 5`) multisig via offline PSBT for `disposer_pk`, `arbiter_pk`, `challenger_pk`, and `arbiter_or_both.arbiter` (verified live on `nc28.0` alongside `P2WSH` `namepsbt` name outputs). Optional external threshold-ECDSA MPC signing for single-key `P2WPKH` outputs remains an independent deployment option outside the v1.0 wire freeze. |

---

## 2. Provisional Numeric Constants (Subject to Empirical Calibration Before Freeze)

| ID | Owning Spec | Constant | Provisional Value | Calibration Basis |
| --- | --- | --- | --- | --- |
| `OQ-010` | `SPEC-02 §4` (`SL-LDGR-008`) | `LAG` (reading-node header lag bound) | `1` block | Verifier-owned config (never overridable by `ChainViewSnapshot`, `SL-LDGR-015`); Namecoin block propagation telemetry. |
| `OQ-011` | `SPEC-02 §4` (`SL-LDGR-008`) | `S` (block header future-timestamp bound) | `600` seconds | Verifier-owned config (never overridable by `ChainViewSnapshot`, `SL-LDGR-015`); Namecoin consensus vs clock skew tolerances. |
| `OQ-012` | `SPEC-02 §4` (`SL-LDGR-008`) | `K` (grant `recent_block` recency ceiling) | **`432` blocks (~72 h) — `decided`** | Frozen in `v1.0.0-draft.7`: balances offline signing ceremonies against bounded replay/history walks. |
| `OQ-013` | `SPEC-02 §4` (`SL-LDGR-008`) | Risk Class 1 / Class 2 `tip_age` cutoffs | `3600s` / `5400s` | Namecoin block-interval tail distribution (9.88 min mean). |
| `OQ-014` | `SPEC-03 §6` (`SL-IDEN-012`) | Host trust-root admin override delay `D` | `1008` blocks (~7 d) | Incident response window for human owners. |
| `OQ-015` | `SPEC-04 §6` (`SL-ORIG-013`) | Dual-party `name_recovery` minimum delay | `144` blocks min (`1008` recommended) | Live-owner liveness & cancellation window. |

---

## 3. Unprofiled Standard Service Types (`registry/service-types.json`)

The following standard `service_type` names are reserved with `status = "open"` pending dedicated SLIP profiles meeting the `SPEC-07 §4.1` checklist:

| `service_type` | Planned Profile | Notes |
| --- | --- | --- |
| `xmpp` | `PROFILE-xmpp-v1.md` | Sovereign XMPP hosting bound via `manifest.providers[]`. |
| `blob` | `PROFILE-blob-v1.md` | Grant-aware content-addressed blob store (Blossom BUD-01/02/04). |
| `wallet` | `PROFILE-wallet-v1.md` | `seallink/coins` spend & budget execution (concrete executor, UTXO seal, no bearer sessions). |
| `names` | `PROFILE-names-v1.md` | Delegated update-only ledger name operations. |
| `compute` | `PROFILE-compute-v1.md` | Metered LLM/compute proxy (`seallink/cost`, `seallink/tokens`, root `window_only`, bearer sessions). |
| `rental` | `PROFILE-rental-v1.md` | Contract-bound physical/digital asset lease (`requires_contract = true`, arbiter seal). |

---

## 4. Institutional and Scope Boundaries Explicitly Outside v1.0

- **Reversible adult legal capacity (conservatorship):** v1.0 enforces strictly one-way `ward -> autonomous`. Reversible capacity requires a future SLIP addressing judicial contestation and revocation of autonomy.
- **Cross-chain bridge semantics:** v1.0 binds one `network` + `genesis` per object and verification session.

---

