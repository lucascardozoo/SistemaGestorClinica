<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Vistas.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>Login</title>
<style type="text/css">
    body {
        display: flex; /*Habilita Flexbgox para organizar los elementos.*/
        justify-content: center; /*Centra los elementos horizontalmente.*/
        align-items: center; /*Centra los elementos verticalmente.*/
        height: 100vh; /* El body ocupa el 100% de la altura visible de la ventana*/
        margin: 0; /*Elimina el margen predeterminado del navegador.*/
    }

    .cuadrado {
        width: 400px; /* Ajusta el tamaño del cuadrado */
        height: 400px; /* Ajusta el tamaño del cuadrado */
        background-color: #f9fbfc; /* Color de fondo del cuadrado */
        box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3); /* Sombras del cuadrado */
        border-radius: 12px; /* Redondea las esquinas del cuadrado */
        padding: 40px; /*espacio interno*/
    }

    .auto-style1 {
        height: 74px;
    }

    .auto-style2 {
        height: 43px;
    }

    .auto-style4 {
        height: 35px;
    }

    .auto-style5 {
        height: 40px;
    }

    .auto-style6 {
        width: 20px;
    }
    .auto-style7 {
        height: 26px;
    }
    .auto-style8 {
        width: 400px; /* Ajusta el tamaño del cuadrado */;
        height: 443px; /* Ajusta el tamaño del cuadrado */
        background-color: #f9fbfc; /* Color de fondo del cuadrado */;
        box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3); /* Sombras del cuadrado */;
        border-radius: 12px; /* Redondea las esquinas del cuadrado */;
        padding: 40px; /*espacio interno*/
    }
    .auto-style9 {
        height: 23px;
    }
    .auto-style10 {
        width: 20px;
        height: 23px;
    }
</style>
</head>
    <body>
        <form id="form1" runat="server">
            <div class="auto-style8">
                <table style="width:100%">
                    <tr style="text-align:center">
                        <td colspan="8" class="auto-style1">
                            <asp:Image ID="Image1" runat="server" ImageUrl="~/imagenes/icono-carta-login.png" />
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td colspan="8" class="auto-style4">
                            <asp:Label ID="LblClinicaMedica" runat="server" Font-Bold="True" Font-Size="XX-Large" Text="Sistema medico"></asp:Label>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td colspan="8" class="auto-style5">
                            <asp:Label ID="lblAclaracion" runat="server" ForeColor="#999999" Text="Inicie sesión para acceder a su cuenta"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3"></td>
                        <td>
                            &nbsp;<asp:Label ID="LblUsuario" runat="server" Font-Bold="False" Text="Usuario:"></asp:Label>
                        </td>
                        <td colspan="4">&nbsp;</td>
                    </tr>
                    <tr>
                        <td colspan="3">&nbsp;</td>
                        <td colspan="5">
                            <asp:TextBox ID="txtUsuario" runat="server" Width="300px"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">&nbsp;</td>
                        <td colspan="5">
                            <asp:RequiredFieldValidator ID="rfvUsuario" runat="server" ControlToValidate="txtUsuario" ForeColor="Red">El campo Usuario es obligatorio.</asp:RequiredFieldValidator>
                            <br />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">&nbsp;</td>
                        <td>
                            <asp:Label ID="LblContrasenia" runat="server" Text="Contraseña:"></asp:Label>
                        </td>
                        <td colspan="4">&nbsp;</td>
                    </tr>
                    <tr>
                        <td colspan="3" class="auto-style7"></td>
                        <td colspan="5" class="auto-style7">
                            <asp:TextBox ID="txtContrasenia" runat="server" TextMode="Password" Width="300px"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3" class="auto-style7">&nbsp;</td>
                        <td colspan="5" class="auto-style7">
                            <asp:RequiredFieldValidator ID="rfvContrasenia" runat="server" ControlToValidate="txtContrasenia" ForeColor="Red">El campo Contraseña es obligatorio.</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="8" style="text-align:center" class="auto-style2">
                            <asp:Button ID="BtnAccesoAlSistema" runat="server" Text="iniciar sesión" Font-Bold="True" Font-Size="Medium" BackColor="Black" ForeColor="White" Width="210px" OnClick="BtnAccesoAlSistema_Click" ValidationGroup="LoginVG"/>
                        </td>
                    </tr>
                    <tr>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td class="auto-style6">&nbsp;</td>
                        <td>
                            <asp:Label ID="LblError" runat="server" ForeColor="Red"></asp:Label>
                        </td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td class="auto-style6">&nbsp;</td>
                    </tr>
                    <tr>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td class="auto-style6">&nbsp;</td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td class="auto-style6">&nbsp;</td>
                    </tr>
                    <tr>
                        <td class="auto-style9"></td>
                        <td class="auto-style9"></td>
                        <td class="auto-style10"></td>
                        <td class="auto-style9"></td>
                        <td class="auto-style9"></td>
                        <td class="auto-style9"></td>
                        <td class="auto-style9"></td>
                        <td class="auto-style10"></td>
                    </tr>
                    <tr>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td class="auto-style6">&nbsp;</td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td class="auto-style6">&nbsp;</td>
                    </tr>
                </table>
            </div>
        </form>
    </body>
</html>
