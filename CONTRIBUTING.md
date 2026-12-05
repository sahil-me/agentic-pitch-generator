<!---
Copyright 2026 Sahíl Sharma. All rights reserved.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-->

# Contribute to Agentic Pitch Generator

Everyone is welcome to contribute, and we value every contribution. Code contributions are not the only way to support the project. Improving multi-agent orchestration, pitch generation prompts, visual direction workflows, Agent2Agent (A2A) protocol communication, Google Cloud Run deployment configurations, error handling, performance, security, testing, or documentation are all valuable ways to contribute to **Agentic Pitch Generator**.

This project was developed as part of hands-on exploration into building distributed multi-agent systems with Google Agent Development Kit (ADK), Agent2Agent (A2A) protocol, Gemini models, and serverless A2A services on Google Cloud Run (`visual-director`). Contributions that improve pitch quality, cross-agent interoperability, visual storyboard generation, maintainability, and practical cloud-native multi-agent patterns are especially welcome.

If you find this project helpful, consider sharing it with others, referencing it in your blogs or projects, discussing it on social platforms, or simply giving the repository a ⭐️ to support the project and the community.

**However you choose to contribute, please be mindful and respect our [Code of Conduct](https://github.com/sahil-me/agentic-pitch-generator/blob/main/CODE_OF_CONDUCT.md).**

## Ways to contribute

There are several ways you can contribute to **Agentic Pitch Generator**.

- **Pitch Generator Agent Workflows & Prompts:** Enhance concept ideation, audience targeting, narrative structuring, and pitch refinement prompts inside `pitch-generator/`.
- **Visual Director Agent & Creative Direction:** Improve storyboard descriptions, visual style guidelines, slide/scene layout recommendations, and creative asset prompts inside `visual-director/`.
- **Agent2Agent (A2A) Protocol & Orchestration:** Strengthen inter-agent task delegation, Agent Card discovery, structured payload exchange, and multi-turn collaboration between `pitch-generator` and `visual-director`.
- **Gemini Model Configuration:** Improve model selection, generation settings, structured output formatting (markdown decks, scene tables, creative briefs), and response consistency.
- **Cloud Run Deployment & Containerization:** Optimize `Dockerfile` builds, Cloud Run service configurations, environment variable injection, and service-to-service URL wiring.
- **Python & Dependency Management:** Maintain clean Python typing, async/sync execution, error handling, and `requirements.txt` consistency across `pitch-generator/` and `visual-director/`.
- **Performance Optimization:** Reduce inter-agent latency, optimize cold-start times on Cloud Run, and streamline multi-step pitch-to-visual generation pipelines.
- **Security & Credential Handling:** Help ensure safe handling of API keys, Google Cloud credentials, service URLs, `.env` isolation, and least-privilege IAM access.
- **Testing:** Add or improve unit tests, A2A endpoint contract checks, and end-to-end multi-agent integration tests.
- **Documentation:** Improve the `README`, setup instructions, architecture diagrams, local/Cloud Run deployment walkthroughs, and contribution guides.

> All contributions are valuable to the project and its learning community. 🥰

## Submitting a bug-related issue or feature request

Feel free to open an issue when you encounter a bug or have an idea for improving **Agentic Pitch Generator**. Include relevant error logs, reproduction steps, Python/ADK versions, or Google Cloud Run configuration context when appropriate.

Please check the existing issues before creating a new one. This helps avoid duplicate reports and makes it easier to track existing problems.

### Did you find a bug?

**Agentic Pitch Generator** becomes more reliable through community feedback, issue reporting, testing, and meaningful contributions.

Before reporting an issue, please make sure the bug has not already been reported under the repository's **Issues** section.

When submitting a bug report, please include the following information:
- Your operating system and development environment (e.g., Windows, macOS, Linux, Cloud Shell).
- Python version (`python --version`) and Google ADK / A2A SDK versions.
- Execution target (local ADK web/CLI runner, Docker container, or deployed Google Cloud Run services).
- Steps to reproduce the issue (including sample non-sensitive product/startup pitch prompts, if applicable).
- A short description of the expected behavior and what actually happened.
- Relevant error messages, stack traces, or Cloud Logging / terminal logs.
- The affected component, such as `pitch-generator/`, `visual-director/`, `Dockerfile`, or `requirements.txt`.
- Screenshots or terminal outputs, if applicable.
- Any other information that may help reproduce or understand the issue.

Please do not include **API keys**, **passwords**, **authentication tokens**, **service-account credentials**, `.env` **files**, **GCP project IDs/URLs with sensitive context**, or other **sensitive information** in an issue.

### Do you want a new feature?

If there is a new feature you'd like to see in **Agentic Pitch Generator**, please open an issue and describe:

1. **Motivation**

   Explain the problem, limitation, or use case that the feature would address.

2. **Feature Description**

   Describe the proposed feature and how you would expect it to work from a user or caller perspective.

3. **ADK, A2A Protocol & AI Integration**

   If the feature affects AI or inter-agent capabilities, explain how it should influence agent instructions, A2A message schemas, model selection, or pitch/visual output formatting.

4. **Service & Project Architecture**

   If the feature affects `pitch-generator`, `visual-director`, or Google Cloud Run deployment, describe the expected changes to modules, endpoints, or configuration files.

5. **Implementation Details**

   If you have an implementation idea, architecture suggestion, or code snippet, feel free to include it.

6. **Additional References**

   If the feature is inspired by an external project, paper, design, or technical reference, please include the relevant link.

A clear and well-written feature request makes it easier to evaluate and discuss the proposal.

## Do you want to improve Pitch Generator & Visual Director agents?

The `pitch-generator/` and `visual-director/` modules form the core distributed multi-agent pipeline that transforms raw ideas into structured pitches and visual direction plans.

You can contribute by:

- Refining system instructions and few-shot examples in `pitch-generator/` for compelling value propositions, market positioning, and narrative flow.
- Enhancing visual storytelling, scene composition, typography/color cues, and visual prompt generation in `visual-director/`.
- Improving A2A Agent Card definitions, remote agent discovery, and resilient fallback handling when downstream agents are unreachable.
- Ensuring clean separation between core agent definitions, A2A server wrappers, and Cloud Run deployment configurations.

## Do you want to improve Cloud Run deployment and A2A services?

The `visual-director` service is deployed to Google Cloud Run and invoked remotely over the Agent2Agent (A2A) protocol by `pitch-generator`.

You can contribute by:

- Improving Cloud Run deployment configurations, startup commands, and port/URL wiring for `visual-director`.
- Enhancing environment variable management (`GOOGLE_CLOUD_PROJECT`, `GOOGLE_CLOUD_LOCATION`, remote A2A service URLs) across local and Cloud Run setups.
- Keeping dependency specifications aligned across `pitch-generator/requirements.txt` and `visual-director/requirements.txt`.
- Improving parity between local multi-terminal ADK execution and deployed Cloud Run A2A services.

When modifying deployment or service configurations, ensure that environment variables remain cleanly decoupled and outputs stay clear and predictable.

## Do you want to improve testing and reliability?

Testing ensures both agents and their A2A communication remain stable and easy to maintain.

You can contribute by:

- Adding unit tests for agent configurations, prompt templates, and A2A payload parsing.
- Adding integration tests for cross-agent delegation between `pitch-generator` and `visual-director`.
- Testing error handling when remote A2A endpoints, Vertex AI / Gemini APIs, or credentials are unavailable.
- Improving test coverage and reproducible local setup instructions.

## Do you want to improve documentation?

We're always looking for improvements that make **Agentic Pitch Generator** clearer and easier to understand.

You can contribute by:

- Fixing typos or grammatical errors.
- Improving the `README` and local / Google Cloud Run setup guides.
- Documenting the project architecture, folder structure (`pitch-generator/` and `visual-director/`), A2A protocol flow, and service deployment steps.
- Adding example pitch prompts, multi-turn refinement workflows, and ADK Web UI / Cloud Run verification steps.

Documentation contributions are especially appreciated when they help new contributors understand the project, set up their environment, and get started safely.

## Fixing outstanding issues

If you notice an existing issue and have a fix in mind, feel free to **[start contributing](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/creating-a-pull-request)** and open a Pull Request.

### Making code changes

<details>
<summary><strong>Step-by-step contribution workflow</strong></summary>

#### 1. Fork the repository

Go to the [Agentic Pitch Generator repository](https://github.com/sahil-me/agentic-pitch-generator) on GitHub and click the **Fork** button.

#### 2. Clone your forked repository

Replace `<username>` with your GitHub username.

```bash
git clone https://github.com/<username>/agentic-pitch-generator.git
```

Navigate into the project directory:

```bash
cd agentic-pitch-generator
```

#### 3. Create a new branch

Create a separate branch for your feature or bug fix.

```bash
git checkout -b feature/your-feature-name
```

For a bug fix, you can use a name such as:

```bash
git checkout -b fix/issue-description
```

#### 4. Ensure Python and virtual environment tools are installed

Verify your Python installation:

```bash
python --version
```

#### 5. Install dependencies

Create and activate a virtual environment, then install dependencies for both agent services:

```bash
python -m venv .venv

# On Windows (PowerShell):
.venv\Scripts\Activate.ps1

# On macOS/Linux:
source .venv/bin/activate

pip install -r pitch-generator/requirements.txt

pip install -r visual-director/requirements.txt
```

#### 6. Configure environment variables

Configure your local `.env` files or environment variables (`GOOGLE_CLOUD_PROJECT`, `GOOGLE_CLOUD_LOCATION`, `GOOGLE_GENAI_USE_VERTEXAI`, and `VISUAL_DIRECTOR_URL`) according to the project's instructions, keeping `.env` untracked.

> Never commit API keys, tokens, `.env` files, service account JSON files, or secrets to the repository.

#### 7. Run the agents locally

Start `visual-director` and `pitch-generator` locally (in separate terminals) to verify end-to-end A2A communication before making changes:

```bash
# Terminal 1: Start Visual Director A2A service
cd visual-director
uvicorn agent:a2a_app --host 0.0.0.0 --port 8001

# Terminal 2: Start Pitch Generator ADK runner
cd pitch-generator
adk web
```

#### 8. Make your changes

- Develop the feature or fix the issue.
- Follow the existing project structure, Python naming conventions, and clean code practices.
- Keep changes focused and maintainable.
- Avoid unrelated modifications.
- Test your changes thoroughly across both `pitch-generator` and `visual-director`.

#### 9. Run tests

Run your test suite or verification scripts to ensure no regressions were introduced:

```bash
pytest
```

Verify that `pitch-generator` delegates visual tasks properly via A2A, `visual-director` returns structured visual direction, and errors are handled gracefully.

#### 10. Commit your changes

From the repository root, review the files you have changed and stage only the intended changes.

```bash
git status

git add <file-or-directory>

git commit -m "Describe your change"
```

Avoid committing `.env` files, virtual environments (`.venv/`), `__pycache__/`, build artifacts, or unrelated modifications.

#### 11. Push to your fork

```bash
git push origin feature/your-feature-name
```

Replace the branch name if you used a different one.

#### 12. Create a Pull Request

Open your fork on GitHub and create a Pull Request targeting the original `Agentic Pitch Generator` repository.

In your Pull Request description:
- Explain what you changed.
- Reference any related issue.
- Describe agent prompt, A2A protocol, or Google Cloud Run configuration updates.
- Include logs, test outputs, or ADK Web UI / Cloud Run screenshots when appropriate.

#### 13. Address feedback

If maintainers leave comments or request changes, address the feedback and push the required updates to your branch.

Thank you for taking the time to review and improve the project!

</details>

## Contribution Guidelines

To keep the project maintainable and welcoming:
- Keep Pull Requests focused on a single feature, fix, or improvement.
- Avoid unnecessary changes to unrelated files.
- Follow existing Python style guidelines and project conventions.
- Test changes locally or on Google Cloud Run before submitting a Pull Request.
- Keep API keys, credentials, .env files, and sensitive configuration out of the repository.
- Provide clear commit messages and Pull Request descriptions.
- Be respectful and constructive when reviewing or discussing contributions.

## I want to become a maintainer of the project. How do I get there?

**Agentic Pitch Generator** is a learning and demonstration project focused on building distributed multi-agent AI systems with Google ADK, A2A protocol, Gemini models, and Google Cloud Run.

Contributors interested in improving multi-agent workflows, pitch and visual direction prompts, A2A integrations, Cloud Run deployments, testing, documentation, and architecture are welcome.

If you are interested in contributing at a deeper level, consistently submitting meaningful improvements, reviewing Pull Requests, improving documentation, or helping maintain the project, feel free to get involved and collaborate.

Thank you for contributing to **Agentic Pitch Generator**! 🚀
