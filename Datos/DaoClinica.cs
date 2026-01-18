using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Diagnostics.Contracts;
using System.Linq;
using System.Net;
using System.Security.Cryptography.X509Certificates;
using System.Text;
using System.Threading.Tasks;
using Entidades;

namespace Datos
{
    public class DaoClinica
    {
        AccesoDatos ds = new AccesoDatos();
        public DataTable getTablaPaises()
        {
            DataTable tabla = ds.ObtenerTabla("paises", "SELECT * FROM paises");
            return tabla;
        }

        public DataTable getTablaProvincias()
        {
            DataTable tabla = ds.ObtenerTabla("provincias", "SELECT * FROM provincias");
            return tabla;
        }

        public DataTable getTablaLocalidades(int id_provincia)
        {
            DataTable tabla = ds.ObtenerTabla("localidades", "SELECT * FROM localidades WHERE id_provincia = " + id_provincia);
            return tabla;
        }

        public DataTable getTablaEspecialidades()
        {
            DataTable tabla = ds.ObtenerTabla("Especialidades", "SELECT * FROM especialidades_medicas");
            return tabla;
        }

        public DataTable ObtenerTodosLosMedicos()
        {
            DataTable tabla = ds.ObtenerTabla("TodosLosMedicos", "SELECT Legajo_Med,DNI,Nombre,Apellido,Telefono,CorreoElectronico FROM Medicos WHERE Activo = 1");
            return tabla;
        }

        public Boolean existeUsuarioContraseniaAdmin(Administrador admin)
        {
            String consulta = "SELECT * FROM Administradores WHERE nombre = '" + admin.getUsuario() + "' AND Contrasenia = '" + admin.getContrasenia() + "'";
            return ds.existe(consulta);
        }

        public Boolean existeUsuarioContraseniaMedico(Medico medico)
        {
            String consulta = "SELECT * FROM medicos WHERE Usuario = '" + medico.GetUsuario() + "' AND Contraseña = '" + medico.GetContrasenia() + "'";
            return ds.existe(consulta);
        }

        public DataTable cargarGVMedico()
        {
            string consulta = @"SELECT Legajo_Med,DNI,Nombre,Apellido,Sexo,paises.NombrePais,FechaNacimiento,Direccion,provincias.Provincia,localidades.localidad,CorreoElectronico,
                Telefono,especialidades_medicas.Nombre_Especialidades,Dias,Horario,Usuario,Contraseña,Nacionalidad,Cod_Provincia_Med,
                Cod_Localidad_Med,Cod_Especialidad_Med FROM medicos
                INNER JOIN paises ON Nacionalidad = paises.IDPais
                INNER JOIN provincias ON Cod_Provincia_Med = provincias.IDProvincias
                INNER JOIN localidades ON Cod_Localidad_Med = localidades.IDLocalidades
                INNER JOIN especialidades_medicas ON Cod_Especialidad_Med = especialidades_medicas.IDEspecialidades
                Where Activo = 1;";
            DataTable tabla = ds.ObtenerTabla("medicos", consulta);
            return tabla;
        }


        public DataTable cargarGVPaciente()
        {
            string consulta = @"SELECT DNI, Nombre, Apellido, paises.NombrePais, FechaNacimiento, Direccion, provincias.Provincia, localidades.localidad, CorreoElectronico, 
                Telefono, Sexo, pac.IDPais,Cod_Provincia_Pac,Cod_Localidad_Pac FROM pacientes as pac
                INNER JOIN paises ON pac.IDPais = paises.IDPais
                INNER JOIN provincias ON Cod_Provincia_Pac = provincias.IDProvincias
                INNER JOIN localidades ON Cod_Localidad_Pac = localidades.IDLocalidades
                Where Estado = 1;";
            DataTable tabla = ds.ObtenerTabla("pacientes", consulta);
            return tabla;
        }

        public Boolean existeMedico(Medico medico)
        {
            String consulta = "SELECT * FROM medicos WHERE DNI = " + medico.GetDNI();
            return ds.existe(consulta);
        }

