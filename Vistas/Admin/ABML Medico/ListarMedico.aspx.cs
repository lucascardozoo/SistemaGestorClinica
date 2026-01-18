using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Negocio;

namespace Vistas.ABML_Medico
{
    public partial class ListarMedico : System.Web.UI.Page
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
                CargarMedicos();
            }
        }
        // Carga todos los Medicos cargados
        private void CargarMedicos()
        {
            NegocioClinica negocio = new NegocioClinica();
            gvMedicos.DataSource = negocio.GetTodosLosMedicos();
            gvMedicos.DataBind();
        }
        protected void gvMedicos_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
        // Filtra por Legajo
        protected void BtnFiltrar_Click(object sender, EventArgs e)
        {
            string legajo = txtFiltro.Text.Trim();

            if (!string.IsNullOrEmpty(legajo))
            {
                NegocioClinica negocio = new NegocioClinica();
                DataTable tabla = negocio.GetMedicosPorLegajo(legajo);
                if (tabla.Rows.Count > 0)
                {
                    gvMedicos.DataSource = tabla;
                    gvMedicos.DataBind();
                }
                else
                {
                    gvMedicos.DataSource = null;
                    gvMedicos.DataBind();
                }
                txtFiltro.Text = "";
            }
        }
        // Filtra por Apellido
        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            string apellido = txtBuscar.Text.Trim();

            if (!string.IsNullOrEmpty(apellido))
            {
                NegocioClinica negocio = new NegocioClinica();
                DataTable tabla = negocio.GetMedicosPorApellido(apellido);
                if (tabla.Rows.Count > 0)
                {
                    gvMedicos.DataSource = tabla;
                    gvMedicos.DataBind();
                }
                else
                {
                    gvMedicos.DataSource = null;
                    gvMedicos.DataBind();
                }
            }
            txtBuscar.Text = "";
        }
        // Muestra todos los medicos nuevamente
        protected void BtnMedicos_Click(object sender, EventArgs e)
        {
            CargarMedicos();
        }

        protected void gvMedicos_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvMedicos.PageIndex = e.NewPageIndex;
            CargarMedicos();
        }
    }
}
