# Working on Infochat v2

- Implement one owner-approved feature at a time. Put its code and tests in packages named for the feature.
- Keep the library build independent of the location of other checkouts. Keep existing service, transport and database ownership until the owner approves a transfer.
- For transferred code, record the original paths and commit, preserve notices, and bring the tests that establish its behavior. Separate the transfer from subsequent cleanup.
- Keep behavior claims tied to source and evidence. Get approval for exact product specification wording and for new benchmarks. Use Java for production code.
- For a fix, reproduce the failure before editing. Verify the affected behavior and its consumers. Run `./mvnw clean verify` before handing over a build.
- Keep live data, credentials and deployment state out of Git. Push only at the owner's request.
