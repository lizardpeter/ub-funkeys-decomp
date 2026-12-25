package org.papervision3d.cameras
{
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   import org.papervision3d.core.culling.FrustumCuller;
   import org.papervision3d.core.geom.renderables.Triangle3D;
   import org.papervision3d.core.geom.renderables.Vertex3D;
   import org.papervision3d.core.geom.renderables.Vertex3DInstance;
   import org.papervision3d.core.math.Matrix3D;
   import org.papervision3d.core.proto.CameraObject3D;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class Camera3D extends CameraObject3D
   {
      
      protected var _focusFix:Matrix3D;
      
      protected var _prevUseProjection:Boolean;
      
      protected var _prevZoom:Number;
      
      protected var _prevOrtho:Boolean;
      
      protected var _prevWidth:Number;
      
      protected var _prevHeight:Number;
      
      protected var _prevFocus:Number;
      
      protected var _prevOrthoProjection:Boolean;
      
      protected var _projection:Matrix3D;
      
      public function Camera3D(fov:Number = 60, near:Number = 10, far:Number = 5000, useCulling:Boolean = false, useProjection:Boolean = false)
      {
         super(near,40);
         this.fov = fov;
         _prevFocus = 0;
         _prevZoom = 0;
         _prevOrtho = false;
         _prevUseProjection = false;
         _useCulling = useCulling;
         _useProjectionMatrix = useProjection;
         _far = far;
         _focusFix = Matrix3D.IDENTITY;
      }
      
      public static function createPerspectiveMatrix(fov:Number, aspect:Number, near:Number, far:Number) : Matrix3D
      {
         var fov2:Number = fov / 2 * (Math.PI / 180);
         var tan:Number = Math.tan(fov2);
         var f:Number = 1 / tan;
         return new Matrix3D([f / aspect,0,0,0,0,f,0,0,0,0,-((near + far) / (near - far)),2 * far * near / (near - far),0,0,1,0]);
      }
      
      public static function createOrthoMatrix(left:Number, right:Number, bottom:Number, top:Number, near:Number, far:Number) : Matrix3D
      {
         var tx:Number = (right + left) / (right - left);
         var ty:Number = (top + bottom) / (top - bottom);
         var tz:Number = (far + near) / (far - near);
         var matrix:Matrix3D = new Matrix3D([2 / (right - left),0,0,tx,0,2 / (top - bottom),0,ty,0,0,-2 / (far - near),tz,0,0,0,1]);
         matrix.calculateMultiply(Matrix3D.scaleMatrix(1,1,-1),matrix);
         return matrix;
      }
      
      public function update(viewport:Rectangle) : void
      {
         if(!viewport)
         {
            throw new Error("Camera3D#update: Invalid viewport rectangle! " + viewport);
         }
         this.viewport = viewport;
         _prevFocus = this.focus;
         _prevZoom = this.zoom;
         _prevWidth = this.viewport.width;
         _prevHeight = this.viewport.height;
         if(_prevOrtho != this.ortho)
         {
            if(this.ortho)
            {
               _prevOrthoProjection = this.useProjectionMatrix;
               this.useProjectionMatrix = true;
            }
            else
            {
               this.useProjectionMatrix = _prevOrthoProjection;
            }
         }
         else if(_prevUseProjection != _useProjectionMatrix)
         {
            this.useProjectionMatrix = this._useProjectionMatrix;
         }
         _prevOrtho = this.ortho;
         _prevUseProjection = _useProjectionMatrix;
         this.useCulling = _useCulling;
      }
      
      override public function set near(value:Number) : void
      {
         if(value > 0)
         {
            this.focus = value;
            this.update(this.viewport);
         }
      }
      
      override public function orbit(pitch:Number, yaw:Number, useDegrees:Boolean = true, target:DisplayObject3D = null) : void
      {
         var distance:Number = NaN;
         target ||= _target;
         target ||= DisplayObject3D.ZERO;
         if(useDegrees)
         {
            pitch *= Math.PI / 180;
            yaw *= Math.PI / 180;
         }
         var dx:Number = target.world.n14 - this.x;
         var dy:Number = target.world.n24 - this.y;
         var dz:Number = target.world.n34 - this.z;
         distance = Math.sqrt(dx * dx + dy * dy + dz * dz);
         var rx:Number = Math.cos(yaw) * Math.sin(pitch);
         var rz:Number = Math.sin(yaw) * Math.sin(pitch);
         var ry:Number = Math.cos(pitch);
         this.x = target.world.n14 + rx * distance;
         this.y = target.world.n24 + ry * distance;
         this.z = target.world.n34 + rz * distance;
         this.lookAt(target);
      }
      
      override public function set useCulling(value:Boolean) : void
      {
         super.useCulling = value;
         if(_useCulling)
         {
            if(!this.culler)
            {
               this.culler = new FrustumCuller();
            }
            FrustumCuller(this.culler).initialize(this.fov,this.viewport.width / this.viewport.height,this.focus / this.zoom,_far);
         }
         else
         {
            this.culler = null;
         }
      }
      
      override public function projectFaces(faces:Array, object:DisplayObject3D, renderSessionData:RenderSessionData) : Number
      {
         var vx:Number = NaN;
         var vy:Number = NaN;
         var vz:Number = NaN;
         var s_x:Number = NaN;
         var s_y:Number = NaN;
         var s_z:Number = NaN;
         var s_w:Number = NaN;
         var vertex:Vertex3D = null;
         var screen:Vertex3DInstance = null;
         var persp:Number = NaN;
         var vertices:Array = null;
         var f:Triangle3D = null;
         var view:Matrix3D = object.view;
         var m11:Number = view.n11;
         var m12:Number = view.n12;
         var m13:Number = view.n13;
         var m21:Number = view.n21;
         var m22:Number = view.n22;
         var m23:Number = view.n23;
         var m31:Number = view.n31;
         var m32:Number = view.n32;
         var m33:Number = view.n33;
         var m41:Number = view.n41;
         var m42:Number = view.n42;
         var m43:Number = view.n43;
         var i:int = 0;
         var focus:Number = renderSessionData.camera.focus;
         var fz:Number = focus * renderSessionData.camera.zoom;
         var vpw:Number = viewport.width / 2;
         var vph:Number = viewport.height / 2;
         var far:Number = renderSessionData.camera.far;
         var fdist:Number = far - focus;
         var time:Number = getTimer();
         for each(f in faces)
         {
            vertices = f.vertices;
            i = int(vertices.length);
            while(true)
            {
               vertex = vertices[--i];
               if(!vertex)
               {
                  break;
               }
               if(vertex.timestamp != time)
               {
                  vertex.timestamp = time;
                  vx = vertex.x;
                  vy = vertex.y;
                  vz = vertex.z;
                  s_z = vx * m31 + vy * m32 + vz * m33 + view.n34;
                  screen = vertex.vertex3DInstance;
                  if(_useProjectionMatrix)
                  {
                     s_w = vx * m41 + vy * m42 + vz * m43 + view.n44;
                     s_z /= s_w;
                     if(screen.visible = s_z > 0 && s_z < 1)
                     {
                        s_x = (vx * m11 + vy * m12 + vz * m13 + view.n14) / s_w;
                        s_y = (vx * m21 + vy * m22 + vz * m23 + view.n24) / s_w;
                        screen.x = s_x * vpw;
                        screen.y = s_y * vph;
                        screen.z = s_z * s_w;
                     }
                  }
                  else if(screen.visible = focus + s_z > 0)
                  {
                     s_x = vx * m11 + vy * m12 + vz * m13 + view.n14;
                     s_y = vx * m21 + vy * m22 + vz * m23 + view.n24;
                     persp = fz / (focus + s_z);
                     screen.x = s_x * persp;
                     screen.y = s_y * persp;
                     screen.z = s_z;
                  }
               }
            }
         }
         return 0;
      }
      
      override public function set orthoScale(value:Number) : void
      {
         super.orthoScale = value;
         this.useProjectionMatrix = this.useProjectionMatrix;
         _prevOrtho = !this.ortho;
         this.update(this.viewport);
      }
      
      override public function set useProjectionMatrix(value:Boolean) : void
      {
         var w:Number = NaN;
         var h:Number = NaN;
         if(value)
         {
            if(this.ortho)
            {
               w = viewport.width / 2;
               h = viewport.height / 2;
               _projection = createOrthoMatrix(-w,w,-h,h,-_far,_far);
               _projection = Matrix3D.multiply(_orthoScaleMatrix,_projection);
            }
            else
            {
               _projection = createPerspectiveMatrix(fov,viewport.width / viewport.height,this.focus,this.far);
            }
         }
         else if(this.ortho)
         {
            value = true;
         }
         super.useProjectionMatrix = value;
      }
      
      override public function transformView(transform:Matrix3D = null) : void
      {
         if(ortho != _prevOrtho || _prevUseProjection != _useProjectionMatrix || focus != _prevFocus || zoom != _prevZoom || viewport.width != _prevWidth || viewport.height != _prevHeight)
         {
            update(viewport);
         }
         if(_target)
         {
            lookAt(_target);
         }
         else if(_transformDirty)
         {
            updateTransform();
         }
         if(_useProjectionMatrix)
         {
            super.transformView();
            this.eye.calculateMultiply4x4(_projection,this.eye);
         }
         else
         {
            _focusFix.copy(this.transform);
            _focusFix.n14 += focus * this.transform.n13;
            _focusFix.n24 += focus * this.transform.n23;
            _focusFix.n34 += focus * this.transform.n33;
            super.transformView(_focusFix);
         }
         if(culler is FrustumCuller)
         {
            FrustumCuller(culler).transform.copy(this.transform);
         }
      }
      
      override public function set far(value:Number) : void
      {
         if(value > this.focus)
         {
            _far = value;
            this.update(this.viewport);
         }
      }
      
      override public function projectVertices(vertices:Array, object:DisplayObject3D, renderSessionData:RenderSessionData) : Number
      {
         var vx:Number = NaN;
         var vy:Number = NaN;
         var vz:Number = NaN;
         var s_x:Number = NaN;
         var s_y:Number = NaN;
         var s_z:Number = NaN;
         var s_w:Number = NaN;
         var vertex:Vertex3D = null;
         var screen:Vertex3DInstance = null;
         var persp:Number = NaN;
         var view:Matrix3D = object.view;
         var m11:Number = view.n11;
         var m12:Number = view.n12;
         var m13:Number = view.n13;
         var m21:Number = view.n21;
         var m22:Number = view.n22;
         var m23:Number = view.n23;
         var m31:Number = view.n31;
         var m32:Number = view.n32;
         var m33:Number = view.n33;
         var m41:Number = view.n41;
         var m42:Number = view.n42;
         var m43:Number = view.n43;
         var i:int = int(vertices.length);
         var focus:Number = renderSessionData.camera.focus;
         var fz:Number = focus * renderSessionData.camera.zoom;
         var vpw:Number = viewport.width / 2;
         var vph:Number = viewport.height / 2;
         var far:Number = renderSessionData.camera.far;
         var fdist:Number = far - focus;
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
            s_z = vx * m31 + vy * m32 + vz * m33 + view.n34;
            screen = vertex.vertex3DInstance;
            if(_useProjectionMatrix)
            {
               s_w = vx * m41 + vy * m42 + vz * m43 + view.n44;
               s_z /= s_w;
               if(screen.visible = s_z > 0 && s_z < 1)
               {
                  s_x = (vx * m11 + vy * m12 + vz * m13 + view.n14) / s_w;
                  s_y = (vx * m21 + vy * m22 + vz * m23 + view.n24) / s_w;
                  screen.x = s_x * vpw;
                  screen.y = s_y * vph;
                  screen.z = s_z * s_w;
               }
            }
            else if(screen.visible = focus + s_z > 0)
            {
               s_x = vx * m11 + vy * m12 + vz * m13 + view.n14;
               s_y = vx * m21 + vy * m22 + vz * m23 + view.n24;
               persp = fz / (focus + s_z);
               screen.x = s_x * persp;
               screen.y = s_y * persp;
               screen.z = s_z;
            }
         }
         return 0;
      }
   }
}

