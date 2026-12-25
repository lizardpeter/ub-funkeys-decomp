package org.papervision3d.core.geom.renderables
{
   import org.papervision3d.core.math.Number3D;
   
   public class Vertex3DInstance
   {
      
      public var y:Number;
      
      private var persp:Number = 0;
      
      public var normal:Number3D;
      
      public var visible:Boolean;
      
      public var extra:Object;
      
      public var x:Number;
      
      public var z:Number;
      
      public function Vertex3DInstance(x:Number = 0, y:Number = 0, z:Number = 0)
      {
         super();
         this.x = x;
         this.y = y;
         this.z = z;
         this.visible = false;
         this.normal = new Number3D();
      }
      
      public static function cross(v0:Vertex3DInstance, v1:Vertex3DInstance) : Number
      {
         return v0.x * v1.y - v1.x * v0.y;
      }
      
      public static function dot(v0:Vertex3DInstance, v1:Vertex3DInstance) : Number
      {
         return v0.x * v1.x + v0.y * v1.y;
      }
      
      public static function subTo(v0:Vertex3DInstance, v1:Vertex3DInstance, o:Vertex3DInstance) : void
      {
         o.x = v1.x - v0.x;
         o.y = v1.y - v0.y;
      }
      
      public static function median(a:Vertex3DInstance, b:Vertex3DInstance, focus:Number) : Vertex3DInstance
      {
         var mz:Number = (a.z + b.z) / 2;
         var faz:Number = focus + a.z;
         var fbz:Number = focus + b.z;
         var ifmz:Number = 1 / (focus + mz) / 2;
         return new Vertex3DInstance((a.x * faz + b.x * fbz) * ifmz,(a.y * faz + b.y * fbz) * ifmz,mz);
      }
      
      public static function sub(v0:Vertex3DInstance, v1:Vertex3DInstance) : Vertex3DInstance
      {
         return new Vertex3DInstance(v1.x - v0.x,v1.y - v0.y);
      }
      
      public function deperspective(focus:Number) : Vertex3D
      {
         persp = 1 + z / focus;
         return new Vertex3D(x * persp,y * persp,z);
      }
      
      public function distance(b:Vertex3DInstance) : Number
      {
         return Math.sqrt((x - b.x) * (x - b.x) + (y - b.y) * (y - b.y));
      }
      
      public function clone() : Vertex3DInstance
      {
         var clone:Vertex3DInstance = new Vertex3DInstance(x,y,z);
         clone.visible = visible;
         clone.extra = extra;
         return clone;
      }
      
      public function distanceSqr(b:Vertex3DInstance) : Number
      {
         return (x - b.x) * (x - b.x) + (y - b.y) * (y - b.y);
      }
   }
}

