<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ListarMedico.aspx.cs" Inherits="Vistas.ABML_Medico.ListarMedico" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Listado de Médicos</title>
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
            width: 875px;
            height: 700px;
            background-color: #f9fbfc;
            box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
            border-radius: 12px;
            overflow-x: auto;
            overflow-y: auto;
        }

        .auto-style4 {
            width: 100%;
        }

        .auto-style8 {
            margin-left: 54px;
        }

        .input-filtro {
            width: 180px;
            padding: 5px;
            margin-left: 8px;
            margin-right: 15px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .boton-filtro {
            padding: 5px 10px;
            background-color: #006699;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .boton-filtro:hover {
            background-color: #004466;
        }

        .gridcentrado {
            margin-left: auto;
            margin-right: auto;
            text-align: center;
        }

        .auto-style9 {
            height: 60px;
        }

        .auto-style10 {
            height: 41px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="cuadrado">
            <table class="auto-style4">
                <!-- Encabezado -->
                <tr style="text-align:center;">
                    <td>
                        <asp:Image ID="Image1" runat="server"
                            Height="50px"
                            ImageUrl="~/imagenes/listado-modificacion.png"
                            Width="50px"
                            CssClass="auto-style8" />
                        <asp:Label ID="lblListado" runat="server"
                            Text="Listado de Médicos"
                            Font-Bold="True"
                            Font-Size="X-Large"
                            style="margin-left:10px;" />
                    </td>
                </tr>

                <tr style="text-align:center;">
                    <td class="auto-style10">Usuario: <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label></td>
                </tr>

                <!-- Filtro Legajo -->
                <tr>
                    <td style="text-align:center; padding-bottom: 10px;">
                        <asp:Label ID="lblFiltro" runat="server" Text="Ingrese Legajo:" />
                        <asp:TextBox ID="txtFiltro" runat="server" CssClass="input-filtro" ValidationGroup="legajo" />
                        <asp:Button ID="BtnFiltrar" runat="server" Text="Filtrar" CssClass="boton-filtro" OnClick="BtnFiltrar_Click" ValidationGroup="legajo" />
                        <br />
                        <asp:RegularExpressionValidator ID="revLegajo" runat="server" ControlToValidate="txtFiltro" ForeColor="Red" ValidationExpression="^\d+$" ValidationGroup="legajo">Debe ingresar un valor numerico</asp:RegularExpressionValidator>
                        <br />
                        <asp:RequiredFieldValidator ID="rfvLegajo" runat="server" ControlToValidate="txtFiltro" ForeColor="Red" ValidationGroup="legajo">Ingrese un numero</asp:RequiredFieldValidator>
                    </td>
                </tr>

                <!-- Filtro Apellido -->
                <tr>
                    <td style="text-align:center; padding-bottom: 20px;" class="auto-style9">
                        <asp:Label ID="lblBusqueda" runat="server" Text="Ingrese Apellido:" />
                        <asp:TextBox ID="txtBuscar" runat="server" CssClass="input-filtro" ValidationGroup="apellido" />
                        <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="boton-filtro" OnClick="btnBuscar_Click" ValidationGroup="apellido" />
                        <br />
                    <asp:RegularExpressionValidator ID="revApellido" runat="server" ControlToValidate="txtBuscar" ForeColor="Red" ValidationExpression="^[a-zA-Z]+$" ValidationGroup="apellido">Debe ingresar letras</asp:RegularExpressionValidator>
                        <br />
                    <asp:RequiredFieldValidator ID="rfvApellido" runat="server" ControlToValidate="txtBuscar" ForeColor="Red" ValidationGroup="apellido">Ingrese un apellido</asp:RequiredFieldValidator>
                    </td>
                </tr>

                <!-- Botón Mostrar Médicos -->
                <tr>
                    <td style="text-align:center; padding-bottom: 20px;">
                        <asp:Button ID="BtnMedicos" runat="server" Text="Mostrar Médicos" CssClass="boton-filtro" OnClick="BtnMedicos_Click" />
                    </td>
                </tr>

                <!-- Grid de Médicos -->
                <tr>
                    <td style="text-align: center;">
                        <asp:GridView ID="gvMedicos" runat="server"
                            CssClass="gridcentrado"
                            style="display: inline-block;"
                            BackColor="White" BorderColor="#CCCCCC" BorderStyle="None"
                            BorderWidth="1px" CellPadding="3" OnSelectedIndexChanged="gvMedicos_SelectedIndexChanged" AllowPaging="True" OnPageIndexChanging="gvMedicos_PageIndexChanging" PageSize="5">
                            <FooterStyle BackColor="White" ForeColor="#000066" />
                            <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                            <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                            <RowStyle ForeColor="#000066" />
                            <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                            <SortedAscendingCellStyle BackColor="#F1F1F1" />
                            <SortedAscendingHeaderStyle BackColor="#007DBB" />
                            <SortedDescendingCellStyle BackColor="#CAC9C9" />
                            <SortedDescendingHeaderStyle BackColor="#00547E" />
                        </asp:GridView>
                    </td>
                </tr>
            </table>
            <table class="auto-style4">
                <tr style="text-align:center">
                    <td>
                        <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/Admin/ABML Medico/ABMLmedico.aspx">Volver</asp:HyperLink>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
