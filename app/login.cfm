<cfsetting enablecfoutputonly="false">
<cfif structKeyExists(form, "email")>
    <cfset var h = hash(form.password, "SHA-256", "UTF-8")>
    <cfquery name="u" datasource="#this.datasource#">
        SELECT id, email FROM students
        WHERE email = <cfqueryparam value="#trim(form.email)#" cfsqltype="cf_sql_varchar">
          AND password = <cfqueryparam value="#h#" cfsqltype="cf_sql_varchar">
    </cfquery>
    <cfif u.recordCount>
        <cfset session.loggedIn  = true>
        <cfset session.studentId = u.id>
        <cfset session.email     = u.email>
        <cflocation url="index.html" addtoken="false">
    </cfif>
</cfif>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login</title>
  <style>
    body{font-family:system-ui,sans-serif;background:#f4f7fb;display:flex;min-height:100vh;align-items:center;justify-content:center;margin:0;padding:1rem;color:#1e293b}
    .card{background:#fff;padding:2rem;border-radius:20px;box-shadow:0 4px 20px rgba(0,0,0,.05);width:100%;max-width:360px;border:1px solid #e9eef3}
    h1{font-size:1.4rem;margin:0 0 .3rem}
    p{font-size:.85rem;color:#64748b;margin:0 0 1.2rem}
    input{width:100%;padding:.7rem;border:1px solid #d9e2ec;border-radius:10px;margin-bottom:.8rem;font-size:.95rem;box-sizing:border-box}
    button{width:100%;padding:.75rem;background:#3b82f6;color:#fff;border:none;border-radius:10px;font-weight:600;cursor:pointer}
    button:hover{background:#2563eb}
    .err{background:#fef2f2;color:#b91c1c;padding:.6rem;border-radius:8px;font-size:.85rem;margin-bottom:.8rem}
    .foot{text-align:center;font-size:.85rem;margin-top:1rem;color:#64748b}
    a{color:#3b82f6;text-decoration:none;font-weight:600}
  </style>
</head>
<body>
<div class="card">
  <h1>👋 Login</h1>
  <p>Sign in to open your workflow</p>
  <cfif structKeyExists(form, "email") AND NOT u.recordCount>
    <div class="err">Invalid email or password.</div>
  </cfif>
  <form method="post">
    <input type="email" name="email" placeholder="you@school.edu" required autofocus>
    <input type="password" name="password" placeholder="Password" required>
    <button type="submit">Sign in</button>
  </form>
  <div class="foot">New? <a href="register.cfm">Create account</a></div>
</div>
</body>
</html>
