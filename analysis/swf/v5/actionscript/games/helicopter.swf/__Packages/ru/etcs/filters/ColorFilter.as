class ru.etcs.filters.ColorFilter extends flash.filters.ColorMatrixFilter
{
   var __brightness;
   var __contrast;
   var __hue;
   var __matrix;
   var __saturation;
   function ColorFilter(brightness, contrast, saturation, hue)
   {
      super();
      this.setColor(brightness,contrast,saturation,hue);
   }
   function updateMatrix()
   {
      this.__matrix = new com.gskinner.geom.ColorMatrix();
      this.__matrix.adjustColor(this.__brightness,this.__contrast,this.__saturation,this.__hue);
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
   function setColor(brightness, contrast, saturation, hue)
   {
      this.__brightness = !isNaN(brightness) ? brightness : 0;
      this.__contrast = !isNaN(contrast) ? contrast : 0;
      this.__saturation = !isNaN(saturation) ? saturation : 0;
      this.__hue = !isNaN(hue) ? hue : 0;
      this.updateMatrix();
   }
}
