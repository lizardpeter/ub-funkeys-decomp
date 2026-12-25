package org.papervision3d.typography
{
   public interface Letter3D
   {
      
      function get width() : Number;
      
      function get height() : Number;
      
      function set width(param1:Number) : void;
      
      function set height(param1:Number) : void;
      
      function get font() : Font3D;
      
      function set x(param1:Number) : void;
      
      function set y(param1:Number) : void;
      
      function set char(param1:String) : void;
      
      function set z(param1:Number) : void;
      
      function get char() : String;
      
      function get x() : Number;
      
      function get y() : Number;
      
      function get z() : Number;
      
      function set font(param1:Font3D) : void;
   }
}

