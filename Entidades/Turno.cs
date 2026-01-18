using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Entidades
{
    public class Turno
    {
        private int _codTurno;
        private string _dniPaciente;
        private int _legajoMedico;
        private string _especialidadTurno;
        private DateTime _fechaTurno;
        private string _horaTurno;
        private bool _asistencia;
        private bool _activo;
        
        public Turno()
        { }
        
        public int GetCodTurno()
        {
            return _codTurno;
        }
        public void SetCodTurno(int codTurno)
        {
            _codTurno = codTurno;
        }

        public string GetDNIPaciente()
        {
            return _dniPaciente;
        }
        public void SetDNIPaciente(string dniPaciente)
        {
            _dniPaciente = dniPaciente;
        }

        public int GetLegajoMedico()
        {
            return _legajoMedico;
        }
        public void SetLegajoMedico(int legajoMedico)
        {
            _legajoMedico = legajoMedico;
        }

        public string GetEspecialidadTurno()
        {
            return _especialidadTurno;
        }
        public void SetEspecialidadTurno(string especialidadTurno)
        {
            _especialidadTurno = especialidadTurno;
        }

        public DateTime GetFechaTurno()
        {
            return _fechaTurno;
        }
        public void SetFechaTurno(DateTime fechaTurno)
        {
            _fechaTurno = fechaTurno;
        }

        public string GetHoraTurno()
        {
            return _horaTurno;
        }
        public void SetHoraTurno(string horaTurno)
        {
            _horaTurno = horaTurno;
        }

        public bool GetAsistencia()
        {
            return _asistencia;
        }
        public void SetAsistencia(bool asistencia)
        {
            _asistencia = asistencia;
        }

        public bool GetActivo()
        {
            return _activo;
        }
        public void SetActivo(bool activo)
        {
            _activo = activo;
        }
    }
}
