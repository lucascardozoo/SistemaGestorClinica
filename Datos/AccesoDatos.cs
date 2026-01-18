using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Datos
{
    public class AccesoDatos
    {
        String rutaBDClinica = @"Data Source=localhost\sqlexpress; Initial Catalog=BDClinica;Integrated Security=True";

        private SqlConnection ObtenerConexion()
        {
            SqlConnection cn = new SqlConnection(rutaBDClinica);
            try
            {
                cn.Open();
                return cn;
            }
            catch (Exception ex)
            {
                return null;
            }
        }

        private SqlDataAdapter ObtenerAdaptador(String consultaSql, SqlConnection cn)
        {
            SqlDataAdapter adaptador;
            try
            {
                adaptador = new SqlDataAdapter(consultaSql, cn);
                return adaptador;
            }
            catch (Exception ex)
            {
                return null;
            }
        }

        public DataTable ObtenerTabla(String NombreTabla, String consultaSql)
        {
            DataSet ds = new DataSet();
            SqlConnection Conexion = ObtenerConexion();
            SqlDataAdapter adp = ObtenerAdaptador(consultaSql, Conexion);
            adp.Fill(ds, NombreTabla);
            Conexion.Close();
            return ds.Tables[NombreTabla];
        }


        public DataTable ObtenerTodosLosMedicos()
        {
            using (SqlConnection cn = new SqlConnection(rutaBDClinica))
            {
                cn.Open();
                SqlDataAdapter adaptador = new SqlDataAdapter("SELECT Legajo_Med,DNI,Nombre,Apellido,Telefono,CorreoElectronico FROM Medicos WHERE Activo = 1", cn);
                DataTable tabla = new DataTable();
                adaptador.Fill(tabla);
                return tabla;
            }
        }

        public DataTable ObtenerMedicosPorLegajo(string legajo)
        {
            using (SqlConnection cn = new SqlConnection(rutaBDClinica))
            {
                cn.Open();
                SqlDataAdapter adaptador = new SqlDataAdapter(
                    "SELECT * FROM Medicos WHERE Legajo_Med = @legajo", cn);
                adaptador.SelectCommand.Parameters.AddWithValue("@legajo", legajo);
                DataTable tabla = new DataTable();
                adaptador.Fill(tabla);
                return tabla;
            }
        }

        public DataTable ObtenerMedicosPorApellido(string apellido)
        {
            using (SqlConnection cn = new SqlConnection(rutaBDClinica))
            {
                cn.Open();
                SqlDataAdapter adaptador = new SqlDataAdapter(
                    "SELECT * FROM Medicos WHERE Apellido LIKE @apellido + '%'", cn);
                adaptador.SelectCommand.Parameters.AddWithValue("@apellido", apellido);
                DataTable tabla = new DataTable();
                adaptador.Fill(tabla);
                return tabla;
            }
        }
        public DataTable ObtenerTodosLosPacientes()
        {
            using (SqlConnection cn = new SqlConnection(rutaBDClinica))
            {
                cn.Open();
                SqlDataAdapter adaptador = new SqlDataAdapter("SELECT DNI,Nombre,Apellido,Telefono,CorreoElectronico,Estado FROM pacientes WHERE Estado = 1", cn);
                DataTable tabla = new DataTable();
                adaptador.Fill(tabla);
                return tabla;
            }
        }
        public DataTable ObtenerPacientesPorDNI(string DNI)
        {
            using (SqlConnection cn = new SqlConnection(rutaBDClinica))
            {
                cn.Open();
                SqlDataAdapter adaptador = new SqlDataAdapter(
                    "SELECT * FROM pacientes WHERE DNI = @DNI", cn);
                adaptador.SelectCommand.Parameters.AddWithValue("@DNI", DNI);
                DataTable tabla = new DataTable();
                adaptador.Fill(tabla);
                return tabla;
            }
        }

        public DataTable ObtenerPacientePorApellido(string apellido)
        {
            using (SqlConnection cn = new SqlConnection(rutaBDClinica))
            {
                cn.Open();
                SqlDataAdapter adaptador = new SqlDataAdapter(
                    "SELECT * FROM pacientes WHERE Apellido LIKE @apellido + '%'", cn);
                adaptador.SelectCommand.Parameters.AddWithValue("@apellido", apellido);
                DataTable tabla = new DataTable();
                adaptador.Fill(tabla);
                return tabla;
            }
        }


        public Boolean existe(String consulta)
        {
            Boolean estado = false;
            SqlConnection Conexion = ObtenerConexion();
            SqlCommand cmd = new SqlCommand(consulta, Conexion);
            SqlDataReader datos = cmd.ExecuteReader();
            if (datos.Read())
            {
                estado = true;
            }
            return estado;
        }

        public int EjecutarConsulta(SqlCommand cmd)
        {
            SqlConnection connection = ObtenerConexion();

            cmd.Connection = connection;
            int filasAfectadas = cmd.ExecuteNonQuery();

            connection.Close();

            return filasAfectadas;
        }

        public int ObtenerMaximo(String consulta)
        {
            int max = 0;
            SqlConnection Conexion = ObtenerConexion();
            SqlCommand cmd = new SqlCommand(consulta, Conexion);
            SqlDataReader datos = cmd.ExecuteReader();
            if (datos.Read())
            {
                max = Convert.ToInt32(datos[0].ToString());
            }
            return max;
        }
        public DataTable filtrarTabla(SqlDataAdapter ap)
        {
            DataTable dt = new DataTable();
            SqlConnection cn = (ObtenerConexion());
            ap.SelectCommand.Connection = cn;
            ap.Fill(dt);
            return dt;
        }
    }
}
