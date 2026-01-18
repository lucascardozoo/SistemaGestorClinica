<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ModificarPaciente.aspx.cs" Inherits="Vistas.ABML_Paciente.ModificarPaciente" %>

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
    width: 1123px;
    height: 479px;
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
        .auto-style6 {
            width: 82px;
        }
        .auto-style7 {
            width: 200px;
        }
            .auto-style8 {
                height: 40px;
            }
            .auto-style9 {
                height: 67px;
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
                        <asp:Label ID="lblModificar" runat="server" Font-Bold="True" Font-Size="X-Large" Text="Modificación de Pacientes"></asp:Label>
                    </td>
                </tr>
                <tr style="text-align:center">
                    <td colspan="4" class="auto-style8">Usuario: <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label></td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style6">
                        <asp:Label ID="lblFiltro" runat="server" Text="Ingrese DNI:"></asp:Label>
                    </td>
                    <td colspan="2">
                        <asp:TextBox ID="txtFiltro" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Button ID="btnFiltro" runat="server" Text="Filtrar" Width="70px" OnClick="btnFiltro_Click" />
                    </td>
                </tr>
                <tr>
                    <td colspan="4">
                        &nbsp;</td>
                </tr>
                <tr style="text-align:center">
                    <td class="auto-style6">
                        &nbsp;</td>
                    <td class="auto-style7">
                        <asp:GridView ID="gvPacientes" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3" AutoGenerateColumns="False" AutoGenerateEditButton="True" OnRowCancelingEdit="gvPacientes_RowCancelingEdit" OnRowEditing="gvPacientes_RowEditing" OnRowUpdating="gvPacientes_RowUpdating" OnRowDataBound="gvPacientes_RowDataBound" AllowPaging="True" PageSize="5" OnPageIndexChanging="gvPacientes_PageIndexChanging">
                            <Columns>
                                <asp:TemplateField HeaderText="Dni">
                                    <EditItemTemplate>
                                        <asp:Label ID="lblEditDNI" runat="server" Text='<%# Bind("DNI") %>'></asp:Label>
                                        <br />
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblItemDNI" runat="server" Text='<%# Bind("DNI") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Nombre">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtNombre" runat="server" Text='<%# Bind("Nombre") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre" ErrorMessage="Ingrese un nombre" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revNombre" runat="server" ControlToValidate="txtNombre" ErrorMessage="Ingrese al menos 2 letras, no numeros" ForeColor="Red" ValidationExpression="^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]{2,}$">*</asp:RegularExpressionValidator>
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
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtApellido" runat="server" Text='<%# Bind("Apellido") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvApellido" runat="server" ControlToValidate="txtApellido" ErrorMessage="Ingrese un apellido" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revApellido" runat="server" ControlToValidate="txtApellido" ErrorMessage="Ingrese al menos 2 letras, no numerosIngrese al menos 2 letras, no numerosIngrese al menos 2 letras, no numeros" ForeColor="Red" ValidationExpression="^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]{2,}$">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblApellido" runat="server" Text='<%# Bind("Apellido") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Pais">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:DropDownList ID="ddlPais" runat="server"
                                                        DataTextField="NombrePais"
                                                        DataValueField="IDPais">
                                                    </asp:DropDownList>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvPais" runat="server" ControlToValidate="ddlPais" ErrorMessage="Seleccione un Pais" ForeColor="Red" InitialValue="Seleccionar">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblPais" runat="server" Text='<%# Bind("NombrePais") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Fecha de Nacimiento">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtFechaN" runat="server" Text='<%# Bind("FechaNacimiento") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvFechaN" runat="server" ControlToValidate="txtFechaN" ErrorMessage="Ingrese una fecha de Nacimiento" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revFechaN" runat="server" ControlToValidate="txtFechaN" ErrorMessage="Ingrese un formato DD/MM/AAAA" ForeColor="Red" ValidationExpression="^(0[1-9]|[12][0-9]|3[01])/(0[1-9]|1[0-2])/([0-9]{4})$">*</asp:RegularExpressionValidator>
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
                                                    <asp:TextBox ID="txtDireccion" runat="server" Text='<%# Bind("Direccion") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvDireccion" runat="server" ControlToValidate="txtDireccion" ErrorMessage="Ingrese una direccion" ForeColor="Red" InitialValue="Seleccionar">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblDireccion" runat="server" Text='<%# Bind("Direccion") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Provincia">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:DropDownList ID="ddlProvincia" runat="server"
                                                       DataTextField="Provincia"
                                                       DataValueField="IDProvincias">
                                                    </asp:DropDownList>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvProvincia" runat="server" ControlToValidate="ddlProvincia" ErrorMessage="Seleccione una provincia" ForeColor="Red" InitialValue="Seleccionar">*</asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblProvincia" runat="server" Text='<%# Bind("Provincia") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Localidad">
                                    <EditItemTemplate>
                                        <table class="auto-style4">
                                            <tr>
                                                <td>
                                                    <asp:DropDownList ID="ddlLocalidad" runat="server"
                                                        DataTextField="localidad"
                                                        DataValueField="IDLocalidades">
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
                                <asp:TemplateField HeaderText="Correo ">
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
                                                    <asp:TextBox ID="txtTelefono" runat="server" Text='<%# Bind("Telefono") %>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTelefono" ErrorMessage="Ingrese un telefono" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                    <asp:RegularExpressionValidator ID="revTelefono" runat="server" ControlToValidate="txtTelefono" ErrorMessage="Ingrese solo numeros, entre 7 y 15" ForeColor="Red" ValidationExpression="^\d{7,15}$">*</asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                        </table>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblTelefono" runat="server" Text='<%# Bind("Telefono") %>'></asp:Label>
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
                    <td colspan="4" class="auto-style9">
                        <asp:HyperLink ID="hlVolver" runat="server" NavigateUrl="~/Admin/ABML Paciente/ABMLpaciente.aspx">Volver</asp:HyperLink>
                    </td>
                </tr>
                <tr>
                    <td colspan="4">
                        <asp:Label ID="lblResultado" runat="server"></asp:Label>
                        <asp:ValidationSummary ID="vsPacientes" runat="server" />
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
