package org.papervision3d.core.proto
{
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import org.papervision3d.core.geom.renderables.Triangle3D;
   import org.papervision3d.core.geom.renderables.Vertex3D;
   import org.papervision3d.core.math.AxisAlignedBoundingBox;
   import org.papervision3d.core.math.BoundingSphere;
   import org.papervision3d.core.math.Matrix3D;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class GeometryObject3D extends EventDispatcher
   {
      
      protected var _boundingSphereDirty:Boolean = true;
      
      public var dirty:Boolean;
      
      protected var _aabbDirty:Boolean = true;
      
      public var _ready:Boolean = false;
      
      protected var _boundingSphere:BoundingSphere;
      
      public var faces:Array;
      
      private var _numInstances:uint = 0;
      
      public var vertices:Array;
      
      protected var _aabb:AxisAlignedBoundingBox;
      
      public function GeometryObject3D()
      {
         super();
         dirty = true;
      }
      
      public function transformVertices(transformation:Matrix3D) : void
      {
         var vertex:Vertex3D = null;
         var vx:Number = NaN;
         var vy:Number = NaN;
         var vz:Number = NaN;
         var tx:Number = NaN;
         var ty:Number = NaN;
         var tz:Number = NaN;
         var m11:Number = transformation.n11;
         var m12:Number = transformation.n12;
         var m13:Number = transformation.n13;
         var m21:Number = transformation.n21;
         var m22:Number = transformation.n22;
         var m23:Number = transformation.n23;
         var m31:Number = transformation.n31;
         var m32:Number = transformation.n32;
         var m33:Number = transformation.n33;
         var m14:Number = transformation.n14;
         var m24:Number = transformation.n24;
         var m34:Number = transformation.n34;
         var i:int = int(vertices.length);
         while(true)
         {
            vertex = vertices[--i];
            if(!vertex)
            {
               break;
            }
            vx = vertex.x;
            vy = vertex.y;
            vz = vertex.z;
            tx = vx * m11 + vy * m12 + vz * m13 + m14;
            ty = vx * m21 + vy * m22 + vz * m23 + m24;
            tz = vx * m31 + vy * m32 + vz * m33 + m34;
            vertex.x = tx;
            vertex.y = ty;
            vertex.z = tz;
         }
      }
      
      public function set ready(b:Boolean) : void
      {
         if(b)
         {
            createVertexNormals();
            this.dirty = false;
         }
         _ready = b;
      }
      
      public function flipFaces() : void
      {
         var f:Triangle3D = null;
         var tmp:Vertex3D = null;
         for each(f in this.faces)
         {
            tmp = f.v0;
            f.v0 = f.v2;
            f.v2 = tmp;
            f.uv = [f.uv2,f.uv1,f.uv0];
            f.createNormal();
         }
         this.ready = true;
      }
      
      private function createVertexNormals() : void
      {
         var face:Triangle3D = null;
         var vertex3D:Vertex3D = null;
         var tempVertices:Dictionary = new Dictionary(true);
         for each(face in faces)
         {
            face.v0.connectedFaces[face] = face;
            face.v1.connectedFaces[face] = face;
            face.v2.connectedFaces[face] = face;
            tempVertices[face.v0] = face.v0;
            tempVertices[face.v1] = face.v1;
            tempVertices[face.v2] = face.v2;
         }
         for each(vertex3D in tempVertices)
         {
            vertex3D.calculateNormal();
         }
      }
      
      public function get boundingSphere() : BoundingSphere
      {
         if(_boundingSphereDirty)
         {
            _boundingSphere = BoundingSphere.getFromVertices(vertices);
            _boundingSphereDirty = false;
         }
         return _boundingSphere;
      }
      
      public function clone(parent:DisplayObject3D = null) : GeometryObject3D
      {
         var i:int = 0;
         var material:MaterialObject3D = null;
         var v:Vertex3D = null;
         var f:Triangle3D = null;
         var v0:Vertex3D = null;
         var v1:Vertex3D = null;
         var v2:Vertex3D = null;
         var materials:Dictionary = new Dictionary(true);
         var verts:Dictionary = new Dictionary(true);
         var geom:GeometryObject3D = new GeometryObject3D();
         geom.vertices = new Array();
         geom.faces = new Array();
         for(i = 0; i < this.vertices.length; i++)
         {
            v = this.vertices[i];
            verts[v] = v.clone();
            geom.vertices.push(verts[v]);
         }
         for(i = 0; i < this.faces.length; i++)
         {
            f = this.faces[i];
            v0 = verts[f.v0];
            v1 = verts[f.v1];
            v2 = verts[f.v2];
            geom.faces.push(new Triangle3D(parent,[v0,v1,v2],f.material,f.uv));
            materials[f.material] = f.material;
         }
         for each(material in materials)
         {
            if(material)
            {
               material.registerObject(parent);
            }
         }
         return geom;
      }
      
      public function get ready() : Boolean
      {
         return _ready;
      }
      
      public function get aabb() : AxisAlignedBoundingBox
      {
         if(_aabbDirty)
         {
            _aabb = AxisAlignedBoundingBox.createFromVertices(vertices);
            _aabbDirty = false;
         }
         return _aabb;
      }
   }
}

