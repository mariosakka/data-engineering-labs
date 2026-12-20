# Lab 11 – redo the deployment with Eclipse (as in the slides)

Goal: get the Eclipse screenshots (slides 2-9). The site itself is already live, so deploy to the **existing** Web App.

- Existing Web App: `webapp-lab11-mms` (Windows, Java 17, Tomcat 9, Free F1, Spain Central)
- URL: https://webapp-lab11-mms-e0f2hyh4a6eabvgt.spaincentral-01.azurewebsites.net/HelloWorld.jsp
- Do NOT create a new Web App from Eclipse: the student subscription only allows 5 regions and Free (F1) quota is 0 in most of them.

## Who does what
- The Azure sign-in (Device Login) must be done by the account owner; nobody else can type the credentials.
- Everything else can be done by the user or by a session that has desktop computer use.

## Steps (screenshot each one)
1. **Install** (slide 2), files are in `Kits/`:
   - unzip `jdk-20_windows-x64_bin.zip`, set it as the JDK
   - unzip `eclipse-inst-jre-win64.zip`, run the installer, choose *Eclipse IDE for Enterprise Java and Web Developers*
   - Eclipse -> Help -> Eclipse Marketplace -> install **Azure Toolkit for Eclipse**
2. **Sign in** (slide 3): Azure Explorer -> Sign In -> Device Login -> copy the code, open the link in the browser, paste the code, sign in. Select the subscription.
3. **Project** (slides 4-6): File -> New -> Dynamic Web Project (name `Test4`, Tomcat runtime). Create `HelloWorld.jsp` in `src/main/webapp` (or import `Website code/Test4`, which already has it).
4. **Deploy** (slides 7-8): right-click the project -> Azure -> Deploy to Web App -> choose **Existing** -> `webapp-lab11-mms`.
   - If it fails with an authentication error: portal -> Web App -> Configuration -> General settings -> turn **SCM Basic Auth Publishing Credentials** On, then retry.
   - The page is currently served from the site root (`ROOT.war`). If Eclipse deploys `Test4.war` instead, the URL becomes `/Test4/HelloWorld.jsp`.
5. **Verify** (slide 9): portal.azure.com shows the resource; open the site link.

## Deliverables (slide 10)
- The link.
- Screenshots of the steps above. Add them to `Lab 11 - updated.docx` (Title + one short line + screenshot per step).

## Bonus (slides 11-17)
Not possible on the Free plan: MySQL In App fails with phpMyAdmin error #2002 (socket forbidden) and, when turned On, the site returns HTTP 500. Leave **MySQL In App Off**. Only a paid plan could run it.
