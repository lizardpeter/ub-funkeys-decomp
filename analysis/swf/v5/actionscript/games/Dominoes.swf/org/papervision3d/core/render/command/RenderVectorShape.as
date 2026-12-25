package org.papervision3d.core.render.command
{
   import flash.display.Graphics;
   import flash.geom.Point;
   import org.papervision3d.core.geom.renderables.VectorShapeRenderable;
   import org.papervision3d.core.render.data.RenderHitData;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.materials.special.VectorShapeMaterial;
   import org.papervision3d.objects.special.VectorShape3D;
   import org.papervision3d.objects.special.commands.IVectorShape;
   
   public class RenderVectorShape extends RenderableListItem implements IRenderListItem
   {
      
      public var renderer:VectorShapeMaterial;
      
      public var vectorShape:VectorShape3D;
      
      public function RenderVectorShape(vectorShape:VectorShape3D)
      {
         this.vectorShape = vectorShape;
         this.renderable = VectorShapeRenderable;
         this.renderableInstance = new VectorShapeRenderable(vectorShape,this);
         super();
      }
      
      override public function hitTestPoint2D(point:Point, renderhitData:RenderHitData) : RenderHitData
      {
         if(!renderer.interactive)
         {
            return renderhitData;
         }
         var hitTestInstance:VectorShapeHitTest = VectorShapeHitTest.instance;
         var g:Graphics = hitTestInstance.graphics;
         g.clear();
         g.beginFill(16711680);
         var prevDrawn:Boolean = false;
         for(var i:int = 0; i < vectorShape.graphicsCommands.length; i++)
         {
            prevDrawn = IVectorShape(vectorShape.graphicsCommands[i]).draw(g,prevDrawn);
         }
         if(hitTestInstance.hitTestPoint(point.x,point.y,true))
         {
            renderhitData.displayObject3D = vectorShape;
            renderhitData.material = renderer;
            renderhitData.hasHit = true;
            renderhitData.x = vectorShape.x;
            renderhitData.y = vectorShape.y;
            renderhitData.z = vectorShape.z;
            renderhitData.u = 0;
            renderhitData.v = 0;
         }
         return renderhitData;
      }
      
      override public function render(renderSessionData:RenderSessionData, graphics:Graphics) : void
      {
         renderer.drawShape(vectorShape,graphics,renderSessionData);
      }
   }
}

