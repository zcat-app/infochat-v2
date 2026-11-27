# App-wide specification for deterministic helpers

Approved 27 November 2026. These rules apply to Infochat v2 as each capability moves. Existing feature contracts govern behavior outside these amendments. The final section records two deferred proposals.

Qualification of a new typed answer or local language resolver requires evidence at that feature's normal boundary, including a case it must decline.

## Completion and partial results

A feature may define a deterministic rule for a named operation and result. The rule must specify its accepted inputs, the conditions for a complete result, and the checks required before use. Given the same accepted input, applicable permissions, effective time, locale, source revisions, retained state and rule version, the rule must produce the same decision and output.

Apply the operation's admission and authorization rules before using protected input. End a turn through a helper only when the result accounts for every outstanding part of the current or resumed request. Keep constraints from the confirmed original and amendments. A part whose delivery was confirmed on a prior turn is already discharged and must not be sent again. If a rule completes one part, preserve that result and identify every unresolved part to the caller. Continue those parts through their permitted paths. Omit model calls whose sole purpose is to reproduce the checked part. Apply all required whole-answer checks before delivery. When no rule matches, use the ordinary feature path.

Denial remains final for the denied work. Expiry, cancellation, unavailable evidence and an ambiguous request retain their specified outcomes. A helper grants no additional source access, external recipient, retry, time or side effect. Apply the same output, delivery and state-commit rules as the operation it serves.

## Exact-match help

If the caller's entire message matches one reviewed help question in the requested locale, Provider must return its current localized help block as the complete reply when all delivery conditions pass. The match may ignore surrounding whitespace and use explicitly reviewed variants. It must consume the whole message and resolve to one eligible answer. Apply command visibility, group restrictions, closed-list suppression, clarification suppression and topic precedence before emission. Use the runtime help catalogue for command usage and the reviewed topic bundle for a topic answer. A complete exact match requires no embedding, writer or translator call.

Establish that every language-bearing component of the block has reviewed copy in the requested locale. A checked bundle for the deployed version or a strict lookup can establish this. Preserve literal command names, flags and placeholders. A fallback lookup that returns another language cannot establish this. A similarity match alone may trigger only the existing help-block composition. Additional requests, an ambiguous match, missing localized copy or a suppressed block cannot take the exact-match path. Giving help executes no command.

**Acceptance case.** A caller admitted to chat after probation asks a registered question about probation and receives the reviewed answer once. Adding “and what did I save yesterday?” makes the exact match ineligible. A caller in a group still cannot obtain a DM-only usage block through a registered phrase.

## Offered choices and closed factual answers

When the bot explicitly offers a selector, an entire reply that uniquely matches that selector must resolve the corresponding option without a model call. A displayed label is a selector only when the feature offers that label for selection. Transit uses the offered number to select a stored candidate and resolves a typed stop as a new stop phrase. Accept a stored choice only for the same user, scope and open request, from the last confirmed question, within the option's lifetime. Recheck that the candidate is eligible. Bind only the requested field. Preserve all other pending parts, dates, zones and constraints. An ambiguous selector, expired option or reply containing a further amendment cannot select by this rule. Apply the existing cancellation, clarification and delivery-commit rules.

For a resolved weather reading or forecast, departure board, or asset-price snapshot, Provider may satisfy evidence assessment, final support and output-language validation in code only if it can establish coverage against the complete original request and all accepted amendments independently of a model's plan. Bind each required value and qualification to the requested entity, operation, time or interval, unit and admitted source revision. Check current authorization, capability, freshness and conflicts. Render only validated typed fields and reviewed text in the requested language. Preserve source attribution and all required qualifications, including forecast or estimate, scheduled or live, and last known or failed refresh where applicable. Apply existing field sanitation and safe-link rules. Bind the exact final text to the full request, current evidence, locale, renderer and policy version. Recheck eligibility before delivery. In translate mode render the corresponding English history view from the same validated fields. In native mode retain the accepted native view. Apply the existing session and recovery rules to their respective records.

If a model's interpretation is the only record of what the caller asked for, use the ordinary whole-answer check. For example, a request for measured temperature cannot be completed with a forecast estimate even if the value, unit and timestamp are valid. A complete answer that passes these checks needs no prose generator, display translator or model verifier. This exception requires a complete rule for the specific operation. An unchecked free-text field, missing required value, unresolved conflict or unqualified source cannot pass it. Use the existing partial, unavailable or semantic path as applicable. If any part of the reply contains newly authored prose, retain the existing checks on the whole composed answer, including its translated form.

**Acceptance case.** A board that reports scheduled times must say so. A displayed temperature cannot answer “what is the temperature and is the road safe?” in full. The safety question remains unresolved by the weather renderer.

## Reuse of per-post language decisions

Resolve the dominant registered ISO 639-1 language of the selected text, including mixed text with a reliably dominant language. Return `und` only when no single code reliably represents the selection. Within the same authorized data boundary, Collector may reuse a completed, validated resolution for identical bounded title and body inputs, field boundaries, preprocessing policy and resolver identity. Before reuse, bind the saved decision and the resolver selected for this post to the same immutable identity, including the instruction and decision policy. Deployment metadata may establish this binding. A mutable model name or an empty response field alone cannot. If either binding is missing, process the post normally. A valid new verdict with incomplete identity still applies to its own post and is ineligible for reuse. On a miss, use the configured pipeline language instruction. A feed declaration alone cannot resolve a post. Invalid output, refusal, timeout or interruption must follow bounded re-drive and must never become a completed `und`.

