using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;

namespace Vistas
{
    public partial class Login : System.Web.UI.Page
    {
        NegocioClinica neg = new NegocioClinica();

        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void BtnAccesoAlSistema_Click(object sender, EventArgs e)
        {
            if (neg.existeUsuarioContraseniaAdmin(txtUsuario.Text, txtContrasenia.Text))
            {
                // Guardamos nombre en sesion
                Session["NombreUsuario"] = txtUsuario.Text;

                // Redirigimos a PanelAdmin.aspx
                Response.Redirect("Admin/PanelAdmin.aspx");
            }
            else if (neg.existeUsuarioContraseniaMedico(txtUsuario.Text, txtContrasenia.Text))
            {
                // Guardamos nombre en sesion
                Session["NombreUsuario"] = txtUsuario.Text;

                // Redirigimos a PanelMedico.aspx
                Response.Redirect("PanelMedico.aspx");
            }
            else
            {           
                // Mensaje de error si las credenciales son incorrectas
                LblError.Text = "Usuario o contraseña incorrectos";

                // Limpiamos los campos de texto
                txtUsuario.Text = string.Empty;
                txtContrasenia.Text = string.Empty;
            }
        }
    }
}