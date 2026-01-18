using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;

namespace Vistas.ABML_Paciente
{
    
	public partial class ModificarPaciente : System.Web.UI.Page
	{
        NegocioClinica neg = new NegocioClinica();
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

        private void CargarPacientes()
        {
            gvPacientes.DataSource = neg.cargarGVPaciente();
            gvPacientes.DataBind();
        }

        protected void gvPacientes_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvPacientes.EditIndex = e.NewEditIndex;
            CargarPacientes();
        }
        protected void gvPacientes_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvPacientes.EditIndex = -1;
            CargarPacientes();
        }

        protected void gvPacientes_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            string dni = ((Label)gvPacientes.Rows[e.RowIndex].FindControl("lblEditDNI")).Text;
            string nombre = ((TextBox)gvPacientes.Rows[e.RowIndex].FindControl("txtNombre")).Text;
            string ape = ((TextBox)gvPacientes.Rows[e.RowIndex].FindControl("txtApellido")).Text;
            int idPais = Convert.ToInt32(((DropDownList)gvPacientes.Rows[e.RowIndex].FindControl("ddlPais")).SelectedValue);
            DateTime fechaN = Convert.ToDateTime(((TextBox)gvPacientes.Rows[e.RowIndex].FindControl("txtFechaN")).Text);
            string dir = ((TextBox)gvPacientes.Rows[e.RowIndex].FindControl("txtDireccion")).Text;
            int prov = Convert.ToInt32(((DropDownList)gvPacientes.Rows[e.RowIndex].FindControl("ddlProvincia")).SelectedValue);
            int loc = Convert.ToInt32(((DropDownList)gvPacientes.Rows[e.RowIndex].FindControl("ddlLocalidad")).SelectedValue);
            string correo = ((TextBox)gvPacientes.Rows[e.RowIndex].FindControl("txtCorreo")).Text;
            string tel = ((TextBox)gvPacientes.Rows[e.RowIndex].FindControl("txtTelefono")).Text;
            char sexo = Convert.ToChar(((TextBox)gvPacientes.Rows[e.RowIndex].FindControl("txtSexo")).Text);

            if (neg.ModificarPaciente(dni, nombre, ape, idPais, fechaN, dir, prov, loc, correo, tel, sexo) == 1)
            {
                lblResultado.ForeColor = System.Drawing.Color.Green;
                lblResultado.Text = "Registro actualizado correctamente.";
            }
            else
            {
                lblResultado.ForeColor = System.Drawing.Color.Red;
                lblResultado.Text = "No se pudo actualizar el registro.";
            }
            gvPacientes.EditIndex = -1;
            CargarPacientes();
        }

        protected void btnFiltro_Click(object sender, EventArgs e)
        {
            if (txtFiltro.Text != string.Empty)
            {
                gvPacientes.DataSource = neg.FiltrarP(txtFiltro.Text.Trim());
                gvPacientes.DataBind();
            }
            else
            {
                CargarPacientes();
            }

        }

        protected void gvPacientes_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                if ((e.Row.RowState & DataControlRowState.Edit) > 0)
                {
                    DataRowView dr = e.Row.DataItem as DataRowView;
                    DropDownList ddlProvincia = (DropDownList)e.Row.FindControl("ddlProvincia");
                    ddlProvincia.DataSource = neg.getTablaProvincias();
                    ddlProvincia.DataTextField = "Provincia";
                    ddlProvincia.DataValueField = "IDProvincias";
                    ddlProvincia.DataBind();
                    ddlProvincia.SelectedValue = dr["Cod_Provincia_Pac"].ToString();

                    DropDownList ddlPais = (DropDownList)e.Row.FindControl("ddlPais");
                    ddlPais.DataSource = neg.getTablaPaises();
                    ddlPais.DataTextField = "NombrePais";
                    ddlPais.DataValueField = "IDPais";
                    ddlPais.DataBind();
                    ddlPais.SelectedValue = dr["IDPais"].ToString();

                    if (ddlProvincia.SelectedValue != null)
                    {
                        DropDownList ddlLocalidad = (DropDownList)e.Row.FindControl("ddlLocalidad");
                        ddlLocalidad.DataSource = neg.getTablaLocalidades(Convert.ToInt32(ddlProvincia.SelectedValue));
                        ddlLocalidad.DataTextField = "localidad";
                        ddlLocalidad.DataValueField = "IDLocalidades";
                        ddlLocalidad.DataBind();
                        ddlLocalidad.SelectedValue = dr["Cod_Localidad_Pac"].ToString();
                    }

                }
            }
        }

        protected void gvPacientes_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvPacientes.PageIndex = e.NewPageIndex;
            CargarPacientes();
        }
    }
}