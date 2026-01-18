<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BajaMedico.aspx.cs" Inherits="Vistas.ABML_Medico.BajaMedico" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">
body {
    display: flex; 
    justify-content: center; 
    align-items: center; 
    height: 100vh; 
    margin: 0; 
}

.cuadrado {
    margin-top: 16px;
    width: 250px;
    height: 201px;
    background-color: #f9fbfc;
    box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
    border-radius: 12px;
}

.tituloMenu {
    text-align: center;
    height: 50px;
}

.opcionesMenu {
    padding-left: 10px;
}
        .auto-style4 {
            width: 99%;
        }
        .auto-style5 {
            height: 23px;
        }
        .auto-style6 {
            width: 127px;
        }
        .auto-style7 {
            height: 8px;
        }
        .auto-style8 {
            margin-top: 16px;
            width: 410px;
            height: 246px;
            background-color: #f9fbfc;
            box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
            border-radius: 12px;
        }
        .auto-style9 {
            height: 28px;
        }
        .auto-style11 {
            width: 9px;
        }
        .auto-style12 {
            height: 8px;
            width: 9px;
        }
        .auto-style13 {
            height: 37px;
        }
        .auto-style14 {
            width: 100%;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auto-style8">
            <table class="auto-style4">
                <tr style="text-align:center">
                    <td colspan="2">
                        <asp:Image ID="Image1" runat="server" Height="50px" ImageUrl="~/imagenes/BajaMed.png" Width="50px" />
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style9">
                        <asp:Label ID="lblBaja" runat="server" Text="Baja Medico" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </td>
                    <td class="auto-style9">
                        &nbsp;</td>
                </tr>
                <tr>
                    <td style="text-align:center" colspan="2" class="auto-style13">Usuario: <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label></td>
                    <td class="auto-style13"></td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style6">
                        <asp:Label ID="lblMedicoLeg" runat="server" Text="Ingrese Legajo:"></asp:Label>
                    </td>
                    <td class="auto-style11">
                        <asp:TextBox ID="txtLegajo" runat="server" Width="115px"></asp:TextBox>
                    </td>
                    <td>
                        <asp:RequiredFieldValidator ID="revLegajo" runat="server" ControlToValidate="txtLegajo" ForeColor="Red">Ingrese un Legajo</asp:RequiredFieldValidator>
                        <br />
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtLegajo" ForeColor="Red" ValidationExpression="^[0-9]+$">Ingrese un numero</asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style7">
                        &nbsp;</td>
                    <td class="auto-style12">
                        &nbsp;</td>
                    <td class="auto-style7">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style5">
                        <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" OnClick="btnEliminar_Click" />
                    </td>
                    <td class="auto-style5">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style5">
                        <asp:Label ID="LblMensaje" runat="server" ForeColor="Lime"></asp:Label>
                    </td>
                    <td class="auto-style5">
                    <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/Admin/ABML Medico/ABMLmedico.aspx">Volver</asp:HyperLink>
                    </td>
                </tr>
            </table>
        </div>
        <table class="auto-style14">
            <tr style="text-align:center">
                <td>
                    &nbsp;</td>
            </tr>
        </table>
    </form>
</body>
</html>
