# Run the app on your own computer

Every teammate should be able to run the app locally, because the defense runs from whichever laptop is on the
projector. This takes about 10 minutes. Jenkins comes in phase 2 and will be added here.

## 1. Java

Install **Java 21** (Eclipse Temurin): https://adoptium.net/temurin/releases/?version=21

Check it in a terminal:

```
java -version
```

It should print `21.x`.

## 2. Tomcat 8.5.100 (the version from class)

Download from the Apache archive: https://archive.apache.org/dist/tomcat/tomcat-8/v8.5.100/bin/

| Your computer | File |
|---|---|
| macOS or Linux | `apache-tomcat-8.5.100.tar.gz` |
| Windows | `apache-tomcat-8.5.100-windows-x64.zip`, or the installer `apache-tomcat-8.5.100.exe` used in class |

Check the download against the `.sha512` file next to it in the archive:

```
# macOS / Linux
shasum -a 512 apache-tomcat-8.5.100.tar.gz

# Windows (PowerShell)
Get-FileHash apache-tomcat-8.5.100-windows-x64.zip -Algorithm SHA512
```

The hash must match the `.sha512` file. Then extract it anywhere outside this repo, and start it:

```
# macOS / Linux
apache-tomcat-8.5.100/bin/startup.sh

# Windows (zip)
apache-tomcat-8.5.100\bin\startup.bat
```

With the Windows installer, Tomcat runs as a service instead. Start it from `services.msc`.

Open http://localhost:8080/ and you should see the Tomcat page.

## 3. Deploy the app

From the repo folder:

```
# macOS / Linux
scripts/deploy.sh /path/to/apache-tomcat-8.5.100

# Windows
scripts\deploy.bat C:\path\to\apache-tomcat-8.5.100
```

Open http://localhost:8080/nathan-anita-or-leonid/

Quick check: type a name and press **Say hello**, then press it with an empty field to see the error,
then open **About this project**.

## Notes

- Run the deploy script again after every change. Tomcat reloads the folder by itself within a few seconds.
- Phase 2 replaces the manual step: Jenkins runs the same deploy script whenever `main` changes on GitHub.
- `scripts/deploy.sh` is tested on macOS. `scripts/deploy.bat` is not tested yet. If you're on Windows, please
  try it and fix it in a pull request.
- Stop Tomcat with `bin/shutdown.sh`, or `bin\shutdown.bat` on Windows.
