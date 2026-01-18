<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reporte.aspx.cs" Inherits="Vistas.Reporte" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>Reporte</title>
<style type="text/css">
    body {
        display: flex;
        justify-content: center;
    }

    .centradoCelda {
        text-align: center;
        height: 30px;
    }
    .auto-style1 {
        height: 22px;
    }
    .auto-style2 {
        width: 100%;
    }
</style>
</head>
    <body>
        <form id="form1" runat="server">
            <div>
                <table>
                    <tr>
                        <td class="centradoCelda" colspan="2">
                            <asp:Label ID="LblReporte" runat="server" Font-Bold="True" Font-Size="X-Large" Text="Reporte"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="centradoCelda" colspan="2">Usuario: <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label></td>
                    </tr>
                    <tr>
                        <td>Promedio de turnos por médico: </td>
                        <td>
                            <asp:Label ID="LblPromedio" runat="server" Font-Bold="True"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style1">Porcentaje de ausencias del ultimo mes: </td>
                        <td class="auto-style1">
                            <asp:Label ID="LblPorcentaje" runat="server" Font-Bold="True"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td>Cantidad de pacientes por especialidad: </td>
                        <td>
                            <asp:Label ID="LblCantPacXEspecialidad" runat="server" Font-Bold="True"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="centradoCelda">
                            <asp:Button ID="BtnInformeAusentes" runat="server" Text="Ver Informe Ausentes" OnClick="BtnInformeAusentes_Click" />
                        </td>
                        <td class="centradoCelda">
                            <asp:Button ID="BtnInformePacXEsp" runat="server" Text="Ver Informe Pacientes Por Especialidad" OnClick="BtnInformePacXEsp_Click" />
                        </td>
                    </tr>
                </table>
            </div>
            <asp:GridView ID="GVInformes" runat="server"></asp:GridView>

                <table class="auto-style2">
                    <tr style="text-align:center">
                        <td>
                            <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/Admin/PanelAdmin.aspx">Volver</asp:HyperLink>
                        </td>
                    </tr>
            </table>
        </form>
    </body>
</html>
