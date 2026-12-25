package org.papervision3d.objects.special.commands
{
   import flash.display.Graphics;
   
   public class BeginFill implements IVectorShape
   {
      
      public var fillColor:uint;
      
      public var fillAlpha:Number;
      
      public function BeginFill(fillColor:uint = 0, fillAlpha:Number = 1)
      {
         super();
         this.fillColor = fillColor;
         this.fillAlpha = fillAlpha;
      }
      
      public function draw(graphics:Graphics, prevDrawn:Boolean) : Boolean
      {
         graphics.beginFill(fillColor,fillAlpha);
         return true;
      }
   }
}

