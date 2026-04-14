# 📄 DocForge — AI Research Agent on Decentralized Infrastructure

> **Transform any topic into comprehensive research documents — powered by decentralized GPU compute.**

DocForge is an autonomous research agent built with [ElizaOS v2](https://docs.elizaos.ai/) and deployed on [Nosana's](https://nosana.com) decentralized GPU network. It performs deep multi-step research, builds semantic knowledge bases using embeddings, generates publication-ready reports, and fact-checks claims — all running on infrastructure that's distributed, permissionless, and not controlled by any single cloud provider.

Built for the **Nosana x ElizaOS Agent Challenge**.

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🔬 **Deep Research** | Multi-angle web research with synthesized findings, structured into briefings with key findings, analysis, and implications |
| 📝 **Report Generation** | Produces formal, structured research documents with executive summaries, methodology, findings, and recommendations |
| 🔍 **Fact Checking** | Analyzes claims for accuracy with evidence assessment, confidence scoring, and nuanced verdicts |
| ⚡ **Quick Summaries** | Fast structured summaries with key points, current status, and what to watch |
| 🌐 **Nosana Status** | Real-time deployment monitoring — uptime, memory, infrastructure details |
| 🧠 **Semantic Memory** | Uses Qwen3-Embedding-0.6B for RAG-powered contextual understanding |
| 🎨 **Custom Frontend** | Editorial-style research interface with markdown rendering, session stats, and dark theme |

---

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────┐
│                   Nosana GPU Node                    │
│                                                      │
│  ┌──────────────┐     ┌──────────────────────────┐  │
│  │    nginx      │────▶│   ElizaOS Agent (3001)   │  │
│  │   (port 3000) │     │                          │  │
│  │               │     │  ┌────────────────────┐  │  │
│  │  ┌──────────┐ │     │  │  DocForge Plugin   │  │  │
│  │  │ Frontend │ │     │  │                    │  │  │
│  │  │ (static) │ │     │  │ • Deep Research    │  │  │
│  │  └──────────┘ │     │  │ • Report Gen       │  │  │
│  └──────────────┘     │  │ • Fact Check       │  │  │
│                        │  │ • Summarize        │  │  │
│                        │  │ • Nosana Status    │  │  │
│                        │  └────────────────────┘  │  │
│                        └──────────────────────────┘  │
│                               │          │           │
│                    ┌──────────┘          └─────────┐ │
│                    ▼                              ▼  │
│         ┌──────────────────┐       ┌──────────────┐ │
│         │ Nosana LLM       │       │ Nosana       │ │
│         │ Endpoint          │       │ Embeddings   │ │
│         │ Qwen3.5-27B      │       │ Qwen3-0.6B   │ │
│         └──────────────────┘       └──────────────┘ │
└─────────────────────────────────────────────────────┘
```

**Data Flow:**
1. User interacts with custom frontend (served by nginx on port 3000)
2. Frontend sends requests to ElizaOS API (proxied to port 3001)
3. ElizaOS routes to DocForge custom actions based on user intent
4. Actions use Nosana-hosted Qwen3.5-27B for text generation
5. Embeddings via Nosana-hosted Qwen3-Embedding-0.6B for semantic search
6. Structured response rendered with markdown in the frontend

---

## 🚀 Quick Start

### Prerequisites

- Node.js 23+
- pnpm (`npm install -g pnpm`)
- Docker (for deployment)
- Git

### Local Development

```bash
# 1. Clone the repository
git clone https://github.com/YOUR-USERNAME/agent-challenge
cd agent-challenge

# 2. Configure environment
cp .env.example .env
# .env is pre-configured with Nosana endpoints — no changes needed

# 3. Install dependencies
pnpm install

# 4. Install ElizaOS CLI
bun i -g @elizaos/cli

# 5. Start in development mode
elizaos dev --character ./characters/agent.character.json

# 6. Open http://localhost:3000 for the default ElizaOS UI
#    Or open frontend/index.html directly for the custom DocForge UI
```

### Docker (Local Testing)

```bash
# Build the Docker image
docker build -t docforge-agent:latest .

# Run locally
docker run -p 3000:3000 --env-file .env docforge-agent:latest

# Visit http://localhost:3000
```

---

## 🌐 Nosana Deployment

### Step 1: Build & Push Docker Image

```bash
# Build
docker build -t YOUR_DOCKERHUB_USERNAME/docforge-agent:latest .

# Test locally first
docker run -p 3000:3000 --env-file .env YOUR_DOCKERHUB_USERNAME/docforge-agent:latest

# Push to Docker Hub (must be public!)
docker login
docker push YOUR_DOCKERHUB_USERNAME/docforge-agent:latest
```

### Step 2: Update Job Definition

Edit `nos_job_def/nosana_eliza_job_definition.json` and replace `YOUR_DOCKERHUB_USERNAME` with your actual Docker Hub username.

### Step 3: Deploy via Nosana Dashboard

1. Visit [deploy.nosana.com](https://deploy.nosana.com)
2. Connect your Solana wallet
3. Click **Expand** to open the job definition editor
4. Paste the contents of `nos_job_def/nosana_eliza_job_definition.json`
5. Select **nvidia-3090** market (recommended)
6. Click **Deploy**
7. Wait for a node to pick up your job (~30-60 seconds)
8. Access your agent via the provided public URL

### Step 4: Deploy via Nosana CLI (Advanced)

```bash
# Install Nosana CLI
npm install -g @nosana/cli

# Deploy
nosana job post \
  --file ./nos_job_def/nosana_eliza_job_definition.json \
  --market nvidia-3090 \
  --timeout 300 \
  --api YOUR_API_KEY

# Monitor
nosana job status <job-id>

# View logs
nosana job logs <job-id>
```

---

## 🔌 Nosana Integration Details

DocForge leverages Nosana's decentralized infrastructure in multiple ways:

| Integration | Details |
|-------------|---------|
| **LLM Inference** | Qwen3.5-27B-AWQ-4bit served via Nosana endpoint for all text generation |
| **Embeddings** | Qwen3-Embedding-0.6B (1024 dims) via Nosana for semantic search and RAG |
| **Compute** | Agent containerized and deployed on Nosana GPU nodes (nvidia-3090/4090) |
| **Infrastructure Awareness** | Built-in Nosana status monitoring action with runtime metrics |
| **Decentralized Deployment** | Full Docker containerization with nginx reverse proxy, deployed via Nosana Dashboard/CLI |

---

## 📁 Project Structure

```
├── characters/
│   └── agent.character.json       # DocForge agent personality & config
├── src/
│   └── index.ts                   # Custom plugin: research actions
├── frontend/
│   └── index.html                 # Custom research UI (single-file)
├── nos_job_def/
│   └── nosana_eliza_job_definition.json  # Nosana deployment config
├── Dockerfile                     # Multi-service container (nginx + ElizaOS)
├── .env.example                   # Environment variable template
├── package.json                   # Dependencies & scripts
├── tsconfig.json                  # TypeScript configuration
└── README.md                      # This file
```

---

## 🎯 Custom Actions

DocForge extends ElizaOS with 5 custom actions defined in `src/index.ts`:

### 🔬 DEEP_RESEARCH
**Triggers:** "research", "investigate", "look into", "deep dive", "explore"
**What it does:** Performs comprehensive multi-angle research on any topic. Produces structured briefings with executive summary, key findings, analysis, and suggested follow-up research.

### 📝 GENERATE_REPORT
**Triggers:** "generate report", "write report", "create document"
**What it does:** Produces formal, publication-ready research documents with executive summary, methodology, detailed findings, analysis, conclusions, and recommendations.

### 🔍 FACT_CHECK
**Triggers:** "fact check", "verify", "is it true", "validate"
**What it does:** Analyzes claims for accuracy. Provides verdict (TRUE/MOSTLY TRUE/MIXED/MOSTLY FALSE/FALSE), confidence level, evidence for and against, and detailed assessment.

### ⚡ SUMMARIZE
**Triggers:** "summarize", "quick overview", "tldr", "brief me"
**What it does:** Fast structured summaries with key points, current status, significance, and upcoming developments.

### 🌐 NOSANA_STATUS
**Triggers:** "nosana status", "deployment status", "health check"
**What it does:** Reports real-time agent and infrastructure status — uptime, memory usage, model info, and Nosana deployment details.

---

## 🛠️ Tech Stack

| Component | Technology |
|-----------|------------|
| Agent Framework | ElizaOS v2 (TypeScript) |
| LLM | Qwen3.5-27B-AWQ-4bit (60K context) |
| Embeddings | Qwen3-Embedding-0.6B (1024 dims) |
| Frontend | Vanilla HTML/CSS/JS (editorial design) |
| Containerization | Docker + nginx |
| Deployment | Nosana decentralized GPU network |
| Blockchain | Solana |

---

## 📋 Submission Checklist

- [x] ElizaOS agent built with custom character and plugins
- [x] Custom frontend/UI for interacting with the agent
- [x] Docker container properly built and configured
- [x] Nosana job definition configured
- [x] Public GitHub fork on `elizaos-challenge` branch
- [x] Starred required repositories
- [x] Documentation (this README)
- [ ] Deployed on Nosana (deployment URL)
- [ ] Video demo (< 1 minute)
- [ ] Social media post with #NosanaAgentChallenge @nosana_ai
- [ ] Agent description (≤ 300 words)
- [ ] Submitted on SuperTeam

---

## 📝 Agent Description (300 words)

DocForge is an AI-powered research agent that transforms any topic into comprehensive, structured documents. Built with ElizaOS v2 and deployed on Nosana's decentralized GPU network, it represents the future of personal AI research — private, powerful, and free from centralized cloud dependency.

**What it does:** DocForge performs deep multi-step research on any topic, synthesizes findings from multiple angles, generates publication-ready reports with executive summaries and citations, fact-checks claims with evidence-based verdicts, and delivers quick structured summaries — all through natural conversation.

**How it works:** The agent uses five custom ElizaOS actions: Deep Research for comprehensive investigation, Report Generation for formal documents, Fact Checking for claim verification, Quick Summary for fast briefings, and Nosana Status for infrastructure monitoring. It leverages Nosana-hosted Qwen3.5-27B for text generation and Qwen3-Embedding-0.6B for semantic understanding and RAG.

**Why it's different:** DocForge isn't just another chatbot — it's a research workflow engine. Its custom editorial-style frontend features markdown rendering, real-time session statistics, and quick-action buttons that make research feel like using a professional tool, not talking to a bot. Every response is structured with clear headers, evidence, and actionable insights.

**Nosana integration:** DocForge runs entirely on decentralized infrastructure. Both the LLM and embedding model are served via Nosana endpoints. The agent is containerized with Docker, deployed on Nosana GPU nodes, and includes built-in infrastructure monitoring that reports real-time deployment health. This means your research data never touches AWS, GCP, or Azure — it's processed on a distributed, permissionless network built on Solana.

**Built for the individual:** Inspired by the OpenClaw movement, DocForge proves that powerful AI research tools don't require Big Tech infrastructure. It's personal AI that truly works for you.

---

## 📜 License

MIT — Built for the Nosana x ElizaOS Agent Challenge 2026
