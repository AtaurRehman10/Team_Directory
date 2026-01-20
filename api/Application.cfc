<cfcomponent>
    <cfset this.name = "TeamDirectoryAPI">
    <cfset this.applicationTimeout = createTimeSpan(1, 0, 0, 0)>
    <cfset this.sessionManagement = false>
    
    <!--- REST API Settings --->
    <cfset this.restsettings = {
        cfclocation = "./",
        skipcfcwitherror = true
    }>
    
    <!--- SQLite Database Path --->
    <cfset this.dbPath = expandPath("../database/employees.db")>
    
    <cffunction name="onApplicationStart" returntype="boolean">
        <!--- Register SQLite datasource --->
        <cfset application.dbPath = this.dbPath>
        <cfreturn true>
    </cffunction>
    
    <cffunction name="onRequestStart" returntype="boolean">
        <!--- Set CORS headers for cross-origin requests --->
        <cfheader name="Access-Control-Allow-Origin" value="*">
        <cfheader name="Access-Control-Allow-Methods" value="GET, POST, PUT, DELETE, OPTIONS">
        <cfheader name="Access-Control-Allow-Headers" value="Content-Type, Authorization, X-Requested-With">
        <cfheader name="Access-Control-Max-Age" value="86400">
        
        <!--- Handle preflight OPTIONS requests --->
        <cfif structKeyExists(cgi, "request_method") AND cgi.request_method EQ "OPTIONS">
            <cfheader statuscode="200" statustext="OK">
            <cfabort>
        </cfif>
        
        <cfreturn true>
    </cffunction>
    
</cfcomponent>
