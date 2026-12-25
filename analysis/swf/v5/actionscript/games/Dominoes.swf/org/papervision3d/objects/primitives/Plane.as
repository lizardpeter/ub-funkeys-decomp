package org.papervision3d.objects.primitives
{
   import org.papervision3d.Papervision3D;
   import org.papervision3d.core.geom.*;
   import org.papervision3d.core.geom.renderables.Triangle3D;
   import org.papervision3d.core.geom.renderables.Vertex3D;
   import org.papervision3d.core.math.NumberUV;
   import org.papervision3d.core.proto.*;
   
   public class Plane extends TriangleMesh3D
   {
      
      public static var DEFAULT_SIZE:Number = 500;
      
      public static var DEFAULT_SCALE:Number = 1;
      
      public static var DEFAULT_SEGMENTS:Number = 1;
      
      public var segmentsH:Number;
      
      public var segmentsW:Number;
      
      public function Plane(material:MaterialObject3D = null, width:Number = 0, height:Number = 0, segmentsW:Number = 0, segmentsH:Number = 0)
      {
         super(material,new Array(),new Array(),null);
         this.segmentsW = segmentsW || DEFAULT_SEGMENTS;
         this.segmentsH = segmentsH || this.segmentsW;
         var scale:Number = DEFAULT_SCALE;
         if(!height)
         {
            if(width)
            {
               scale = width;
            }
            if(Boolean(material) && Boolean(material.bitmap))
            {
               width = material.bitmap.width * scale;
               height = material.bitmap.height * scale;
            }
            else
            {
               width = DEFAULT_SIZE * scale;
               height = DEFAULT_SIZE * scale;
            }
         }
         buildPlane(width,height);
      }
      
      private function buildPlane(width:Number, height:Number) : void
      {
         var uvA:NumberUV = null;
         var uvC:NumberUV = null;
         var uvB:NumberUV = null;
         var iy:int = 0;
         var x:Number = NaN;
         var y:Number = NaN;
         var a:Vertex3D = null;
         var c:Vertex3D = null;
         var b:Vertex3D = null;
         var gridX:Number = this.segmentsW;
         var gridY:Number = this.segmentsH;
         var gridX1:Number = gridX + 1;
         var gridY1:Number = gridY + 1;
         var vertices:Array = this.geometry.vertices;
         var faces:Array = this.geometry.faces;
         var textureX:Number = width / 2;
         var textureY:Number = height / 2;
         var iW:Number = width / gridX;
         var iH:Number = height / gridY;
         for(var ix:int = 0; ix < gridX + 1; ix++)
         {
            for(iy = 0; iy < gridY1; iy++)
            {
               x = ix * iW - textureX;
               y = iy * iH - textureY;
               vertices.push(new Vertex3D(x,y,0));
            }
         }
         for(ix = 0; ix < gridX; ix++)
         {
            for(iy = 0; iy < gridY; iy++)
            {
               a = vertices[ix * gridY1 + iy];
               c = vertices[ix * gridY1 + (iy + 1)];
               b = vertices[(ix + 1) * gridY1 + iy];
               uvA = new NumberUV(ix / gridX,iy / gridY);
               uvC = new NumberUV(ix / gridX,(iy + 1) / gridY);
               uvB = new NumberUV((ix + 1) / gridX,iy / gridY);
               faces.push(new Triangle3D(this,[a,b,c],material,[uvA,uvB,uvC]));
               a = vertices[(ix + 1) * gridY1 + (iy + 1)];
               c = vertices[(ix + 1) * gridY1 + iy];
               b = vertices[ix * gridY1 + (iy + 1)];
               uvA = new NumberUV((ix + 1) / gridX,(iy + 1) / gridY);
               uvC = new NumberUV((ix + 1) / gridX,iy / gridY);
               uvB = new NumberUV(ix / gridX,(iy + 1) / gridY);
               faces.push(new Triangle3D(this,[a,b,c],material,[uvA,uvB,uvC]));
            }
         }
         this.geometry.ready = true;
         if(Papervision3D.useRIGHTHANDED)
         {
            this.geometry.flipFaces();
         }
      }
   }
}

