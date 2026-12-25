package org.papervision3d.core.render.command
{
   import flash.display.Graphics;
   import flash.geom.Point;
   import org.papervision3d.core.geom.renderables.Line3D;
   import org.papervision3d.core.geom.renderables.Vertex3DInstance;
   import org.papervision3d.core.math.Number2D;
   import org.papervision3d.core.math.Number3D;
   import org.papervision3d.core.render.data.RenderHitData;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.materials.special.LineMaterial;
   
   public class RenderLine extends RenderableListItem implements IRenderListItem
   {
      
      private static var lineVector:Number3D = Number3D.ZERO;
      
      private static var mouseVector:Number3D = Number3D.ZERO;
      
      public var size:Number;
      
      private var fbz:Number;
      
      private var db:Number;
      
      private var bzf:Number;
      
      private var axf:Number;
      
      public var v1:Vertex3DInstance;
      
      private var dx:Number;
      
      private var dy:Number;
      
      private var faz:Number;
      
      private var det:Number;
      
      private var ayf:Number;
      
      private var da:Number;
      
      private var ax:Number;
      
      private var ay:Number;
      
      private var az:Number;
      
      public var renderer:LineMaterial;
      
      private var l1:Number2D;
      
      private var l2:Number2D;
      
      private var azf:Number;
      
      private var bxf:Number;
      
      public var cV:Vertex3DInstance;
      
      private var bx:Number;
      
      private var by:Number;
      
      private var bz:Number;
      
      public var length:Number;
      
      private var xfocus:Number;
      
      private var cp3d:Number3D;
      
      private var byf:Number;
      
      private var p:Number2D;
      
      private var v:Number2D;
      
      public var v0:Vertex3DInstance;
      
      public var line:Line3D;
      
      private var yfocus:Number;
      
      public function RenderLine(line:Line3D)
      {
         super();
         this.renderable = Line3D;
         this.renderableInstance = line;
         this.line = line;
         this.instance = line.instance;
         v0 = line.v0.vertex3DInstance;
         v1 = line.v1.vertex3DInstance;
         cV = line.cV.vertex3DInstance;
         p = new Number2D();
         l1 = new Number2D();
         l2 = new Number2D();
         v = new Number2D();
         cp3d = new Number3D();
      }
      
      override public function render(renderSessionData:RenderSessionData, graphics:Graphics) : void
      {
         renderer.drawLine(this,graphics,renderSessionData);
      }
      
      override public function getZ(x:Number, y:Number, focus:Number) : Number
      {
         ax = v0.x;
         ay = v0.y;
         az = v0.z;
         bx = v1.x;
         by = v1.y;
         bz = v1.z;
         if(ax == x && ay == y)
         {
            return az;
         }
         if(bx == x && by == y)
         {
            return bz;
         }
         dx = bx - ax;
         dy = by - ay;
         azf = az / focus;
         bzf = bz / focus;
         faz = 1 + azf;
         fbz = 1 + bzf;
         xfocus = x;
         yfocus = y;
         axf = ax * faz - x * azf;
         bxf = bx * fbz - x * bzf;
         ayf = ay * faz - y * azf;
         byf = by * fbz - y * bzf;
         det = dx * (axf - bxf) + dy * (ayf - byf);
         db = dx * (axf - x) + dy * (ayf - y);
         da = dx * (x - bxf) + dy * (y - byf);
         return (da * az + db * bz) / det;
      }
      
      override public function hitTestPoint2D(point:Point, rhd:RenderHitData) : RenderHitData
      {
         var linewidth:Number = NaN;
         var u:Number = NaN;
         var d:Number = NaN;
         if(renderer.interactive)
         {
            linewidth = line.size;
            p.reset(point.x,point.y);
            l1.reset(line.v0.vertex3DInstance.x,line.v0.vertex3DInstance.y);
            l2.reset(line.v1.vertex3DInstance.x,line.v1.vertex3DInstance.y);
            v.copyFrom(l2);
            v.minusEq(l1);
            u = ((p.x - l1.x) * (l2.x - l1.x) + (p.y - l1.y) * (l2.y - l1.y)) / (v.x * v.x + v.y * v.y);
            if(u > 0 && u < 1)
            {
               v.multiplyEq(u);
               v.plusEq(l1);
               v.minusEq(p);
               d = v.x * v.x + v.y * v.y;
               if(d < linewidth * linewidth)
               {
                  rhd.displayObject3D = line.instance;
                  rhd.material = renderer;
                  rhd.renderable = line;
                  rhd.hasHit = true;
                  cp3d.reset(line.v1.x - line.v0.x,line.v1.y - line.v0.y,line.v1.x - line.v0.x);
                  cp3d.x *= u;
                  cp3d.y *= u;
                  cp3d.z *= u;
                  cp3d.x += line.v0.x;
                  cp3d.y += line.v0.y;
                  cp3d.z += line.v0.z;
                  rhd.x = cp3d.x;
                  rhd.y = cp3d.y;
                  rhd.z = cp3d.z;
                  rhd.u = 0;
                  rhd.v = 0;
                  return rhd;
               }
            }
         }
         return rhd;
      }
   }
}