        public int AltaMedico(Medico medico)
        {
            int filasAfectadas;

            string consulta = @"INSERT INTO medicos(Legajo_Med, DNI, Nombre, Apellido, Sexo, Nacionalidad, FechaNacimiento, Direccion,Cod_Provincia_Med, Cod_Localidad_Med, CorreoElectronico, Telefono, Cod_Especialidad_Med, Dias, Horario, Usuario, Contraseña)
            VALUES(@Legajo_Med, @DNI, @Nombre, @Apellido, @Sexo, @Nacionalidad, @FechaNacimiento, @Direccion,@Cod_Provincia_Med, @Cod_Localidad_Med, @CorreoElectronico, @Telefono,@Cod_Especialidad_Med, @Dias, @Horario, @Usuario, @Contraseña)";
            int proximoLegajo = ds.ObtenerMaximo("SELECT MAX(Legajo_Med) FROM medicos") + 1;

            SqlCommand cmd = new SqlCommand(consulta);

            cmd.Parameters.AddWithValue("@Legajo_Med", proximoLegajo);
            cmd.Parameters.AddWithValue("@DNI", medico.GetDNI());
            cmd.Parameters.AddWithValue("@Nombre", medico.GetNombre());
            cmd.Parameters.AddWithValue("@Apellido", medico.GetApellido());
            cmd.Parameters.AddWithValue("@Sexo", medico.GetSexo());
            cmd.Parameters.AddWithValue("@Nacionalidad", medico.GetNacionalidad());
            cmd.Parameters.AddWithValue("@FechaNacimiento", medico.GetFechaNacimiento());
            cmd.Parameters.AddWithValue("@Direccion", medico.GetDireccion());
            cmd.Parameters.AddWithValue("@Cod_Provincia_Med", medico.GetIDProvincia());
            cmd.Parameters.AddWithValue("@Cod_Localidad_Med", medico.GetIDLocalidad());
            cmd.Parameters.AddWithValue("@CorreoElectronico", medico.GetCorreoElectronico());
            cmd.Parameters.AddWithValue("@Telefono", medico.GetTelefono());
            cmd.Parameters.AddWithValue("@Cod_Especialidad_Med", medico.GetIDEspecialidad());
            cmd.Parameters.AddWithValue("@Dias", medico.GetDias());
            cmd.Parameters.AddWithValue("@Horario", medico.GetHorario());
            cmd.Parameters.AddWithValue("@Usuario", medico.GetUsuario());
            cmd.Parameters.AddWithValue("@Contraseña", medico.GetContrasenia());

            return filasAfectadas = ds.EjecutarConsulta(cmd);
        }

        public int ModificarMedico(Medico medico)
        {
            int filasAfectadas;

            string consulta = @"UPDATE medicos SET DNI = @dni, Nombre = @nombre, Apellido = @apellido, Sexo = @sexo, Nacionalidad = @nacionalidad, FechaNacimiento = @fechaN,
            Direccion = @direcc ,Cod_Provincia_Med = @codProv, Cod_Localidad_Med = @codLoc, CorreoElectronico = @correo, Telefono = @tel, Cod_Especialidad_Med = @codEsp,
            Dias = @dias, Horario = @horario, Usuario = @usuario, Contraseña = @contra WHERE Legajo_Med = @leg";

            SqlCommand cmd = new SqlCommand(consulta);

            cmd.Parameters.AddWithValue("@dni", medico.GetDNI());
            cmd.Parameters.AddWithValue("@nombre", medico.GetNombre());
            cmd.Parameters.AddWithValue("@apellido", medico.GetApellido());
            cmd.Parameters.AddWithValue("@sexo", medico.GetSexo());
            cmd.Parameters.AddWithValue("@nacionalidad", medico.GetNacionalidad());
            cmd.Parameters.AddWithValue("@fechaN", medico.GetFechaNacimiento());
            cmd.Parameters.AddWithValue("@direcc", medico.GetDireccion());
            cmd.Parameters.AddWithValue("@codProv", medico.GetIDProvincia());
            cmd.Parameters.AddWithValue("@codLoc", medico.GetIDLocalidad());
            cmd.Parameters.AddWithValue("@correo", medico.GetCorreoElectronico());
            cmd.Parameters.AddWithValue("@tel", medico.GetTelefono());
            cmd.Parameters.AddWithValue("@codEsp", medico.GetIDEspecialidad());
            cmd.Parameters.AddWithValue("@dias", medico.GetDias());
            cmd.Parameters.AddWithValue("@horario", medico.GetHorario());
            cmd.Parameters.AddWithValue("@usuario", medico.GetUsuario());
            cmd.Parameters.AddWithValue("@contra", medico.GetContrasenia());
            cmd.Parameters.AddWithValue("@leg", medico.GetLegajo());

            return filasAfectadas = ds.EjecutarConsulta(cmd);
        }

        public Boolean existePaciente(Paciente paciente)
        {
            String consulta = "SELECT * FROM pacientes WHERE DNI = " + paciente.GetDNI();
            return ds.existe(consulta);
        }

