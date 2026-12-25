class ru.etcs.filters.ColorFilter extends flash.filters.ColorMatrixFilter
{
   function ColorFilter(brightness, contrast, saturation, hue) /*: 7 5 3 6 4 */
   {
      super();
      this.setColor(brightness, contrast, saturation, hue);
   }
   function updateMatrix()
   {
      this.__matrix = new com.gskinner.geom.ColorMatrix();
      this.__matrix.adjustColor(this.__brightness, this.__contrast, this.__saturation, this.__hue);
      this.matrix = this.__matrix;
   }
   function set brightness(value)
   {
      this.__brightness = value;
      this.updateMatrix();
   }
   function get brightness()
   {
      return this.__brightness;
   }
   function set contrast(value)
   {
      this.__contrast = value;
      this.updateMatrix();
   }
   function get contrast()
   {
      return this.__contrast;
   }
   function set saturation(value)
   {
      this.__saturation = value;
      this.updateMatrix();
   }
   function get saturation()
   {
      return this.__saturation;
   }
   function set hue(value)
   {
      this.__hue = value;
      this.updateMatrix();
   }
   function get hue()
   {
      return this.__hue;
   }
   function setColor(brightness, contrast, saturation, hue) /*: 6 4 2 5 3 */
   {
      this.__brightness = isNaN(brightness) ? 0 : brightness;
      this.__contrast = isNaN(contrast) ? 0 : contrast;
      this.__saturation = isNaN(saturation) ? 0 : saturation;
      this.__hue = isNaN(hue) ? 0 : hue;
      this.updateMatrix();
   }
}
