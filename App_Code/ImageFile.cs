namespace App_Code
{
    /// <summary>
    /// Summary description for ImageFile
    /// </summary>
    public class ImageFile
    {
        public string Filename { get; set; }
        public string Description { get; set; }

        public ImageFile(string filename, string description)
        {
            Filename = filename;
            Description = description;
        }
    }
}