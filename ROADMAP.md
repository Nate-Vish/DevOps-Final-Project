# Roadmap

How we get from an empty repo to a passed defense. Each phase says what "done" means and which submission items
it produces (letters from `ASSIGNMENT.md`). Once phase 2 works, phases 3, 4 and 5 can run in parallel, one person each. Phase 6 waits for the max limit from phase 5.

## Phase 0: decisions (before any install)

- **Production machine. Decided:** Jenkins, Tomcat, Gatling, the Selenium runner and the tunnel all run on
  Nathan's MacBook Pro at home; he presents from his MacBook Air. The others develop and push to GitHub.
- **Tomcat folder name. Decided:** `nathan-anita-or-leonid`.
- **Dates. Decided:** submission 2027-01-09, defense 2027-01-10.

## Phase 1: the web app (scenario step 1) → items a, c

- `app/index.jsp` with a link, a button and a text input, plus `app/about.jsp` for the link to open.
- Typing a name and pressing the button shows a greeting. An empty name shows an error, which gives the Selenium
  test a negative case.
- Every element has a stable `id` for Selenium.
- **Done:** the page runs in Tomcat 8.5.100 at `localhost:8080/<folder>/`, and the input, button, link and error all work.

## Phase 2: Git, GitHub and deploy by Jenkins (steps 2, 3, 4) → items b, d

- Install Jenkins LTS on the production machine (Nathan's Pro). Tomcat runs on Java 21 (see `AGENTS.md`, Versions).
- Job `deploy-to-tomcat`: pulls this repo and copies `app/` into `webapps/<folder>/`.
- Trigger: **Poll SCM every minute.** A local Jenkins can't receive GitHub webhooks without a public address, and
  polling is enough for defense item D, where a live push has to reach Tomcat by itself.
- **Done:** a one-word change pushed to GitHub shows up in the browser within about a minute, with nobody touching Jenkins.

## Phase 3: availability monitor (step 6) → item e

- Job `monitor-availability` on a 5-minute cron (`H/5 * * * *`). It requests the page, checks for HTTP 200 and for
  a known text, and fails the build if either is missing. Jenkins build history then doubles as the uptime record.
- With the bonus public address (phase 7), also add UptimeRobot, which needs an address it can reach from the internet.
- Check with the lecturer that a Jenkins status check counts as a "monitor tool" for item e. If not, UptimeRobot becomes required, and so does phase 7.
- **Done:** a run of green builds every 5 minutes, then one red build when Tomcat is stopped.

## Phase 4: Selenium test with 5 validations (step 7) → items f, g

- Record in Selenium IDE (browser extension), save `selenium/app.side`.
- Five validations, mixing `assert` (stop on failure) and `verify` (record and continue):
  1. assert the page title
  2. verify the link text, click it, assert the about page heading, go back
  3. type a name, click the button, assert the greeting text (positive test)
  4. clear the field, click the button, assert the error message (negative test)
  5. verify the input box and the button are present and enabled
- Job `selenium-test`: runs the `.side` file headless with `selenium-side-runner`.
- **Done:** a green Jenkins build, plus a screenshot of the passed run in Selenium IDE.

## Phase 5: HAR scenario and Gatling max limit (step 8) → items h, i, j, k, l

- Record a HAR of one user flow on our app (open the page, type a name, click the button, open the link) and
  convert it with the Gatling recorder (HAR mode, no static resources).
- Simulation `MaxLimit`: raise the arrival rate step by step until errors appear or response times break.
  The last healthy step is the max limit.
- **Done:** a number we can defend ("about N requests per second, because above it ..."), plus the terminal summary
  screenshot and the report PDF.

## Phase 6: load and stress tests (steps 9, 10) → items k, l

- `LoadTest`: a steady 3 minutes **below** the max limit (around 70%). The expected result is flat response
  times and no errors.
- `StressTest`: 3 minutes ramping **past** the max limit. The expected result is rising response times, then errors.
- Jobs `gatling-max-limit`, `gatling-load`, `gatling-stress` each run `gatling.sh -rm local -s <class>` and archive the report.
- **Done:** two reports, each with a terminal summary screenshot, a PDF, and a written "what happened in the system".

## Phase 7 (bonus, +10): public address (step 5). Live since 2026-12-27

- **https://devops.automate-s.com/** : a Cloudflare Tunnel from Nathan's MacBook Pro to its local Tomcat, with no port opened on any router. Nathan's domain `automate-s.com` and its main site are untouched; only a `devops` DNS record was added.
- The tunnel routes only `/nathan-anita-or-leonid/`; the bare address forwards to it (Tomcat's `ROOT` app is a one-line redirect); every other Tomcat path answers 404, because Tomcat 8.5 is past end of life.
- The tunnel's config and key stay on Nathan's Pro, never in this repo.
- Still to check: Cloudflare may slow or block high request rates, which would spoil the Gatling graphs (phase 5).
- Point the monitor (UptimeRobot), Selenium and Gatling at the public address, and rerun phases 3 to 6.
- Risk: the tunnel adds latency and its own limits, and the graphs must still look good. Measure, don't assume.
- **Done:** everything from phases 3 to 6 also passes against the public URL.

## Phase 8: submission and defense

- **Submission by email: 2027-01-09. Defense: 2027-01-10.**
- Defense setup: everything runs on Nathan's MacBook Pro at home; he presents it from his MacBook Air.
- Every teammate can run the app on their own laptop (`SETUP.md`), so any of us can present.
- Collect the 12 items in `submission/`, write the explanations, and send the email.
- Rehearse the defense: a live code change, the push, Jenkins deploys it, then steps 6 to 10, all within 15 minutes.
- Everyone can answer questions on every phase, not only their own.
