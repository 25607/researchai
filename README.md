---
title: ResearchAI 3.0
emoji: 🔎
colorFrom: indigo
colorTo: blue
sdk: gradio
sdk_version: 6.5.1
app_file: app.py
---

# ResearchAI 3.0

A single-user AI research assistant built with Python, LangChain, Gemini and Gradio. Includes Wikipedia excerpts, Crossref scholarly metadata, optional Tavily web search, three answer modes, three languages, text-based PDF analysis, short conversation memory, SQLite history, and TXT/PDF exports. The sources table lists URLs actually returned by the search tools; it does not independently fact-check the generated answer.

## Quick start in Google Colab

Open [Colab](https://colab.research.google.com/), choose File → Upload notebook, and select `ResearchAI_V3.ipynb`. Run the installation cell, then the application cell (or Runtime → Run all). Paste your existing Gemini API key into the hidden prompt, press Enter at the optional Tavily prompt if you don't have a key, and choose a new website password of at least 10 characters. Open the new `.gradio.live` URL and log in as `admin` with that password. The runtime and URL are temporary.

## Local setup (Mac/Linux)

Use Python 3.11 or 3.12, and install system dependencies for WeasyPrint and Noto fonts. On macOS, see https://doc.courtbouillon.org/weasyprint/stable/first_steps.html for current installation steps. On Debian/Ubuntu, install packages listed in `packages.txt`.

```sh
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
# Enter secrets privately into your terminal; don't commit them.
read -s GOOGLE_API_KEY; export GOOGLE_API_KEY
read -s RESEARCHAI_PASSWORD; export RESEARCHAI_PASSWORD
python app.py
```

If your default shell is zsh, use `read -s 'GOOGLE_API_KEY?Gemini API key: '` and `read -s 'RESEARCHAI_PASSWORD?Website password: '` in place of the two read commands, then export each variable. Open the local URL printed by Gradio. Set `TAVILY_API_KEY` in the environment to enable optional wider web search. The example `.env` is documentation only; this app reads environment variables, not `.env` files.

## GitHub / hosting

Create a repository and upload the source files, notebook (clear all outputs first), README, requirements, packages and .gitignore. Never upload actual API keys, passwords, downloaded reports or history databases. GitHub stores code; it does not host the Python backend. For a Hugging Face Gradio Space, copy app.py, README.md, requirements.txt and packages.txt, and set GOOGLE_API_KEY and RESEARCHAI_PASSWORD as **secrets**. Optionally add TAVILY_API_KEY. Compute-based Spaces may require a paid subscription; confirm pricing before deploying. The supplied project is prepared for deployment, not deployed. On hosted systems, the SQLite database persists only if the data directory is on a persistent volume; otherwise history may disappear on restart. Set RESEARCHAI_DATA_DIR to a private persistent directory if your host supplies one.

## Design and limitations

- Gemini is a hosted model; this project does not train an LLM. Model availability and API limits depend on your account.
- Wikipedia and Crossref need no separate API key. Crossref records may lack abstracts or full text. Tavily is optional and subject to its own quota/pricing. Search errors are surfaced, rather than inventing links.
- PDF analysis extracts text from up to 25 pages and 30,000 characters (15 MB max); scanned or encrypted PDFs are not supported. Use Uploaded PDF only to keep document text out of the external search tools. Extracted text is still sent to Gemini. Do not upload confidential documents.
- Memory is limited to four recent conversation turns; new sessions do not restore chat memory automatically. Document and web contexts are kept separate. Clear starts a new conversation.
- The history database is private to this single-admin app and may be lost when the Colab runtime resets. History deletion does not delete previously downloaded exports. For public or multi-user use, add proper user isolation, rate limits and privacy controls.
- TXT files preserve Markdown characters. PDF exports use Noto fonts for English, Hindi and Telugu; font availability depends on the host.
- The app and export/history paths were checked locally with a mocked AI response. Live Gemini, external research requests and hosted login/launch must be tested in your own environment.

## References

- LangChain agents: https://reference.langchain.com/python/langchain/agents/factory/create_agent
- Gradio: https://gradio.app/docs/gradio/blocks
- Crossref REST API: https://www.crossref.org/documentation/retrieve-metadata/rest-api/
- MediaWiki API: https://www.mediawiki.org/wiki/API:Main_page
- Tavily: https://help.tavily.com/articles/4840311948-tavily-search-api
