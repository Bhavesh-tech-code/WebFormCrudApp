<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Student.aspx.cs" Inherits="WebFormCrudApp.Student" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Management</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: linear-gradient(135deg,#eef2f7,#d9e2ec);
            font-family: Segoe UI;
            font-size: 13px;
        }

        .wrapper {
            max-width: 850px;
            margin: 40px auto;
        }

        .card-box {
            background: #fff;
            padding: 18px;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,.08);
        }

        .title {
            font-size: 15px;
            font-weight: 600;
            margin-bottom: 12px;
            color: #2c3e50;
        }

        .form-control, .form-select {
            height: 30px;
            font-size: 12px;
        }

        .form-label {
            font-size: 12px;
            font-weight: 600;
            color: #6c757d;
        }

        .btn-save {
            padding: 4px 18px;
            font-size: 12px;
        }

        .grid-box {
            margin-top: 18px;
        }

        .table {
            font-size: 12px;
        }

        .grid-scroll {
            max-height: 200px;
            overflow-y: auto;
        }

        .header-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
    </style>
</head>

<body>

    <form id="form1" runat="server">

        <div class="container wrapper">

            <!-- Header -->
            <div class="header-bar">

                <h5 class="text-success m-0">Welcome session-
            <asp:Label ID="lblUserName" runat="server"></asp:Label>
                </h5>


                <h5 class="text-success m-0">Welcome querry string ? -
            <asp:Label ID="lblid" runat="server"></asp:Label>
                </h5>

                <h5 class="text-success m-0"><%--Welcome mail--%>
                    <asp:Label ID="lblmail" runat="server"></asp:Label>
                </h5>

                <asp:Button ID="btnLogout"
                    runat="server"
                    Text="Logout"
                    CssClass="btn btn-danger btn-sm"
                    OnClick="btnLogout_Click" />

            </div>

            <!-- Student Form -->

            <div class="card-box">

                <div class="title">Student Registration</div>

                <div class="row mb-2">
                    <label class="col-sm-3 col-form-label form-label">Name</label>
                    <div class="col-sm-9">
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Student name" />
                    </div>
                </div>

                <div class="row mb-2">
                    <label class="col-sm-3 col-form-label form-label">Mobile</label>
                    <div class="col-sm-9">
                        <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" placeholder="Mobile" />
                    </div>
                </div>

                <div class="row mb-2">
                    <label class="col-sm-3 col-form-label form-label">Country</label>
                    <div class="col-sm-9">
                        <asp:DropDownList ID="ddlCountry"
                            runat="server"
                            CssClass="form-select"
                            AutoPostBack="true"
                            OnSelectedIndexChanged="ddlCountry_SelectedIndexChanged" />
                    </div>
                </div>

                <div class="row mb-2">
                    <label class="col-sm-3 col-form-label form-label">State</label>
                    <div class="col-sm-9">
                        <asp:DropDownList ID="ddlState"
                            runat="server"
                            CssClass="form-select" />
                    </div>
                </div>

                <div class="row mb-2">
                    <label class="col-sm-3 col-form-label form-label">Gender</label>
                    <div class="col-sm-9 pt-1">
                        <asp:RadioButton ID="RadioButton1"
                            runat="server"
                            GroupName="g1"
                            Text="Male"
                            CssClass="me-3" />

                        <asp:RadioButton ID="RadioButton2"
                            runat="server"
                            GroupName="g1"
                            Text="Female" />
                    </div>
                </div>

                <div class="row mb-2">
                    <label class="col-sm-3 col-form-label form-label">Active</label>
                    <div class="col-sm-9 pt-1">
                        <asp:CheckBox ID="chkActive" runat="server" />
                    </div>
                </div>

                <div class="text-center mt-3">
                    <asp:Button ID="btnsave"
                        runat="server"
                        Text="Save Student"
                        OnClick="btnsave_Click"
                        CssClass="btn btn-primary btn-save" />
                </div>
                <div>
                    <asp:HiddenField ID="hdnStudentId" runat="server" />
                    <%-- <asp:HiddenField ID="HiddenField1" runat="server" />--%>
                </div>

            </div>


            <!-- Student List -->

            <div class="card-box grid-box">

                <div class="title">Student List</div>

                <div class="grid-scroll">

                    <asp:GridView ID="gvStudent"
                        runat="server"
                        CssClass="table table-hover table-bordered"
                        AutoGenerateColumns="false"
                        GridLines="None"
                        AllowPaging="true"
                        PageSize="5"
                        Width="100%"
                        OnRowCommand="gvStudent_RowCommand"
                        OnPageIndexChanging="gvStudent_PageIndexChanging">

                        <Columns>

                            <asp:BoundField DataField="Name" HeaderText="Student" />
                            <asp:BoundField DataField="Mobile" HeaderText="Contact" />
                            <asp:BoundField DataField="Gender" HeaderText="Gender" />
                            <asp:CheckBoxField DataField="IsActive" HeaderText="Active" />
                            <asp:BoundField DataField="CountryName" HeaderText="Country" />
                            <asp:BoundField DataField="StateName" HeaderText="State" />

                            <asp:TemplateField HeaderText="Action">

                                <ItemTemplate>

                                    <asp:LinkButton ID="btnEdit"
                                        runat="server"
                                        CommandName="EditRecord"
                                        CommandArgument='<%# Eval("StudentId") %>'
                                        CssClass="btn btn-sm btn-outline-primary me-1">
                                Edit
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="btnDelete"
                                        runat="server"
                                        CommandName="deleteRecord"
                                        CommandArgument='<%# Eval("StudentId") %>'
                                        CssClass="btn btn-sm btn-outline-danger"
                                        OnClientClick="return confirm('Delete record?');">
                                Delete
                                    </asp:LinkButton>

                                </ItemTemplate>

                            </asp:TemplateField>

                        </Columns>

                    </asp:GridView>

                </div>

            </div>

        </div>

    </form>

</body>
</html>
