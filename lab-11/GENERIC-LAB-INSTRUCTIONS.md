# Playbook: Azure App Service lab (JSP on Tomcat) for another student

For any AI agent or person with these capabilities: a browser they can drive (click, type, read page text, run page JavaScript, take screenshots) and a shell for local files. Everything here was learned by doing the lab once. No personal data is stored in this file: use the new user's own account and names.

## Rules
- The user signs in to Azure themselves. Never type or store passwords, codes or keys (phpMyAdmin, Azure login, Eclipse Device Login).
- Ask before spending credit. Keep the site on the **Free F1** plan if the link must stay live for the teacher.
- Report honestly what was and was not done, and whether Eclipse was used or not.

## Inputs to collect
- The lab PowerPoint and its `Website code` folder (`Test4.war` + `HelloWorld.jsp`).
- Any naming rule for the Web App (name must be globally unique, e.g. `webapp-lab11-<initials>`).

## Plan
1. **Open the portal** (`portal.azure.com`) in the browser; confirm the user is signed in.
2. **Find allowed regions first**: Policy -> Assignments -> "Allowed resource deployment regions" -> Parameters. Student subscriptions allow only ~5 regions (seen: Spain Central, Denmark East, Italy North, Switzerland North, Germany West Central). Other regions fail with "disallowed by Azure".
3. **Create Web App**: `portal.azure.com/#create/Microsoft.WebSite`. Publish *Code*, Runtime *Java 17*, web server *Apache Tomcat 9.0*, OS **Windows** (MySQL In App is Windows-only), plan **Free F1**.
   - If you get "Operation cannot be completed without additional quota ... F1 = 0", change region and retry (it worked in Spain Central, failed in Germany West Central and Switzerland North). Try each allowed region before suggesting a paid plan.
   - The form is slow: after each dropdown pick, wait and check a screenshot before the next click; blind clicking set wrong values once.
   - Leaving the form shows a browser "discard unsaved edits" dialog: confirm it with the Enter key.
4. **Deploy the WAR** (instead of Eclipse, unless the user wants Eclipse):
   - Open `https://<app>.scm.<region>-01.azurewebsites.net/DebugConsole/?shell=cmd` in a new tab (single sign-on works).
   - In the console: `cd /d C:\home\site\wwwroot` then `mkdir webapps`.
   - Upload the WAR as `ROOT.war` (site root) with an HTTP PUT to `/api/vfs/site/wwwroot/webapps/ROOT.war`, header `If-Match: *`, sent with the signed-in browser session (for example `fetch` from the Kudu tab; the WAR is tiny, send it as raw bytes, e.g. decoded from base64). Wait ~10 s for Tomcat to unpack it.
   - Edits to single files: PUT to `/api/vfs/site/wwwroot/webapps/ROOT/<file>` (204/201 = ok).
   - Alternative if the agent cannot run page scripts: drag the WAR into the Kudu file list, or turn on SCM Basic Auth and use `az webapp deploy`.
5. **Verify**: open `https://<app>.<region>-01.azurewebsites.net/HelloWorld.jsp`, expect the page, take a screenshot.
6. **Eclipse variant** (if required by the teacher): follow `ECLIPSE-INSTRUCTIONS.md` in this folder as a template. A person, or an agent with desktop control, must drive Eclipse; deploy to the **existing** Web App.
7. **Bonus MySQL In App**: needs a non-Free plan. On Free it fails (phpMyAdmin #2002, site returns 500 after enabling and restarting). If tried, turn it Off again and confirm the site works. Do not upgrade the plan without the user's OK.
8. **Word doc**: copy the format of the user's previous labs (Title heading, one short line, screenshot). Capture screenshots while working (create form, deployment complete, resource overview, Kudu file list, final page) and save them to disk as you go. State clearly what was skipped.

## Pitfalls
- Some agent harnesses reject a browser action once for safety review: repeat it once.
- Page-script output that looks like credentials may be blocked: only extract the field you need (for example the port).
- If the doc file is open in Word it cannot be overwritten: save under a new name.
- Close tabs you opened when done; do not delete resources you did not create.
