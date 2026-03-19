<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="WebFormCrudApp.Register" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

</head>

<body>

    <form id="form1" runat="server">

        <div class="container mt-5" style="max-width: 400px">

            <h4 class="mb-3">User Registration</h4>

            <div class="mb-2">
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Name" />
            </div>

            <div class="mb-2">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Email" />
            </div>

            <div class="mb-2">
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Password" />
            </div>

            <div class="mb-3">
                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn btn-primary w-100" OnClick="btnRegister_Click" />
            </div>

            <a href="Login.aspx">Already have account? Login</a>

        </div>

    </form>
</body>
</html>
