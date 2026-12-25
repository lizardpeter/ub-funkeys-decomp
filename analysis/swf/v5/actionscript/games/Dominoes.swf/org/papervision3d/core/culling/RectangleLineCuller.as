package org.papervision3d.core.culling
{
   import flash.geom.Rectangle;
   import org.papervision3d.core.geom.renderables.Line3D;
   import org.papervision3d.core.math.util.FastRectangleTools;
   
   public class RectangleLineCuller implements ILineCuller
   {
      
      private var lineBoundsRect:Rectangle;
      
      private var rectIntersection:Rectangle;
      
      private var cullingRectangle:Rectangle;
      
      public function RectangleLineCuller(cullingRectangle:Rectangle = null)
      {
         super();
         if(cullingRectangle)
         {
            this.cullingRectangle = cullingRectangle;
         }
         lineBoundsRect = new Rectangle();
         rectIntersection = new Rectangle();
      }
      
      public function testLine(line:Line3D) : Boolean
      {
         if(!line.v0.vertex3DInstance.visible || !line.v1.vertex3DInstance.visible)
         {
            return false;
         }
         var l0x:Number = line.v0.vertex3DInstance.x;
         var l0y:Number = line.v0.vertex3DInstance.y;
         var l1x:Number = line.v1.vertex3DInstance.x;
         var l1y:Number = line.v1.vertex3DInstance.y;
         lineBoundsRect.width = Math.abs(l1x - l0x);
         lineBoundsRect.height = Math.abs(l1y - l0y);
         if(l0x < l1x)
         {
            lineBoundsRect.x = l0x;
         }
         else
         {
            lineBoundsRect.x = l1x;
         }
         if(l0y < l1y)
         {
            lineBoundsRect.y = l0y;
         }
         else
         {
            lineBoundsRect.y = l1y;
         }
         if(cullingRectangle.containsRect(lineBoundsRect))
         {
            return true;
         }
         if(!FastRectangleTools.intersects(lineBoundsRect,cullingRectangle))
         {
            return false;
         }
         rectIntersection = FastRectangleTools.intersection(lineBoundsRect,cullingRectangle);
         var m:Number = (l1y - l0y) / (l1x - l0x);
         var c:Number = l0y - m * l0x;
         var xcross:Number = (cullingRectangle.top - c) / m;
         if(xcross > rectIntersection.left && xcross < rectIntersection.right)
         {
            return true;
         }
         xcross = (cullingRectangle.bottom - c) / m;
         if(xcross > rectIntersection.left && xcross < rectIntersection.right)
         {
            return true;
         }
         var ycross:Number = m * cullingRectangle.left + c;
         if(ycross > rectIntersection.top && ycross < rectIntersection.bottom)
         {
            return true;
         }
         ycross = m * cullingRectangle.right + c;
         if(ycross > rectIntersection.top && ycross < rectIntersection.bottom)
         {
            return true;
         }
         return false;
      }
   }
}