        public int AltaPaciente(Paciente paciente)
        {
            int filasAfectadas;

            string consulta = @"INSERT INTO pacientes(DNI, Nombre, Apellido, IDPais, FechaNacimiento, Direccion, Cod_Provincia_Pac, Cod_Localidad_Pac, CorreoElectronico, Telefono, Sexo)
            VALUES(@DNI, @Nombre, @Apellido, @IDPais, @FechaNacimiento, @Direccion, @Cod_Provincia_Pac, @Cod_Localidad_Pac, @CorreoElectronico, @Telefono, @Sexo)";

            SqlCommand cmd = new SqlCommand(consulta);

            cmd.Parameters.AddWithValue("@DNI", paciente.GetDNI());
            cmd.Parameters.AddWithValue("@Nombre", paciente.GetNombre());
            cmd.Parameters.AddWithValue("@Apellido", paciente.GetApellido());
            cmd.Parameters.AddWithValue("@IDPais", paciente.GetIDPais());
            cmd.Parameters.AddWithValue("@FechaNacimiento", paciente.GetFechaNacimiento());
            cmd.Parameters.AddWithValue("@Direccion", paciente.GetDireccion());
            cmd.Parameters.AddWithValue("@Cod_Provincia_Pac", paciente.GetCodProvincia());
            cmd.Parameters.AddWithValue("@Cod_Localidad_Pac", paciente.GetCodLocalidad());
            cmd.Parameters.AddWithValue("@CorreoElectronico", paciente.GetCorreoElectronico());
            cmd.Parameters.AddWithValue("@Telefono", paciente.GetTelefono());
            cmd.Parameters.AddWithValue("@sexo", paciente.GetSexo());

            return filasAfectadas = ds.EjecutarConsulta(cmd);
        }

        public int ModificarPaciente(Paciente paciente)
        {
            int filasAfectadas;

            string consulta = @"UPDATE pacientes SET Nombre= @Nombre, Apellido = @Apellido, IDPais = @IDPais, FechaNacimiento = @FechaNacimiento, Direccion = @Direccion,
            Cod_Provincia_Pac = @Cod_Provincia_Pac, Cod_Localidad_Pac = @Cod_Localidad_Pac, CorreoElectronico = @CorreoElectronico, Telefono = @Telefono, Sexo = @Sexo WHERE DNI=@DNI";

            SqlCommand cmd = new SqlCommand(consulta);

            cmd.Parameters.AddWithValue("@DNI", paciente.GetDNI());
            cmd.Parameters.AddWithValue("@Nombre", paciente.GetNombre());
            cmd.Parameters.AddWithValue("@Apellido", paciente.GetApellido());
            cmd.Parameters.AddWithValue("@IDPais", paciente.GetIDPais());
            cmd.Parameters.AddWithValue("@FechaNacimiento", paciente.GetFechaNacimiento());
            cmd.Parameters.AddWithValue("@Direccion", paciente.GetDireccion());
            cmd.Parameters.AddWithValue("@Cod_Provincia_Pac", paciente.GetCodProvincia());
            cmd.Parameters.AddWithValue("@Cod_Localidad_Pac", paciente.GetCodLocalidad());
            cmd.Parameters.AddWithValue("@CorreoElectronico", paciente.GetCorreoElectronico());
            cmd.Parameters.AddWithValue("@Telefono", paciente.GetTelefono());
            cmd.Parameters.AddWithValue("@sexo", paciente.GetSexo());

            return filasAfectadas = ds.EjecutarConsulta(cmd);
        }

        public DataTable FiltrarM(string legajo)
        {
            string consulta = @"SELECT Legajo_Med,DNI,Nombre,Apellido,Sexo,paises.NombrePais,FechaNacimiento,Direccion,provincias.Provincia,localidades.localidad,CorreoElectronico,
                Telefono,especialidades_medicas.Nombre_Especialidades,Dias,Horario,Usuario,Contraseña FROM medicos 
                INNER JOIN paises ON Nacionalidad = paises.IDPais
                INNER JOIN provincias ON Cod_Provincia_Med = provincias.IDProvincias
                INNER JOIN localidades ON Cod_Localidad_Med = localidades.IDLocalidades
                INNER JOIN especialidades_medicas ON Cod_Especialidad_Med = especialidades_medicas.IDEspecialidades WHERE Legajo_Med = @leg";
            SqlDataAdapter ap = new SqlDataAdapter(consulta, "");
            ap.SelectCommand.Parameters.AddWithValue("@leg", "%" + legajo + "%");
            return ds.filtrarTabla(ap);
        }

