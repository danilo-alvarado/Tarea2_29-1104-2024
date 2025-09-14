using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_29_1104_2024
{
    public partial class Ejercicio7_29_1104_2024 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                int[] numeros = new int[100];
                for (int i = 0; i < 100; i++)
                {
                    numeros[i] = i + 1;
                }
                rptNumeros.DataSource = numeros;
                rptNumeros.DataBind();
            }
        }

        protected void btnNumero_Command(object sender, CommandEventArgs e)
        {
            int numero = Convert.ToInt32(e.CommandArgument);
            ltlTabla.Text = "";
            for (int i = 1; i <= 10; i++)
            {
                ltlTabla.Text += $"<p>{numero} x {i} = {numero * i}</p>";
            }
        }
    }
}