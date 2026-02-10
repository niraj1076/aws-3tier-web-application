# Security Groups

Web SG:
- Inbound: HTTP from Internet ALB
- Outbound: App ALB

App SG:
- Inbound: App Port from Web ALB
- Outbound: DB SG

DB SG:
- Inbound: MySQL from App SG only
