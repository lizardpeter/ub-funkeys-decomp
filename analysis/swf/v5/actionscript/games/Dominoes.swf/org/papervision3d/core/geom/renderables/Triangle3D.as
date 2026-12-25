package org.papervision3d.core.geom.renderables
{
   import org.papervision3d.core.math.Number3D;
   import org.papervision3d.core.math.NumberUV;
   import org.papervision3d.core.proto.*;
   import org.papervision3d.core.render.command.IRenderListItem;
   import org.papervision3d.core.render.command.RenderTriangle;
   import org.papervision3d.materials.BitmapMaterial;
   import org.papervision3d.materials.special.CompositeMaterial;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class Triangle3D extends AbstractRenderable implements IRenderable
   {
      
      private static var _totalFaces:Number = 0;
      
      public var _uvArray:Array;
      
      public var renderCommand:RenderTriangle;
      
      public var id:Number;
      
      public var material:MaterialObject3D;
      
      public var faceNormal:Number3D;
      
      public var screenZ:Number;
      
      public var uv0:NumberUV;
      
      public var uv1:NumberUV;
      
      public var _materialName:String;
      
      public var visible:Boolean;
      
      public var uv2:NumberUV;
      
      public var vertices:Array;
      
      public var v0:Vertex3D;
      
      public var v1:Vertex3D;
      
      public var v2:Vertex3D;
      
      public function Triangle3D(do3dInstance:DisplayObject3D, vertices:Array, material:MaterialObject3D = null, uv:Array = null)
      {
         super();
         this.instance = do3dInstance;
         faceNormal = new Number3D();
         if(Boolean(vertices) && vertices.length == 3)
         {
            this.vertices = vertices;
            v0 = vertices[0];
            v1 = vertices[1];
            v2 = vertices[2];
            createNormal();
         }
         else
         {
            vertices = new Array();
            v0 = vertices[0] = new Vertex3D();
            v1 = vertices[1] = new Vertex3D();
            v2 = vertices[2] = new Vertex3D();
         }
         this.material = material;
         this.uv = uv;
         this.id = _totalFaces++;
         this.renderCommand = new RenderTriangle(this);
      }
      
      public function set uv(uvs:Array) : void
      {
         if(Boolean(uvs) && uvs.length == 3)
         {
            uv0 = NumberUV(uvs[0]);
            uv1 = NumberUV(uvs[1]);
            uv2 = NumberUV(uvs[2]);
         }
         _uvArray = uvs;
      }
      
      public function createNormal() : void
      {
         var vn0:Number3D = v0.getPosition();
         var vn1:Number3D = v1.getPosition();
         var vn2:Number3D = v2.getPosition();
         vn1.minusEq(vn0);
         vn2.minusEq(vn0);
         faceNormal = Number3D.cross(vn1,vn2,faceNormal);
         faceNormal.normalize();
      }
      
      override public function getRenderListItem() : IRenderListItem
      {
         return renderCommand;
      }
      
      public function reset(object:DisplayObject3D, vertices:Array, material:MaterialObject3D, uv:Array) : void
      {
         var mat:MaterialObject3D = null;
         this.instance = object;
         this.renderCommand.instance = object;
         this.renderCommand.renderer = material;
         this.vertices = vertices;
         updateVertices();
         this.material = material;
         this.uv = uv;
         if(material is BitmapMaterial)
         {
            BitmapMaterial(material).uvMatrices[this.renderCommand] = null;
         }
         if(material is CompositeMaterial)
         {
            for each(mat in CompositeMaterial(material).materials)
            {
               if(mat is BitmapMaterial)
               {
                  BitmapMaterial(mat).uvMatrices[this.renderCommand] = null;
               }
            }
         }
      }
      
      public function get uv() : Array
      {
         return _uvArray;
      }
      
      public function updateVertices() : void
      {
         v0 = vertices[0];
         v1 = vertices[1];
         v2 = vertices[2];
      }
   }
}

