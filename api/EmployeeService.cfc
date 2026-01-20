<cfcomponent rest="true" restPath="/employees">
    
    <!--- GET all employees --->
    <cffunction name="getAllEmployees" access="remote" returntype="any" httpmethod="GET" restpath="" produces="application/json">
        <cfset var result = {}>
        <cfset var employees = []>
        <cfset var dbPath = expandPath("../database/employees.db")>
        
        <cftry>
            <!--- Query SQLite database using cfquery with SQLite driver --->
            <cfquery name="qEmployees" datasource="sqlite_employees">
                SELECT 
                    ID,
                    FirstName,
                    LastName,
                    Role
                FROM Employees
                ORDER BY ID ASC
            </cfquery>
            
            <!--- Convert query to array of structs --->
            <cfloop query="qEmployees">
                <cfset arrayAppend(employees, {
                    "id": qEmployees.ID,
                    "firstName": qEmployees.FirstName,
                    "lastName": qEmployees.LastName,
                    "role": qEmployees.Role
                })>
            </cfloop>
            
            <cfset result = {
                "success": true,
                "data": employees,
                "count": arrayLen(employees)
            }>
            
            <cfcatch type="any">
                <cfset result = {
                    "success": false,
                    "error": cfcatch.message,
                    "detail": cfcatch.detail
                }>
                <cfheader statuscode="500" statustext="Internal Server Error">
            </cfcatch>
        </cftry>
        
        <cfreturn result>
    </cffunction>
    
    <!--- GET single employee by ID --->
    <cffunction name="getEmployeeById" access="remote" returntype="any" httpmethod="GET" restpath="{id}" produces="application/json">
        <cfargument name="id" type="numeric" required="true" restargsource="path">
        
        <cfset var result = {}>
        <cfset var employee = {}>
        
        <cftry>
            <cfquery name="qEmployee" datasource="sqlite_employees">
                SELECT 
                    ID,
                    FirstName,
                    LastName,
                    Role
                FROM Employees
                WHERE ID = <cfqueryparam value="#arguments.id#" cfsqltype="cf_sql_integer">
            </cfquery>
            
            <cfif qEmployee.recordCount GT 0>
                <cfset employee = {
                    "id": qEmployee.ID,
                    "firstName": qEmployee.FirstName,
                    "lastName": qEmployee.LastName,
                    "role": qEmployee.Role
                }>
                
                <cfset result = {
                    "success": true,
                    "data": employee
                }>
            <cfelse>
                <cfset result = {
                    "success": false,
                    "error": "Employee not found"
                }>
                <cfheader statuscode="404" statustext="Not Found">
            </cfif>
            
            <cfcatch type="any">
                <cfset result = {
                    "success": false,
                    "error": cfcatch.message,
                    "detail": cfcatch.detail
                }>
                <cfheader statuscode="500" statustext="Internal Server Error">
            </cfcatch>
        </cftry>
        
        <cfreturn result>
    </cffunction>
    
    <!--- Search employees by name or role --->
    <cffunction name="searchEmployees" access="remote" returntype="any" httpmethod="GET" restpath="/search" produces="application/json">
        <cfargument name="q" type="string" required="false" default="" restargsource="query">
        
        <cfset var result = {}>
        <cfset var employees = []>
        <cfset var searchTerm = "%" & trim(arguments.q) & "%">
        
        <cftry>
            <cfquery name="qEmployees" datasource="sqlite_employees">
                SELECT 
                    ID,
                    FirstName,
                    LastName,
                    Role
                FROM Employees
                WHERE 
                    FirstName LIKE <cfqueryparam value="#searchTerm#" cfsqltype="cf_sql_varchar">
                    OR LastName LIKE <cfqueryparam value="#searchTerm#" cfsqltype="cf_sql_varchar">
                    OR Role LIKE <cfqueryparam value="#searchTerm#" cfsqltype="cf_sql_varchar">
                ORDER BY ID ASC
            </cfquery>
            
            <cfloop query="qEmployees">
                <cfset arrayAppend(employees, {
                    "id": qEmployees.ID,
                    "firstName": qEmployees.FirstName,
                    "lastName": qEmployees.LastName,
                    "role": qEmployees.Role
                })>
            </cfloop>
            
            <cfset result = {
                "success": true,
                "data": employees,
                "count": arrayLen(employees),
                "searchTerm": arguments.q
            }>
            
            <cfcatch type="any">
                <cfset result = {
                    "success": false,
                    "error": cfcatch.message,
                    "detail": cfcatch.detail
                }>
                <cfheader statuscode="500" statustext="Internal Server Error">
            </cfcatch>
        </cftry>
        
        <cfreturn result>
    </cffunction>
    
</cfcomponent>
