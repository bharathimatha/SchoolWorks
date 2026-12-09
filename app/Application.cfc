<cfcomponent output="false">

    <!--- Application identity --->
    <cfset this.name              = "StudentWorkflow">
    <cfset this.sessionManagement = true>
    <cfset this.sessionTimeout    = createTimeSpan(0, 2, 0, 0)>
    <cfset this.setClientCookies  = true>

    <!--- Inline datasource (no CF Admin needed) --->
    <cfset this.datasources["student_workflow"] = {
        class           : "com.mysql.cj.jdbc.Driver",
        bundleName      : "com.mysql.cj",
        bundleVersion   : "8.0.33",
        connectionString: "jdbc:mysql://db:3306/studentworkflow?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC&allowPublicKeyRetrieval=true&useSSL=false",
        username        : "student",
        password        : "studentpass"
    }>

    <cfset this.datasource = "student_workflow">

    <!--- Application start --->
    <cffunction name="onApplicationStart" returnType="boolean" output="false">
        <cfreturn true>
    </cffunction>

    <!--- Session start --->
    <cffunction name="onSessionStart" returnType="void" output="false">
        <cfset session.loggedIn  = false>
        <cfset session.studentId = 0>
        <cfset session.email     = "">
    </cffunction>

    <!--- Request start: protect pages --->
    <cffunction name="onRequestStart" returnType="boolean" output="false">
        <cfargument name="targetPage" type="string" required="true">

        <!--- Public pages that don't need login --->
        <cfset var publicPages = "login.cfm,register.cfm,logout.cfm">
        <cfset var pageName    = listLast(arguments.targetPage, "/\")>

        <cfif listFindNoCase(publicPages, pageName)>
            <cfreturn true>
        </cfif>

        <!--- Everything else requires an active session --->
        <cfif NOT structKeyExists(session, "loggedIn") OR NOT session.loggedIn>
            <cflocation url="login.cfm" addtoken="false">
        </cfif>

        <cfreturn true>
    </cffunction>

</cfcomponent>
