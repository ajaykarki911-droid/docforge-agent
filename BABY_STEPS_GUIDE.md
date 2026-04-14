# 🍼 BABY STEPS GUIDE — Do This in Order

Everything below is what YOU need to do with your hands. I've done all the coding.
Follow these steps EXACTLY in order. Each step has the exact buttons to click and commands to type.

---

## STEP 1: Install Software on Your Computer (15 minutes)

### 1A: Install Node.js 23

1. Open your web browser
2. Go to: https://nodejs.org/en/download
3. Download the **version 23** installer for your operating system (Windows/Mac/Linux)
4. Run the installer — click "Next" through everything, accept defaults
5. **Verify it worked:** Open Terminal (Mac) or Command Prompt (Windows) and type:
   ```
   node --version
   ```
   You should see something like `v23.x.x`

### 1B: Install pnpm

1. In the same Terminal/Command Prompt, type:
   ```
   npm install -g pnpm
   ```
2. Wait for it to finish
3. **Verify:** Type `pnpm --version` — you should see a version number

### 1C: Install ElizaOS CLI

1. In Terminal, type:
   ```
   npm install -g @elizaos/cli
   ```
2. Wait for it to finish (might take 1-2 minutes)
3. **Verify:** Type `elizaos --version`

### 1D: Install Docker

1. Go to: https://www.docker.com/products/docker-desktop/
2. Download Docker Desktop for your OS
3. Install it (follow the installer steps)
4. **Open Docker Desktop** — let it start up (might take a minute)
5. **Verify:** In Terminal, type `docker --version`

### 1E: Install Git (if you don't have it)

1. Go to: https://git-scm.com/downloads
2. Download and install for your OS
3. **Verify:** Type `git --version` in Terminal

---

## STEP 2: Set Up GitHub (10 minutes)

### 2A: Create GitHub Account (skip if you have one)

1. Go to https://github.com
2. Click "Sign Up"
3. Follow the steps to create an account

### 2B: Star the 4 Required Repos

Open each of these links and click the ⭐ **Star** button (top right of each page):

1. https://github.com/nosana-ci/agent-challenge — click ⭐ Star
2. https://github.com/nosana-ci/nosana-programs — click ⭐ Star
3. https://github.com/nosana-ci/nosana-kit — click ⭐ Star
4. https://github.com/nosana-ci/nosana-cli — click ⭐ Star

### 2C: Fork the Agent Challenge Repo

1. Go to: https://github.com/nosana-ci/agent-challenge
2. Click the **"Fork"** button (top right)
3. In the fork screen, click **"Create fork"**
4. You now have your own copy at `https://github.com/YOUR-USERNAME/agent-challenge`

### 2D: Clone Your Fork to Your Computer

1. Open Terminal
2. Navigate to where you want the project (e.g., your Desktop):
   ```
   cd ~/Desktop
   ```
3. Clone your fork (replace YOUR-USERNAME with your actual GitHub username):
   ```
   git clone https://github.com/YOUR-USERNAME/agent-challenge
   ```
4. Enter the folder:
   ```
   cd agent-challenge
   ```