        public DataTable FiltrarP(string dni)
        {
            string consulta = @"SELECT DNI, Nombre, Apellido, paises.NombrePais, FechaNacimiento, Direccion, provincias.Provincia, localidades.localidad, CorreoElectronico, Telefono, Sexo
                FROM pacientes as pac
                INNER JOIN paises ON pac.IDPais = paises.IDPais
                INNER JOIN provincias ON Cod_Provincia_Pac = provincias.IDProvincias
                INNER JOIN localidades ON Cod_Localidad_Pac = localidades.IDLocalidades WHERE DNI LIKE @Dni";
            SqlDataAdapter ap = new SqlDataAdapter(consulta, "");
            ap.SelectCommand.Parameters.AddWithValue("@Dni", "%" + dni + "%");
            return ds.filtrarTabla(ap);
        }

        public int BajaLogicaMedico(int legajo)
        {
            int filasAfectadas;
            string consulta = "UPDATE medicos SET Activo = 0 WHERE Legajo_Med = @legajo";
            SqlCommand cmd = new SqlCommand(consulta);
            cmd.Parameters.AddWithValue("@legajo", legajo);
            return filasAfectadas = ds.EjecutarConsulta(cmd);
        }

        public int BajaLogicaPaciente(string dni)
        {
            int filasAfectadas;
            string consulta = "UPDATE pacientes SET Estado = 0 WHERE DNI = @dni";
            SqlCommand cmd = new SqlCommand(consulta);
            cmd.Parameters.AddWithValue("@dni", dni);
            return filasAfectadas = ds.EjecutarConsulta(cmd);

        }

       /* public DataTable cargarGVTurnos()
        {
            string consulta = @"SELECT pacientes.Nombre,medicos.Nombre,especialidades_medicas.Nombre_Especialidades,FechaTurno,HoraTurno,Activo FROM Turnos
                INNER JOIN pacientes ON DNI_PacXPer = pacientes.DNI
                INNER JOIN medicos ON Legajo_MedXPer = medicos.Legajo_Med
                INNER JOIN especialidades_medicas ON Especialidad_Turnos = especialidades_medicas.IDEspecialidades
                Where Activo = 1;";
            DataTable tabla = ds.ObtenerTabla("Turnos", consulta);
            return tabla;
        }*/
        public DataTable cargarGVTurnos()
        {
            string consulta = @"
            SELECT 
                Cod_Turno,Legajo_MedXPer,DNI_PacXPer,Especialidad_Turno,
                pac.Nombre AS Paciente,
                med.Nombre AS Doctor,
                esp.Nombre_Especialidades AS Especialidad,
                t.FechaTurno AS Fecha,
                t.HoraTurno AS Hora,
                t.Asistencia AS Estado,
                t.Observaciones as Observaciones   
            FROM turnos t
            INNER JOIN pacientes pac ON t.DNI_PacXPer = pac.DNI
            INNER JOIN medicos med ON t.Legajo_MedXPer = med.Legajo_Med
            INNER JOIN especialidades_medicas esp ON t.Especialidad_Turno = esp.IDEspecialidades
            WHERE t.Activo = 1;
            ";

            return ds.ObtenerTabla("Turnos", consulta);
        }

        public DataTable tablaMedicos(int idEsp)
        {
            DataTable tabla = ds.ObtenerTabla("medicos", "SELECT Nombre,Legajo_Med FROM medicos WHERE Cod_Especialidad_Med = '" + idEsp + "'");
            return tabla;
        }

        public DataTable tablaPacientes()
        {
            DataTable tabla = ds.ObtenerTabla("pacientes", "SELECT Nombre,DNI FROM pacientes");
            return tabla;
        }

        public Boolean existeTurno(Turno turno)
        {
            string FechaFormateada = turno.GetFechaTurno().ToString("yyyy-MM-dd");
            string consulta = "SELECT * FROM turnos WHERE Legajo_MedXPer = " + turno.GetLegajoMedico() + " AND FechaTurno = '" + FechaFormateada + "' AND HoraTurno = '" + turno.GetHoraTurno() + "'";
            return ds.existe(consulta);
        }

