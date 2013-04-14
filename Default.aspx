<%@ Page Language="C#" AutoEventWireup="true"  CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>Untitled Page</title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        &nbsp;&nbsp;
        <table border="0" cellpadding="0" cellspacing="0" style="width: 100%; height: 100%">
            <tr>
                <td colspan="3">
                    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Arial" Font-Size="XX-Large"
                        Text="SUPER GATAS!! 2007"></asp:Label></td>
            </tr>
            <tr>
                <td style="width: 156px; height: 19px">
                    <asp:TextBox ID="txEndereco" runat="server" Width="206px"></asp:TextBox></td>
                <td style="height: 19px">
                    &nbsp;<asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Listar gatas!" /></td>
                <td rowspan="2" style="width: 281px">
                    <asp:Image ID="imFoto" runat="server" ImageUrl="d:\Fotos\Selecionadas\! Boq.jpg" ImageAlign="Middle" /></td>
            </tr>
            <tr>
                <td colspan="2">
                    <asp:ListBox ID="lsLista" runat="server" AutoPostBack="True" OnSelectedIndexChanged="lsLista_SelectedIndexChanged">
                    </asp:ListBox></td>
            </tr>
        </table>
    
    </div>
    </form>
</body>
</html>
