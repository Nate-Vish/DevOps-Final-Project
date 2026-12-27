# Team notes for people and their AI agents

Everyone on the team works with their own Claude (or another agent) on a clone of this repo.
This file is the shared context: read it first, then `ASSIGNMENT.md`. `CLAUDE.md` is a link to this file.

## What we're building

A small JSP web app, deployed to Tomcat by Jenkins straight from this repo, then monitored, tested with
Selenium and load tested with Gatling, each triggered from Jenkins. The full task is in `ASSIGNMENT.md`.

## Status

- 2026-12-27: repo opened. Roadmap written (`ROADMAP.md`).
- 2026-12-27: phase 1 done: `app/` runs in Tomcat 8.5.100 as `webapps/nathan-anita-or-leonid/`, copied by hand until Jenkins does it in phase 2.
- 2026-12-27: decided: we do the bonus, on a public subdomain of Nathan's domain `automate-s.com` (phase 7).
- 2026-12-27: public address live at https://devops.automate-s.com/ through a Cloudflare Tunnel from Nathan's MacBook Pro.
  Only the app folder is reachable; the bare address forwards to it; every other Tomcat path answers 404. The team opened it.
- 2026-12-27: `SETUP.md` and `scripts/deploy.sh` / `deploy.bat` let every teammate run the app locally.
- 2026-12-27: lecturer's rule: on defense day everything (Tomcat, Jenkins, monitor, Selenium, Gatling, public address) runs on one computer.
- 2026-12-27: decided: submission by email on **2027-01-09**, defense on **2027-01-10**. We do the bonus.
- 2026-12-27: decided: the whole pipeline runs on Nathan's MacBook Pro at home; on defense day he presents it from his MacBook Air.
- Keep this list current. One line per change of state, with the date.

## Key dates and links

| What | Where or when |
|---|---|
| The app, live | https://devops.automate-s.com/ |
| This repo | https://github.com/Nate-Vish/DevOps-Final-Project |
| Submission (12 items, by email) | 2027-01-09 |
| Defense | 2027-01-10 |

## Team

Nathan (repo owner), Anita, Or, Leonid.

## Open decisions

- Confirm with the lecturer that presenting the Pro from the Air meets his one-computer rule. If not, Nathan brings the Pro to class.
- Selenium IDE (`.side` file, item f) versus Playwright. The submission names `.side`, so Selenium IDE is the safe pick.
- Whether a Jenkins status check counts as the "monitor tool" for item e, or UptimeRobot is needed.

## Planned layout

| Path | What goes there |
|---|---|
| `app/` | The JSP application, copied by Jenkins into Tomcat `webapps/<our-names>/` |
| `scripts/` | `deploy.sh` and `deploy.bat`: copy `app/` into Tomcat. Used by hand now, by Jenkins in phase 2 |
| `jenkins/` | Job definitions or a `Jenkinsfile` for deploy, monitor, Selenium and Gatling |
| `selenium/` | The `.side` file and how to run it headless |
| `gatling/` | Simulations for max limit, load and stress, plus the HAR they came from |
| `submission/` | Screenshots and PDFs for the 12 items |

## How we work

- **Manual first (team rule, 2026-12-27).** The lecturer asks how we did each step, so we do it ourselves, by hand:
  in the Jenkins web UI, in the terminal, in the browser. Agents guide step by step (what to click or type, why, and
  what you should see), then check the result. An agent does not run a step for us unless we ask it to.
- Branch per task, pull request into `main`, one teammate looks at it before merging.
- Write the task you're taking as a GitHub issue first, so two people don't build the same thing.
- **This repo is public.** No passwords, tokens, API keys, personal phone numbers or home IP addresses in it.
  Jenkins credentials and monitor keys stay in Jenkins or on your machine.
- Downloaded tools (Tomcat, Jenkins, Gatling bundles) are not committed. Write the exact version and download
  link in the folder's README instead.
- Code, comments and commit messages in English. A commit message says why.

## Versions we use

- Tomcat 8.5.100 (the version from class), running on Java 21. Its JSP compiler is older than Java 21 and fails on
  some calls (`System.getProperty` gave "System cannot be resolved"). Keep JSP code plain; if that error appears, run Tomcat on Java 17.
- Gatling 3.10.4 (the version from class).

## Traps already hit

- In JSP an HTML comment that holds `<%= %>` still runs. Use `<%-- --%>`.
- Quotes copied from the slides are curly and break JSP. Type straight quotes.
- Gatling's built-in sample site (`computer-database.gatling.io`) no longer resolves.
- Gatling's interactive menu doesn't accept piped input. Pass the simulation with `-s <class>`.