        public int AgregarCita(Turno turno) // Cambiarlo por la clase Turno
        {
            int filasAfectadas;

            string consulta = @"INSERT INTO turnos (Legajo_MedXPer, DNI_PacXPer, Especialidad_Turno, FechaTurno, HoraTurno, Activo)
            VALUES(@Legajo_MedXPer, @DNI_PacXPer, @Especialidad_Turno, @FechaTurno, @HoraTurno, @Activo)";

            SqlCommand cmd = new SqlCommand(consulta);

            cmd.Parameters.AddWithValue("@Legajo_MedXPer", turno.GetLegajoMedico());
            cmd.Parameters.AddWithValue("@DNI_PacXPer", turno.GetDNIPaciente());
            cmd.Parameters.AddWithValue("@Especialidad_Turno", turno.GetEspecialidadTurno());
            cmd.Parameters.AddWithValue("@FechaTurno", turno.GetFechaTurno());
            cmd.Parameters.AddWithValue("@HoraTurno", turno.GetHoraTurno());
            cmd.Parameters.AddWithValue("@Activo", 1);

            return filasAfectadas = ds.EjecutarConsulta(cmd); 
        }

        public DataTable FiltrarFechas(DateTime f1, DateTime f2)
        {
            string consulta = @"SELECT 
                Cod_Turno,
                pac.Nombre AS Paciente,
                med.Nombre AS Doctor,
                esp.Nombre_Especialidades AS Especialidad,
                t.FechaTurno AS Fecha,
                t.HoraTurno AS Hora,
                t.Asistencia AS Estado,
                t.Observaciones as Observaciones   
            FROM turnos t
            INNER JOIN pacientes pac ON t.DNI_PacXPer = pac.DNI
            INNER JOIN medicos med ON t.Legajo_MedXPer = med.Legajo_Med
            INNER JOIN especialidades_medicas esp ON t.Especialidad_Turno = esp.IDEspecialidades
            WHERE FechaTurno BETWEEN @Fecha1 AND @Fecha2";
            SqlDataAdapter ap = new SqlDataAdapter(consulta, "");
            ap.SelectCommand.Parameters.AddWithValue("@Fecha1", f1);
            ap.SelectCommand.Parameters.AddWithValue("@Fecha2", f2);
            return ds.filtrarTabla(ap);
        }

        public DataTable PromedioTurnosPorMedico()
        {
            DataTable tabla = ds.ObtenerTabla("promedioTurnosPorMedico", "SELECT COUNT(*) / COUNT(DISTINCT Legajo_MedXPer) FROM turnos");
            return tabla;
        }

        public DataTable TotalTunosMesPasado()
        {
            DataTable tabla = ds.ObtenerTabla("totalTurnosMesPasado", "SELECT COUNT(*) FROM turnos WHERE MONTH(FechaTurno) = MONTH(GETDATE()) - 1 AND YEAR(FechaTurno) = YEAR(GETDATE())");
            return tabla;
        }

        public DataTable AusentesMesPasado()
        {
            DataTable tabla = ds.ObtenerTabla("ausentesMesPasado", "SELECT COUNT(*) FROM turnos WHERE Asistencia = 0 AND MONTH(FechaTurno) = MONTH(GETDATE()) - 1 AND YEAR(FechaTurno) = YEAR(GETDATE())");
            return tabla;
        }

        public DataTable CantidadPacientesPorEspecialidad()
        {
            DataTable tabla = ds.ObtenerTabla("cantidadPacientesPorEspecialidad", "SELECT especialidades_medicas.Nombre_Especialidades, COUNT(*) AS Cantidad FROM turnos INNER JOIN especialidades_medicas ON Especialidad_Turno = especialidades_medicas.IDEspecialidades GROUP BY especialidades_medicas.Nombre_Especialidades");
            return tabla;
        }

        public DataTable InformeAusentes()
        {
            DataTable tabla = ds.ObtenerTabla("informeAusentes", "SELECT p.Nombre AS NombrePaciente, p.Apellido AS ApellidoPaciente, COUNT(*) AS CantidadAusencias FROM turnos t INNER JOIN pacientes p ON t.DNI_PacXPer = p.DNI WHERE t.Asistencia = 0 GROUP BY p.Nombre, p.Apellido");
            return tabla;
        }

        public DataTable InformePacientesPorEspecialidad()
        {
            DataTable tabla = ds.ObtenerTabla("informePacientesPorEspecialidad", "SELECT t.FechaTurno, t.HoraTurno, e.Nombre_Especialidades AS Especialidad, p.Nombre AS NombrePaciente, p.Apellido AS ApellidoPaciente FROM Turnos t INNER JOIN pacientes p ON t.DNI_PacXPer = p.DNI INNER JOIN especialidades_medicas e ON t.Especialidad_Turno = e.IDEspecialidades ORDER BY e.Nombre_Especialidades, t.FechaTurno, t.HoraTurno, p.Nombre, p.Apellido");
            return tabla;

        }

