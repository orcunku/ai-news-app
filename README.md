# AI Tech News Aggregator
[Visit Live Site](https://bespoke-pika-79d19a.netlify.app/)

An automated pipeline that gathers the latest technology and AI news from multiple sources every day, uses AI to summarize each story into a clean headline and short summary, and serves them to a live web page where each headline expands into its full summary on click.

Built with no-code automation and free-tier services — total infrastructure cost: **$0**.

## How it works

```
RSS sources → n8n (daily) → Google Gemini (summarize) → Supabase (store) → Web page (display)
```

1. **n8n** runs on a daily schedule and reads RSS feeds from TechCrunch, The Verge, Ars Technica, and VentureBeat.
2. Each article is filtered to the last 24 hours, de-duplicated, and sent to the **Google Gemini API**, which returns a punchy headline and a 2–3 sentence summary.
3. Results are written to a **Supabase** (PostgreSQL) database via its REST API.
4. A lightweight **HTML/JavaScript** front-end reads from Supabase and renders an expandable news feed, hosted free on **Netlify**.

## Tech stack

- **n8n** — workflow automation
- **Google Gemini API** — AI summarization
- **Supabase** — PostgreSQL database + auto-generated REST API
- **JavaScript / HTML / CSS** — front-end
- **Netlify** — static hosting
- **RSS** — news sources

## Setup

1. Create a Supabase project and an `articles` table (schema in `schema.sql`).
2. Get a free Google Gemini API key from Google AI Studio.
3. Import `n8n-workflow.json` into n8n and fill in the placeholder values (`PASTE_...`) with your own keys and Supabase URL.
4. Add your Supabase URL and publishable key to `index.html`.
5. Deploy `index.html` to Netlify.

## Note on keys

This repository contains **no credentials**. All API keys and URLs are placeholders (`PASTE_...`) that you supply in your own environment. Never commit real secret keys to version control.

## What I learned

Building this meant debugging real production issues end to end: invalid JSON payloads, API rate limits, silent database write failures, and a workflow loop that skipped a step. The key lesson was isolating the system down to its simplest working piece, then adding complexity back one layer at a time.
