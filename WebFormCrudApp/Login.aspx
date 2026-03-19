<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebFormCrudApp.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>

</head>

<body>

<form id="form1" runat="server">

<div class="container mt-5" style="max-width:400px">

<h4 class="mb-3">Login</h4>

<div class="mb-2">
<asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email"/>
</div>

<div class="mb-2">
<asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Password"/>
</div>

<div class="mb-3">
<asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-success w-100" OnClick="btnLogin_Click"/>
</div>

<a href="Register.aspx">Create account</a>

</div>

</form>
</body>
</html>