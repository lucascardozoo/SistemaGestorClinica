using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;

namespace Vistas.ABML_Paciente
{
	public partial class AltaPaciente : System.Web.UI.Page
	{
        NegocioClinica neg = new NegocioClinica();
        protected void Page_Load(object sender, EventArgs e)
		{
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
            if (!IsPostBack)
            {
                // Usuario que accedió al sistema   
                if (Session["NombreUsuario"] != null)
                {
                    lblNombreCuenta.Text = Session["NombreUsuario"].ToString();
                }

                Tablas();
            }
        }
        public void Tablas()
        {
            // Cargar los datos de los paises en los dropdowns al cargar la página
            DataTable tablaPaises = neg.getTablaPaises();
            ddlNacionalidad.DataSource = tablaPaises;
            ddlNacionalidad.DataTextField = "NombrePais";
            ddlNacionalidad.DataValueField = "IDPais";
            ddlNacionalidad.DataBind();
            // Inserta un item por defecto al drop de nacionalidad (es el cero)
            ddlNacionalidad.Items.Insert(0, new ListItem("Seleccione un país", "0"));

            // Cargar los datos de las provincias en el dropdown al cargar la página
            DataTable tablaProvincias = neg.getTablaProvincias();
            ddlProvincia.DataSource = tablaProvincias;
            ddlProvincia.DataTextField = "Provincia";
            ddlProvincia.DataValueField = "IDProvincias";
            ddlProvincia.DataBind();
            /// Inserta un item por defecto al drop de provincias (es el cero)
            ddlProvincia.Items.Insert(0, new ListItem("Seleccione una provincia", "0"));
        }

        protected void ddlProvincia_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Al seleccionar una provincia, se cargan las localidades correspondientes
            int idProvincia = Convert.ToInt32(ddlProvincia.SelectedValue);
            CargarLocalidades(idProvincia);
        }

        public void CargarLocalidades(int idProvincia)
        {
            // Cargar los datos de las localidades en el dropdown Filtrado por la provincia seleccionada
            DataTable tablaLocalidades = neg.getTablaLocalidades(idProvincia);
            ddlLocalidad.DataSource = tablaLocalidades;
            ddlLocalidad.DataTextField = "localidad";
            ddlLocalidad.DataValueField = "IDLocalidades";
            ddlLocalidad.DataBind();
            ddlLocalidad.Items.Insert(0, new ListItem("Seleccione una localidad", "0"));
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            if (neg.existePaciente(txtDNI.Text))
            {
                LblMensaje.Text = "Ya existe un paciente con el DNI ingresado";
                LblMensaje.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (neg.AltaPaciente(txtDNI.Text, txtNombre.Text, txtApellido.Text, Convert.ToInt32(ddlNacionalidad.SelectedValue), Convert.ToDateTime(txtNacimiento.Text), txtDireccion.Text, Convert.ToInt32(ddlProvincia.SelectedValue), Convert.ToInt32(ddlLocalidad.SelectedValue), txtCorreo.Text, txtTelefono.Text, Convert.ToChar(DDLSexo.SelectedValue)) == 1)
            {
                LblMensaje.Text = "Se completó el alta con éxito";
                LblMensaje.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                LblMensaje.Text = "No se logró el alta";
                LblMensaje.ForeColor = System.Drawing.Color.Red;
            }

            txtDNI.Text = string.Empty; 
            txtNombre.Text = string.Empty; 
            txtApellido.Text = string.Empty; 
            ddlNacionalidad.SelectedIndex = 0; 
            txtNacimiento.Text = string.Empty; 
            txtDireccion.Text = string.Empty; 
            ddlProvincia.SelectedIndex = 0;
            ddlLocalidad.SelectedIndex = 0;
            txtCorreo.Text = string.Empty; 
            txtTelefono.Text = string.Empty; 
            DDLSexo.SelectedIndex = 0;
        }
    }
}