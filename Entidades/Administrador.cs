using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Entidades
{
    public class Administrador
    {
        private String _usuario;
        private String _contrasenia;

        public Administrador()
        { }

        public String getUsuario()
        {
            return _usuario;
        }
        public void setUsuario(String usuario)
        {
            _usuario = usuario;
        }

        public String getContrasenia()
        {
            return _contrasenia;
        }
        public void setContrasenia(String contrasenia)
        {
            _contrasenia = contrasenia;
        }
    }
}
