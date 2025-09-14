using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_29_1104_2024
{
    public partial class leernotas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {

            Session["Alumno"] = txtAlumno.Text;
            Session["E1"] = txtE1.Text;
            Session["E2"] = txtE2.Text;
            Session["E3"] = txtE3.Text;
            Session["E4"] = txtE4.Text;
            Session["E5"] = txtE5.Text;


            Response.Redirect("notas.aspx");
        }
    }
}