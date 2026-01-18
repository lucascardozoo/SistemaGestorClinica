<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AltaMedico.aspx.cs" Inherits="Vistas.ABML_Medico.AltaMedico" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title>Alta Medico</title>
<style type="text/css">
    body {
        display: flex; 
        justify-content: center; 
        align-items: center; 
        margin: 0;
    }
    .cuadrado {
            width: auto;
            background-color: #f9fbfc;
            box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
            border-radius: 12px;
            padding: 10px;
    }
    .filaTablaButton {
        height: 55px;
    }
    .filaIngresos {
        height: 42px;
    }
    .anchoColumnasLateral {
        width: 260px;
    }
    .anchoColumnasTitulos {
        width: 260px;
    }
    .auto-style2 {
        width: 100%;
    }
    .auto-style3 {
        width: 269px;
    }
</style>
</head>
    <body>
        <form id="form1" runat="server">
            <div class="cuadrado">
                <table>
                    <tr style="text-align:center">
                        <td class="anchoColumnasLateral">&nbsp;</td>
                        <td colspan="2">
                            <asp:Image ID="Image1" runat="server" Height="50px" ImageUrl="~/imagenes/medico-alta.png" Width="50px" />
                        </td>
                        <td class="anchoColumnasLateral">&nbsp;</td>
                    </tr>
                    <tr style="text-align:center">
                        <td>&nbsp;</td>
                        <td colspan="2">
                            <asp:Label ID="lblAlta" runat="server" Text="Alta Médico" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                        </td>
                        <td class="anchoColumnasLateral"></td>
                    </tr>
                    <tr style="text-align:center">
                        <td></td>
                        <td colspan="2">Usuario:<asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label></td>
                        <td></td>
                    </tr>
                    <tr class="filaIngresos">
                        <td></td>
                        <td class="anchoColumnasTitulos">&nbsp;</td>
                        <td>
                            &nbsp;</td>
                        <td class="anchoColumnasLateral">
                            &nbsp;</td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>DNI *</td>
                        <td>
                            <asp:TextBox ID="txtDNI" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVdni" runat="server" ControlToValidate="txtDNI" ForeColor="Red">Ingrese un DNI</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVdni" runat="server" ControlToValidate="txtDNI" ForeColor="Red" ValidationExpression="^\d{8}$">Ingrese un DNI de 8 dígitos</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Nombre *</td>
                        <td>
                            <asp:TextBox ID="txtNombre" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVNombre" runat="server" ControlToValidate="txtNombre" ForeColor="Red">Ingrese un nombre</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVNombre" runat="server" ControlToValidate="txtNombre" ForeColor="Red" ValidationExpression="^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]{2,}$">Ingrese al menos 2 letras, no numeros</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Apellido *</td>
                        <td>
                            <asp:TextBox ID="txtApellido" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVApellido" runat="server" ControlToValidate="txtApellido" ForeColor="Red">Ingrese un apellido</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVApellido" runat="server" ForeColor="Red" ValidationExpression="^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]{2,}$" ControlToValidate="txtApellido">Ingrese al menos 2 letras, no numeros</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td></td>
                        <td>Sexo *</td>
                        <td>
                            <asp:DropDownList ID="DDLSexo" runat="server" Width="258px">
                                <asp:ListItem>Seleccionar Sexo</asp:ListItem>
                                <asp:ListItem Value="M">Masculino</asp:ListItem>
                                <asp:ListItem Value="F">Femenino</asp:ListItem>
                                <asp:ListItem Value="O">Otro</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVSexo" runat="server" ControlToValidate="DDLSexo" ForeColor="Red" InitialValue="Seleccionar Sexo">Seleccione un sexo</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Nacionalidad *</td>
                        <td>
                            <asp:DropDownList ID="ddlNacionalidad" runat="server" style="height: 22px" Width="258px"></asp:DropDownList>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVNacionalidad" runat="server" ControlToValidate="ddlNacionalidad" ForeColor="Red" InitialValue="0">Seleccione una nacionalidad</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Fecha Nacimiento (DD-MM-AAAA)*</td>
                        <td>
                            <asp:TextBox ID="txtNacimiento" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVFechaNacimiento" runat="server" ControlToValidate="txtNacimiento" ForeColor="Red">Ingrese fecha de nacimiento</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVFechaNacimiento" runat="server" ForeColor="Red" ControlToValidate="txtNacimiento" ValidationExpression="^(0[1-9]|[12][0-9]|3[01])[-](0[1-9]|1[0-2])[-](19|20)\d{2}$">Ingrese con formato DD-MM-AAAA</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Dirección *</td>
                        <td>
                            <asp:TextBox ID="txtDireccion" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVDireccion" runat="server" ControlToValidate="txtDireccion" ForeColor="Red">Ingrese una direccion</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Provincia *</td>
                        <td>
                            <asp:DropDownList ID="ddlProvincia" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlProvincia_SelectedIndexChanged" Width="258px">
                            </asp:DropDownList>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVProvincia" runat="server" ControlToValidate="ddlProvincia" ForeColor="Red" InitialValue="0">Seleccione una provincia</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Localidad *</td>
                        <td>
                            <asp:DropDownList ID="ddlLocalidad" runat="server" AutoPostBack="True" Width="258px">
                            </asp:DropDownList>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVLocalidad" runat="server" ControlToValidate="ddlLocalidad" ForeColor="Red" InitialValue="0">Seleccione una localidad</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Correo Electronico *</td>
                        <td>
                            <asp:TextBox ID="txtCorreo" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVCorreoElectronico" runat="server" ControlToValidate="txtCorreo" ForeColor="Red">Ingrese un correo electronico</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVCorreoElectronico" runat="server" ControlToValidate="txtCorreo" ForeColor="Red" ValidationExpression="\w+([-+.’]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">Ingrese un correo valido</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Teléfono *</td>
                        <td>
                            <asp:TextBox ID="txtTelefono" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVTelefono" runat="server" ControlToValidate="txtTelefono" ForeColor="Red">Ingrese un telefono</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVTelefono" runat="server" ControlToValidate="txtTelefono" ForeColor="Red" ValidationExpression="^\d{7,15}$">Ingrese solo numeros, entre 7 y 15</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Especialidad *</td>
                        <td>
                            <asp:DropDownList ID="DDLEspecialidad" runat="server" Width="258px"></asp:DropDownList>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVEspecialidad" runat="server" ControlToValidate="DDLEspecialidad" ForeColor="Red" InitialValue="0">Seleccione una especialidad</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Dias *</td>
                        <td>
                            <asp:TextBox ID="txtDia" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVDias" runat="server" ControlToValidate="txtDia" ForeColor="Red">Ingrese dias de atencion del medico</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Horario *</td>
                        <td>
                            <asp:TextBox ID="txtHorario" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVHorario" runat="server" ControlToValidate="txtHorario" ForeColor="Red">Ingrese horario de atencion del medico</asp:RequiredFieldValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td>&nbsp;</td>
                        <td class="anchoColumnasLateral">&nbsp;</td>
                    </tr>
                    <tr class="filaIngresos">
                        <td></td>
                        <td>Usuario *</td>
                        <td>
                            <asp:TextBox ID="TextBoxUsuario" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RFVUsuario" runat="server" ControlToValidate="TextBoxUsuario" ForeColor="Red">Ingrese un usuario</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVUsuario" runat="server" ControlToValidate="TextBoxUsuario" ForeColor="Red" ValidationExpression="^.{2,}$">Ingrese al menos 2 caracteres</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td>&nbsp;</td>
                        <td>Contraseña *</td>
                        <td>
                            <asp:TextBox ID="TextBoxContrasenia" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:RequiredFieldValidator ID="RFVContrasenia" runat="server" ControlToValidate="TextBoxContrasenia" ForeColor="Red">Ingrese una contraseña</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVContrasenia" runat="server" ControlToValidate="TextBoxContrasenia" ForeColor="Red" ValidationExpression="^.{8,}$">Ingrese al menos 8 caracteres</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr class="filaIngresos">
                        <td></td>
                        <td>Repetir contraseña *</td>
                        <td>
                            <asp:TextBox ID="TextBoxRepetirContrasenia" runat="server" Width="250px"></asp:TextBox>
                        </td>
                        <td>
                            <asp:RequiredFieldValidator ID="RFVRepetirContrasenia" runat="server" ControlToValidate="TextBoxRepetirContrasenia" ForeColor="Red">Ingrese nuevamente la contraseña</asp:RequiredFieldValidator>
                            <br />
                            <asp:CompareValidator ID="CVRepetirContrasenia" runat="server" ControlToCompare="TextBoxContrasenia" ControlToValidate="TextBoxRepetirContrasenia" ForeColor="Red">Las contraseñas no coinciden</asp:CompareValidator>
                            </td>
                    </tr>
                    <tr class="filaTablaButton">
                        <td>
            <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/Admin/ABML Medico/ABMLmedico.aspx">Volver</asp:HyperLink>
                        </td>
                        <td colspan="2" style="text-align:center">
                            <asp:Button ID="btnAgregar" runat="server" Text="Guardar Datos" OnClick="btnAgregar_Click" BackColor="Black" Font-Bold="True" Font-Size="Medium" ForeColor="White" Width="150px" />
                        </td>
                        <td class="anchoColumnasLateral">
                            <asp:Label ID="LblMensaje" runat="server"></asp:Label>
                        </td>
                    </tr>
                </table>
            </div>
            <table class="auto-style2">
                <tr>
                    <td class="auto-style3">&nbsp;</td>
                    <td>
                        &nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
            <br />
        </form>
    </body>
</html>
