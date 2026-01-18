using Negocio;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Vistas.ABML_Paciente
{
    public partial class ListarPacientes : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
            if (!IsPostBack)
            {
                // Usuario que accedio al sistema
                if (Session["NombreUsuario"] != null)
                {
                    lblNombreCuenta.Text = Session["NombreUsuario"].ToString();
                }

                CargarPacientes();
            }
        }

        // Carga todos los pacientes en el GridView
        private void CargarPacientes()
        {
            NegocioClinica negocio = new NegocioClinica();
            gvPacientes.DataSource = negocio.GetTodosLosPacientes();
            gvPacientes.DataBind();
        }
        protected void gvPacientes_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        // Filtra por DNI, solamente a los que sean escritos de manera 100% correcta
        protected void BtnFiltrar_Click(object sender, EventArgs e)
        {
            string DNI = txtFiltro.Text.Trim();

            if (!string.IsNullOrEmpty(DNI))
            {
                NegocioClinica negocio = new NegocioClinica();
                DataTable tabla = negocio.GetPacientePorDNI(DNI);
                if (tabla.Rows.Count > 0)
                {
                    gvPacientes.DataSource = tabla;
                    gvPacientes.DataBind();
                }
                else
                {
                    gvPacientes.DataSource = null;
                    gvPacientes.DataBind();
                }
            }

            txtFiltro.Text = "";

        }
        // Filtra por Apellido
        protected void btnBusqueda_Click(object sender, EventArgs e)
        {
            string apellido = txtBuscar.Text.Trim();

            if (!string.IsNullOrEmpty(apellido))
            {
                NegocioClinica negocio = new NegocioClinica();
                DataTable tabla = negocio.GetPacientePorApellido(apellido);
                if (tabla.Rows.Count > 0)
                {
                    gvPacientes.DataSource = tabla;
                    gvPacientes.DataBind();
                }
                else
                {
                    gvPacientes.DataSource = null;
                    gvPacientes.DataBind();

                }
            }
            txtBuscar.Text = "";
        }

        // Muestra todos los pacientes nuevamente
        protected void BtnPacientes_Click(object sender, EventArgs e)
        {
            CargarPacientes();
        }

        protected void gvPacientes_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvPacientes.PageIndex = e.NewPageIndex;
            CargarPacientes();
        }
    }

}

