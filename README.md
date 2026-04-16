# AI-Powered DevOps Assistant (Self-Hosted)

## Overview
This project demonstrates a fully self-hosted AI architecture deployed on AWS EC2. It utilizes a local LLM (Gemma 2B) running via Ollama to automate DevOps tasks while maintaining 100% data privacy for sensitive server logs.

## Key Features
* **Infrastructure as Code:** Automated AWS resource provisioning using AI-generated Terraform scripts.
* **Private Log Analysis:** A custom Bash automation tool (`ai-monitor.sh`) that reads local system logs and queries the containerized AI for immediate security diagnosis.
* **Hybrid AI Strategy:** Leverages local LLMs for secure data processing and cloud LLMs for complex architectural reasoning.

## Tech Stack
* **Cloud:** AWS EC2 (t3.large), S3, IAM
* **AI/ML:** Gemma 2B, Ollama
* **DevOps:** Terraform, Docker, Bash Scripting, Linux (Ubuntu)