Bind each post's result to its own content revision, selected window, preprocessing policy and resolver identity. Identify the actual resolver version, model and instruction when applicable, and whether the result was computed or reused. A changed selected input or resolver policy invalidates reuse.

**Acceptance case.** Two posts with identical eligible inputs can share the decision and retain separate revision records. An outage for the first post yields no reusable decision.

## Reuse of digest and summary subsections

In an initial summary or digest, a source-category subsection containing one story may use existing validated text verbatim when its validation covers the same subsection purpose, every selected member revision in that category, the required attribution and qualifications, the requested language and the applicable presentation policy. Recheck current scope and source access. The text must fit the subsection's output rules. When these conditions hold, omit new subsection generation and translation.

Require an existing successful semantic check bound to the exact proposed text, the subsection purpose, exactly the currently selected subsection members and their revisions, and their attribution. If a member was added, removed, reclassified into another source category, revised or made inaccessible, the previous membership binding cannot authorize the text. Parsing an abstract, validating its translation or matching its story IDs is insufficient. A primary-article summary covers a subsection only if its validated evidence covers that entire subsection. Headlines, retrieval-only translations and output from a prior presentation format are ineligible as source material for a new result. When reuse is ineligible, use the existing synthesis and incomplete-coverage rules. The overall lead, other subsections, explicit prose regeneration and digest delivery replay retain their own contracts.

**Acceptance case.** An eligible one-article News subsection can reuse its checked summary. If a second News article in the same story disputes the first, a summary checked only against the first article is ineligible. The story count is still one. Conversely, if a two-article summary includes a claim from a publication reclassified from News to Blogs, the News subsection cannot reuse it even if the reader can still access both articles.

## Evidence checks and repeated reads

Before submitting a factual draft for semantic verification, reject mechanically invalid source bindings when their role is explicit. Each such source identifier, citation URL and revision must match its admitted evidence under the applicable identity rules. Keep navigation-only links and literal values distinct from evidence citations. Check typed values and units where the draft exposes a typed binding. Apply current authorization, safe-link and source-credit rules. A rejection consumes only the existing correction or failure path. Passing these checks establishes eligibility for semantic verification. Generated factual prose still requires support for its meaning, time, attribution and qualifications across the whole answer. Render article detail hints only for final verified, used articles.

Within one operation, apply the tool's existing cache and eligibility rules to repeated reads with the same effective arguments and caller scope. Recheck continued admission of retained feed evidence, reread references when required, and re-evaluate cached price evidence against the requested time. A new arrival alone does not require rerunning a search that serves a turn-local result. A tool that promises a current view must establish it within its existing budget. Preserve the distinction between an empty success and an outage. Cached reads and further model calls are separate operations. Each retains its own authorization and budget.

**Acceptance case.** A fabricated UID in an explicit evidence binding fails before the verifier. The same string quoted as an example has no citation role. If the role is ambiguous in authored prose, retain normal semantic validation. An answer that cites an eligible article and changes “first return to paper charts since 2019” to “used paper charts since 2019” still fails semantic support.

## Source spans and structured values

Collector may locate an exact quoted span, bind it to its original field and revision, and validate a structured identifier or absolute timestamp in code. Withhold the binding if the location or value cannot be established. A span match proves occurrence only. Apply the existing semantic rules for entity type, alias, classification and whether a quoted deadline ends the urgency of the whole post. No extra model call is required solely to copy or parse a value the host has already bound.

**Acceptance case.** A valid date quoted from an article can establish a timestamp while leaving the end of an urgent condition unknown.

## Deferred proposals

These proposals require a separate owner decision before adoption. The active language rule uses the configured pipeline instruction on a miss. The existing checkpoint and recovery contracts continue to apply.

### Alternative language resolver

Proposed replacement for the language-resolution miss rule:

On a miss, use the configured pipeline language instruction or a versioned local resolver qualified for the same per-post language and failure contract.

When the configured language resolver uses an LLM, `LANGUAGE` runs the per-post identification instruction through the per-task override or default provider, independently of scope language.

### Checkpoint reference storage

The proposed command, checkpoint validation and session schema changes form one decision.

**Eligible references**

For a new manual or automatic checkpoint, the eligible references are the host-verified public post UIDs actually shown in confirmed deliveries in the compressed range for the same user and scope. Bind each UID to its accepted assistant session row and retain that binding only for the row's lifetime. Apply current source access before recording or reusing a reference. Use no DM recovery payload as a source for compression. User text, generated prose and older unbound records cannot supply the binding. Omit stale or missing bindings. If a valid, still-owned range has no eligible references, store an empty list. Before committing, confirm the original session and message range are still owned by this operation. If a purge, clear or competing compression invalidated them, discard the pending checkpoint. An empty reference list cannot make a stale summary safe to write. If the summarizer selects relevant references, constrain its selection to the eligible set. Preserve the existing purge, checkpoint-write and session-truncation rules.

**Assembled checkpoint**

The model supplies a valid summary and keywords. When reference selection is requested, validate its selection against the eligible set. Validate the assembled checkpoint, including its host-bound reference list, before committing or truncating the session. A malformed required model field or invalid selection follows the existing schema-failure policy.

**Session ownership and recall**

A confirmed assistant session row may retain the public post UIDs that Provider verified and displayed, solely to form the eligible reference set for compression. Retain no hint text, source payload or adapter handle in that binding. Remove the row binding with its owner. An accepted checkpoint retains its eligible UID list under the existing memory lifetime. Check current post access before passing a checkpoint UID into a prompt or recall-tool result. The binding grants no access to a recovery snapshot and adds no input to external query construction.

**Acceptance case if adopted.** Typing an arbitrary post ID cannot put it in a checkpoint's reference list.
