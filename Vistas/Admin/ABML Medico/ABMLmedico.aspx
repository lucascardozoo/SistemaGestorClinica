<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ABMLmedico.aspx.cs" Inherits="Vistas.ABMLmedico" %>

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

    .cuadrado {
        margin-top: 16px;
        width: 250px;
        height: 174px;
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
        .auto-style1 {
            width: 100%;
            height: 246px;
        }
        .auto-style2 {
            height: 23px;
            width: 244px;
        }
        .auto-style3 {
            margin-top: 16px;
            width: 250px;
            height: 249px;
            background-color: #f9fbfc;
            box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
            border-radius: 12px;
        }
        .auto-style4 {
            height: 34px;
            width: 244px;
        }
        .auto-style7 {
            width: 244px;
        }
        .auto-style8 {
            width: 244px;
            height: 21px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auto-style3">
            <table class="auto-style1">
                <tr style="text-align:center">
                    <td class="auto-style7">
                        <asp:Image ID="Image1" runat="server" Height="50px" ImageUrl="~/imagenes/aa4808a5-c9f5-4544-a7dd-73618767020d.png" Width="50px" />
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style2">
                        <asp:Label ID="lblMedico" runat="server" Text="ABML Medico" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style4">
                        Usuario:
                        <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style7">
                        <asp:HyperLink ID="hlAlta" runat="server" NavigateUrl="~/Admin/ABML Medico/AltaMedico.aspx">Alta Medico</asp:HyperLink>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style7">
                        <asp:HyperLink ID="hlBaja" runat="server" NavigateUrl="~/Admin/ABML Medico/BajaMedico.aspx">Baja Medico</asp:HyperLink>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style2">
                        <asp:HyperLink ID="hlModificar" runat="server" NavigateUrl="~/Admin/ABML Medico/ModificarMedico.aspx">Modificar Medico</asp:HyperLink>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style8">
                        <asp:HyperLink ID="hlListado" runat="server" NavigateUrl="~/Admin/ABML Medico/ListarMedico.aspx">Listar Medicos</asp:HyperLink>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style7">
                    <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/Admin/PanelAdmin.aspx">Volver</asp:HyperLink>
                    </td>
                </tr>
            </table>
        </div>
        <br />
        <p>
            &nbsp;</p>
    </form>
</body>
</html>