        public int modificarTurno(bool asist, string obs, int turno)
        {
            string consulta = "UPDATE turnos SET Asistencia = @Asistencia, Observaciones = @Obs WHERE Cod_Turno = @Cod";
            int filasAf;

            SqlCommand cmd = new SqlCommand(consulta);

            cmd.Parameters.AddWithValue("@Asistencia", asist);
            cmd.Parameters.AddWithValue("@Obs", obs);
            cmd.Parameters.AddWithValue("@Cod", turno);

            return filasAf = ds.EjecutarConsulta(cmd);

        }

        public DataTable buscarApe(string ape)
        {
            string consulta = @"
        SELECT 
            t.Cod_Turno,
            p.Nombre AS Paciente,
            m.Nombre AS Doctor,
            e.Nombre_Especialidades AS Especialidad,
            t.FechaTurno AS Fecha,
            t.HoraTurno AS Hora,
            t.Asistencia AS Estado,
            t.Observaciones AS Observaciones   
        FROM turnos t
        INNER JOIN pacientes p ON t.DNI_PacXPer = p.DNI
        INNER JOIN medicos m ON t.Legajo_MedXPer = m.Legajo_Med
        INNER JOIN especialidades_medicas e ON t.Especialidad_Turno = e.IDEspecialidades
        WHERE p.Apellido LIKE @Ape OR m.Apellido LIKE @Ape";

            SqlDataAdapter ap = new SqlDataAdapter(consulta, "");
            ap.SelectCommand.Parameters.AddWithValue("@Ape", "%" + ape + "%");

            return ds.filtrarTabla(ap);
        }
        public DataTable buscarPorCodigoTurno(int codTurno)
        {
            string consulta = @"
               SELECT 
               t.Cod_Turno,
               p.Nombre AS Paciente,
               m.Nombre AS Doctor,
               e.Nombre_Especialidades AS Especialidad,
               t.FechaTurno AS Fecha,
               t.HoraTurno AS Hora,
               t.Asistencia AS Estado,
               t.Observaciones AS Observaciones   
              FROM turnos t
              INNER JOIN pacientes p ON t.DNI_PacXPer = p.DNI
              INNER JOIN medicos m ON t.Legajo_MedXPer = m.Legajo_Med
              INNER JOIN especialidades_medicas e ON t.Especialidad_Turno = e.IDEspecialidades
              WHERE t.Cod_Turno LIKE @Cod";

            SqlDataAdapter adaptador = new SqlDataAdapter(consulta, "");
            adaptador.SelectCommand.Parameters.AddWithValue("@Cod", "%" + codTurno + "%");

            return ds.filtrarTabla(adaptador);
        }

        public int modificarTurno(int codTurno, int dniPac, int legMed, int esp, DateTime fechaTurno, string horaTurno, string observacion, bool asistencia)
        {
            string consulta = @"UPDATE turnos SET Legajo_MedXPer = @Leg, DNI_PacXPer= @Dni, Especialidad_Turno = @Esp, FechaTurno = @Fecha,
                                HoraTurno = @Hora, Asistencia = @Asistencia, Observaciones = @Obs WHERE Cod_Turno = @Cod";

            SqlCommand cmd = new SqlCommand(consulta);

            cmd.Parameters.AddWithValue("@cod",codTurno);
            cmd.Parameters.AddWithValue("@Leg",legMed);
            cmd.Parameters.AddWithValue("@Dni",dniPac);
            cmd.Parameters.AddWithValue("@Esp",esp);
            cmd.Parameters.AddWithValue("@Fecha",fechaTurno);
            cmd.Parameters.AddWithValue("@Hora",horaTurno);
            cmd.Parameters.AddWithValue("@Asistencia",asistencia);
            cmd.Parameters.AddWithValue("@Obs",observacion);

            return ds.EjecutarConsulta(cmd);
        }

        public int bajaTurno(int cod)
        {
            string consulta = @"UPDATE turnos SET Activo = @Activo WHERE Cod_Turno = @Cod";

            SqlCommand cmd = new SqlCommand(consulta);

            cmd.Parameters.AddWithValue("@Activo", 0);
            cmd.Parameters.AddWithValue("@Cod", cod);

            return ds.EjecutarConsulta(cmd);
        }
    }


}

