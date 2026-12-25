package org.papervision3d.objects.special.commands
{
   import flash.display.Graphics;
   
   public class EndFill implements IVectorShape
   {
      
      public function EndFill()
      {
         super();
      }
      
      public function draw(graphics:Graphics, prevDrawn:Boolean) : Boolean
      {
         return prevDrawn;
      }
   }
}

