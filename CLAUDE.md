# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**Cluadeonthego** is a YouTube transcript extraction and processing application. The primary goal is to provide reliable transcript extraction from YouTube videos with support for multiple languages and formats.

**Current Development Branch**: `claude/youtube-transcript-extraction-Fr2nW`

## Architecture & Key Components

### External Services & MCP Tools

This project integrates with several MCP (Model Context Protocol) servers for extended functionality:

1. **n8n Workflow Automation** (`mcp__3c5481f8-173f-4107-970f-bde7712d8025`)
   - Used for workflow automation and data processing
   - Available tools: `search_workflows`, `execute_workflow`, `get_workflow_details`, `get_execution`
   - Useful for automating transcript extraction pipelines

2. **YouTube Transcript API Integration**
   - Primary method: `youtube-transcript-api` Python library
   - Handles direct YouTube transcript fetching
   - Supports fallback mechanisms for videos without native captions
   - May require special headers or authentication for certain videos

3. **WordPress Integration** (`mcp__5339db9f-c6dd-4ffc-872e-6536fd7e8bdd`)
   - Can store and manage transcripts in WordPress
   - Available for publishing extracted transcripts

4. **Gmail Integration** (`mcp__dd14b671-27cd-4ac5-8aba-2f99f390e999`)
   - For notifications and reporting transcript extraction status

### Known Limitations & Workarounds

- **YouTube Access Restrictions**: Some YouTube videos may block automated access (403 Forbidden). Workarounds include:
  - Using custom User-Agent headers
  - Implementing retry logic with exponential backoff
  - Checking if transcripts are available before attempting extraction
  - Using n8n workflows that may have different IP addresses/access patterns

- **Geographic Restrictions**: Video accessibility may vary by region. Test extraction with the target video URL directly.

## Development Workflow

### Branch Strategy
- Develop on assigned feature branch: `claude/youtube-transcript-extraction-Fr2nW`
- Commit early and often with clear, descriptive messages
- Push changes regularly: `git push -u origin claude/youtube-transcript-extraction-Fr2nW`

### Setting Up Development Environment

```bash
# Install dependencies (Python-based)
pip install youtube-transcript-api

# For workflow automation
pip install requests

# Optional: development tools
pip install pytest black flake8
```

### Common Development Commands

```bash
# Extract transcript from a single YouTube video
python -c "from youtube_transcript_api import YouTubeTranscriptApi; \
api = YouTubeTranscriptApi(); \
transcript = api.fetch('VIDEO_ID'); \
print('\n'.join([entry['text'] for entry in transcript]))"

# Test transcript extraction with error handling
python -m pytest tests/test_transcript_extraction.py -v

# Lint code
flake8 src/

# Format code
black src/
```

### Testing Single Scenarios

```bash
# Test with a specific YouTube video ID
python scripts/extract_transcript.py pH4_bkwO1JA

# Test n8n workflow execution
# Use the MCP tool: mcp__3c5481f8-173f-4107-970f-bde7712d8025__execute_workflow
```

## Code Organization (When Implemented)

Expected structure:
- `src/` - Core transcript extraction logic
- `scripts/` - Utility scripts for testing and deployment
- `tests/` - Unit and integration tests
- `workflows/` - n8n workflow definitions (if applicable)
- `config/` - Configuration files for different environments

## Common Tasks

### Extracting Transcripts

1. **Direct Python API**: Use `youtube-transcript-api` for straightforward extractions
2. **Via n8n Workflows**: For complex pipelines or scheduled extractions
3. **With Fallbacks**: Implement retry logic for videos that may have access restrictions

### Debugging YouTube Access Issues

- Verify the video ID is correct
- Check if transcripts are available: `YouTubeTranscriptApi.list(video_id)`
- Try with explicit language: `api.list(video_id)` to see available languages
- Monitor HTTP response codes (403 = blocked, 404 = not found, 429 = rate limited)
- Implement backoff strategies for 429 responses

### Integrating with Workflows

Use the MCP tools to:
1. Search for existing workflows: `search_workflows(query="youtube")`
2. Get workflow details: `get_workflow_details(workflowId=...)`
3. Execute workflows: `execute_workflow(workflowId=..., inputs={...})`

## Git Conventions

- Commit messages should be clear and reference the feature: "Add YouTube transcript extraction for video pH4_bkwO1JA"
- Push to the feature branch regularly to avoid losing work
- Before creating a PR, ensure:
  - Code is tested and working
  - No sensitive data (API keys, tokens) is committed
  - Branch is up to date with any upstream changes

## External Resources

- **youtube-transcript-api**: https://github.com/jdepoix/youtube-transcript-api
- **n8n Documentation**: Available through MCP tools
- **YouTube Data API**: For advanced scenarios beyond transcript extraction
