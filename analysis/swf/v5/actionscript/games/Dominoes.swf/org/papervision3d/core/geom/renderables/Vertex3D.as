package org.papervision3d.core.geom.renderables
{
   import flash.utils.Dictionary;
   import org.papervision3d.core.math.Number3D;
   import org.papervision3d.core.render.command.IRenderListItem;
   
   public class Vertex3D extends AbstractRenderable implements IRenderable
   {
      
      public var z:Number;
      
      public var vertex3DInstance:Vertex3DInstance;
      
      public var extra:Object;
      
      public var timestamp:Number;
      
      public var normal:Number3D;
      
      protected var position:Number3D = new Number3D();
      
      public var connectedFaces:Dictionary;
      
      public var x:Number;
      
      public var y:Number;
      
      private var persp:Number = 0;
      
      public function Vertex3D(x:Number = 0, y:Number = 0, z:Number = 0)
      {
         super();
         this.x = position.x = x;
         this.y = position.y = y;
         this.z = position.z = z;
         this.vertex3DInstance = new Vertex3DInstance();
         this.normal = new Number3D();
         this.connectedFaces = new Dictionary();
      }
      
      public static function weighted(a:Vertex3D, b:Vertex3D, aw:Number, bw:Number) : Vertex3D
      {
         var d:Number = aw + bw;
         var ak:Number = aw / d;
         var bk:Number = bw / d;
         return new Vertex3D(a.x * ak + b.x * bk,a.y * ak + b.y * bk,a.z * ak + b.z * bk);
      }
      
      public function perspective(focus:Number) : Vertex3DInstance
      {
         persp = 1 / (1 + z / focus);
         return new Vertex3DInstance(x * persp,y * persp,z);
      }
      
      public function toNumber3D() : Number3D
      {
         return new Number3D(x,y,z);
      }
      
      public function clone() : Vertex3D
      {
         var clone:Vertex3D = new Vertex3D(x,y,z);
         clone.extra = extra;
         clone.vertex3DInstance = vertex3DInstance.clone();
         clone.normal = normal.clone();
         return clone;
      }
      
      public function getPosition() : Number3D
      {
         position.x = x;
         position.y = y;
         position.z = z;
         return position;
      }
      
      public function calculateNormal() : void
      {
         var face:Triangle3D = null;
         var count:Number = NaN;
         var p:Number3D = null;
         count = 0;
         normal.reset();
         for each(face in connectedFaces)
         {
            if(face.faceNormal)
            {
               count++;
               normal.plusEq(face.faceNormal);
            }
         }
         p = getPosition();
         p.x /= count;
         p.y /= count;
         p.z /= count;
         p.normalize();
         normal.plusEq(p);
         normal.normalize();
      }
      
      override public function getRenderListItem() : IRenderListItem
      {
         return null;
      }
   }
}

