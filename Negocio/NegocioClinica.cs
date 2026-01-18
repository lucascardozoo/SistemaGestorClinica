using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Datos;
using Entidades;
using System.Data.SqlClient;
using System.Security.Policy;
using System.Linq.Expressions;
using System.Runtime.Remoting.Messaging;

namespace Negocio
{

    public class NegocioClinica
    {
        DaoClinica dao = new DaoClinica();

        public DataTable getTablaPaises()
        {
            DataTable tabla = dao.getTablaPaises();
            return tabla;
        }

        public DataTable getTablaProvincias()
        {
            DataTable tabla = dao.getTablaProvincias();
            return tabla;
        }

        public DataTable getTablaLocalidades(int IdProvincia)
        {
            DataTable tabla = dao.getTablaLocalidades(IdProvincia);
            return tabla;
        }

        public DataTable getTablaEspecialidades()
        {
            DataTable tabla = dao.getTablaEspecialidades();
            return tabla;
        }

        public bool existeMedico(string DNI)
        {
            bool existe;

            Medico medico = new Medico();
            medico.SetDNI(DNI);

            if (dao.existeMedico(medico))
            {
                existe = true;
            }
            else
            {
                existe = false;
            }

            return existe;
        }

        public int AltaMedico(string dni, string nombre, string apellido, char sexo, int nacionalidad, DateTime fechaN, string direcc, int codProv, int codLoc, string correo, string tel, int codEsp, string dias, string horario, string usuario, string contra)
        {
            Medico medico = new Medico();
            medico.SetDNI(dni);
            medico.SetNombre(nombre);
            medico.SetApellido(apellido);
            medico.SetSexo(sexo);
            medico.SetNacionalidad(nacionalidad);
            medico.SetFechaNacimiento(fechaN);
            medico.SetDireccion(direcc);
            medico.SetIDProvincia(codProv);
            medico.SetIDLocalidad(codLoc);
            medico.SetCorreoElectronico(correo);
            medico.SetTelefono(tel);
            medico.SetIDEspecialidad(codEsp);
            medico.SetDias(dias);
            medico.SetHorario(horario);
            medico.SetUsuario(usuario);
            medico.SetContrasenia(contra);

            return dao.AltaMedico(medico);
        }

        public bool existePaciente(string DNI)
        {
            bool existe;

            Paciente paciente = new Paciente();
            paciente.SetDNI(DNI);

            if (dao.existePaciente(paciente))
            {
                existe = true;
            }
            else
            {
                existe = false;
            }

            return existe;
        }

        public int AltaPaciente(string dni, string nombre, string ape, int idPais, DateTime fechaN, string dir, int codProv, int codLoc, string correoElec, string tel, char sexo)
        {
            Paciente paciente = new Paciente();
            paciente.SetDNI(dni);
            paciente.SetNombre(nombre);
            paciente.SetApellido(ape);
            paciente.SetIDPais(idPais);
            paciente.SetFechaNacimiento(fechaN);
            paciente.SetDireccion(dir);
            paciente.SetCodProvincia(codProv);
            paciente.SetCodLocalidad(codLoc);
            paciente.SetCorreoElectronico(correoElec);
            paciente.SetTelefono(tel);
            paciente.SetSexo(sexo);

            return dao.AltaPaciente(paciente);
        }

        public int BajaLogicaMedico(int legajo)
        {

            return dao.BajaLogicaMedico(legajo);

        }

        public int BajaLogicaPaciente(string DNI)
        {

            return dao.BajaLogicaPaciente(DNI);
        }

        public DataTable GetTodosLosMedicos()
        {
            return dao.ObtenerTodosLosMedicos();
        }
        public DataTable GetMedicosPorLegajo(string legajo)
        {
            AccesoDatos acceso = new AccesoDatos();
            return acceso.ObtenerMedicosPorLegajo(legajo);
        }

