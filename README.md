# DeveloperPortfolio

I’m Dhani Singh, a first-semester BCA student studying Artificial Intelligence and Data Science at K.R. Mangalam University, Gurugram. For my CSE103 capstone, I profiled a Linux workstation, wrote two Bash utilities, and used a public API to inspect my own GitHub account.

[Read the capstone report (PDF)](Portfolio/CSE103_Capstone_Report.pdf) · [Visit my portfolio website](https://dhaniee0107-glitch.github.io/DeveloperPortfolio/) · [View my résumé (PDF)](Portfolio/resume.pdf)

## Explore the four questions

| Question | What I built | Evidence |
|---|---|---|
| **Q1 · Linux and binary numbers** | Profiled an Ubuntu WSL 2 workstation and worked through decimal-to-binary and binary-to-decimal conversions. | [System profile and worked conversions](Linux/system_profile.md) · [Four terminal command outputs](Linux/commands_output.txt) |
| **Q2 · Bash automation** | Wrote a [system reporter](ShellScripts/sysinfo.sh) and a [folder backup utility](ShellScripts/backup.sh) that timestamps the archive and logs its size. | [System report](ShellScripts/sysinfo_output.txt) · [Backup transcript](ShellScripts/backup_output.txt) · [Backup screenshot](Screenshots/backup_demo.png) |
| **Q3 · GitHub and REST APIs** | Fetched my [GitHub profile](API/github_profile.json) and [100 sample posts](API/sample_posts.json), then inspected the JSON with jq and Python. | [API findings](API/api_summary.md) · [Observed results](API/observed_output.txt) · [Repeat the requests](API/README.md) |
| **Q4 · Career portfolio** | Published this [HTML portfolio](index.html), prepared my résumé and mapped out a path towards data science. | [Learning roadmap](Portfolio/learning_roadmap.md) · [Profile screenshots](Screenshots/README.md) |

## Run the demonstration

From Ubuntu or WSL, clone the repository and run the following commands. The scripts use Bash and standard Linux utilities. The API examples use Python 3 and jq.

```bash
git clone https://github.com/dhaniee0107-glitch/DeveloperPortfolio.git
cd DeveloperPortfolio
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh "$PWD"
tail -1 ~/DeveloperPortfolio_Backups/backup.log
python3 API/read_api.py
jq length API/sample_posts.json
git log --oneline
```

The backup command writes a compressed archive to `~/DeveloperPortfolio_Backups/`. The Python reader uses the saved JSON files, so it can run offline.

## Profiles and screenshots

- **GitHub** · [Profile](https://github.com/dhaniee0107-glitch) · [Bio and skills](Screenshots/github_profile.png) · [DeveloperPortfolio repository card](Screenshots/github_profile_2.png)
- **LinkedIn** · [Profile](https://www.linkedin.com/in/dhani-singh-b41688436/) · [Profile header](Screenshots/linkedin_profile.png)
- **Earlier lab** · [Process monitoring in Windows Task Manager](Screenshots/lab1_task_manager.png)
