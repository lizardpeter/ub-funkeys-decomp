package org.papervision3d.materials.special
{
   import flash.display.Graphics;
   import org.papervision3d.core.proto.MaterialObject3D;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.objects.special.VectorShape3D;
   import org.papervision3d.objects.special.commands.IVectorShape;
   
   public class VectorShapeMaterial extends MaterialObject3D
   {
      
      public function VectorShapeMaterial()
      {
         super();
      }
      
      public function drawShape(vectorShape:VectorShape3D, graphics:Graphics, renderSessionData:RenderSessionData) : void
      {
         var prevDrawn:Boolean = false;
         for(var i:int = 0; i < vectorShape.graphicsCommands.length; i++)
         {
            prevDrawn = IVectorShape(vectorShape.graphicsCommands[i]).draw(graphics,prevDrawn);
         }
         graphics.endFill();
      }
   }
}

