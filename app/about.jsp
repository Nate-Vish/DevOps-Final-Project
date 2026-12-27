<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<%-- session="false": the app keeps no state, and under Gatling every virtual user would otherwise leave a session in memory. --%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>About - HIT DevOps Final Project</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header class="hero">
    <p class="eyebrow">HIT DevOps Final Project</p>
    <h1 id="about-title">About this project</h1>
    <p class="lead">A small app with a full delivery pipeline behind it.</p>
    <img class="banner" src="img/hero.jpg" alt="Code moving through build, test and deploy to a monitored server">
  </header>

  <main class="card">
    <h2>The pipeline</h2>
    <p>Built by Nathan, Anita, Or and Leonid.</p>
    <ul class="stages" id="stages">
      <li><strong>Deploy:</strong> Jenkins pulls this app from GitHub and copies it into Tomcat.</li>
      <li><strong>Monitor:</strong> an availability check runs every 5 minutes.</li>
      <li><strong>Test:</strong> Selenium runs 5 validations on every build.</li>
      <li><strong>Performance:</strong> Gatling finds the max limit, then runs load and stress tests.</li>
    </ul>

    <a class="link" id="home-link" href="index.jsp">&larr; Back to the app</a>
  </main>

  <footer>Introduction to DevOps, HIT</footer>
</body>
</html>
