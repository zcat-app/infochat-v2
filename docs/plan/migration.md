# Infochat v2 migration plan

27 November 2026. The v2 repository contains a Java 25 Maven library skeleton and the approved [deterministic helper specification](../spec/deterministic-helpers.md). V1 still owns every running feature. The first feature, live reproduction and model benchmarks are deferred. The order below is the proposed path when work resumes.

## Component ownership

| Component | Decision | What moves, and when |
|---|---|---|
| Collector, outbox, feeds and enrichment | Keep in v1 | Preserve restart recovery, bounded ingestion, screening and retention. Address source yield or enrichment delays in Collector when their causes are known. |
| PostgreSQL, pgvector and Flyway | Keep one schema owner in v1 | Preserve migration checksums, grants, stable post IDs, index generations and leases. Transfer a writer explicitly when its operation moves. |
| SimpleX, Signal and the Provider delivery path | Keep adapters, codecs and transport ownership in v1 during migration | V1 admits and authorizes messages, owns pending state, coalesces progress, sanitizes output, sends the reply and commits the accepted result. Test reconnect, cancellation and replay through the recipient. |
| Guarded HTTP, screening, audit and redaction | Reuse the maintained implementations | Carry their negative tests and open findings with them. Recheck deadlines, redirects, allowed destinations and local-processing rules when the caller changes. |
| Model clients, typed weather and transit data, retrieval and evidence checks | Reuse in place first | Preserve provider deadlines, time and unit semantics, evidence identity, scope, freshness, required credits and final support. Keep each prompt, response schema and validator versioned together. |
| Provider conversation, article answers, then digests and commands | Rewrite one complete user-visible decision at a time | Start with the first failing decision established by a delivered example. Give that decision one owner. Keep integration with v1 types in v1. A retained component gets a fix in its own repository when it owns the failure. |
| Images | Retain optional headless ComfyUI for generation | Provider keeps job cancellation, PNG validation, metadata removal, previews, temporary files, credits and attachment delivery. An installation with images disabled needs no image service. Evaluate equivalent workflows before selecting another backend. |
| Web search, prices, Nostr and administration | Keep current paths until selected | Retain Brave snippet search, consent and provider attribution. Additional search recipients and result-page fetching require a separate product decision. Inventory dynamic asset commands, scheduled work and adapter events as well as fixed commands before cutover. |

For a transfer, bring the smallest complete component, its tests and notices. Record the original paths and commit. Keep the behavior-preserving import and subsequent cleanup in separate commits. For the first integration, v1 consumes an immutable v2 JAR. Each repository builds independently of its checkout location.

## Models to keep

| Model | Role in the migration |
|---|---|
| Gemma 4 26B A4B QAT Q4_K_M | Keep one shared generator as the reference configuration for the proposed conversation pilot. Retain the Gemma references for structured extraction, Collector post classification and generation. Keep existing checks on generated prose. |
| Granite Switch 4.1 8B and BGE reranker v2-m3 | Keep Granite as the reference for routing a stored-article question. Keep BGE for ranking passages on profiles configured to use it. Neither role requires adding a resident model to the proposed weather pilot. |
| Qwen 3.6 35B A3B | Keep as the ordinary-chat comparison. It adds no runtime dependency to the pilot. |
| Inkling 2 Mini UD-Q4_K_XL with DSpark | Keep as an entity-extraction candidate. Defer deployment and further evaluation. |

