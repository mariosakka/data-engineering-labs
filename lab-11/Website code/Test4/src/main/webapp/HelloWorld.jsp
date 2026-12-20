<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Hello World</title>
<style>
  body{font-family:Arial,sans-serif;text-align:center;margin-top:20vh;color:#222}
  small{color:#777}
</style>
</head>
<body>
  <h1><% out.println("Hello World!"); %></h1>
  <small>JSP on Azure App Service</small>
</body>
</html>
