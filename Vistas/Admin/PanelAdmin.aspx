<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PanelAdmin.aspx.cs" Inherits="Vistas.PanelAdmin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
    <style type="text/css">
        .centrado-pagina {
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .auto-style3 {
            width: 253px;
        }

        .auto-style2 {
            text-align: center;
            height: 17px;
            width: 253px;
        }

        .cuadrado {
            margin-top: 16px;
            width: 300px;
            height: 300px;
            background-color: #f9fbfc;
            box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
            border-radius: 12px;
        }

        .auto-style1 {
            width: 100%;
            height: 196px;
        }

        .auto-style7 {
            width: 253px;
            height: 63px;
        }
        .auto-style8 {
            width: 253px;
            height: 23px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="centrado-pagina">
            <div class="cuadrado">
                <table class="auto-style1">
                    <tr style="text-align:center">
                        <td class="auto-style3">
                            <asp:Image ID="Image2" runat="server" Height="50px" ImageUrl="~/imagenes/icono-panel-admin.png" Width="50px" />
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style2">
                            <asp:Label ID="lblMedico" runat="server" Text="Panel Admin" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style7">
                            <asp:Label ID="lblBienvenida" runat="server" Font-Bold="True" Font-Size="Large" Text="Bienvenido "></asp:Label>
                            <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style3">
                            <asp:HyperLink ID="HLPaciente" runat="server" NavigateUrl="~/Admin/ABML Paciente/ABMLpaciente.aspx">Pacientes</asp:HyperLink>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style3">
                            <asp:HyperLink ID="HLMedico" runat="server" NavigateUrl="~/Admin/ABML Medico/ABMLmedico.aspx">Medicos</asp:HyperLink>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style8">
                            <asp:HyperLink ID="HLTurnos" runat="server" NavigateUrl="~/Admin/Turnos.aspx">Turnos</asp:HyperLink>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style3">
                            <asp:HyperLink ID="HLInformes" runat="server" NavigateUrl="~/Admin/Reporte.aspx">Reporte</asp:HyperLink>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style3">
                            &nbsp;</td>
                    </tr>
                </table>
            </div>
        </div>
    </form>
</body>
</html>