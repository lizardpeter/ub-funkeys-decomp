package org.papervision3d.materials
{
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.geom.Matrix;
   import org.papervision3d.core.material.TriangleMaterial;
   import org.papervision3d.core.render.command.RenderTriangle;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.core.render.draw.ITriangleDrawer;
   
   public class WireframeMaterial extends TriangleMaterial implements ITriangleDrawer
   {
      
      public function WireframeMaterial(color:Number = 16711935, alpha:Number = 100, thickness:Number = 0)
      {
         super();
         this.lineColor = color;
         this.lineAlpha = alpha;
         this.lineThickness = thickness;
         this.doubleSided = false;
      }
      
      override public function toString() : String
      {
         return "WireframeMaterial - color:" + this.lineColor + " alpha:" + this.lineAlpha;
      }
      
      override public function drawTriangle(tri:RenderTriangle, graphics:Graphics, renderSessionData:RenderSessionData, altBitmap:BitmapData = null, altUV:Matrix = null) : void
      {
         var x0:Number = tri.v0.x;
         var y0:Number = tri.v0.y;
         if(lineAlpha)
         {
            graphics.lineStyle(lineThickness,lineColor,lineAlpha);
            graphics.moveTo(x0,y0);
            graphics.lineTo(tri.v1.x,tri.v1.y);
            graphics.lineTo(tri.v2.x,tri.v2.y);
            graphics.lineTo(x0,y0);
            graphics.lineStyle();
            ++renderSessionData.renderStatistics.triangles;
         }
      }
   }
}