These choices apply to specific tasks. Preserve the configured embedding, translation and verification capabilities where their current contracts require them. Exact per-post language-decision reuse is approved. A replacement language resolver and new checkpoint reference storage remain deferred. [Deferred specification proposals](../spec/deterministic-helpers.md#deferred-proposals)

## Migration order

1. **Protect existing installations.** Before relying on rollback, verify that the database dump and messaging archive form one restorable pair, including after a failed same-day backup. Verify that rollback preserves confirmed purges, source access and queued work. This work can proceed independently of an isolated pilot.
2. **Locate the first failure on TEST when authorized.** The proposed first case is a weather clarification. Use a synthetic conversation in which the user selects an offered place. Exercise the original request under a pinned configuration and trace selection, resumption, acquisition, validation and delivery. If it already works, reconcile the configuration and state before choosing a rewrite.
3. **Repair the proven boundary.** If selection fails, move that decision into the v2 library behind the existing v1 intake. If a retained component fails, fix it there. Acceptance includes the selected forecast with time and credit, then a new question with no stale selection. Check the received SimpleX reply and committed state. Use a second weather location, a transit departure request and an ordinary capital question as controls. Cover stale choices, cross-scope replies, failed delivery and restart.
4. **Decide whether to expand the v2 boundary.** Compare the result with the smallest credible v1 repair. Inspect who owns each decision, the integration code, and what a neighboring clarification change would touch. Expand when the four user journeys pass and the next decision can change locally. If a second copy of the chat orchestrator or a wide bridge is needed, keep the simpler repair and revisit the boundary.
5. **Move one grounded article answer.** Inspect the writer input, output and final validation before changing retrieval. Include sufficient, insufficient, conflicting and revoked evidence. On a small screen, lead with the answer and essential qualification, include the required article detail hint and credits, and coalesce progress where edits are supported. Keep diagnostics in the trace.
6. **Select the next digest, command or Collector problem from the evidence.** For digests, compare an incomplete localized presentation with a working control, confirm delivery of usable sections, and check slot ownership and restart. Preserve deterministic selection and paging. For collection, distinguish poor source yield, backlog and failed enrichment before proposing different concurrency or model scheduling. Keep unaffected capabilities with their existing owner.
7. **Promote a standalone Provider only after defining its supported scope.** Agree on command families, languages, profiles and optional services. Rehearse upgrade and rollback on representative old data, including new writes, purges, pending replies, subscriptions, saved items, credits and scheduled slots. Drain the previous transport owner before handing over an identity. Check both messengers and retire superseded code after the rollback window.

For each fix, preserve the failing example, check three existing controls through the real application, and review the delivered result. Run the root Maven verification on the exact release candidate before promotion. The first feature and these execution steps await separate authorization.

## Code health and SonarQube

**Recommendation.** With the first Java change, make readable layout and control flow part of the Maven build and run the same check on every PR. Use a pinned Java 25-capable formatter and syntax-aware rules. Local development should offer a format command. CI should check the committed files and identify the offending lines. Carry forward the v1 compiler and architecture checks where applicable. SonarQube can add advisory analysis later. The current v2 build has no production Java or readability enforcement. [V2 build](../../pom.xml)

Use compact methods, multiple switch arms on one line and large request handlers as regression cases for the readability checks.

**Proposed PR rules for new production Java**

- **Block packed control flow.** Put each executable statement on its own line. Use braces and a separate body line for conditionals and loops. Start each switch arm on its own line. A short arrow arm returning one value may stay on that line. Put nonempty method and constructor bodies below their declaration. Check Java syntax so loop headers, literals and text blocks remain valid.
- **Require a design decision for oversized code.** As initial review thresholds, flag a method over 60 nonblank, noncomment lines or a handwritten production file over 500 such lines. A flagged change needs a smaller cohesive design or a specific reviewed exception identifying the file or method and why keeping it together is clearer. A declarative key catalogue can justify an exception. A request handler that owns selection, evidence, presentation and commit needs an ownership review. These numbers are proposed starting points, not measured defect thresholds.
- **Apply the rules at the ownership boundary.** Check all new v2 Java, including imported files. Preserve the upstream import in its own commit and do the cleanup in a follow-up commit within the same PR. For code retained in v1, start with changed methods and prevent further growth of oversized files without review. Avoid unrelated formatting churn.
- **Check the checks before making them required.** Use an example of the packed cleanup guard, a three-arm switch on one line, a one-line method with a conditional and a method over the review limit. Include readable counterparts and a short arrow arm that must pass. Confirm that the Maven check reports the intended problem on Java 25 and that its exit status reaches the PR. Keep the release build and real delivery checks for behavior.

| Treatment | Checks and rationale |
|---|---|
| Enforce in the build as the relevant code moves | Reuse Error Prone and NullAway checks for errors such as ignored futures and missing enum cases. Preserve dependency restrictions and the ArchUnit rule limiting who can send outbound messages. For the first library integration, check that v2 cannot import v1 Provider internals. A known forbidden dependency and a permitted caller establish whether that rule works. |
| Report for review | Flag method-level cognitive complexity, deep nesting and duplicate blocks in changed production code. The v1 chat orchestrator mixes decisions across a long request path. Scope-language queries are a candidate for shared ownership. Investigate whether a change removes a duplicated decision and preserves cancellation and timeout behavior. Imported source gets a baseline at its recorded revision so inherited findings remain visible. |
| Decide in feature review | Ask a reviewer to trace who may act, who owns the write, and what prevents a late result from committing. Follow a redirect deadline or a cancelled reply through its real caller. A low complexity score or high line coverage cannot establish these properties. Review coverage and aggregate size trends alongside the method and file thresholds above. |

**Tool fit.** SonarSource lists Java 25 as fully supported in its current Community Build Java analyzer. Its Maven integration uses the compiled classes and an analysis token. If selected, pin the scanner plugin, use the project's Java 25 API for analysis, and point it at an operator-owned instance. Account for server upkeep and build time. A smaller alternative is to retain the Maven rules and use the existing feature review for readability. [Java analysis requirements](https://docs.sonarsource.com/sonarqube-community-build/analyzing-source-code/languages/java) · [SonarScanner for Maven](https://docs.sonarsource.com/sonarqube-community-build/analyzing-source-code/scanners/sonarscanner-for-maven)

**Adoption decision.** On the first substantive change, compare the report with what the compiler and reviewer already caught. Record an actionable finding, a legitimate exception and the cost of running the check. Make a rule blocking only when it detects a known bad change, accepts its reasonable control and has a clear repair. If SonarQube adds only duplicate warnings or encourages splitting methods without simplifying decisions, keep the lighter setup. [SonarQube metrics](https://docs.sonarsource.com/sonarqube-server/user-guide/code-metrics/metrics-definition)