5. Make sure you're on the right branch:
   ```
   git checkout elizaos-challenge
   ```
   (If it says "Already on 'elizaos-challenge'", that's fine!)

---

## STEP 3: Copy DocForge Files Into Your Repo (5 minutes)

I've created all the files for you. Now you need to copy them into your cloned repo.

The files I created are in a zip/folder. Copy them like this:

### What to copy WHERE:

| My File | Copy To (in your agent-challenge folder) |
|---------|------------------------------------------|
| `characters/agent.character.json` | Replace `characters/agent.character.json` |
| `src/index.ts` | Replace `src/index.ts` |
| `frontend/index.html` | Create `frontend/` folder, put `index.html` inside |
| `Dockerfile` | Replace `Dockerfile` |
| `package.json` | Replace `package.json` |
| `tsconfig.json` | Replace `tsconfig.json` |
| `.env.example` | Replace `.env.example` |
| `.gitignore` | Replace `.gitignore` |
| `.dockerignore` | Create new `.dockerignore` |
| `nos_job_def/nosana_eliza_job_definition.json` | Replace the file in `nos_job_def/` |
| `README.md` | Replace `README.md` |

### Easier method — do this in Terminal:

```bash
# Make sure you're in the agent-challenge folder
cd ~/Desktop/agent-challenge

# Create the frontend directory
mkdir -p frontend

# Then manually copy each file from the DocForge output folder to the right location
# OR just drag-and-drop from your file manager, replacing existing files
```

---

## STEP 4: Configure Environment (2 minutes)

1. In your `agent-challenge` folder, copy the env file:
   ```
   cp .env.example .env
   ```

2. That's it! The .env file is already pre-configured with the Nosana endpoints. No changes needed.

---

## STEP 5: Install Dependencies & Test Locally (5 minutes)

1. In Terminal, make sure you're in the `agent-challenge` folder:
   ```
   cd ~/Desktop/agent-challenge
   ```

2. Install dependencies:
   ```
   pnpm install
   ```
   (Wait for it to finish — might take 2-3 minutes)

3. Start the agent:
   ```
   elizaos dev --character ./characters/agent.character.json
   ```

4. Wait until you see something like "Server running on port 3000"

5. Open your browser and go to: **http://localhost:3000**

6. You should see the ElizaOS interface. Try sending a message like:
   ```
   Research the current state of decentralized AI
   ```

7. If you get a response, it's working! Press `Ctrl+C` in Terminal to stop it.

**If it doesn't work:** Make sure Docker Desktop is running, and try `pnpm install` again.

---

## STEP 6: Create Docker Hub Account & Build Docker Image (10 minutes)

### 6A: Create Docker Hub Account

1. Go to: https://hub.docker.com
2. Click "Sign Up" (or log in if you have one)
3. Remember your username — you'll need it below

### 6B: Update the Job Definition

1. Open `nos_job_def/nosana_eliza_job_definition.json` in a text editor
2. Find this line:
   ```
   "image": "YOUR_DOCKERHUB_USERNAME/docforge-agent:latest"
   ```
3. Replace `YOUR_DOCKERHUB_USERNAME` with your actual Docker Hub username
4. Save the file

### 6C: Build the Docker Image

1. Make sure Docker Desktop is running
2. In Terminal (in the agent-challenge folder):
   ```
   docker build -t YOUR_DOCKERHUB_USERNAME/docforge-agent:latest .
   ```
   (Replace YOUR_DOCKERHUB_USERNAME with your actual username)
   (This will take 3-10 minutes — be patient!)

### 6D: Test the Docker Image Locally

```
docker run -p 3000:3000 --env-file .env YOUR_DOCKERHUB_USERNAME/docforge-agent:latest
```

Open http://localhost:3000 — you should see the DocForge interface.
Press `Ctrl+C` to stop.

### 6E: Push to Docker Hub

```
docker login
```
(Enter your Docker Hub username and password)

```
docker push YOUR_DOCKERHUB_USERNAME/docforge-agent:latest
```
(Wait for the upload — might take 5-10 minutes depending on your internet)

---

## STEP 7: Get Nosana Credits (5 minutes)

1. You need a Solana wallet. If you don't have one:
   - Install Phantom wallet: https://phantom.app
   - Create a new wallet
   - Save your recovery phrase somewhere safe

2. Go to: https://nosana.com/builders-credits
3. Connect your Solana wallet
4. Sign up
5. Credits are airdropped **twice a day** — be patient!

---

## STEP 8: Deploy to Nosana (5 minutes)

### Option A: Via Dashboard (Easiest — do this one)

1. Go to: https://deploy.nosana.com
2. Connect your Solana wallet (same one you used for credits)
3. Click **"Expand"** to open the job definition editor
4. Open `nos_job_def/nosana_eliza_job_definition.json` on your computer
5. **Copy ALL the text** from that file
6. **Paste it** into the editor on the Nosana dashboard
7. Select **nvidia-3090** as the compute market
8. Click **Deploy**
9. Wait 30-60 seconds for a node to pick up your job
10. You'll get a **public URL** — this is your deployed agent! 🎉

**Save this URL!** You need it for submission.

### Option B: Via CLI (Advanced)

```bash
# Install Nosana CLI
npm install -g @nosana/cli

# Get your API key from https://deploy.nosana.com/account/

# Deploy
nosana job post \
  --file ./nos_job_def/nosana_eliza_job_definition.json \
  --market nvidia-3090 \
  --timeout 300 \
  --api YOUR_API_KEY
```

---

## STEP 9: Test Your Deployed Agent (2 minutes)

1. Open the public URL you got from Nosana in your browser
2. You should see the DocForge frontend
3. Try these commands:
   - "Research the current state of decentralized AI"
   - "Generate a report on personal AI agents"
   - "What is the Nosana deployment status?"
4. If everything works, take a screenshot!

---

## STEP 10: Record Video Demo (10 minutes)

You need a video demo under 60 seconds. Here's the script:

### Video Script (follow this exactly):

**0:00-0:08** — Show the Nosana Dashboard with your deployment running. Say:
> "This is DocForge, a research-to-document AI agent deployed on Nosana's decentralized GPU network."

**0:08-0:15** — Open the DocForge frontend URL. Say:
> "DocForge has a custom research interface with deep research, report generation, and fact-checking tools."

**0:15-0:35** — Click "Deep Research" and type a topic. Show the response loading and appearing. Say:
> "It performs multi-step research on any topic, synthesizing findings into structured briefings."

**0:35-0:45** — Click "Nosana Status". Show the infrastructure status. Say:
> "It's fully aware of its own decentralized infrastructure — showing real-time deployment metrics."

**0:45-0:55** — Quick scroll through the sidebar showing tools. Say:
> "Built with ElizaOS, five custom actions, and served through a custom editorial-style frontend. All running on Nosana."

**0:55-0:60** — Show the Nosana dashboard one more time. End.

### How to record:

- **Mac:** Press Cmd+Shift+5 to open screen recording
- **Windows:** Press Win+G to open Game Bar, click Record
- **Any OS:** Use OBS Studio (free): https://obsproject.com

Save the video as MP4. Make sure it's under 60 seconds!

---

## STEP 11: Make Social Media Post (2 minutes)

Post this on X/Twitter (or LinkedIn, or wherever you prefer):

```
🔬 Built DocForge — an AI research agent that turns any topic into comprehensive
documents with deep research, report generation & fact-checking.

Powered by @elizaos + Qwen3.5-27B on @nosana_ai decentralized GPU network.

No AWS. No GCP. Just decentralized compute. 🌐

#NosanaAgentChallenge
```

**Important:** You MUST include `#NosanaAgentChallenge` and tag `@nosana_ai`

Save the URL of your post — you need it for submission.

---

## STEP 12: Push Code to GitHub (3 minutes)

1. In Terminal, in your agent-challenge folder:
   ```
   git add .
   git commit -m "DocForge: Research-to-Document Agent with Decentralized RAG"
   git push origin elizaos-challenge
   ```

2. If it asks for credentials, log in with your GitHub username and a personal access token
   (Go to GitHub → Settings → Developer Settings → Personal Access Tokens → Generate New Token)

---

## STEP 13: Submit on SuperTeam (5 minutes)

1. Go to: https://superteam.fun/earn/listing/nosana-builders-elizaos-challenge/
2. Fill in:
   - **GitHub fork link:** `https://github.com/YOUR-USERNAME/agent-challenge`
   - **Nosana deployment URL:** (the URL from Step 8)
   - **Agent description:** (copy the 300-word description from the README)
   - **Video demo:** Upload or link your video from Step 10
   - **Social media post:** Link to your post from Step 11
3. Submit!

---

## ✅ FINAL CHECKLIST

Go through this and check every box:

- [ ] Node.js 23+ installed
- [ ] ElizaOS CLI installed
- [ ] Docker Desktop installed and running
- [ ] 4 repos starred on GitHub
- [ ] Fork created and cloned
- [ ] DocForge files copied into repo
- [ ] .env configured
- [ ] `pnpm install` completed
- [ ] Local test passed (agent responds)
- [ ] Docker image built
- [ ] Docker image tested locally
- [ ] Docker image pushed to Docker Hub (public repo!)
- [ ] Nosana credits claimed
- [ ] Deployed to Nosana
- [ ] Deployment URL works and agent responds
- [ ] Video demo recorded (< 60 seconds)
- [ ] Social media post made (with #NosanaAgentChallenge and @nosana_ai)
- [ ] Code pushed to GitHub (elizaos-challenge branch)
- [ ] Submitted on SuperTeam

---

## 🆘 Troubleshooting

### "pnpm install" fails
Try: `npm install` instead

### "elizaos: command not found"
Try: `npx @elizaos/cli dev --character ./characters/agent.character.json`

### Docker build fails
- Make sure Docker Desktop is running
- Try `docker system prune` then build again

### Agent not responding on Nosana
- Check Nosana dashboard logs
- Make sure your Docker Hub repo is PUBLIC
- Verify environment variables in the job definition

### Can't push to GitHub
Generate a personal access token at:
GitHub → Settings → Developer Settings → Personal Access Tokens → Tokens (classic) → Generate new token
Use this token as your password when pushing.

---

Good luck! 🚀
