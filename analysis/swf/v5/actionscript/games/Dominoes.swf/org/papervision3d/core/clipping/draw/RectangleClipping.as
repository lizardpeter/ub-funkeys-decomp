package org.papervision3d.core.clipping.draw
{
   import org.papervision3d.core.render.command.RenderableListItem;
   
   public class RectangleClipping extends Clipping
   {
      
      public function RectangleClipping(minX:Number = -1000000, minY:Number = -1000000, maxX:Number = 1000000, maxY:Number = 1000000)
      {
         super();
         this.minX = minX;
         this.maxX = maxX;
         this.minY = minY;
         this.maxY = maxY;
      }
      
      override public function check(pri:RenderableListItem) : Boolean
      {
         if(pri.maxX < minX)
         {
            return false;
         }
         if(pri.minX > maxX)
         {
            return false;
         }
         if(pri.maxY < minY)
         {
            return false;
         }
         if(pri.minY > maxY)
         {
            return false;
         }
         return true;
      }
      
      override public function rect(minX:Number, minY:Number, maxX:Number, maxY:Number) : Boolean
      {
         if(this.maxX < minX)
         {
            return false;
         }
         if(this.minX > maxX)
         {
            return false;
         }
         if(this.maxY < minY)
         {
            return false;
         }
         if(this.minY > maxY)
         {
            return false;
         }
         return true;
      }
      
      public function toString() : String
      {
         return "{minX:" + minX + " maxX:" + maxX + " minY:" + minY + " maxY:" + maxY + "}";
      }
      
      override public function asRectangleClipping() : RectangleClipping
      {
         return this;
      }
   }
}

