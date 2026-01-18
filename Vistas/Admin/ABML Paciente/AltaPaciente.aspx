<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AltaPaciente.aspx.cs" Inherits="Vistas.ABML_Paciente.AltaPaciente" %>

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
    width: 400px;
    height: 400px;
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
            width: 100%;
        }
        .auto-style7 {
            width: 200px;
        }
        .auto-style8 {
            margin-left: 54px;
        }
        .auto-style9 {
            height: 28px;
        }
        .auto-style10 {
            height: 31px;
        }
        .auto-style15 {
            width: 112px;
        }
        .auto-style13 {
            height: 8px;
            width: 112px;
        }
        .auto-style11 {
            height: 7px;
                width: 6286px;
            }
        .auto-style14 {
            height: 7px;
            width: 112px;
        }
        .auto-style17 {
            height: 15px;
        }
        .auto-style18 {
            height: 57px;
        }
            .auto-style19 {
                margin-top: 16px;
                width: 788px;
                height: 718px;
                background-color: #f9fbfc;
                box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
                border-radius: 12px;
            }
            .auto-style22 {
                width: 6286px;
                height: 28px;
            }
            .auto-style23 {
                height: 28px;
                width: 112px;
            }
            .auto-style24 {
                margin-left: 54px;
                width: 3003px;
            }
            .auto-style25 {
                height: 28px;
                width: 3003px;
            }
            .auto-style26 {
                height: 31px;
                width: 3003px;
            }
            .auto-style27 {
                width: 3003px;
            }
            .auto-style28 {
                height: 8px;
                width: 3003px;
            }
            .auto-style29 {
                height: 7px;
                width: 3003px;
            }
            .auto-style30 {
                height: 57px;
                width: 3003px;
            }
            .auto-style31 {
                width: 6286px;
            }
            .auto-style32 {
                width: 6286px;
                height: 23px;
            }
            .auto-style33 {
                width: 200px;
                height: 23px;
            }
            .auto-style34 {
                width: 3003px;
                height: 23px;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="auto-style19">
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <table class="auto-style4">
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style8">
                        <asp:Image ID="Image1" runat="server" Height="50px" ImageUrl="~/imagenes/paciente-alta.png" Width="50px" />
                    </td>
                    <td class="auto-style24">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style9">
                        <asp:Label ID="lblAlta" runat="server" Text="Alta Paciente" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </td>
                    <td class="auto-style25">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style10" colspan="2">Usuario: <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label></td>
                    <td class="auto-style26">&nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        &nbsp;</td>
                    <td class="auto-style15">
                        &nbsp;</td>
                    <td class="auto-style27">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        DNI:</td>
                    <td class="auto-style13">
                        <asp:TextBox ID="txtDNI" runat="server" Width="115px"></asp:TextBox>
                    </td>
                    <td class="auto-style28">
                            <asp:RequiredFieldValidator ID="RFVdni" runat="server" ControlToValidate="txtDNI" ForeColor="Red">Ingrese un DNI</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVdni" runat="server" ControlToValidate="txtDNI" ForeColor="Red" ValidationExpression="^\d{8}$">Ingrese un DNI de 8 dígitos</asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        Nombre:</td>
                    <td class="auto-style13">
                        <asp:TextBox ID="txtNombre" runat="server" Width="115px"></asp:TextBox>
                    </td>
                    <td class="auto-style28">
                            <asp:RequiredFieldValidator ID="RFVNombre" runat="server" ControlToValidate="txtNombre" ForeColor="Red">Ingrese un nombre</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVNombre" runat="server" ControlToValidate="txtNombre" ForeColor="Red" ValidationExpression="^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]{2,}$">Ingrese al menos 2 letras, no numeros</asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        Apellido:</td>
                    <td class="auto-style13">
                        <asp:TextBox ID="txtApellido" runat="server" Width="115px"></asp:TextBox>
                    </td>
                    <td class="auto-style28">
                            <asp:RequiredFieldValidator ID="RFVApellido" runat="server" ControlToValidate="txtApellido" ForeColor="Red">Ingrese un apellido</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVApellido" runat="server" ForeColor="Red" ValidationExpression="^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]{2,}$" ControlToValidate="txtApellido">Ingrese al menos 2 letras, no numeros</asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        Sexo:</td>
                    <td class="auto-style13">
                        <asp:DropDownList ID="DDLSexo" runat="server">
                            <asp:ListItem>Seleccionar Sexo</asp:ListItem>
                            <asp:ListItem Value="M">Masculino</asp:ListItem>
                            <asp:ListItem Value="F">Femenino</asp:ListItem>
                            <asp:ListItem Value="O">Otro</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td class="auto-style28">
                            <asp:RequiredFieldValidator ID="RFVSexo" runat="server" ControlToValidate="DDLSexo" ForeColor="Red" InitialValue="Seleccionar Sexo">Seleccione un sexo</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        Nacionalidad:</td>
                    <td class="auto-style13">
                        <asp:DropDownList ID="ddlNacionalidad" runat="server" style="height: 22px">
                        </asp:DropDownList>
                    </td>
                    <td class="auto-style28">
                            <asp:RequiredFieldValidator ID="RFVNacionalidad" runat="server" ControlToValidate="ddlNacionalidad" ForeColor="Red" InitialValue="0">Seleccione una nacionalidad</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        Fecha Nacimiento (DD-MM-AAAA):</td>
                    <td class="auto-style13">
                        <asp:TextBox ID="txtNacimiento" runat="server" Width="115px"></asp:TextBox>
                    </td>
                    <td class="auto-style28">
                            <asp:RequiredFieldValidator ID="RFVFechaNacimiento" runat="server" ControlToValidate="txtNacimiento" ForeColor="Red">Ingrese fecha de nacimiento</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVFechaNacimiento" runat="server" ForeColor="Red" ControlToValidate="txtNacimiento" ValidationExpression="^(0[1-9]|[12][0-9]|3[01])[-](0[1-9]|1[0-2])[-](19|20)\d{2}$">Ingrese con formato DD-MM-AAAA</asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style11">
                        Dirección:</td>
                    <td class="auto-style14">
                        <asp:TextBox ID="txtDireccion" runat="server" Width="115px"></asp:TextBox>
                    </td>
                    <td class="auto-style29">
                            <asp:RequiredFieldValidator ID="RFVDireccion" runat="server" ControlToValidate="txtDireccion" ForeColor="Red">Ingrese una direccion</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style22">
                        Provincia:</td>
                    <td class="auto-style23">
                        <asp:DropDownList ID="ddlProvincia" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlProvincia_SelectedIndexChanged">
                        </asp:DropDownList>
                    </td>
                    <td class="auto-style25">
                            <asp:RequiredFieldValidator ID="RFVProvincia" runat="server" ControlToValidate="ddlProvincia" ForeColor="Red" InitialValue="0">Seleccione una provincia</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style22">
                        Localidad:</td>
                    <td class="auto-style23">
                        <asp:DropDownList ID="ddlLocalidad" runat="server" AutoPostBack="True">
                        </asp:DropDownList>
                    </td>
                    <td class="auto-style25">
                            <asp:RequiredFieldValidator ID="RFVLocalidad" runat="server" ControlToValidate="ddlLocalidad" ForeColor="Red" InitialValue="0">Seleccione una localidad</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        Correo Electronico:</td>
                    <td class="auto-style13">
                        <asp:TextBox ID="txtCorreo" runat="server" Width="115px"></asp:TextBox>
                    </td>
                    <td class="auto-style28">
                            <asp:RequiredFieldValidator ID="RFVCorreoElectronico" runat="server" ControlToValidate="txtCorreo" ForeColor="Red">Ingrese un correo electronico</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVCorreoElectronico" runat="server" ControlToValidate="txtCorreo" ForeColor="Red" ValidationExpression="\w+([-+.’]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">Ingrese un correo valido</asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        Teléfono:</td>
                    <td class="auto-style13">
                        <asp:TextBox ID="txtTelefono" runat="server" Width="115px"></asp:TextBox>
                    </td>
                    <td class="auto-style28">
                            <asp:RequiredFieldValidator ID="RFVTelefono" runat="server" ControlToValidate="txtTelefono" ForeColor="Red">Ingrese un telefono</asp:RequiredFieldValidator>
                            <br />
                            <asp:RegularExpressionValidator ID="REVTelefono" runat="server" ControlToValidate="txtTelefono" ForeColor="Red" ValidationExpression="^\d{7,15}$">Ingrese solo numeros, entre 7 y 15</asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        &nbsp;</td>
                    <td class="auto-style13">
                        &nbsp;</td>
                    <td class="auto-style28">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        &nbsp;</td>
                    <td class="auto-style13">
                        &nbsp;</td>
                    <td class="auto-style28">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="3" class="auto-style17">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style31">
                        <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/Admin/ABML Paciente/ABMLpaciente.aspx">Volver</asp:HyperLink>
                        </td>
                    <td class="auto-style7">
                        <asp:Button ID="btnAgregar" runat="server" Text="Guardar Datos" OnClick="btnAgregar_Click" />
                    </td>
                    <td class="auto-style27">
                        <asp:Label ID="LblMensaje" runat="server"></asp:Label>
                        </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style32">
                        &nbsp;</td>
                    <td class="auto-style33">
                    </td>
                    <td class="auto-style34">
                        </td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="2" class="auto-style18">
                        &nbsp;</td>
                    <td class="auto-style30">
                        &nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
