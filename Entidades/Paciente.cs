using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Entidades
{
    public class Paciente
    {
        private string _DNI;
        private string _nombre;
        private string _apellido;
        private int _IDPais;
        private DateTime _fechaNacimiento;
        private string _direccion;
        private int _codProvincia;
        private int _codLocalidad;
        private string _correoElectronico;
        private string _telefono;
        private char _sexo;
        private bool _estado;

        public Paciente()
        { }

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

        public int GetIDPais()
        {
            return _IDPais;
        }
        public void SetIDPais(int IDPais)
        {
            _IDPais = IDPais;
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

        public int GetCodProvincia()
        {
            return _codProvincia;
        }
        public void SetCodProvincia(int codProvincia)
        {
            _codProvincia = codProvincia;
        }

        public int GetCodLocalidad()
        {
            return _codLocalidad;
        }
        public void SetCodLocalidad(int codLocalidad)
        {
            _codLocalidad = codLocalidad;
        }

        public string GetCorreoElectronico()
        {
            return _correoElectronico;
        }
        public void SetCorreoElectronico(string correoElectronico)
        {
            _correoElectronico = correoElectronico;
        }

        public string GetTelefono()
        {
            return _telefono;
        }
        public void SetTelefono(string telefono)
        {
            _telefono = telefono;
        }

        public char GetSexo()
        {
            return _sexo;
        }
        public void SetSexo(char sexo)
        {
            _sexo = sexo;
        }

        public bool GetEstado()
        {
            return _estado;
        }
        public void SetEstado(bool estado)
        {
            _estado = estado;
        }
    }      
}
