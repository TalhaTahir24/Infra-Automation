# 📦 File Server Inventory – Summary

This inventory file documents the core and NFS nodes for the Dev and Prod environments in the JBY site, including their IP assignments and storage mapping. It provides a quick reference for infrastructure, network planning, and automation.

## Structure
- **Total Nodes:** 9
- **Core Storage Nodes:** 3 (Shared/Core)
- **Dev NFS Nodes:** 3 (ENV = dev)
- **Prod NFS Nodes:** 3 (ENV = prod)
- **VLAN 254:** Dedicated for storage backend

## Node Details
- **Core Storage:**
  - jby-core-fs-01: 10.203.254.21
  - jby-core-fs-02: 10.203.254.22
  - jby-core-fs-03: 10.203.254.23
- **Dev NFS:**
  - jby-dev-nfs-00: 10.203.151.20
  - jby-dev-nfs-01: 10.203.151.21 (Storage IP: 10.203.254.121)
  - jby-dev-nfs-02: 10.203.151.22 (Storage IP: 10.203.254.122)
  - jby-dev-nfs-03: 10.203.151.23 (Storage IP: 10.203.254.123)
- **Prod NFS:**
  - jby-prod-nfs-00: 10.203.51.20
  - jby-prod-nfs-01: 10.203.51.21 (Storage IP: 10.203.254.221)
  - jby-prod-nfs-02: 10.203.51.22 (Storage IP: 10.203.254.222)
  - jby-prod-nfs-03: 10.203.51.23 (Storage IP: 10.203.254.223)

## Usage
- Use this file for quick reference when automating deployments, troubleshooting, or planning expansions.
- All node and IP assignments are standardized for consistency across environments.

---

*Sensitive information such as API tokens is not included in this summary for security reasons.*
