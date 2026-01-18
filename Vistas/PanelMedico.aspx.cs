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
    public partial class WebForm1 : System.Web.UI.Page
    {
        NegocioClinica neg = new NegocioClinica();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["NombreUsuario"] != null)
                {
                    lblNombreCuenta.Text = Session["NombreUsuario"].ToString(); 
                }
                CargarGv();
            }
        }
        public void CargarGv()
        {
            gvTurnos.DataSource = neg.cargarGVTurnos();
            gvTurnos.DataBind();
        }

        protected void gvTurnos_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvTurnos.PageIndex = e.NewPageIndex;
            CargarGv();
        }

        protected void gvTurnos_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            CheckBox aux = ((CheckBox)gvTurnos.Rows[e.RowIndex].FindControl("cbox_edit_Asistencia"));
            bool asistencia = aux.Checked;
            string observacion = ((TextBox)gvTurnos.Rows[e.RowIndex].FindControl("txt_edit_Observacion")).Text;
            int codTurno = Convert.ToInt32(((Label)gvTurnos.Rows[e.RowIndex].FindControl("lbl_edit_Turno")).Text);


            if (neg.ModificarTurno(asistencia,observacion,codTurno) == 1)
            {
                lblResultado.ForeColor = System.Drawing.Color.Green;
                lblResultado.Text = "Registro actualizado correctamente.";
            }
            else
            {
                lblResultado.ForeColor = System.Drawing.Color.Red;
                lblResultado.Text = "No se pudo actualizar el registro.";
            }
            gvTurnos.EditIndex = -1;
            CargarGv();
        }

        protected void gvTurnos_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvTurnos.EditIndex = e.NewEditIndex;
            CargarGv();
        }

        protected void gvTurnos_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvTurnos.EditIndex = -1;
            CargarGv();
        }

        protected void btnFiltrarFecha_Click(object sender, EventArgs e)
        {

            if (txtFechaFin.Text != string.Empty && txtFechaIni.Text != string.Empty)
            {
                gvTurnos.DataSource = neg.FiltrarFechas(Convert.ToDateTime(txtFechaIni.Text), Convert.ToDateTime(txtFechaFin.Text));
                gvTurnos.DataBind();
            }
            else
            {
                CargarGv();
            }
            txtFechaFin.Text = "";
            txtFechaIni.Text = "";
        }

        protected void BtnBuscar_Click(object sender, EventArgs e)
        {

            if (TextBusqueda.Text != string.Empty)
            {
                gvTurnos.DataSource = neg.buscarApe(TextBusqueda.Text.Trim());
                gvTurnos.DataBind();
            }
            else
            {
                CargarGv();
            }
                TextBusqueda.Text = "";
        }

        protected void btnFiltroID_Click(object sender, EventArgs e)
        {
            int codigo;
            if (int.TryParse(txtFiltro.Text.Trim(), out codigo))
            {
                NegocioClinica neg = new NegocioClinica();
                gvTurnos.DataSource = neg.buscarPorCodigoTurno(codigo);
                gvTurnos.DataBind();
            }
            else
            {
                // Mostrar error si el código no es numérico
                lblResultado.Text = "Ingrese un código válido.";
            }
        }
    }
}