using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;
using App_Code;

public partial class GetImages : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["d"] != null)
        {
            try
            {
                var directory = Request.QueryString["d"];

                var imageList = (Directory.GetFiles(directory, "*.jp*g")
                    .Select(f => new ImageFile(HttpUtility.UrlEncode(f), Path.GetFileName(f))));

                const string contenttype = "application/json";

                Response.Buffer = true;
                Response.Charset = "";
                Response.Cache.SetCacheability(HttpCacheability.NoCache);
                Response.ContentType = contenttype;
                var jsonSerializer = new JavaScriptSerializer();
                Response.Write(jsonSerializer.Serialize(imageList));
                Response.Flush();
                Response.End();
            }
            catch
            {
            }
        }
    }
}