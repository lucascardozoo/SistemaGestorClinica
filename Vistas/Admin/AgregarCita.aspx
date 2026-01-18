<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AgregarCita.aspx.cs" Inherits="Vistas.AgregarCita" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Agregar Cita</title>
    <style type="text/css">
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .cuadrado {
            width: 400px;
            height: auto;
            background-color: #f9fbfc;
            box-shadow: 5px 5px 10px rgba(0, 0, 0, 0.3);
            border-radius: 12px;
            padding: 30px;
        }

        .espaciado {
            margin-top: 10px;
            margin-bottom: 10px;
        }

        .centrado {
            text-align: center;
        }

        .btn {
            margin-right: 10px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="cuadrado">
            <div class="centrado">
                <span>Usuario: </span>
                <asp:Label ID="lblNombreCuenta" runat="server" ForeColor="Blue"></asp:Label>
            </div>

            <h4 class="centrado">Programar nueva cita</h4>
            <asp:Label ID="lblAclaracion" runat="server" CssClass="centrado" ForeColor="#999999"
                Text="Seleccione especialidad, doctor, paciente, fecha y hora."></asp:Label>

            <div class="espaciado">Especialidad:</div>
            <asp:DropDownList ID="ddlEspecialidad" runat="server" AutoPostBack="true"
                OnSelectedIndexChanged="ddlEspecialidad_SelectedIndexChanged" Width="100%"></asp:DropDownList>

            <div class="espaciado">Doctor:</div>
            <asp:DropDownList ID="ddlDoctor" runat="server" Width="100%"></asp:DropDownList>

            <div class="espaciado">Paciente:</div>
            <asp:DropDownList ID="ddlPaciente" runat="server" Width="100%"></asp:DropDownList>

            <div class="espaciado">Fecha:</div>
            <asp:Calendar ID="CalenTurnos" runat="server" Width="100%" OnDayRender="CalenTurnos_DayRender">
                <DayHeaderStyle BackColor="#CCCCCC" Font-Bold="True" Font-Size="7pt" />
                <NextPrevStyle VerticalAlign="Bottom" />
                <OtherMonthDayStyle ForeColor="#808080" />
                <SelectedDayStyle BackColor="#666666" Font-Bold="True" ForeColor="White" />
                <TitleStyle BackColor="#999999" BorderColor="Black" Font-Bold="True" />
                <TodayDayStyle BackColor="#CCCCCC" ForeColor="Black" />
                <WeekendDayStyle BackColor="#FFFFCC" />
            </asp:Calendar>

            <div class="espaciado">Hora:</div>
            <asp:DropDownList ID="ddlHorario" runat="server" Width="100%"></asp:DropDownList>

            <div class="espaciado centrado">
                <asp:Button ID="BtnCancelar" runat="server" Text="Cancelar" CssClass="btn"
                    Width="97px" OnClick="BtnCancelar_Click" />
                <asp:Button ID="BtnAceptar" runat="server" Text="Aceptar" Width="87px"
                    BackColor="Black" ForeColor="White" OnClick="BtnAceptar_Click" />
            </div>

            <div class="espaciado centrado">
                <asp:Label ID="lblMensaje" runat="server" ForeColor="Red" />
                <asp:ValidationSummary ID="vsCita" runat="server" />
            </div>
        </div>
    </form>
</body>
</html>
