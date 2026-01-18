using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;

namespace Vistas.ABML_Medico
{
	public partial class BajaMedico : System.Web.UI.Page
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
            int legajo;

            if (!int.TryParse(txtLegajo.Text.Trim(), out legajo))
            {
                LblMensaje.ForeColor = System.Drawing.Color.Red;
                LblMensaje.Text = "Debe ingresar un legajo válido.";
                return;
            }

            NegocioClinica negocio = new NegocioClinica();
            int resultado = negocio.BajaLogicaMedico(legajo);

            if (resultado>0)
            {
                LblMensaje.ForeColor = System.Drawing.Color.LimeGreen;
                LblMensaje.Text = "Médico dado de baja correctamente.";
            }
            else
            {
                LblMensaje.ForeColor = System.Drawing.Color.Red;
                LblMensaje.Text = "No se encontró el médico o ya está dado de baja.";
            }
        }
    }
}