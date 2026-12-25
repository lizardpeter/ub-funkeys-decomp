package org.papervision3d.core.render.command
{
   import flash.geom.Point;
   import org.papervision3d.core.geom.renderables.AbstractRenderable;
   import org.papervision3d.core.render.data.QuadTreeNode;
   import org.papervision3d.core.render.data.RenderHitData;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class RenderableListItem extends AbstractRenderListItem
   {
      
      public var minX:Number;
      
      public var minY:Number;
      
      public var minZ:Number;
      
      public var area:Number;
      
      public var instance:DisplayObject3D;
      
      public var renderableInstance:AbstractRenderable;
      
      public var renderable:Class;
      
      public var maxX:Number;
      
      public var maxY:Number;
      
      public var maxZ:Number;
      
      public var quadrant:QuadTreeNode;
      
      public function RenderableListItem()
      {
         super();
      }
      
      public function getZ(x:Number, y:Number, focus:Number) : Number
      {
         return screenZ;
      }
      
      public function update() : void
      {
      }
      
      public function hitTestPoint2D(point:Point, renderHitData:RenderHitData) : RenderHitData
      {
         return renderHitData;
      }
      
      public function quarter(focus:Number) : Array
      {
         return [];
      }
   }
}

