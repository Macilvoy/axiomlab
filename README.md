# AxiomLab

An extensible AI evaluation and benchmarking platform for LLMs, coding agents, reasoning, tool use, memory, and autonomous workflows.

## Features

- OpenAI-compatible API support for local model evaluation.
- Integrations for Codex, Antigravity, and Mistral Vibe.
- Automated task validation and scoring.
- Historical benchmark report rescoring.
- Interactive dashboard for model rankings and comparisons.
- Task-level response inspection.
- Execution telemetry: latency, token usage, time to first token, and generation speed.

## Requirements

- Python 3.13 recommended.
- An OpenAI-compatible inference server for local benchmarks.
- Optional: Codex CLI, Antigravity CLI, or Mistral Vibe.

## Installation

```powershell
git clone https://github.com/Macilvoy/axiomlab.git
cd axiomlab
py -3.13 -m venv .venv
.venv\Scripts\Activate.ps1
```

## Configuration

Edit `config/benchmark.json` to configure the inference endpoint and benchmark settings.

The default configuration uses:

- API endpoint: `http://127.0.0.1:1234/v1`
- Model: `auto`
- Optional API key through an environment variable.

To use a separate local configuration:

```powershell
$env:AXIOMLAB_CONFIG = "config/benchmark.local.json"
```

Keep API keys and machine-specific configuration out of version control.

## Run a benchmark

```powershell
python runner/run_benchmark.py
```

The runner validates the bundled tasks, connects to the configured API, executes the benchmark suite, and saves a JSON report under `results/`.

## Dashboard

On Windows, launch:

`dashboard/start_dashboard.bat`

Alternatively:

```powershell
python dashboard/server.py
```

Open [http://127.0.0.1:8766](http://127.0.0.1:8766).

Dashboard capabilities include:

- Model rankings and comparisons.
- Category-level performance.
- Benchmark run history.
- Task and response inspection.
- Speed, latency, reliability, and efficiency analytics.
- Local and hosted-agent benchmark execution.
- Report rescoring and management.

## Hosted-agent runners

AxiomLab includes optional integrations for:

```powershell
python runner/run_codex.py --help
python runner/run_hosted_agent.py --help
python runner/run_vibe.py --help
```

These runners support explicitly selected tasks and models. Hosted-agent execution requires explicit confirmation.

## Validation

Validate the bundled benchmark tasks:

```powershell
python runner/validate_results.py --tasks-only
```

Validate a benchmark report:

```powershell
python runner/validate_results.py results/YOUR_RUN.json
```

## Scoring

```powershell
python runner/score_results.py results/YOUR_RUN.json
```

Scored reports are saved separately from the original run.

## Tests

```powershell
python -m unittest discover -s tests -v
```

## Initial benchmark suite

| Category | Tasks |
|---|---:|
| Agent | 10 |
| Coding | 10 |
| Frontier | 15 |
| Memory | 10 |
| Reasoning | 10 |
| Structured output | 10 |
| Legacy-compatible TS | 10 |
| **Total** | **75** |

Task IDs and legacy category mappings are preserved for compatibility.

## Project structure

- `config/`  -  benchmark configuration.
- `dashboard/`  -  dashboard interface and server.
- `runner/`  -  execution, integrations, validation, and scoring.
- `tasks/`  -  benchmark task definitions.
- `tests/`  -  automated tests.
- `manual_benchmark/`  -  manual evaluation tools and templates.

## Architecture

AxiomLab separates four concerns:

1. **Platform:** runners, provider integrations, scoring, reports, and dashboard.
2. **Benchmark suites:** tasks, categories, evaluators, and metadata.
3. **Provider profiles:** endpoint, authentication, model, and API compatibility.
4. **Execution profiles:** sampling, token limits, repeats, timeouts, and telemetry.

The initial 75-task suite is a starting point, not a limit on the platform's future scope.

## License

License and contribution terms will be specified before the first public release.