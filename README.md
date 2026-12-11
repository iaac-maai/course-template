<!--
╔══════════════════════════════════════════════════════════════════════════╗
║  FACULTY: SET UP YOUR COURSE FROM THIS TEMPLATE (delete this block after)  ║
╚══════════════════════════════════════════════════════════════════════════╝

1. Create your repo from this template:
     gh repo create iaac-maai/<year>-<term>-<course>-course --public --template iaac-maai/course-template --clone
   e.g. iaac-maai/2627-t2-xyz1-course   (<course> = short code, lowercase, e.g. aim1)
   Or on GitHub: "Use this template" → Owner: iaac-maai.

2. Replace every <PLACEHOLDER> in this README (search for "<").
3. Rename / add / remove the Session_N/ folders to match your course
   (each needs docs/ and submissions/). Update the table in section 1.
4. Put lecture notebooks in Session_N/docs/ and pin packages in requirements.txt.
5. When groups hand in, link each repo as a submodule:
     tools/add_submission.sh Session_1 2627-t2-xyz1-g03-data-exploration
     git push
   Check all names at any time with: python tools/check_submissions.py
6. To update submissions to their latest commit (e.g. after a resubmission):
     git submodule update --remote --merge && git commit -am "Update submissions" && git push

Conventions: https://github.com/iaac-maai/.github/discussions/1 (naming)
             https://github.com/iaac-maai/.github/discussions/2 (course structure)
Reference course: https://github.com/iaac-maai/2627-t1-aim1-course
-->

# <YEAR> - <COURSE TITLE>
## <COURSE SUBTITLE>

General repository for **<Course title>** (<course code>, Term <N>, IAAC MaAI).

It contains the lecture material for each session and links every group's submission through **git submodules**. Each group keeps its work in its own repository inside the [iaac-maai](https://github.com/iaac-maai) organization, and this repository only points to it. Nobody pushes to this repository except the course maintainers, so there are no conflicts with branches or version control.

**Faculty:** <Name> · <Name>

---

## Table of contents

1. [Repository structure](#1-repository-structure)
2. [Before you start](#2-before-you-start)
3. [Clone and keep up to date](#3-clone-and-keep-up-to-date)
4. [Set up the Python environment](#4-set-up-the-python-environment)
5. [Create your submission repository](#5-create-your-submission-repository)
6. [Hand in your submission](#6-hand-in-your-submission)
7. [Troubleshooting](#7-troubleshooting)

---

## 1. Repository structure

```
<year>-<term>-<course>-course/
├── Session_1/
│   ├── docs/              # lecture notebooks, data/ (not committed), figures
│   └── submissions/       # group submissions (submodules: g01, g02, ...)
├── Session_2/             # same structure
├── final_project/
│   ├── docs/
│   └── submissions/
├── readme_resources/      # images used in this README
├── tools/                 # maintainer scripts (add_submission.sh, check_submissions.py)
├── .gitignore
├── .gitmodules            # list of linked submission repos (students don't edit)
├── requirements.txt
├── LICENSE
└── README.md
```

| Folder | Content | Submission repo name |
|---|---|---|
| `Session_1/` | <topic> | `<year>-<term>-<course>-gNN-<topic-slug>` |
| `Session_2/` | <topic> | `<year>-<term>-<course>-gNN-<topic-slug>` |
| `final_project/` | <topic> | `<year>-<term>-<course>-gNN-final-<project-name>` |

---

## 2. Before you start

Install once: [Git](https://git-scm.com/downloads), [GitHub CLI](https://cli.github.com) (recommended), Python 3.12 or [Miniconda](https://www.anaconda.com/download), and [VS Code](https://code.visualstudio.com) with the *Python* and *Jupyter* extensions.

1. **Accept the invitation to the [iaac-maai](https://github.com/iaac-maai) organization.** You need it to create your submission repository.
2. Tell git who you are:
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "your.email@students.iaac.net"
   ```
3. With the GitHub CLI: `gh auth login` → *GitHub.com* → *HTTPS* → *Login with a web browser*.

---

## 3. Clone and keep up to date

```bash
git clone --recurse-submodules https://github.com/iaac-maai/<year>-<term>-<course>-course.git
cd <year>-<term>-<course>-course
```

New material is pushed for each session. To get it:

```bash
git pull --recurse-submodules
git submodule update --init --recursive
```

> ⚠️ **Do not edit the lecture notebooks in this repository**, or `git pull` will fail with a conflict. Copy them into **your own submission repository** and work there. If a pull already fails: `git stash` (keep your changes aside) or `git restore .` (discard them).

---

## 4. Set up the Python environment

Run from the root of the repository. Choose **one**:

```bash
# A) venv
python -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\Activate.ps1
pip install -r requirements.txt ipykernel

# B) conda
conda create -n <course> python=3.12
conda activate <course>
pip install -r requirements.txt ipykernel
```

In VS Code: open a notebook → **Select Kernel** → pick `.venv` or `<course>`.

---

## 5. Create your submission repository

Each submission is a **separate repository inside iaac-maai**, never on your personal profile. Name it following the [naming convention](https://github.com/iaac-maai/.github/discussions/1):

```
<year>-<term>-<course>-g<NN>-<what-it-is>
```

All lowercase, hyphens only, group number with two digits. Example: `<year>-<term>-<course>-g03-<topic-slug>`.

```bash
# create it OUTSIDE the course repo folder
gh repo create iaac-maai/<repo-name> --public --clone --add-readme --gitignore Python
cd <repo-name>
```

Or on the website: **iaac-maai → New repository**, Owner `iaac-maai`, tick *Add a README*, `.gitignore` *Python*.

Every submission needs:

- **`README.md`**: title, group members, the session it belongs to, use case, dataset (with link), how to run it, and results with a figure or two.
- **`requirements.txt`**: the packages your notebook uses.
- **`.gitignore`**: never commit virtual environments, large datasets or secrets (`.env`, `kaggle.json`, API keys).
- **Notebooks** that run top to bottom (**Restart & Run All**) with outputs kept.

```bash
git add . && git commit -m "Describe what you did" && git push
```

---

## 6. Hand in your submission

1. Push your final version to **`main`** before the deadline.
2. Send the repository URL to the course maintainers.
3. The maintainers link it into `Session_N/submissions/gNN` as a submodule. The course repo records the **exact commit**, so later pushes don't change your submission unless the maintainers update the link.

---

## 7. Troubleshooting

| Problem | Fix |
|---|---|
| Submission folders are empty after cloning | `git submodule update --init --recursive` |
| `git pull` fails because of local changes | `git stash` or `git restore .`, then pull again |
| `ModuleNotFoundError` in a notebook | Wrong kernel: select your environment, or `pip install -r requirements.txt` |
| Can't create a repository in iaac-maai | Accept the org invitation, then ask the maintainers |
| Repo has the wrong name | **Settings → General → Repository name**, then `git remote set-url origin <new-url>` |
| Pushed a large file or a secret | Tell the maintainers. Deleting it in a new commit does **not** remove it from history |

---

## License

[MIT](LICENSE) © <year> IAAC - MAAI
