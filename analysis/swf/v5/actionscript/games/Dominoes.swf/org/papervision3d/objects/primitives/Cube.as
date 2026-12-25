package org.papervision3d.objects.primitives
{
   import org.papervision3d.Papervision3D;
   import org.papervision3d.core.geom.*;
   import org.papervision3d.core.geom.renderables.Triangle3D;
   import org.papervision3d.core.geom.renderables.Vertex3D;
   import org.papervision3d.core.log.PaperLogger;
   import org.papervision3d.core.math.Number3D;
   import org.papervision3d.core.math.NumberUV;
   import org.papervision3d.core.proto.*;
   import org.papervision3d.materials.utils.MaterialsList;
   
   public class Cube extends TriangleMesh3D
   {
      
      public static var NONE:int = 0;
      
      public static var FRONT:int = 1;
      
      public static var BACK:int = 2;
      
      public static var RIGHT:int = 4;
      
      public static var LEFT:int = 8;
      
      public static var TOP:int = 16;
      
      public static var BOTTOM:int = 32;
      
      public static var ALL:int = FRONT + BACK + RIGHT + LEFT + TOP + BOTTOM;
      
      public var segments:Number3D;
      
      private var insideFaces:int;
      
      private var excludeFaces:int;
      
      public function Cube(materials:MaterialsList, width:Number = 500, depth:Number = 500, height:Number = 500, segmentsS:int = 1, segmentsT:int = 1, segmentsH:int = 1, insideFaces:int = 0, excludeFaces:int = 0)
      {
         super(materials.getMaterialByName("all"),new Array(),new Array(),null);
         this.materials = materials;
         this.insideFaces = insideFaces;
         this.excludeFaces = excludeFaces;
         segments = new Number3D(segmentsS,segmentsT,segmentsH);
         buildCube(width,height,depth);
      }
      
      public function destroy() : void
      {
         var mat:MaterialObject3D = null;
         for each(mat in materials)
         {
            mat.unregisterObject(this);
         }
      }
      
      protected function buildCube(width:Number, height:Number, depth:Number) : void
      {
         var t:Triangle3D = null;
         var width2:Number = width / 2;
         var height2:Number = height / 2;
         var depth2:Number = depth / 2;
         if(!(excludeFaces & FRONT))
         {
            buildPlane("front","x","y",width,height,depth2,!Boolean(insideFaces & FRONT));
         }
         if(!(excludeFaces & BACK))
         {
            buildPlane("back","x","y",width,height,-depth2,Boolean(insideFaces & BACK));
         }
         if(!(excludeFaces & RIGHT))
         {
            buildPlane("right","z","y",depth,height,width2,Boolean(insideFaces & RIGHT));
         }
         if(!(excludeFaces & LEFT))
         {
            buildPlane("left","z","y",depth,height,-width2,!Boolean(insideFaces & LEFT));
         }
         if(!(excludeFaces & TOP))
         {
            buildPlane("top","x","z",width,depth,height2,Boolean(insideFaces & TOP));
         }
         if(!(excludeFaces & BOTTOM))
         {
            buildPlane("bottom","x","z",width,depth,-height2,!Boolean(insideFaces & BOTTOM));
         }
         mergeVertices();
         for each(t in this.geometry.faces)
         {
            t.renderCommand.create = createRenderTriangle;
         }
         this.geometry.ready = true;
         if(Papervision3D.useRIGHTHANDED)
         {
            this.geometry.flipFaces();
         }
      }
      
      protected function buildPlane(mat:String, u:String, v:String, width:Number, height:Number, depth:Number, reverse:Boolean = false) : void
      {
         var matInstance:MaterialObject3D = null;
         var w:String = null;
         var uvA:NumberUV = null;
         var uvC:NumberUV = null;
         var uvB:NumberUV = null;
         var iv:int = 0;
         var vertex:Vertex3D = null;
         var a:Vertex3D = null;
         var c:Vertex3D = null;
         var b:Vertex3D = null;
         matInstance = materials.getMaterialByName(mat);
         if(!matInstance)
         {
            matInstance = materials.getMaterialByName("all");
            if(!matInstance)
            {
               PaperLogger.warning("Required material not found in given materials list. Supported materials are: front, back, right, left, top, bottom & all.");
               return;
            }
         }
         matInstance.registerObject(this);
         if(u == "x" && v == "y" || u == "y" && v == "x")
         {
            w = "z";
         }
         else if(u == "x" && v == "z" || u == "z" && v == "x")
         {
            w = "y";
         }
         else if(u == "z" && v == "y" || u == "y" && v == "z")
         {
            w = "x";
         }
         var rev:Number = reverse ? -1 : 1;
         var gridU:Number = Number(this.segments[u]);
         var gridV:Number = Number(this.segments[v]);
         var gridU1:Number = gridU + 1;
         var gridV1:Number = gridV + 1;
         var vertices:Array = this.geometry.vertices;
         var faces:Array = this.geometry.faces;
         var planeVerts:Array = new Array();
         var textureU:Number = width / 2;
         var textureV:Number = height / 2;
         var incU:Number = width / gridU;
         var incV:Number = height / gridV;
         for(var iu:int = 0; iu < gridU1; iu++)
         {
            for(iv = 0; iv < gridV1; iv++)
            {
               vertex = new Vertex3D();
               vertex[u] = (iu * incU - textureU) * rev;
               vertex[v] = iv * incV - textureV;
               vertex[w] = depth;
               vertices.push(vertex);
               planeVerts.push(vertex);
            }
         }
         for(iu = 0; iu < gridU; iu++)
         {
            for(iv = 0; iv < gridV; iv++)
            {
               a = planeVerts[iu * gridV1 + iv];
               c = planeVerts[iu * gridV1 + (iv + 1)];
               b = planeVerts[(iu + 1) * gridV1 + iv];
               uvA = new NumberUV(iu / gridU,iv / gridV);
               uvC = new NumberUV(iu / gridU,(iv + 1) / gridV);
               uvB = new NumberUV((iu + 1) / gridU,iv / gridV);
               faces.push(new Triangle3D(this,[a,b,c],matInstance,[uvA,uvB,uvC]));
               a = planeVerts[(iu + 1) * gridV1 + (iv + 1)];
               c = planeVerts[(iu + 1) * gridV1 + iv];
               b = planeVerts[iu * gridV1 + (iv + 1)];
               uvA = new NumberUV((iu + 1) / gridU,(iv + 1) / gridV);
               uvC = new NumberUV((iu + 1) / gridU,iv / gridV);
               uvB = new NumberUV(iu / gridU,(iv + 1) / gridV);
               faces.push(new Triangle3D(this,[c,a,b],matInstance,[uvC,uvA,uvB]));
            }
         }
      }
   }
}

