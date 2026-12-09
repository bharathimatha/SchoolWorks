<cfsetting enablecfoutputonly="false">
<cfset err = "">
<cfif structKeyExists(form, "email")>
    <cfif form.password NEQ form.password2>
        <cfset err = "Passwords do not match.">
    <cfelseif len(form.password) LT 6>
        <cfset err = "Password must be 6+ characters.">
    <cfelse>
        <cfquery name="exists" datasource="#this.datasource#">
            SELECT id FROM students
            WHERE email = <cfqueryparam value="#trim(form.email)#" cfsqltype="cf_sql_varchar">
        </cfquery>
        <cfif exists.recordCount>
            <cfset err = "Email already registered.">
        <cfelse>
            <cfquery datasource="#this.datasource#">
                INSERT INTO students (email, password) VALUES (
                    <cfqueryparam value="#trim(form.email)#" cfsqltype="cf_sql_varchar">,
                    <cfqueryparam value="#hash(form.password,'SHA-256','UTF-8')#" cfsqltype="cf_sql_varchar">
                )
            </cfquery>
            <cflocation url="login.cfm" addtoken="false">
        </cfif>
    </cfif>
</cfif>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Register</title>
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
  <h1>🎓 Create account</h1>
  <p>Start following up after class</p>
  <cfif err NEQ ""><div class="err">⚠️ #err#</div></cfif>
  <form method="post">
    <input type="email" name="email" placeholder="you@school.edu" required autofocus
           value="<cfif structKeyExists(form,'email')>#htmlEditFormat(form.email)#</cfif>">
    <input type="password" name="password" placeholder="Password (6+ chars)" required>
    <input type="password" name="password2" placeholder="Confirm password" required>
    <button type="submit">Register</button>
  </form>
  <div class="foot">Have an account? <a href="login.cfm">Login</a></div>
</div>
</body>
</html>
