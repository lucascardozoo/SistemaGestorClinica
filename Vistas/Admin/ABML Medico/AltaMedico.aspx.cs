using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;

namespace Vistas.ABML_Medico
{
    public partial class AltaMedico : System.Web.UI.Page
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

            // Cargar los datos de las especialidades en el DropDownList al cargar la pagina
            DataTable tablaEspecialidades = neg.getTablaEspecialidades();
            DDLEspecialidad.DataSource = tablaEspecialidades;
            DDLEspecialidad.DataTextField = "Nombre_Especialidades";
            DDLEspecialidad.DataValueField = "iDEspecialidades";
            DDLEspecialidad.DataBind();
            /// Insertamos un item por defecto al DropDownList de especialidades
            DDLEspecialidad.Items.Insert(0, new ListItem("Seleccione una especialidad", "0"));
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
            if (neg.existeMedico(txtDNI.Text))
            {
                LblMensaje.Text = "Ya existe un medico con el DNI ingresado";
                LblMensaje.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (neg.AltaMedico(txtDNI.Text, txtNombre.Text, txtApellido.Text, Convert.ToChar(DDLSexo.SelectedValue), Convert.ToInt32(ddlNacionalidad.SelectedValue), Convert.ToDateTime(txtNacimiento.Text), txtDireccion.Text, Convert.ToInt32(ddlProvincia.SelectedValue), Convert.ToInt32(ddlLocalidad.SelectedValue), txtCorreo.Text, txtTelefono.Text, Convert.ToInt32(DDLEspecialidad.SelectedValue), txtDia.Text, txtHorario.Text, TextBoxUsuario.Text, TextBoxContrasenia.Text) == 1)
            { 
                LblMensaje.Text = "Se cargó el registro con exito";
                LblMensaje.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                LblMensaje.Text = "No se logró el alta";
                LblMensaje.ForeColor = System.Drawing.Color.Red;
                return;
            }

            txtDNI.Text = string.Empty;
            txtNombre.Text = string.Empty; 
            txtApellido.Text = string.Empty; 
            DDLSexo.SelectedIndex = 0;
            ddlNacionalidad.SelectedIndex = 0;
            txtNacimiento.Text = string.Empty; 
            txtDireccion.Text = string.Empty; 
            ddlProvincia.SelectedIndex = 0; 
            ddlLocalidad.SelectedIndex = 0; 
            txtCorreo.Text = string.Empty; 
            txtTelefono.Text = string.Empty; 
            DDLEspecialidad.SelectedIndex = 0; 
            txtDia.Text = string.Empty; 
            txtHorario.Text = string.Empty;
            TextBoxUsuario.Text = string.Empty; 
            TextBoxContrasenia.Text = string.Empty;
            TextBoxRepetirContrasenia.Text = string.Empty;
        }
    }
}