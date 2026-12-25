package org.papervision3d.core.geom
{
   import flash.utils.Dictionary;
   import org.papervision3d.core.culling.ITriangleCuller;
   import org.papervision3d.core.geom.renderables.Triangle3D;
   import org.papervision3d.core.geom.renderables.Triangle3DInstance;
   import org.papervision3d.core.geom.renderables.Vertex3D;
   import org.papervision3d.core.geom.renderables.Vertex3DInstance;
   import org.papervision3d.core.math.NumberUV;
   import org.papervision3d.core.proto.*;
   import org.papervision3d.core.render.command.RenderTriangle;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.core.render.draw.ITriangleDrawer;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class TriangleMesh3D extends Vertices3D
   {
      
      private var _tri:RenderTriangle;
      
      private var _dtStore:Array = new Array();
      
      private var _dtActive:Array = new Array();
      
      public function TriangleMesh3D(material:MaterialObject3D, vertices:Array, faces:Array, name:String = null)
      {
         super(vertices,name);
         this.geometry.faces = faces || new Array();
         this.material = material || MaterialObject3D.DEFAULT;
      }
      
      public function projectTexture(u:String = "x", v:String = "y") : void
      {
         var i:String = null;
         var myFace:Triangle3D = null;
         var myVertices:Array = null;
         var a:Vertex3D = null;
         var b:Vertex3D = null;
         var c:Vertex3D = null;
         var uvA:NumberUV = null;
         var uvB:NumberUV = null;
         var uvC:NumberUV = null;
         var faces:Array = this.geometry.faces;
         var bBox:Object = this.boundingBox();
         var minX:Number = Number(bBox.min[u]);
         var sizeX:Number = Number(bBox.size[u]);
         var minY:Number = Number(bBox.min[v]);
         var sizeY:Number = Number(bBox.size[v]);
         var objectMaterial:MaterialObject3D = this.material;
         for(i in faces)
         {
            myFace = faces[Number(i)];
            myVertices = myFace.vertices;
            a = myVertices[0];
            b = myVertices[1];
            c = myVertices[2];
            uvA = new NumberUV((a[u] - minX) / sizeX,(a[v] - minY) / sizeY);
            uvB = new NumberUV((b[u] - minX) / sizeX,(b[v] - minY) / sizeY);
            uvC = new NumberUV((c[u] - minX) / sizeX,(c[v] - minY) / sizeY);
            myFace.uv = [uvA,uvB,uvC];
         }
      }
      
      public function quarterFaces() : void
      {
         var face:Triangle3D = null;
         var v0:Vertex3D = null;
         var v1:Vertex3D = null;
         var v2:Vertex3D = null;
         var v01:Vertex3D = null;
         var v12:Vertex3D = null;
         var v20:Vertex3D = null;
         var t0:NumberUV = null;
         var t1:NumberUV = null;
         var t2:NumberUV = null;
         var t01:NumberUV = null;
         var t12:NumberUV = null;
         var t20:NumberUV = null;
         var f0:Triangle3D = null;
         var f1:Triangle3D = null;
         var f2:Triangle3D = null;
         var f3:Triangle3D = null;
         var newverts:Array = new Array();
         var newfaces:Array = new Array();
         var faces:Array = this.geometry.faces;
         var i:int = int(faces.length);
         while(true)
         {
            face = faces[--i];
            if(!face)
            {
               break;
            }
            v0 = face.v0;
            v1 = face.v1;
            v2 = face.v2;
            v01 = new Vertex3D((v0.x + v1.x) / 2,(v0.y + v1.y) / 2,(v0.z + v1.z) / 2);
            v12 = new Vertex3D((v1.x + v2.x) / 2,(v1.y + v2.y) / 2,(v1.z + v2.z) / 2);
            v20 = new Vertex3D((v2.x + v0.x) / 2,(v2.y + v0.y) / 2,(v2.z + v0.z) / 2);
            this.geometry.vertices.push(v01,v12,v20);
            t0 = face.uv[0];
            t1 = face.uv[1];
            t2 = face.uv[2];
            t01 = new NumberUV((t0.u + t1.u) / 2,(t0.v + t1.v) / 2);
            t12 = new NumberUV((t1.u + t2.u) / 2,(t1.v + t2.v) / 2);
            t20 = new NumberUV((t2.u + t0.u) / 2,(t2.v + t0.v) / 2);
            f0 = new Triangle3D(this,[v0,v01,v20],face.material,[t0,t01,t20]);
            f1 = new Triangle3D(this,[v01,v1,v12],face.material,[t01,t1,t12]);
            f2 = new Triangle3D(this,[v20,v12,v2],face.material,[t20,t12,t2]);
            f3 = new Triangle3D(this,[v01,v12,v20],face.material,[t01,t12,t20]);
            newfaces.push(f0,f1,f2,f3);
         }
         this.geometry.faces = newfaces;
         this.mergeVertices();
         this.geometry.ready = true;
      }
      
      override public function set material(material:MaterialObject3D) : void
      {
         var triangle:Triangle3D = null;
         super.material = material;
         for each(triangle in geometry.faces)
         {
            triangle.material = material;
         }
      }
      
      public function mergeVertices() : void
      {
         var v:Vertex3D = null;
         var f:Triangle3D = null;
         var vu:Vertex3D = null;
         var uniqueDic:Dictionary = new Dictionary();
         var uniqueList:Array = new Array();
         for each(v in this.geometry.vertices)
         {
            for each(vu in uniqueDic)
            {
               if(v.x == vu.x && v.y == vu.y && v.z == vu.z)
               {
                  uniqueDic[v] = vu;
                  break;
               }
            }
            if(!uniqueDic[v])
            {
               uniqueDic[v] = v;
               uniqueList.push(v);
            }
         }
         this.geometry.vertices = uniqueList;
         for each(f in geometry.faces)
         {
            f.v0 = f.vertices[0] = uniqueDic[f.v0];
            f.v1 = f.vertices[1] = uniqueDic[f.v1];
            f.v2 = f.vertices[2] = uniqueDic[f.v2];
         }
      }
      
      override public function project(parent:DisplayObject3D, renderSessionData:RenderSessionData) : Number
      {
         var f:Triangle3D = null;
         var faces:Array = null;
         var screenZs:Number = NaN;
         var visibleFaces:Number = NaN;
         var triCuller:ITriangleCuller = null;
         var vertex0:Vertex3DInstance = null;
         var vertex1:Vertex3DInstance = null;
         var vertex2:Vertex3DInstance = null;
         var iFace:Triangle3DInstance = null;
         var face:Triangle3D = null;
         var mat:MaterialObject3D = null;
         var rc:RenderTriangle = null;
         _dtStore = [];
         _dtActive = new Array();
         var count:int = int(this.geometry.vertices.length);
         var ps:Array = [];
         if(Boolean(renderSessionData.clipping && this.useClipping) && Boolean(!this.culled) && (renderSessionData.camera.useCulling ? Boolean(cullTest == 0) : Boolean(true)))
         {
            super.projectEmpty(parent,renderSessionData);
            renderSessionData.clipping.setDisplayObject(this,renderSessionData);
            for each(f in this.geometry.faces)
            {
               if(renderSessionData.clipping.testFace(f,this,renderSessionData))
               {
                  renderSessionData.clipping.clipFace(f,this,mat,renderSessionData,ps);
               }
               else
               {
                  ps.push(f);
               }
            }
            super.project(parent,renderSessionData);
            renderSessionData.camera.projectFaces(ps,this,renderSessionData);
         }
         else
         {
            super.project(parent,renderSessionData);
            ps = this.geometry.faces;
         }
         if(!this.culled)
         {
            faces = this.geometry.faces;
            screenZs = 0;
            visibleFaces = 0;
            triCuller = renderSessionData.triangleCuller;
            for each(face in ps)
            {
               mat = face.material ? face.material : material;
               vertex0 = face.v0.vertex3DInstance;
               vertex1 = face.v1.vertex3DInstance;
               vertex2 = face.v2.vertex3DInstance;
               if(triCuller.testFace(face,vertex0,vertex1,vertex2))
               {
                  rc = face.renderCommand;
                  screenZs += rc.screenZ = setScreenZ(meshSort,vertex0,vertex1,vertex2);
                  visibleFaces++;
                  rc.renderer = mat as ITriangleDrawer;
                  rc.v0 = vertex0;
                  rc.v1 = vertex1;
                  rc.v2 = vertex2;
                  rc.uv0 = face.uv0;
                  rc.uv1 = face.uv1;
                  rc.uv2 = face.uv2;
                  if(renderSessionData.quadrantTree)
                  {
                     if(rc.create == null)
                     {
                        rc.create = createRenderTriangle;
                     }
                     rc.update();
                     if(rc.area < 0 && (face.material.doubleSided || face.material.oneSide && face.material.opposite))
                     {
                        rc.area = -rc.area;
                     }
                  }
                  renderSessionData.renderer.addToRenderList(rc);
               }
               else
               {
                  ++renderSessionData.renderStatistics.culledTriangles;
               }
            }
            if(count)
            {
               while(this.geometry.vertices.length > count)
               {
                  this.geometry.vertices.pop();
               }
            }
            return this.screenZ = screenZs / visibleFaces;
         }
         ++renderSessionData.renderStatistics.culledObjects;
         return 0;
      }
      
      public function createRenderTriangle(face:Triangle3D, material:MaterialObject3D, v0:Vertex3DInstance, v1:Vertex3DInstance, v2:Vertex3DInstance, uv0:NumberUV, uv1:NumberUV, uv2:NumberUV) : RenderTriangle
      {
         if(_dtStore.length)
         {
            _dtActive.push(_tri = _dtStore.pop());
         }
         else
         {
            _dtActive.push(_tri = new RenderTriangle(face));
         }
         _tri.instance = this;
         _tri.triangle = face;
         _tri.renderableInstance = face;
         _tri.renderer = material;
         _tri.create = createRenderTriangle;
         _tri.v0 = v0;
         _tri.v1 = v1;
         _tri.v2 = v2;
         _tri.uv0 = uv0;
         _tri.uv1 = uv1;
         _tri.uv2 = uv2;
         _tri.update();
         return _tri;
      }
      
      protected function setScreenZ(meshSort:uint, vertex0:Vertex3DInstance, vertex1:Vertex3DInstance, vertex2:Vertex3DInstance) : Number
      {
         switch(meshSort)
         {
            case DisplayObject3D.MESH_SORT_CENTER:
               return (vertex0.z + vertex1.z + vertex2.z) / 3;
            case DisplayObject3D.MESH_SORT_FAR:
               return Math.max(vertex0.z,vertex1.z,vertex2.z);
            case DisplayObject3D.MESH_SORT_CLOSE:
               return Math.min(vertex0.z,vertex1.z,vertex2.z);
            default:
               return 0;
         }
      }
      
      override public function clone() : DisplayObject3D
      {
         var object:DisplayObject3D = super.clone();
         var mesh:TriangleMesh3D = new TriangleMesh3D(this.material,[],[],object.name);
         if(this.materials)
         {
            mesh.materials = this.materials.clone();
         }
         if(object.geometry)
         {
            mesh.geometry = object.geometry.clone(mesh);
         }
         mesh.copyTransform(this.transform);
         return mesh;
      }
   }
}