        public DataTable GetMedicosPorApellido(string apellido)
        {
            AccesoDatos acceso = new AccesoDatos();
            return acceso.ObtenerMedicosPorApellido(apellido);
        }
        public DataTable GetTodosLosPacientes()
        {
            AccesoDatos accesoDatos = new AccesoDatos();
            return accesoDatos.ObtenerTodosLosPacientes();
        }
        public DataTable GetPacientePorDNI(string DNI)
        {
            AccesoDatos acceso = new AccesoDatos();
            return acceso.ObtenerPacientesPorDNI(DNI);
        }

        public DataTable GetPacientePorApellido(string apellido)
        {
            AccesoDatos acceso = new AccesoDatos();
            return acceso.ObtenerPacientePorApellido(apellido);
        }

        public bool existeUsuarioContraseniaAdmin(String usuario, String contrasenia)
        {
            bool existe = false;

            Administrador admin = new Administrador();
            admin.setUsuario(usuario);
            admin.setContrasenia(contrasenia);

            if (dao.existeUsuarioContraseniaAdmin(admin))
            {
                existe = true;
            }
            else
            {
                existe = false;
            }

            return existe;
        }

        public bool existeUsuarioContraseniaMedico(String usuario, String contrasenia)
        {
            bool existe = false;

            Medico medico = new Medico();
            medico.SetUsuario(usuario);
            medico.SetContrasenia(contrasenia);

            if (dao.existeUsuarioContraseniaMedico(medico))
            {
                existe = true;
            }
            else
            {
                existe = false;
            }

            return existe;
        }

        public DataTable cargarGVMedico()
        {
            DataTable dt = new DataTable();
            dt = dao.cargarGVMedico();
            return dt;
        }

        public DataTable cargarGVPaciente()
        {
            DataTable dt = new DataTable();
            dt = dao.cargarGVPaciente();
            return dt;
        }

        public int ModificarMedico(int leg, string dni, string nombre, string apellido, char sexo, int nacionalidad, DateTime fechaN, string direcc, int codProv, int codLoc, string correo, string tel, int codEsp, string dias, string horario, string usuario, string contra)
        {
            Medico medico = new Medico();
            medico.SetLegajo(leg);
            medico.SetDNI(dni);
            medico.SetNombre(nombre);
            medico.SetApellido(apellido);
            medico.SetSexo(sexo);
            medico.SetNacionalidad(nacionalidad);
            medico.SetFechaNacimiento(fechaN);
            medico.SetDireccion(direcc);
            medico.SetIDProvincia(codProv);
            medico.SetIDLocalidad(codLoc);
            medico.SetCorreoElectronico(correo);
            medico.SetTelefono(tel);
            medico.SetIDEspecialidad(codEsp);
            medico.SetDias(dias);
            medico.SetHorario(horario);
            medico.SetUsuario(usuario);
            medico.SetContrasenia(contra);

            return dao.ModificarMedico(medico);
        }

        public int ModificarPaciente(string dni, string nombre, string ape, int idPais, DateTime fechaN, string dir, int codProv, int codLoc, string correoElec, string tel, char sexo)
        {
            Paciente paciente = new Paciente();
            paciente.SetDNI(dni);
            paciente.SetNombre(nombre);
            paciente.SetApellido(ape);
            paciente.SetIDPais(idPais);
            paciente.SetFechaNacimiento(fechaN);
            paciente.SetDireccion(dir);
            paciente.SetCodProvincia(codProv);
            paciente.SetCodLocalidad(codLoc);
            paciente.SetCorreoElectronico(correoElec);
            paciente.SetTelefono(tel);
            paciente.SetSexo(sexo);

            return dao.ModificarPaciente(paciente);
        }

        public DataTable FiltrarM(string leg)
        {
            return dao.FiltrarM(leg);
        }
        public DataTable FiltrarP(string dni)
        {
            return dao.FiltrarP(dni);
        }

        public DataTable cargarGVTurnos()
        {
            DataTable dt = new DataTable();
            dt = dao.cargarGVTurnos();
            return dt;
        }

        public DataTable tablaMedicos(int idEsp)
        {
            DataTable dt = new DataTable();
            dt = dao.tablaMedicos(idEsp);
            return dt;
        }

        public DataTable tablaPacientes()
        {
            DataTable dt = new DataTable();
            dt = dao.tablaPacientes();
            return dt;
        }

