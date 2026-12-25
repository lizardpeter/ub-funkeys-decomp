package org.papervision3d.objects.primitives
{
   import org.papervision3d.Papervision3D;
   import org.papervision3d.core.geom.*;
   import org.papervision3d.core.geom.renderables.Triangle3D;
   import org.papervision3d.core.geom.renderables.Vertex3D;
   import org.papervision3d.core.math.NumberUV;
   import org.papervision3d.core.proto.*;
   
   public class Sphere extends TriangleMesh3D
   {
      
      public static var DEFAULT_RADIUS:Number = 100;
      
      public static var DEFAULT_SCALE:Number = 1;
      
      public static var DEFAULT_SEGMENTSW:Number = 8;
      
      public static var DEFAULT_SEGMENTSH:Number = 6;
      
      public static var MIN_SEGMENTSW:Number = 3;
      
      public static var MIN_SEGMENTSH:Number = 2;
      
      private var segmentsH:Number;
      
      private var segmentsW:Number;
      
      public function Sphere(material:MaterialObject3D = null, radius:Number = 100, segmentsW:int = 8, segmentsH:int = 6)
      {
         super(material,new Array(),new Array(),null);
         this.segmentsW = Math.max(MIN_SEGMENTSW,segmentsW || DEFAULT_SEGMENTSW);
         this.segmentsH = Math.max(MIN_SEGMENTSH,segmentsH || DEFAULT_SEGMENTSH);
         if(radius == 0)
         {
            radius = DEFAULT_RADIUS;
         }
         var scale:Number = DEFAULT_SCALE;
         buildSphere(radius);
      }
      
      private function buildSphere(fRadius:Number) : void
      {
         var i:Number = NaN;
         var j:Number = NaN;
         var k:Number = NaN;
         var t:Triangle3D = null;
         var fRad1:Number = NaN;
         var fZ:Number = NaN;
         var fRds:Number = NaN;
         var aRow:Array = null;
         var oVtx:Vertex3D = null;
         var fRad2:Number = NaN;
         var fX:Number = NaN;
         var fY:Number = NaN;
         var iHorNum:int = 0;
         var bEnd:Boolean = false;
         var aP1:Vertex3D = null;
         var aP2:Vertex3D = null;
         var aP3:Vertex3D = null;
         var aP4:Vertex3D = null;
         var fJ0:Number = NaN;
         var fJ1:Number = NaN;
         var fI0:Number = NaN;
         var fI1:Number = NaN;
         var aP4uv:NumberUV = null;
         var aP1uv:NumberUV = null;
         var aP2uv:NumberUV = null;
         var aP3uv:NumberUV = null;
         var iHor:Number = Math.max(3,this.segmentsW);
         var iVer:Number = Math.max(2,this.segmentsH);
         var aVertice:Array = this.geometry.vertices;
         var aFace:Array = this.geometry.faces;
         var aVtc:Array = new Array();
         for(j = 0; j < iVer + 1; j++)
         {
            fRad1 = Number(j / iVer);
            fZ = -fRadius * Math.cos(fRad1 * Math.PI);
            fRds = fRadius * Math.sin(fRad1 * Math.PI);
            aRow = new Array();
            for(i = 0; i < iHor; i++)
            {
               fRad2 = Number(2 * i / iHor);
               fX = fRds * Math.sin(fRad2 * Math.PI);
               fY = fRds * Math.cos(fRad2 * Math.PI);
               if(!((j == 0 || j == iVer) && i > 0))
               {
                  oVtx = new Vertex3D(fY,fZ,fX);
                  aVertice.push(oVtx);
               }
               aRow.push(oVtx);
            }
            aVtc.push(aRow);
         }
         var iVerNum:int = int(aVtc.length);
         for(j = 0; j < iVerNum; j++)
         {
            iHorNum = int(aVtc[j].length);
            if(j > 0)
            {
               for(i = 0; i < iHorNum; i++)
               {
                  bEnd = i == iHorNum - 1;
                  aP1 = aVtc[j][bEnd ? 0 : i + 1];
                  aP2 = aVtc[j][bEnd ? iHorNum - 1 : i];
                  aP3 = aVtc[j - 1][bEnd ? iHorNum - 1 : i];
                  aP4 = aVtc[j - 1][bEnd ? 0 : i + 1];
                  fJ0 = j / (iVerNum - 1);
                  fJ1 = (j - 1) / (iVerNum - 1);
                  fI0 = (i + 1) / iHorNum;
                  fI1 = i / iHorNum;
                  aP4uv = new NumberUV(fI0,fJ1);
                  aP1uv = new NumberUV(fI0,fJ0);
                  aP2uv = new NumberUV(fI1,fJ0);
                  aP3uv = new NumberUV(fI1,fJ1);
                  if(j < aVtc.length - 1)
                  {
                     aFace.push(new Triangle3D(this,new Array(aP1,aP2,aP3),material,new Array(aP1uv,aP2uv,aP3uv)));
                  }
                  if(j > 1)
                  {
                     aFace.push(new Triangle3D(this,new Array(aP1,aP3,aP4),material,new Array(aP1uv,aP3uv,aP4uv)));
                  }
               }
            }
         }
         for each(t in aFace)
         {
            t.renderCommand.create = createRenderTriangle;
         }
         this.geometry.ready = true;
         if(Papervision3D.useRIGHTHANDED)
         {
            this.geometry.flipFaces();
         }
      }
   }
}

