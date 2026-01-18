<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ModificarMedico.aspx.cs" Inherits="Vistas.ABML_Medico.ModificarMedico" %>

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
        zoom: 0.8;
    }

    .cuadrado {
        margin-top: 16px;
        width: 1550px;
        height: 600px;
        background-color: #f9fbfc;
        box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
        border-radius: 12px;
        overflow-x: auto;
        overflow-y: auto;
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
    .auto-style5 {
        height: 35px;
    }
    .auto-style6 {
            width: 289px;
        }
    .auto-style7 {
        width: 140px;
    }
        .auto-style9 {
            height: 42px;
        }
        .auto-style11 {
            width: 289px;
            height: 42px;
        }
        .auto-style12 {
            height: 31px;
        }
        .auto-style13 {
            height: 52px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="cuadrado">
            <table class="auto-style4">
                <tr style="text-align:center">
                    <td colspan="4">
                        <asp:Image ID="Image1" runat="server" Height="50px" ImageUrl="~/imagenes/listado-modificacion.png" Width="50px" />
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="4">
                        <asp:Label ID="lblModificar" runat="server" Font-Bold="True" Font-Size="X-Large" Text="Modificación de Medicos"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td style="text-align:center" colspan="4" class="auto-style5">Usuario: <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label></td>
                </tr>
                <tr>
                    <td class="auto-style11">
                        <asp:Label ID="lblFiltro" runat="server" Text="Ingrese Legajo:"></asp:Label>
                    </td>
                    <td colspan="2" class="auto-style9">
                        <asp:TextBox ID="txtFiltro" runat="server" Width="1373px"></asp:TextBox>
                    </td>
                    <td class="auto-style9">
                        <asp:Button ID="btnFiltro" runat="server" Text="Filtrar" Width="70px" OnClick="btnFiltro_Click" />
                    </td>
                </tr>
                <tr>
                    <td colspan="4" class="auto-style12">
                        </td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style6">
                        </td>
                    <td class="auto-style7">
                        <asp:GridView ID="gvMedicos" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" AutoGenerateEditButton="True" OnRowEditing="gvMedicos_RowEditing" AutoGenerateColumns="False" OnRowCancelingEdit="gvMedicos_RowCancelingEdit" OnRowUpdating="gvMedicos_RowUpdating" style="margin-left: 0px" Width="700px" OnRowDataBound="gvMedicos_RowDataBound" AllowPaging="True" OnPageIndexChanging="gvMedicos_PageIndexChanging" PageSize="5">
                            <Columns>
                                <asp:TemplateField HeaderText="Legajo">
                                    <EditItemTemplate>
                                        <asp:Label ID="lblEditLegajo" runat="server" Text='<%# Bind("Legajo_Med") %>'></asp:Label>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblItemLeg" runat="server" Text='<%# Bind("Legajo_Med") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Dni">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr style="text-align:center">
                                                <td>
                                                    <asp:TextBox ID="txtDni" runat="server" Text='<%# Bind("DNI") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvDni" runat="server" ControlToValidate="txtDni" ErrorMessage="Ingrese un DNI" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revDni" runat="server" ControlToValidate="txtDni" ErrorMessage="Ingrese un DNI de 8 dígitos" ForeColor="Red" ValidationExpression="^\d{8}$">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblDni" runat="server" Text='<%# Bind("DNI") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Nombre">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr style="text-align:center">
                                                <td>
                                                    <asp:TextBox ID="txtNombre" runat="server" Text='<%# Bind("Nombre") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre" ErrorMessage="Ingrese un nombre" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revNombre" runat="server" ControlToValidate="txtNombre" ErrorMessage="Ingrese al menos 2 letras" ForeColor="Red" ValidationExpression="^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]{2,}$">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblNombre" runat="server" Text='<%# Bind("Nombre") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Apellido">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr style="text-align:center">
                                                <td>
                                                    <asp:TextBox ID="txtApe" runat="server" Text='<%# Bind("Apellido") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvApellido" runat="server" ControlToValidate="txtApe" ErrorMessage="Ingrese un apellido" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revApellido" runat="server" ControlToValidate="txtApe" ErrorMessage="Ingrese al menos 2 letras" ForeColor="Red" ValidationExpression="^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]{2,}$">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblApe" runat="server" Text='<%# Bind("Apellido") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Sexo">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtSexo" runat="server" Text='<%# Bind("Sexo") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvSexo" runat="server" ControlToValidate="txtSexo" ErrorMessage="Ingrese un Sexo" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revSexo" runat="server" ControlToValidate="txtSexo" ErrorMessage="Solo se 1 caracter (M,F,O)" ForeColor="Red" ValidationExpression="^[MFO]$">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblSexo" runat="server" Text='<%# Bind("Sexo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Nacionalidad">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:DropDownList ID="ddlNacionalidad" runat="server">
                                                    </asp:DropDownList>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvNacionalidad" runat="server" ControlToValidate="ddlNacionalidad" ErrorMessage="Ingrese una Nacionalidad" ForeColor="Red" InitialValue="Seleccionar">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblNac" runat="server" Text='<%# Bind("NombrePais") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Nacimiento">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtNacimiento" runat="server" Text='<%# Bind("FechaNacimiento") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvNacimiento" runat="server" ControlToValidate="txtNacimiento" ErrorMessage="Ingrese fecha de nacimiento" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revNacimiento" runat="server" ControlToValidate="txtNacimiento" ErrorMessage="Ingrese con formato DD/MM/AAAA" ForeColor="Red" ValidationExpression="^(0[1-9]|[12][0-9]|3[01])/(0[1-9]|1[0-2])/([0-9]{4})$">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblFechaN" runat="server" Text='<%# Bind("FechaNacimiento") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Direccion">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtDire" runat="server" Text='<%# Bind("Direccion") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvDireccion" runat="server" ControlToValidate="txtDire" ErrorMessage="Ingrese una direccion" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblDir" runat="server" Text='<%# Bind("Direccion") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Provincia">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:DropDownList ID="ddlProvincia" runat="server">
                                                    </asp:DropDownList>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvProvincia" runat="server" ControlToValidate="ddlProvincia" ErrorMessage="Seleccione una provincia" ForeColor="Red" InitialValue="Seleccionar">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblProv" runat="server" Text='<%# Bind("Provincia") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Localidad">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:DropDownList ID="ddlLocalidad" runat="server">
                                                    </asp:DropDownList>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvLocalidad" runat="server" ControlToValidate="ddlLocalidad" ErrorMessage="Seleccione una localidad" ForeColor="Red" InitialValue="Seleccionar">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblLocalidad" runat="server" Text='<%# Bind("localidad") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Correo">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtCorreo" runat="server" Text='<%# Bind("CorreoElectronico") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo" ErrorMessage="Ingrese un correo electronico" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revCorreo" runat="server" ControlToValidate="txtCorreo" ErrorMessage="Ingrese un correo valido" ForeColor="Red" ValidationExpression="\w+([-+.’]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblCorreo" runat="server" Text='<%# Bind("CorreoElectronico") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Telefono">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtTel" runat="server" Text='<%# Bind("Telefono") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvTel" runat="server" ControlToValidate="txtTel" ErrorMessage="Ingrese un telefono" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revTel" runat="server" ControlToValidate="txtTel" ErrorMessage="Ingrese solo numeros, entre 7 y 15" ForeColor="Red" ValidationExpression="^\d{7,15}$">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblTel" runat="server" Text='<%# Bind("Telefono") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Especialidad">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:DropDownList ID="ddlEspecialidad" runat="server">
                                                    </asp:DropDownList>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvEspecialidad" runat="server" ControlToValidate="ddlEspecialidad" ErrorMessage="Seleccione una especialidad" ForeColor="Red" InitialValue="Seleccionar">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblEsp" runat="server" Text='<%# Bind("Nombre_Especialidades") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Dias">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtDias" runat="server" Text='<%# Bind("Dias") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="tfvDias" runat="server" ControlToValidate="txtDias" ErrorMessage="Ingrese dias de atencion del medico" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblDias" runat="server" Text='<%# Bind("Dias") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Horario">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtHorario" runat="server" Text='<%# Bind("Horario") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvHorario" runat="server" ControlToValidate="txtHorario" ErrorMessage="Ingrese horario de atencion del medico" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblHorario" runat="server" Text='<%# Bind("Horario") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Usuario">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtUsuario" runat="server" Text='<%# Bind("Usuario") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvUsuario" runat="server" ControlToValidate="txtUsuario" ErrorMessage="Ingrese un usuario" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revUsuario" runat="server" ControlToValidate="txtUsuario" ErrorMessage="Ingrese al menos 2 caracteres" ForeColor="Red" ValidationExpression="^.{2,}$">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblUsuario" runat="server" Text='<%# Bind("Usuario") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Contraseña">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtContra" runat="server" Text='<%# Bind("Contraseña") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvContra" runat="server" ControlToValidate="txtContra" ErrorMessage="Ingrese una contraseña" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revContra" runat="server" ControlToValidate="txtContra" ErrorMessage="Ingrese al menos 8 caracteres" ForeColor="Red" ValidationExpression="^.{8,}$">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblContra" runat="server" Text='<%# Bind("Contraseña") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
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
                    <td colspan="2">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="4" class="auto-style13">
                        <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/Admin/ABML Medico/ABMLmedico.aspx">Volver</asp:HyperLink>
                    </td>
                </tr>
                <tr>
                    <td colspan="4">
                        <asp:Label ID="lblResultado" runat="server"></asp:Label>
                        <asp:ValidationSummary ID="vsMedicos" runat="server" />
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
