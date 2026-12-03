# DeveloperPortfolio

**Dhani Singh** · BCA in Artificial Intelligence & Data Science · K.R. Mangalam University, Gurugram<br/>
CSE103 — Computer Science Fundamentals & Career Pathways · Semester 1 · Section C · Roll 48

[Capstone report (PDF)](Portfolio/CSE103_Capstone_Report.pdf) · [Live portfolio](https://dhaniee0107-glitch.github.io/DeveloperPortfolio/) · [Technical résumé (PDF)](Portfolio/resume.pdf)

For this capstone, I documented the resources available to my Ubuntu workstation, automated project backups and analysed public API responses. The fourth part connects that work to my career portfolio and semester-wise learning plan.

## Guide to the submission

| Assignment | Work completed | Files to review |
| --- | --- | --- |
| **Q1 · Linux and binary representation** | Profiled the CPU, memory, storage and kernel under WSL 2. Converted 75 to binary by repeated division and 110101 to decimal using positional weights. | [System profile and worked conversions](Linux/system_profile.md) · [Command transcript](Linux/commands_output.txt) |
| **Q2 · Shell scripting** | Built a system reporter that ranks the three most CPU-intensive processes and a backup script that creates a timestamped archive and records its size. | [System reporter](ShellScripts/sysinfo.sh) · [Backup script](ShellScripts/backup.sh) · [Backup demonstration](Screenshots/backup_demo.png) |
| **Q3 · Git and REST APIs** | Retrieved a GitHub user profile and a collection of JSONPlaceholder posts. Used jq and Python to inspect the saved responses and documented successful and missing-resource requests. | [GitHub JSON](API/github_profile.json) · [Posts JSON](API/sample_posts.json) · [API findings](API/api_summary.md) · [Python reader](API/read_api.py) |
| **Q4 · Career portfolio** | Published a GitHub Pages website, prepared a one-page technical résumé and set learning milestones for a data science specialization. | [Website source](index.html) · [Learning roadmap](Portfolio/learning_roadmap.md) · [Profile evidence](Screenshots/README.md) |

## Reproduce the technical work

The recorded runs used Ubuntu 26.04.1 LTS under WSL 2. Use a Linux terminal with Git, Bash, standard GNU utilities, Python 3 and jq. Repeating the live API requests also requires curl and internet access.

```bash
git clone https://github.com/dhaniee0107-glitch/DeveloperPortfolio.git
cd DeveloperPortfolio
```

### Inspect the workstation

```bash
./ShellScripts/sysinfo.sh
```

The saved run detected a six-core AMD Ryzen 7 7445HS and 7.4 GiB of total memory in the Linux environment. Memory usage and the process ranking are measured at runtime. The system profile distinguishes the host SSD from the virtual disk visible to Ubuntu. [Saved system report](ShellScripts/sysinfo_output.txt) · [Hardware inspection commands](Linux/README.md)

### Create and inspect a backup

```bash
./ShellScripts/backup.sh "$PWD"
backup_dir="$HOME/DeveloperPortfolio_Backups"
tail -n 1 "$backup_dir/backup.log"
```

A successful run prints the archive filename and its size in bytes. The archive is written outside the project under `~/DeveloperPortfolio_Backups/` and excludes Git metadata. To inspect it, pass the printed filename to `tar -tzf` in that directory. The script also reports a usage error for a missing argument and an error for a nonexistent folder. [Saved archive and log verification](ShellScripts/backup_output.txt)

### Inspect the API responses

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
jq length API/sample_posts.json
python3 API/read_api.py
```

The posts file contains **100 entries**. In the captured GitHub response, the display name was `null`, the public repository count was **8**, and the follower count was **2**. These are values from the saved response. To compare them with current values, follow the live request example, which writes fresh downloads to a temporary directory. [Live request commands](API/README.md) · [Recorded HTTP and jq output](API/observed_output.txt)

The project history is available with `git log --oneline`. Individual commits record the system documentation, executable scripts, API data, career materials and report.

## Career direction and profiles

My next milestone is to implement five data structures and work towards the HackerRank Python (Basic) certification by the end of Semester 2. I then plan to use pandas, NumPy and scikit-learn in a Student Marks Predictor project.

- **GitHub** · [Public profile](https://github.com/dhaniee0107-glitch) · [Bio and skills table](Screenshots/github_profile.png) · [DeveloperPortfolio repository card](Screenshots/github_profile_2.png)
- **LinkedIn** · [Public profile](https://www.linkedin.com/in/dhani-singh-b41688436/) · [Profile header](Screenshots/linkedin_profile.png)
- **Earlier lab evidence** · [Windows Task Manager process observation](Screenshots/lab1_task_manager.png)
