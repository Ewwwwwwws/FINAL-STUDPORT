<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="UpdateStudent.aspx.vb" Inherits="StudentCRUD.UpdateStudent" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Datamex SIS | Update Student</title>
    <style type="text/css">
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        .header {
            background-color: #800000;
            color: white;
            padding: 15px;
            text-align: center;
            border-bottom: 4px solid #FFD700;
        }
        .form-card {
            width: 450px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            /* Gold top border to indicate "Edit/Update" mode */
            border-top: 6px solid #FFD700; 
        }
        h2 {
            color: #800000;
            text-align: center;
            margin-bottom: 5px;
            font-size: 22px;
        }
        .id-badge {
            text-align: center;
            display: block;
            margin-bottom: 20px;
            font-size: 12px;
            color: #666;
            font-weight: bold;
        }
        table {
            width: 100%;
        }
        td {
            padding: 8px 5px;
            color: #333;
            font-size: 14px;
        }
        .input-field {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
            background-color: #fffdf5; /* Very light gold tint for focus */
        }
        .button-group {
            text-align: center;
            margin-top: 30px;
        }
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn-update {
            background-color: #800000;
            color: white;
            margin-right: 10px;
        }
        .btn-update:hover { background-color: #a00000; }
        .btn-cancel {
            background-color: #6c757d;
            color: white;
        }
        .btn-cancel:hover { background-color: #5a6268; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1>DATAMEX COLLEGE</h1>
        </div>

        <div class="form-card">
            <h2>Update Student Record</h2>
            
            <asp:HiddenField ID="hfStudentID" runat="server" />

            <table>
                <tr>
                    <td>First Name:</td>
                    <td><asp:TextBox ID="txtFirstName" runat="server" CssClass="input-field" /></td>
                </tr>
                <tr>
                    <td>Middle Name:</td>
                    <td><asp:TextBox ID="txtMiddleName" runat="server" CssClass="input-field" /></td>
                </tr>
                <tr>
                    <td>Last Name:</td>
                    <td><asp:TextBox ID="txtLastName" runat="server" CssClass="input-field" /></td>
                </tr>
                <tr>
                    <td>Gender:</td>
                    <td>
                        <asp:DropDownList ID="ddlGender" runat="server" CssClass="input-field">
                            <asp:ListItem>Male</asp:ListItem>
                            <asp:ListItem>Female</asp:ListItem> 
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td>Date of Birth:</td>
                    <td><asp:TextBox ID="txtDOB" runat="server" TextMode="Date" CssClass="input-field" /></td>
                </tr>
            </table>

            <div class="button-group">
                <asp:Button ID="btnSave" runat="server" Text="Save Changes" OnClick="btnSave_Click" CssClass="btn btn-update" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" CssClass="btn btn-cancel" />
            </div>
        </div>
    </form>
</body>
</html>