        public bool existeTurno(int leg, DateTime fecha, string hora)
        {
            bool existe;

            Turno turno = new Turno();
            turno.SetLegajoMedico(leg);
            turno.SetFechaTurno(fecha);
            turno.SetHoraTurno(hora);

            if (dao.existeTurno(turno))
            {
                existe = true;
            }
            else
            {
                existe = false;
            }

            return existe;
        }

        public int AgregarCita(int leg, string dni, string esp, DateTime fecha, string hora)
        {
            Turno turno = new Turno();
            turno.SetLegajoMedico(leg);
            turno.SetDNIPaciente(dni);
            turno.SetEspecialidadTurno(esp);
            turno.SetFechaTurno(fecha);
            turno.SetHoraTurno(hora);

            return dao.AgregarCita(turno);
        }

        public DataTable FiltrarFechas(DateTime f1, DateTime f2)
        {
            DataTable dt = new DataTable();
            return dt = dao.FiltrarFechas(f1, f2);
        }

        public int PromedioTurnosPorMedico()
        {
            DataTable tablaPromedio = dao.PromedioTurnosPorMedico();
            int promedio;

            if (tablaPromedio.Rows.Count > 0)
            {
                promedio = Convert.ToInt32(tablaPromedio.Rows[0][0]);
                return promedio;
            }
            else
            {
                return 0;
            }
        }

        public float PorcentajeAusentes()
        {
            DataTable tablaTotalTunosMesPasado = dao.TotalTunosMesPasado();
            int totalTurnosMesPasado;
            if (tablaTotalTunosMesPasado.Rows.Count > 0)
            {
                totalTurnosMesPasado = Convert.ToInt32(tablaTotalTunosMesPasado.Rows[0][0]);
            }
            else
            {
                totalTurnosMesPasado = 0;
            }

            DataTable tablaAusentesMesPasado = dao.AusentesMesPasado();
            int ausentesMesPasado;
            if (tablaAusentesMesPasado.Rows.Count > 0)
            {
                ausentesMesPasado = Convert.ToInt32(tablaAusentesMesPasado.Rows[0][0]);
            }
            else
            {
                ausentesMesPasado = 0;
            }

            float porcentaje;
            if (totalTurnosMesPasado > 0)
            {
                porcentaje = (float)ausentesMesPasado * 100 / totalTurnosMesPasado;
                return porcentaje;
            }
            else
            {
                return -1;
            }
        }

        public string CantidadPacientesPorEspecialidad()
        {
            DataTable tablaCantPacPorEsp = dao.CantidadPacientesPorEspecialidad();

            string resultado = "";

            foreach (DataRow fila in tablaCantPacPorEsp.Rows)
            {
                string nombreEspecialidad = fila["Nombre_Especialidades"].ToString();
                string cantidad = fila["Cantidad"].ToString();

                resultado += nombreEspecialidad + ": " + cantidad + "<br/>";
            }

            return resultado;
        }

        public DataTable InformeAusentes()
        {
            DataTable tabla = dao.InformeAusentes();
            return tabla;
        }

        public DataTable InformePacientesPorEspecialidad()
        {
            DataTable tabla = dao.InformePacientesPorEspecialidad();
            return tabla;
        }

        public int ModificarTurno(bool asist, string obs, int turno)
        {
            return dao.modificarTurno(asist, obs, turno);
        }

        public DataTable buscarApe(string ape)
        {
            DataTable tabla = dao.buscarApe(ape);
            return tabla;
        }
        public DataTable buscarPorCodigoTurno(int CodTurno)
        {
            DataTable tabla = dao.buscarPorCodigoTurno(CodTurno);
            return tabla;
        }

        public int ModificarTurno(int codTurno, int dniP, int legM, int esp, DateTime fechaTurno, string horaTurno, string observacion, bool asistencia)
        {
            return dao.modificarTurno(codTurno, dniP, legM, esp, fechaTurno, horaTurno, observacion, asistencia);
        }

        public int bajaTurno(int cod)
        {
            return dao.bajaTurno(cod);
        }

    }
}