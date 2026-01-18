<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ABMLpaciente.aspx.cs" Inherits="Vistas.ABMLpaciente" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>ABML de Paciente</title>
<style type="text/css">
    html, body {
        height: 100%;
        margin: 0;
    }

    body {
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .cuadrado {
        margin-top: 16px;
        width: 250px;
        height: 180px;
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
        width: 226px;
        height: 309px;
        background-color: #f9fbfc;
        box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
        border-radius: 12px;
    }

    .auto-style2 {
        text-align: center;
        height: 34px;
        width: 219px;
    }

    .auto-style3 {
        text-align: center;
        height: 50px;
        width: 219px;
    }

    .auto-style4 {
        text-align: center;
        width: 219px;
    }
    .auto-style5 {
        text-align: center;
        width: 219px;
        height: 45px;
    }
</style>
</head>
    <body>
        <form id="form1" runat="server">
            <div class="auto-style1">
                <table>
                    <tr>
                        <td class="auto-style3">
                        <asp:Image ID="Image1" runat="server" Height="61px" ImageUrl="~/imagenes/icono-paciente-abml.png" Width="60px" />
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style3">
                            <asp:Label ID="LblABMLpaciente" runat="server" Font-Bold="True" Font-Size="X-Large" Text="ABML Paciente"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2">
                            Usuario:
                            <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style4">
                            <asp:HyperLink ID="HLNuevoPaciente" runat="server" NavigateUrl="~/Admin/ABML Paciente/AltaPaciente.aspx">Nuevo Paciente</asp:HyperLink>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style4">
                            <asp:HyperLink ID="HLBajaPaciente" runat="server" NavigateUrl="~/Admin/ABML Paciente/EliminarPaciente.aspx">Baja Paciente</asp:HyperLink>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style4">
                            <asp:HyperLink ID="HLModificarPaciente" runat="server" NavigateUrl="~/Admin/ABML Paciente/ModificarPaciente.aspx">Modificar atributo/s de un paciente</asp:HyperLink>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style4">
                            <asp:HyperLink ID="HLListadoPaciente" runat="server" NavigateUrl="~/Admin/ABML Paciente/ListarPacientes.aspx">Listado Pacientes</asp:HyperLink>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style5">
            <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/Admin/PanelAdmin.aspx">Volver</asp:HyperLink>
                        </td>
                    </tr>
                </table>
            </div>
        </form>
    </body>
</html>
