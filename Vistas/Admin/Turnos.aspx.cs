using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Caching;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;

namespace Vistas
{
    public partial class Turnos : System.Web.UI.Page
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
                CargarGv();
            }
           
        }
       

        protected void btnAgregarCita_Click(object sender, EventArgs e)
        {
            Response.Redirect("AgregarCita.aspx");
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
            int codTurno = Convert.ToInt32(((Label)gvTurnos.Rows[e.RowIndex].FindControl("lbl_edit_Turno")).Text);
            int dniPac = Convert.ToInt32(((DropDownList)gvTurnos.Rows[e.RowIndex].FindControl("ddlPaciente")).SelectedValue);
            int legMed = Convert.ToInt32(((DropDownList)gvTurnos.Rows[e.RowIndex].FindControl("ddlMedico")).SelectedValue);
            int esp = Convert.ToInt32(((DropDownList)gvTurnos.Rows[e.RowIndex].FindControl("ddlEspecialidad")).SelectedValue);
            DateTime fechaTurno = Convert.ToDateTime(((TextBox)gvTurnos.Rows[e.RowIndex].FindControl("txtFecha")).Text);
            string horaTurno = ((TextBox)gvTurnos.Rows[e.RowIndex].FindControl("txtHora")).Text;
            string observacion = ((TextBox)gvTurnos.Rows[e.RowIndex].FindControl("txtObservaciones")).Text;
            CheckBox aux = ((CheckBox)gvTurnos.Rows[e.RowIndex].FindControl("cboxAsistencia"));
            bool asistencia = aux.Checked;

            if (neg.ModificarTurno(codTurno, dniPac, legMed,esp,fechaTurno,horaTurno,observacion,asistencia) == 1)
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

        protected void gvTurnos_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int codTurno = Convert.ToInt32(((Label)gvTurnos.Rows[e.RowIndex].FindControl("lblTurno")).Text);
            int filasAfectadas = neg.bajaTurno(codTurno);

            if (filasAfectadas == 1)
            {
                lblResultado.ForeColor = System.Drawing.Color.Green;
                lblResultado.Text = "Turno eliminado correctamente.";
            }
            else
            {
                lblResultado.ForeColor = System.Drawing.Color.Red;
                lblResultado.Text = "No se pudo eliminar el turno.";
            }

            CargarGv();

        }

        protected void gvTurnos_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                if ((e.Row.RowState & DataControlRowState.Edit) > 0)
                {
                    DataRowView dr = e.Row.DataItem as DataRowView;
                    DropDownList ddlPac = (DropDownList)e.Row.FindControl("ddlPaciente");
                    ddlPac.DataSource = neg.GetTodosLosPacientes();
                    ddlPac.DataTextField = "Nombre";
                    ddlPac.DataValueField = "DNI";
                    ddlPac.DataBind();
                    ddlPac.SelectedValue = dr["DNI_PacXPer"].ToString();

                    DropDownList ddlMed = (DropDownList)e.Row.FindControl("ddlMedico");
                    ddlMed.DataSource = neg.GetTodosLosMedicos();
                    ddlMed.DataTextField = "Nombre";
                    ddlMed.DataValueField = "Legajo_Med";
                    ddlMed.DataBind();
                    ddlMed.SelectedValue = dr["Legajo_MedXPer"].ToString();

                    DropDownList ddlEsp = (DropDownList)e.Row.FindControl("ddlEspecialidad");
                    ddlEsp.DataSource = neg.getTablaEspecialidades();
                    ddlEsp.DataTextField = "Nombre_Especialidades";
                    ddlEsp.DataValueField = "iDEspecialidades";
                    ddlEsp.DataBind();
                    ddlEsp.SelectedValue = dr["Especialidad_Turno"].ToString();

                }
            }
        }
    }
}