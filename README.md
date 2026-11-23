# ⚡ Cluster Package Index (`module-index`)

**The Universal Central Registry Map for 550,029 Pure Cluster Modules across 110 Volumes.**  
Designed for **Agent-AI** and human developers to instantly search, resolve, and install any Cluster module in a **single terminal command**.

- **Total Active Volumes**: 110 (`cl-module-vol-001` through `cl-module-vol-110`)
- **Total Verified Packages**: **550,029 pure Cluster modules**
- **Contributor Attribution**: `zk-mohammad <zk-mohammad@proton.me>`
- **Copyright Stewardship**: Mohammad Zaid / Cluster Language Organization
- **License**: CCFL-2.0

---

## 🤖 How AI Agents Can Search & Use This Index

AI Coding Agents (such as Claude, GPT, Antigravity, or custom agents) can query this repository to discover and download any needed module:

### 1. Fast Domain Search
Read [`index/domains.md`](index/domains.md) to discover which domain provides the capability:
- **Scientific Computing / NumPy / SciPy**: Volumes 011 to 019 (`python-numpy-scipy`)
- **DataFrames / Tabular Math / Pandas**: Volumes 020 to 028 (`python-pandas`)
- **Algorithms / C++ STL / Data Structures**: Volumes 038 to 055 (`cpp-stl-containers`, `cpp-stl-algorithms`)
- **Spatial Physics / Geometry / Octrees**: Volumes 056 to 064 (`cpp-geometry-physics`)
- **Memory Safety / Monads / Rust Core**: Volumes 065 to 073 (`rust-core-alloc`)
- **Cryptography / Serde / Protocols**: Volumes 074 to 082 (`rust-serde-crypto`)
- **Concurrency / Go Channels / Atomics**: Volumes 083 to 091 (`go-sync-network`)
- **Cloud Microservices / Rate Limiting**: Volumes 092 to 100 (`go-microservices`)
- **Flutter Material 3 Components**: Volumes 101 to 104 (`flutter-m3-buttons`, `forms`, etc.)
- **Apple Cupertino (iOS) Widgets**: Volumes 105 to 106 (`apple-cupertino-controls`, etc.)
- **Apple SwiftUI Declarative Views**: Volumes 107 to 108 (`swiftui-forms-lists`, `gauges`, etc.)
- **Multi-Screen App Templates**: Volumes 109 to 110 (`cross-platform-templates`)

### 2. Machine-Readable Registry
Query [`index/registry.json`](index/registry.json) for automated JSON parsing of all volumes and domains.

---

## ⚡ 1-Terminal Install Commands

Any user or agent can install any module from the 550,000 package index in **one terminal command**:

### Method A: Using the Universal Shell Installer
```bash
curl -sSL https://raw.githubusercontent.com/cluster-lang/module-index/main/install.sh | bash -s <package-name>
```

### Method B: Using Local Volume Cache
```bash
./install.sh cl-m3-button-component-stage-1
```

### Method C: Direct Git Sparse Checkout
```bash
git clone --depth 1 --filter=blob:none --no-checkout git@github.com:cluster-lang/cl-module-vol-101.git
cd cl-module-vol-101
git sparse-checkout set flutter-m3-buttons/cl-m3-button-component-stage-1
git checkout main
```

---

## 📁 Repository Structure

```
module-index/
├── README.md               # AI-Agent & User Guide
├── install.sh              # Universal 1-terminal package installer
├── package.zk              # Cluster manifest
├── .gitignore              # Pre-push filter
├── LICENSE                 # CCFL-2.0
├── src/
│   └── main.zk             # Pure Cluster CLI search & installer generator
└── index/
    ├── registry.json       # Full machine-readable ecosystem registry
    ├── domains.md          # Domain categorization and volume map
    └── volumes.md          # 110 volume directory with direct git clone commands
```

---

## 🧪 Verifying the Index Crate

```bash
cl run src/main.zk
```
