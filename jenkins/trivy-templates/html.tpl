<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <title>Trivy Scan Report</title>

</head>

<body>

<h1>Trivy Vulnerability Report</h1>

{{ range .Results }}

<h2>{{ .Target }}</h2>

<table border="1">

<tr><th>Vulnerability ID</th><th>Package</th><th>Installed Version</th><th>Severity</th></tr>

{{ range .Vulnerabilities }}

<tr>

<td>{{ .VulnerabilityID }}</td>

<td>{{ .PkgName }}</td>

<td>{{ .InstalledVersion }}</td>

<td>{{ .Severity }}</td>

</tr>

{{ end }}

</table>

{{ end }}

</body>

