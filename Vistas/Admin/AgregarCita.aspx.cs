using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;

namespace Vistas
{
    public partial class AgregarCita : System.Web.UI.Page
    {
        NegocioClinica neg = new NegocioClinica();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Usuario que accedió al sistema
                if (Session["NombreUsuario"] != null)
                {
                    lblNombreCuenta.Text = Session["NombreUsuario"].ToString();
                }

                Cargarddl(); // Cargar DropDownLists al inicio
                CargarHorarios(); // Cargar DropDownList de los horarios
            }
        }

        protected void BtnCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("Turnos.aspx");
        }

        protected void CalenTurnos_DayRender(object sender, DayRenderEventArgs e)
        {
            if (e.Day.Date < DateTime.Today)
            {
                e.Day.IsSelectable = false;
                e.Cell.ForeColor = System.Drawing.Color.Gray;
                e.Cell.BackColor = System.Drawing.Color.LightGray;
            }
        }

        public void Cargarddl()
        {
            // Cargar Especialidades
            DataTable tablaEsp = neg.getTablaEspecialidades();
            ddlEspecialidad.DataSource = tablaEsp;
            ddlEspecialidad.DataTextField = "Nombre_Especialidades";
            ddlEspecialidad.DataValueField = "IDEspecialidades";
            ddlEspecialidad.DataBind();
            ddlEspecialidad.Items.Insert(0, new ListItem("Seleccione una especialidad", "0"));

            // Cargar Pacientes
            DataTable tablaPac = neg.tablaPacientes();
            ddlPaciente.DataSource = tablaPac;
            ddlPaciente.DataTextField = "Nombre";
            ddlPaciente.DataValueField = "DNI";
            ddlPaciente.DataBind();
            ddlPaciente.Items.Insert(0, new ListItem("Seleccione un paciente", "0"));

            // Limpiar Doctor si ya tenía algo
            ddlDoctor.Items.Clear();
            ddlDoctor.Items.Insert(0, new ListItem("Seleccione un doctor", "0"));
        }

        private void CargarHorarios()
        {
            ddlHorario.Items.Clear();

            for (int hora = 9; hora <= 18; hora++)
            {
                ddlHorario.Items.Add(hora.ToString());
            }

            ddlHorario.Items.Insert(0, new ListItem("Seleccione una hora", "0"));
        }

        protected void ddlEspecialidad_SelectedIndexChanged(object sender, EventArgs e)
        {
            int idEspecialidad;
            if (int.TryParse(ddlEspecialidad.SelectedValue, out idEspecialidad) && idEspecialidad != 0)
            {
                DataTable tablaDc = neg.tablaMedicos(idEspecialidad);
                ddlDoctor.DataSource = tablaDc;
                ddlDoctor.DataTextField = "Nombre";
                ddlDoctor.DataValueField = "Legajo_Med";
                ddlDoctor.DataBind();
                ddlDoctor.Items.Insert(0, new ListItem("Seleccione un doctor", "0"));
            }
            else
            {
                ddlDoctor.Items.Clear();
                ddlDoctor.Items.Insert(0, new ListItem("Seleccione un doctor", "0"));
            }
        }

        protected void BtnAceptar_Click(object sender, EventArgs e)
        {
            if (neg.existeTurno(Convert.ToInt32(ddlDoctor.SelectedValue), CalenTurnos.SelectedDate, ddlHorario.SelectedValue))
            {
                lblMensaje.Text = "Turno existente, un medico no puede tener dos turnos en el mismo día y horario";
                lblMensaje.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // Validación básica
            if (ddlDoctor.SelectedValue != "0" && ddlPaciente.SelectedValue != "0" && ddlEspecialidad.SelectedValue != "0" && CalenTurnos.SelectedDate >= DateTime.Today && ddlHorario.SelectedValue != "0") 
            {
                int filasAfectadas = neg.AgregarCita(Convert.ToInt32(ddlDoctor.SelectedValue), ddlPaciente.SelectedValue, ddlEspecialidad.SelectedValue, CalenTurnos.SelectedDate, ddlHorario.SelectedValue);
                if (filasAfectadas > 0)
                 {
                    // Éxito: mostrar mensaje o redirigir
                    lblMensaje.Text = "Turno registrado con éxito.";
                    lblMensaje.ForeColor = System.Drawing.Color.Green;
                }
                else
                {
                    lblMensaje.Text = "No se pudo registrar el turno.";
                    lblMensaje.ForeColor = System.Drawing.Color.Red;
                }
            }
            else
            {
                lblMensaje.Text = "Complete todos los campos obligatorios.";
                lblMensaje.ForeColor = System.Drawing.Color.Red;
            }

            ddlEspecialidad.SelectedIndex = 0;
            ddlDoctor.SelectedIndex = 0;
            ddlPaciente.SelectedIndex = 0;
            ddlHorario.SelectedIndex = 0;
        }
    }
}
