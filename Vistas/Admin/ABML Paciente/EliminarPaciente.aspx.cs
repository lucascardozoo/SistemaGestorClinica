using Negocio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Vistas.ABML_Paciente
{
    public partial class EliminarPaciente : System.Web.UI.Page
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
            }
        }
        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            string DNI = txtDNI.Text.Trim();

            if (string.IsNullOrEmpty(DNI))
            {
                LblMensaje.Text = "Debe ingresar un DNI válido.";
                LblMensaje.ForeColor = System.Drawing.Color.Red;
                return;
            }
            NegocioClinica negocio = new NegocioClinica();
            int resultado = negocio.BajaLogicaPaciente(DNI);
            if (resultado> 0)
            {
                LblMensaje.Text = "Paciente dado de baja correctamente.";
                LblMensaje.ForeColor = System.Drawing.Color.LimeGreen;
            }
            else
            {
                LblMensaje.Text = "No se encontró el paciente o ya está dado de baja";
                LblMensaje.ForeColor = System.Drawing.Color.Red;
            }
            txtDNI.Text = "";
        }

    }
}