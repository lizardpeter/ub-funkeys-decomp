package org.papervision3d.core.geom.renderables
{
   import org.papervision3d.core.render.command.IRenderListItem;
   import org.papervision3d.core.render.command.RenderVectorShape;
   import org.papervision3d.materials.special.VectorShapeMaterial;
   import org.papervision3d.objects.special.VectorShape3D;
   
   public class VectorShapeRenderable extends AbstractRenderable implements IRenderable
   {
      
      public var renderCommand:RenderVectorShape;
      
      public var material:VectorShapeMaterial;
      
      public function VectorShapeRenderable(instance:VectorShape3D, renderCommand:RenderVectorShape)
      {
         super();
         this.instance = instance;
         this.renderCommand = renderCommand;
      }
      
      override public function getRenderListItem() : IRenderListItem
      {
         return this.renderCommand;
      }
   }
}

