<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EliminarPaciente.aspx.cs" Inherits="Vistas.ABML_Paciente.EliminarPaciente" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">

         body {
        display: flex;
        justify-content: center;
         }

        .auto-style8 {
            margin-top: 16px;
            width: 502px;
            height: 304px;
            background-color: #f9fbfc;
            box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
            border-radius: 12px;
        }
        .auto-style4 {
            width: 100%;
            height: 249px;
        }
        .auto-style9 {
            height: 28px;
        }
        .auto-style10 {
            height: 25px;
        }
        .auto-style6 {
            width: 127px;
        }
        .auto-style7 {
            height: 8px;
        }
        .auto-style5 {
            height: 23px;
        }
        .auto-style11 {
            width: 124px;
        }
        .auto-style12 {
            height: 53px;
        }
        </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auto-style8">
            <table class="auto-style4">
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style12">
                        <asp:Image ID="Image1" runat="server" Height="50px" ImageUrl="~/imagenes/eliminar-usuario.png" Width="50px" />
                    </td>
                    <td class="auto-style12">
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style9">
                        <asp:Label ID="lblEliminar" runat="server" Text="Eliminar Paciente" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </td>
                    <td class="auto-style9">
                        </td>
                </tr>
                <tr>
                    <td style="text-align:center" colspan="2">Uusario: <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label></td>
                    <td class="auto-style10"></td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style6">
                        <asp:Label ID="lblPacienteLeg" runat="server" Text="Ingrese DNI:"></asp:Label>
                    </td>
                    <td class="auto-style11">
                        <asp:TextBox ID="txtDNI" runat="server" Width="115px"></asp:TextBox>
                    </td>
                    <td class="auto-style11">
                        <asp:RequiredFieldValidator ID="revLegajo" runat="server" ControlToValidate="txtDNI" ForeColor="Red">Ingrese un DNI</asp:RequiredFieldValidator>
                        <br />
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtDNI" ForeColor="Red" ValidationExpression="^[0-9]+$">Ingrese un numero</asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style7">
                        &nbsp;</td>
                    <td class="auto-style7">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style5">
                        <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" OnClick="btnEliminar_Click" />
                    </td>
                    <td class="auto-style5">
                        </td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style5">
                        <asp:Label ID="LblMensaje" runat="server" ForeColor="Lime"></asp:Label>
                        <br />
                        <br />
                    </td>
                    <td class="auto-style5">
            <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/Admin/ABML Paciente/ABMLpaciente.aspx">Volver</asp:HyperLink>
                    </td>
                </tr>
            </table>
        </div>
        <div>
        </div>
    </form>
</body>
</html>

