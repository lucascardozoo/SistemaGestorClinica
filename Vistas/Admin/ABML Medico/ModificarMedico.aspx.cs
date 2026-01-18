using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;

namespace Vistas.ABML_Medico
{
	public partial class ModificarMedico : System.Web.UI.Page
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
                CargarMedicos();
            }
        }
        private void CargarMedicos()
        {
            gvMedicos.DataSource = neg.cargarGVMedico();
            gvMedicos.DataBind();
        }

        protected void gvMedicos_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvMedicos.EditIndex = e.NewEditIndex;
            CargarMedicos();
        }

        protected void gvMedicos_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvMedicos.EditIndex = -1;
            CargarMedicos();
        }
        protected void gvMedicos_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int leg = Convert.ToInt32(((Label)gvMedicos.Rows[e.RowIndex].FindControl("lblEditLegajo")).Text);
            string dni = ((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtDni")).Text;
            string nombre = ((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtNombre")).Text;
            string ape = ((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtApe")).Text;
            char sexo = Convert.ToChar(((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtSexo")).Text);
            int nacionalidad = Convert.ToInt32(((DropDownList)gvMedicos.Rows[e.RowIndex].FindControl("ddlNacionalidad")).SelectedValue);
            DateTime fNacimiento = Convert.ToDateTime(((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtNacimiento")).Text);
            string dir = ((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtDire")).Text;
            int prov = Convert.ToInt32(((DropDownList)gvMedicos.Rows[e.RowIndex].FindControl("ddlProvincia")).SelectedValue);
            int loc = Convert.ToInt32(((DropDownList)gvMedicos.Rows[e.RowIndex].FindControl("ddlLocalidad")).SelectedValue);
            string correo = ((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtCorreo")).Text;
            string tel = ((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtTel")).Text;
            int espec = Convert.ToInt32(((DropDownList)gvMedicos.Rows[e.RowIndex].FindControl("ddlEspecialidad")).SelectedValue);
            string dia = ((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtDias")).Text;
            string horario = ((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtHorario")).Text;
            string usuario = ((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtUsuario")).Text;
            string contra = ((TextBox)gvMedicos.Rows[e.RowIndex].FindControl("txtContra")).Text;

            if(neg.ModificarMedico(leg, dni, nombre, ape, sexo, nacionalidad, fNacimiento, dir, prov, loc, correo, tel, espec, dia, horario, usuario, contra) == 1)
            {
                lblResultado.ForeColor = System.Drawing.Color.Green;
                lblResultado.Text = "Registro actualizado correctamente.";
            }
            else
            {
                lblResultado.ForeColor = System.Drawing.Color.Red;
                lblResultado.Text = "No se pudo actualizar el registroh.";
            }
            gvMedicos.EditIndex = -1;
            CargarMedicos();
        }

        protected void btnFiltro_Click(object sender, EventArgs e)
        {
            if(txtFiltro.Text!=string.Empty)
            {
                gvMedicos.DataSource = neg.FiltrarM(txtFiltro.Text.Trim());
                gvMedicos.DataBind();
            }
            else
            {
                CargarMedicos();
            }
            
        }

        protected void gvMedicos_RowDataBound(object sender, GridViewRowEventArgs e)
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
                    ddlProvincia.SelectedValue = dr["Cod_Provincia_Med"].ToString();

                    DropDownList ddlNac = (DropDownList)e.Row.FindControl("ddlNacionalidad");
                    ddlNac.DataSource = neg.getTablaPaises();
                    ddlNac.DataTextField = "NombrePais";
                    ddlNac.DataValueField = "IDPais";
                    ddlNac.DataBind();
                    ddlNac.SelectedValue = dr["Nacionalidad"].ToString();

                    DropDownList ddlEsp = (DropDownList)e.Row.FindControl("ddlEspecialidad");
                    ddlEsp.DataSource = neg.getTablaEspecialidades();
                    ddlEsp.DataTextField = "Nombre_Especialidades";
                    ddlEsp.DataValueField = "iDEspecialidades";
                    ddlEsp.DataBind();
                    ddlEsp.SelectedValue = dr["Cod_Especialidad_Med"].ToString();

                    if (ddlProvincia.SelectedValue != null)
                    {
                        DropDownList ddlLocalidad = (DropDownList)e.Row.FindControl("ddlLocalidad");
                        ddlLocalidad.DataSource = neg.getTablaLocalidades(Convert.ToInt32(ddlProvincia.SelectedValue));
                        ddlLocalidad.DataTextField = "localidad";
                        ddlLocalidad.DataValueField = "IDLocalidades";
                        ddlLocalidad.DataBind();
                        ddlLocalidad.SelectedValue = dr["Cod_Localidad_Med"].ToString();
                    }

                }
            }
        }

        protected void gvMedicos_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvMedicos.PageIndex = e.NewPageIndex;
            CargarMedicos();
        }
    }
}