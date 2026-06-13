Here is the step-by-step walkthrough to wipe out the old setup and install the new one.

---

## Phase 1: Wipe the Old Folders

Make sure you are in your `~/Documents/Development/DevStack` directory, then run the following command to completely remove the old installations:

```bash
rm -rf data-formulator-dev data-formulator-express

```

Verify they are gone by running `ls -l`. You should only see your other projects (like `odoo`, `realtime-analytics`, etc.).

---

## Phase 2: Clone the Latest Version

Now, grab a fresh copy of the official repository from Microsoft. We will clone it into a single clean directory named `data-formulator`:

```bash
git clone https://github.com/microsoft/data-formulator.git
cd data-formulator

```

---

## Phase 3: Environment Setup

Before starting the servers, copy the template environment file so you can plug in your LLM API keys (OpenAI, Anthropic, etc.):

```bash
cp .env.template .env

```

*> **Tip:** Open this new `.env` file in your code editor and set your preferred provider settings (e.g., `OPENAI_ENABLED=true` and your API key) so you don't have to enter them every time you restart.*

---

## Phase 4: Install Dependencies & Run (Developer Mode)

For development, you will need two open terminal windows or tabs: one to run the Python backend server and one to run the TypeScript/Yarn frontend server.

### Terminal 1: The Backend (Python)

The documentation highly recommends using **`uv`** because it handles dependencies cleanly and is incredibly fast.

Inside the `data-formulator` directory, run:

```bash
# 1. Create the virtual environment and install backend dependencies
uv sync

# 2. Start the backend in developer mode (this won't auto-open a broken browser link)
uv run data_formulator --dev

```

*(If you don't have `uv` installed and prefer standard `pip`, use this instead)*:

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
data_formulator --dev

```

Leave this terminal running!

### Terminal 2: The Frontend (TypeScript)

Open a new terminal window, navigate back to your directory, and start the hot-reloading UI server:

```bash
cd ~/Documents/Development/DevStack/data-formulator

# 1. Install frontend NPM packages
yarn

# 2. Start the Vite development server
yarn start

```

---

## Testing Your Environment

Once `yarn start` finishes spinning up, open your browser and navigate to:
👉 **`http://localhost:5173`**

You are now fully set up. Any modifications you make to the frontend source files or backend logic will automatically compile and reload on the fly.