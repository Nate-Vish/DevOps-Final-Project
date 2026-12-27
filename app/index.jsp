<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<%-- session="false": the app keeps no state, and under Gatling every virtual user would otherwise leave a session in memory. --%>
<%!
    // Escape user input before writing it back into the page, so a typed <script> is shown as text, not run.
    private String escapeHtml(String s) {
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '<') out.append("&lt;");
            else if (c == '>') out.append("&gt;");
            else if (c == '&') out.append("&amp;");
            else if (c == '"') out.append("&quot;");
            else if (c == '\'') out.append("&#39;");
            else out.append(c);
        }
        return out.toString();
    }
%>
<%
    // The form submits back to this page. No "name" parameter means a first visit, so no message is shown.
    String name = request.getParameter("name");
    boolean submitted = name != null;
    String trimmed = submitted ? name.trim() : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HIT DevOps Final Project</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header class="hero">
    <p class="eyebrow">HIT DevOps Final Project</p>
    <h1>From commit to production</h1>
    <p class="lead">Every push to GitHub is deployed by Jenkins, watched by a monitor and tested under load.</p>
    <img class="banner" src="img/hero.jpg" alt="Code moving through build, test and deploy to a monitored server">
  </header>

  <main class="card">
    <h2>Say hello to the pipeline</h2>
    <p>Type your name and press the button.</p>

    <form id="greet-form" method="get" action="index.jsp">
      <label for="name">Your name</label>
      <div class="row">
        <input type="text" id="name" name="name" placeholder="e.g. Anita" maxlength="40"
               value="<%= escapeHtml(trimmed) %>">
        <button type="submit" id="greet-btn">Say hello</button>
      </div>
    </form>

    <% if (submitted && trimmed.isEmpty()) { %>
      <div class="message error" id="error">Please enter your name.</div>
    <% } else if (submitted) { %>
      <div class="message ok" id="greeting">Hello, <%= escapeHtml(trimmed) %>! Welcome to production.</div>
    <% } %>

    <a class="link" id="about-link" href="about.jsp">About this project &rarr;</a>
  </main>

  <footer>Introduction to DevOps, HIT</footer>
</body>
</html>
