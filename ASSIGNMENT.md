# The assignment

Final project of "Introduction to DevOps" at HIT, lecturer Moshe Mamia. Shown in class on 2026-12-27.
**The official document is [`ASSIGNMENT.pdf`](ASSIGNMENT.pdf)** (the lecturer's PDF). If anything here disagrees with it,
the PDF wins. This text was first transcribed from class photos, kept in `slides/`. The lecturer's email address is
blacked out in the PDF and blurred in the photos because this repo is public.

From the PDF, not on the slides:

- Groups of 4. The project is **50% of the final grade**.
- Send it by **2027-01-09 at midnight**. After that date the grade goes down.
- The bonus asks for a "public IP"; we use a public address (`https://devops.automate-s.com/`), which serves the same purpose.

| Photo | What it shows |
|---|---|
| [`slides/1-scenario.jpg`](slides/1-scenario.jpg) | Background and the 10 scenario steps |
| [`slides/2-deliverables.jpg`](slides/2-deliverables.jpg) | The steps again and submission items a to i |
| [`slides/3-deliverables-k-l.jpg`](slides/3-deliverables-k-l.jpg) | Submission items a to l and the start of the defense |
| [`slides/4-defense-and-tips.jpg`](slides/4-defense-and-tips.jpg) | Defense instructions and the lecturer's tips |

## Background

You're a DevOps engineer working for "HIT" corporate. Your mission is to deliver your application from
development into production, using what you learned in the course: orchestrate, control, deploy, automate,
monitor, and performance test and analyze. **All of it should run as a CI/CD pipeline.**

## The scenario

1. Create or find a simple web application (JSP) with **at least one link, one button and one text input**.
2. Store the code in Git and GitHub.
3. Create a folder in Tomcat under `webapps` whose name includes your names.
4. Deploy the application into production, the Tomcat. Hint: a Jenkins job takes the code from GitHub into Tomcat.
5. **Bonus (+10):** expose the application to the internet with a public address, and perform steps 6 to 10
   against it without compromising on good results and graphs.
6. Create an **availability monitor** for the application (for example SiteMonitorLite or UptimeRobot).
   Trigger it from a Jenkins job **every 5 minutes**.
7. Automate a simple test with **5 validations** of the application's functionality, with Selenium IDE or similar.
   Trigger it from a Jenkins job.
8. Use Gatling to find the application's **max limit**.
9. Run a **3 minute load test** with Gatling, triggered from a Jenkins job.
10. Run a **3 minute stress test** with Gatling, triggered from a Jenkins job.

With the bonus the grade can reach 110.

## What to submit (12 items, by email)

- a) The JSP file
- b) Screenshot of the GitHub repo with the application in it
- c) Screenshot of the running application, URL visible (`localhost:8080/...`)
- d) Link to the public GitHub repo
- e) Monitor tool name, what it monitors, and a screenshot of it passing
- f) Selenium IDE file (`.side`)
- g) Screenshot of a passed Selenium run, and in words: which validations, what kind (positive, negative,
  verify versus assert) and why
- h) The HAR scenario in words (click on... -> type... -> click...)
- i) The HAR file
- j) The app's max limit, why that is the limit and how it was found
- k) 3 screenshots of the Gatling run summary in the terminal: max limit, load, stress
- l) 3 PDFs of the Gatling reports (print `index.html` to PDF): max limit, load, stress, with an explanation of
  why the results look the way they do and what happened in the system

Email subject: `Final Exercise from: <yournames>`. The address was given in class.

## Defense

- Demo from a laptop on the projector or Google Meet, 15 to 20 minutes.
- Live: make a small code change, push it to GitHub, and a predefined Jenkins job deploys it to Tomcat (as in step 4).
- Live: run steps 6 to 10.
- Questions on everything taught in the course. The defense is part of the grade.

## Lecturer's tips

- `index.jsp` examples can come from the internet or be generated with AI.
- Any monitoring tool is fine.
- There are many ways to run Selenium from Jenkins.
- Gatling cheat sheet: https://gatling.io/docs/gatling/reference/current/cheat-sheet/
- Gatling graphs reflect what actually happens, not what the script says.
