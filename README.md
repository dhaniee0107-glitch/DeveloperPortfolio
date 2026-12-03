# DeveloperPortfolio

CSE103 Beginner Developer Ecosystem Portfolio by **Dhani Singh**, first-semester BCA (AI & Data Science), K.R. Mangalam University.

| Question | Work and evidence |
|---|---|
| 1. Linux and binary representation | [System profile and conversions](Linux/system_profile.md) · [Linux command transcript](Linux/commands_output.txt) |
| 2. Bash automation | [System report script](ShellScripts/sysinfo.sh) · [System report output](ShellScripts/sysinfo_output.txt) · [Backup script](ShellScripts/backup.sh) · [Archive and log verification](ShellScripts/backup_output.txt) · [Backup output screenshot](Screenshots/backup_demo.png) |
| 3. GitHub and APIs | [API summary](API/api_summary.md) · [GitHub response](API/github_profile.json) · [Sample posts](API/sample_posts.json) · [Observed output](API/observed_output.txt) · [Python reader](API/read_api.py) |
| 4. Career portfolio | [Résumé](Portfolio/resume.pdf) · [Learning roadmap](Portfolio/learning_roadmap.md) · [Portfolio website source](index.html) |

## Live demonstration

From a Linux clone with Bash, standard GNU utilities, curl, jq and Python 3:

```bash
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh "$PWD"
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
jq length API/sample_posts.json
python3 API/read_api.py
git log --oneline
```

The backup script writes archives and a log to `~/DeveloperPortfolio_Backups/`. It excludes Git metadata.

[GitHub profile](https://github.com/dhaniee0107-glitch) · [LinkedIn profile](https://www.linkedin.com/in/dhani-singh-b41688436/)

[Live portfolio](https://dhaniee0107-glitch.github.io/DeveloperPortfolio/) · [Lab 1 Task Manager screenshot](Screenshots/lab1_task_manager.png)
