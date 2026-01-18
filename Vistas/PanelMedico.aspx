<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PanelMedico.aspx.cs" Inherits="Vistas.WebForm1" %>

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
            width: 692px;
            height: 630px;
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
        .textbox-busqueda {
            width: 200px;
            padding: 6px;
         margin-right: 8px;
         border-radius: 5px;
         border: 1px solid #ccc;}
        .button-buscar {
            padding: 6px 14px;
            background-color: #5D7B9D;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;

        }
        .busqueda-container {
           text-align: center;
           margin-top: 10px;
          margin-bottom: 20px;
         }
.button-buscar:hover {
    background-color: #4a6583;
}

.grid-container {
    display: flex;
    justify-content: center;
    margin-top: 20px;
}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="centrado-pagina">
            <div class="cuadrado">
                <table class="auto-style1">
                    <tr style="text-align:center">
                        <td class="auto-style3" colspan="5">
                            &nbsp;<asp:Image ID="UsuarioMedico" runat="server" Height="50px" ImageUrl="~/imagenes/Usuario-Medico.png" Width="50px" />
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style2" colspan="5">
                            <asp:Label ID="lblMedico" runat="server" Text="Panel Medico" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style7" colspan="5">
                            <asp:Label ID="lblBienvenida" runat="server" Font-Bold="True" Font-Size="Large" Text="Bienvenido "></asp:Label>
                            <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td colspan="5">
        <div class="busqueda-container">
            <asp:TextBox ID="TextBusqueda" runat="server" CssClass="textbox-busqueda" Width="238px" />
            <asp:Button ID="BtnBuscar" runat="server" Text="Buscar por Apellido" CssClass="button-buscar" Width="142px" OnClick="BtnBuscar_Click" />
            </div>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td colspan="5">
               <div class="busqueda-container">
            <asp:TextBox ID="txtFiltro" runat="server" CssClass="textbox-busqueda" Width="238px" />
            <asp:Button ID="btnFiltroID" runat="server" Text="Buscar por Turno" CssClass="button-buscar" Width="142px" OnClick="btnFiltroID_Click"/>
                   </div>

                            </td>
                        </tr>

                            <tr style="text-align:center">
            <td>
   

                <asp:Label ID="lblFechaInicio" runat="server" Text="Fecha inicio:"></asp:Label>


                </td>
            <td>
       <asp:TextBox ID="txtFechaIni" runat="server" Width="75px"></asp:TextBox>

                </td>
            <td>
                <asp:Label ID="lblFechaFinal" runat="server" Text="Fecha final:"></asp:Label>

                </td>
            <td>
       <asp:TextBox ID="txtFechaFin" runat="server" Width="75px"></asp:TextBox>

                </td>
            <td>
        <asp:Button ID="btnFiltrarFecha" runat="server" Text="Filtrar por rango de fecha" CssClass="button-buscar" Width="176px" OnClick="btnFiltrarFecha_Click"/>

                </td>
            </tr>
                    <tr style="text-align:center">
                        
            <td colspan="5">
        <div class="grid-container">
            <asp:GridView ID="gvTurnos" runat="server" AutoGenerateColumns="False" 
                CellPadding="3" Width="100%" AllowPaging="True" OnPageIndexChanging="gvTurnos_PageIndexChanging" PageSize="5" AutoGenerateEditButton="True" OnRowCancelingEdit="gvTurnos_RowCancelingEdit" OnRowEditing="gvTurnos_RowEditing" OnRowUpdating="gvTurnos_RowUpdating" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px">
                <Columns>
                    <asp:TemplateField HeaderText="CodTurno">
                        <EditItemTemplate>
                            <asp:Label ID="lbl_edit_Turno" runat="server" Text='<%# Bind("Cod_Turno") %>'></asp:Label>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="lblTurno" runat="server" Text='<%# Bind("Cod_Turno") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Paciente">
                        <EditItemTemplate>
                            <asp:Label ID="Lbl_edit_Paciente" runat="server" Text='<%# Bind("Paciente") %>'></asp:Label>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="LblPaciente" runat="server" Text='<%# Bind("Paciente") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Doctor">
                        <EditItemTemplate>
                            <asp:Label ID="Lbl_edit_Doctor" runat="server" Text='<%# Bind("Doctor") %>'></asp:Label>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="LblDoctor" runat="server" Text='<%# Bind("Doctor") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Especialidad">
                        <EditItemTemplate>
                            <asp:Label ID="Lbl_edit_Especialidad" runat="server" Text='<%# Bind("Especialidad") %>'></asp:Label>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="LblEspecialidad" runat="server" Text='<%# Bind("Especialidad") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Fecha">
                        <EditItemTemplate>
                            <asp:Label ID="Lbl_edit_Fecha" runat="server" Text='<%# Bind("Fecha") %>'></asp:Label>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="LblFecha" runat="server" Text='<%# Bind("Fecha") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Hora">
                        <EditItemTemplate>
                            <asp:Label ID="Lbl_edit_Hora" runat="server" Text='<%# Bind("Hora") %>'></asp:Label>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="LblHora" runat="server" Text='<%# Bind("Hora") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Asistencia">
                        <EditItemTemplate>
                            <asp:CheckBox ID="cbox_edit_Asistencia" runat="server" Checked='<%# Bind("Estado") %>' />
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="LbAsistencia" runat="server" Text='<%# Bind("Estado") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Observacion">
                        <EditItemTemplate>
                            <asp:TextBox ID="txt_edit_Observacion" runat="server" Text='<%# Bind("Observaciones") %>'></asp:TextBox>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="LblObservaciones" runat="server" Text='<%# Bind("Observaciones") %>'></asp:Label>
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
        </div>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style3" colspan="5">
            <asp:Label ID="lblResultado" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr style="text-align:center">
                        <td class="auto-style3" colspan="5">
                            &nbsp;</td>
                    </tr>
                </table>
            </div>
        </div>
        <p>
            &nbsp;</p>
    </form>
</body>
</html>
