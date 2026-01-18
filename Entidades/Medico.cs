using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Entidades
{
    public class Medico
    {
        private int _legajo;
        private string _DNI;
        private string _nombre;
        private string _apellido;
        private char _sexo;
        private int _IDNacionalidad;
        private DateTime _fechaNacimiento;
        private string _direccion;
        private int _IDLocalidad;
        private int _IDProvincia;
        private string _correoElectronico;
        private string _telefono;
        private int _IDEspecialidad;
        private string _dias;
        private string _horario;
        private string _usuario;
        private string _contrasenia;
        private bool _activo;

        public Medico()
        { }

        public int GetLegajo()
        {
            return _legajo;
        }
        public void SetLegajo(int legajo)
        {
            _legajo = legajo;
        }

        public string GetDNI()
        {
            return _DNI;
        }
        public void SetDNI(string DNI)
        {
            _DNI = DNI;
        }

        public string GetNombre()
        {
            return _nombre;
        }
        public void SetNombre(string nombre)
        {
            _nombre = nombre;
        }

        public string GetApellido()
        { 
            return _apellido;
        }
        public void SetApellido(string apellido)
        {
            _apellido = apellido;
        }

        public char GetSexo()
        { 
            return _sexo; 
        }
        public void SetSexo(char sexo)
        { 
            _sexo = sexo; 
        }

        public int GetNacionalidad() 
        { 
            return _IDNacionalidad;
        }
        public void SetNacionalidad(int IDNacionalidad) 
        { 
            _IDNacionalidad = IDNacionalidad;
        }

        public DateTime GetFechaNacimiento()
        {
            return _fechaNacimiento;
        }
        public void SetFechaNacimiento(DateTime fechaNacimiento)
        {
            _fechaNacimiento = fechaNacimiento;
        }

        public string GetDireccion()
        {
            return _direccion;
        }
        public void SetDireccion(string direccion)
        {
            _direccion = direccion;
        }

        public int GetIDLocalidad()
        {
            return _IDLocalidad;
        }
        public void SetIDLocalidad(int IDLocalidad)
        {
            _IDLocalidad = IDLocalidad;
        }

        public int GetIDProvincia()
        {
            return _IDProvincia;
        }
        public void SetIDProvincia(int IDProvincia)
        {
            _IDProvincia = IDProvincia;
        }

        public string GetCorreoElectronico()
        {
            return _correoElectronico;
        }
        public void SetCorreoElectronico(string correo)
        {
            _correoElectronico = correo;
        }

        public string GetTelefono()
        {
            return _telefono;
        }
        public void SetTelefono(string telefono)
        {
            _telefono = telefono;
        }

        public int GetIDEspecialidad()
        {
            return _IDEspecialidad;
        }
        public void SetIDEspecialidad(int IDEspecialidad)
        {
            _IDEspecialidad = IDEspecialidad;
        }

        public string GetDias()
        {
            return _dias;
        }

        public void SetDias(string dias)
        {
            _dias= dias;
        }

        public string GetHorario()
        {
            return _horario;
        }

        public void SetHorario(string horario)
        {
            _horario = horario;
        }


        public string GetUsuario()
        {
            return _usuario;
        }
        public void SetUsuario(string usuario)
        {
            _usuario = usuario;
        }

        public string GetContrasenia()
        {
            return _contrasenia;
        }
        public void SetContrasenia(string contrasenia)
        {
            _contrasenia = contrasenia;
        }

        public bool GetEstado()
        {
            return _activo;
        }
        public void SetEstado(bool estado)
        {
            _activo = estado;
        }
    }
}
