package org.papervision3d.core.culling
{
   import org.papervision3d.core.geom.renderables.Line3D;
   
   public class DefaultLineCuller implements ILineCuller
   {
      
      public function DefaultLineCuller()
      {
         super();
      }
      
      public function testLine(line:Line3D) : Boolean
      {
         return line.v0.vertex3DInstance.visible && line.v1.vertex3DInstance.visible;
      }
   }
}

