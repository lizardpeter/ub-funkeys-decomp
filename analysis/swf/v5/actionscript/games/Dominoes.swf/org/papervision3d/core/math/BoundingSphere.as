package org.papervision3d.core.math
{
   import org.papervision3d.core.geom.renderables.Vertex3D;
   
   public class BoundingSphere
   {
      
      public var maxDistance:Number;
      
      public var radius:Number;
      
      public function BoundingSphere(maxDistance:Number)
      {
         super();
         this.maxDistance = maxDistance;
         this.radius = Math.sqrt(maxDistance);
      }
      
      public static function getFromVertices(vertices:Array) : BoundingSphere
      {
         var d:Number = NaN;
         var v:Vertex3D = null;
         var max:Number = 0;
         for each(v in vertices)
         {
            d = v.x * v.x + v.y * v.y + v.z * v.z;
            max = d > max ? d : max;
         }
         return new BoundingSphere(max);
      }
   }
}

