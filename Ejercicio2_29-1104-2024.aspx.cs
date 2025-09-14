using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_29_1104_2024
{
    public partial class Ejercicio2_29_1104_2024 : System.Web.UI.Page
    {
        private object lblISSS;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {
            if (decimal.TryParse(txtSalario.Text, out decimal salario))
            {
                // Calcular descuentos
                decimal isss = salario > 657.25m ? salario * 0.03m : 0;
                decimal renta = salario > 857.15m ? salario * 0.10m : 0;
                decimal afp = salario > 450 ? salario * 0.05m : 0;
                decimal seguro = salario < 1000 ? salario * 0.04m : salario * 0.06m;

                decimal totalDescuentos = isss + renta + afp + seguro;
                decimal salarioNeto = salario - totalDescuentos;

                // Mostrar resultados
                lblSalarioBruto.Text = "Salario Bruto: $" + salario.ToString("F2");
                lblDescuentos.Text = $"Descuentos: ISSS ${isss:F2}, Renta ${renta:F2}, AFP ${afp:F2}, Seguro ${seguro:F2}";
                lblSalarioNeto.Text = "Salario Neto: $" + salarioNeto.ToString("F2");
            }
            else
            {
                lblSalarioBruto.Text = "Ingrese un salario válido.";
                lblDescuentos.Text = "";
                lblSalarioNeto.Text = "";
            }
        }
    }
}