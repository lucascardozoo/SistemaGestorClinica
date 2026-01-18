using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;

namespace Vistas
{
    public partial class Reporte : System.Web.UI.Page
    {
        NegocioClinica neg = new NegocioClinica();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Usuario que accedio al sistema
                if (Session["NombreUsuario"] != null)
                {
                    lblNombreCuenta.Text = Session["NombreUsuario"].ToString();
                }
            }

            // Asiganamos promedio desde un principio
            LblPromedio.Text = neg.PromedioTurnosPorMedico().ToString();

            // Asignamos porcentajes de ausentes desde un principio
            LblPorcentaje.Text = neg.PorcentajeAusentes().ToString() + "%";

            // Asignamos cantidad de pacientes por especialidad
            LblCantPacXEspecialidad.Text = neg.CantidadPacientesPorEspecialidad();
        }

        protected void BtnInformeAusentes_Click(object sender, EventArgs e)
        {
            GVInformes.DataSource = neg.InformeAusentes();
            GVInformes.DataBind();
        }

        protected void BtnInformePacXEsp_Click(object sender, EventArgs e)
        {
            GVInformes.DataSource = neg.InformePacientesPorEspecialidad();
            GVInformes.DataBind();
        }
    }
}