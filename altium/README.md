# Altium Designer 25 integration

The first integration test will be a read-only DelphiScript capability probe.

Rules:
- Start with a disposable, empty test project — never the only copy of the RDA project.
- Do not run generated scripts on a production board until reviewed.
- The probe must report only safe environment/document information.
- No PCB or schematic mutation is allowed in the first test.
- Script API names and object access patterns must be validated against the installed Altium Designer 25 scripting environment; do not assume APIs from other versions.
