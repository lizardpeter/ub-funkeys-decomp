package org.papervision3d.core.math.util
{
   import flash.geom.Rectangle;
   
   public class FastRectangleTools
   {
      
      public function FastRectangleTools()
      {
         super();
      }
      
      public static function intersection(rect1:Rectangle, rect2:Rectangle, targetrect:Rectangle = null) : Rectangle
      {
         if(!targetrect)
         {
            targetrect = new Rectangle();
         }
         if(!intersects(rect1,rect2))
         {
            targetrect.x = targetrect.y = targetrect.width = targetrect.height = 0;
            return targetrect;
         }
         targetrect.left = rect1.left > rect2.left ? rect1.left : rect2.left;
         targetrect.right = rect1.right < rect2.right ? rect1.right : rect2.right;
         targetrect.top = rect1.top > rect2.top ? rect1.top : rect2.top;
         targetrect.bottom = rect1.bottom < rect2.bottom ? rect1.bottom : rect2.bottom;
         return targetrect;
      }
      
      public static function intersects(rect1:Rectangle, rect2:Rectangle) : Boolean
      {
         if(!(rect1.right < rect2.left || rect1.left > rect2.right))
         {
            if(!(rect1.bottom < rect2.top || rect1.top > rect2.bottom))
            {
               return true;
            }
         }
         return false;
      }
   }
}

