package org.papervision3d.core.proto
{
   import flash.geom.Rectangle;
   import org.papervision3d.Papervision3D;
   import org.papervision3d.core.culling.IObjectCuller;
   import org.papervision3d.core.log.PaperLogger;
   import org.papervision3d.core.math.Matrix3D;
   import org.papervision3d.core.math.Number3D;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class CameraObject3D extends DisplayObject3D
   {
      
      public static var DEFAULT_POS:Number3D = new Number3D(0,0,-1000);
      
      public static var DEFAULT_UP:Number3D = new Number3D(0,1,0);
      
      public static var DEFAULT_VIEWPORT:Rectangle = new Rectangle(0,0,550,400);
      
      private static var _flipY:Matrix3D = Matrix3D.scaleMatrix(1,-1,1);
      
      protected var _orthoScale:Number = 1;
      
      public var culler:IObjectCuller;
      
      public var sort:Boolean;
      
      public var viewport:Rectangle;
      
      protected var _target:DisplayObject3D;
      
      protected var _orthoScaleMatrix:Matrix3D;
      
      public var eye:Matrix3D;
      
      protected var _ortho:Boolean;
      
      protected var _useCulling:Boolean;
      
      public var zoom:Number;
      
      public var yUP:Boolean;
      
      public var focus:Number;
      
      protected var _useProjectionMatrix:Boolean;
      
      protected var _far:Number;
      
      public function CameraObject3D(focus:Number = 500, zoom:Number = 3)
      {
         super();
         this.x = DEFAULT_POS.x;
         this.y = DEFAULT_POS.y;
         this.z = DEFAULT_POS.z;
         this.zoom = zoom;
         this.focus = focus;
         this.eye = Matrix3D.IDENTITY;
         this.viewport = DEFAULT_VIEWPORT;
         this.sort = true;
         _ortho = false;
         _orthoScaleMatrix = Matrix3D.scaleMatrix(1,1,1);
         if(Papervision3D.useRIGHTHANDED)
         {
            DEFAULT_UP.y = -1;
            this.yUP = false;
            this.lookAt(DisplayObject3D.ZERO);
         }
         else
         {
            this.yUP = true;
         }
      }
      
      public function get target() : DisplayObject3D
      {
         return _target;
      }
      
      public function get useProjectionMatrix() : Boolean
      {
         return _useProjectionMatrix;
      }
      
      public function set fov(degrees:Number) : void
      {
         if(!viewport || viewport.isEmpty())
         {
            PaperLogger.warning("CameraObject3D#viewport not set, can\'t set fov!");
            return;
         }
         var tx:Number = 0;
         var ty:Number = 0;
         var tz:Number = 0;
         if(_target)
         {
            tx = _target.world.n14;
            ty = _target.world.n24;
            tz = _target.world.n34;
         }
         var h:Number = viewport.height / 2;
         var vfov:Number = degrees / 2 * (Math.PI / 180);
         this.focus = h / Math.tan(vfov) / this.zoom;
      }
      
      public function pan(angle:Number) : void
      {
      }
      
      public function get far() : Number
      {
         return _far;
      }
      
      public function set target(object:DisplayObject3D) : void
      {
         _target = object;
      }
      
      public function projectFaces(faces:Array, object:DisplayObject3D, renderSessionData:RenderSessionData) : Number
      {
         return 0;
      }
      
      public function get useCulling() : Boolean
      {
         return _useCulling;
      }
      
      public function set far(value:Number) : void
      {
         if(value > this.focus)
         {
            _far = value;
         }
      }
      
      public function get near() : Number
      {
         return this.focus;
      }
      
      public function transformView(transform:Matrix3D = null) : void
      {
         if(this.yUP)
         {
            eye.calculateMultiply(transform || this.transform,_flipY);
            eye.invert();
         }
         else
         {
            eye.calculateInverse(transform || this.transform);
         }
      }
      
      public function set useProjectionMatrix(value:Boolean) : void
      {
         _useProjectionMatrix = value;
      }
      
      public function tilt(angle:Number) : void
      {
      }
      
      override public function lookAt(targetObject:DisplayObject3D, upAxis:Number3D = null) : void
      {
         if(this.yUP)
         {
            super.lookAt(targetObject,upAxis);
         }
         else
         {
            super.lookAt(targetObject,upAxis || DEFAULT_UP);
         }
      }
      
      public function get ortho() : Boolean
      {
         return _ortho;
      }
      
      public function orbit(pitch:Number, yaw:Number, useDegrees:Boolean = true, target:DisplayObject3D = null) : void
      {
      }
      
      public function get fov() : Number
      {
         if(!viewport || viewport.isEmpty())
         {
            PaperLogger.warning("CameraObject3D#viewport not set, can\'t calculate fov!");
            return NaN;
         }
         var tx:Number = 0;
         var ty:Number = 0;
         var tz:Number = 0;
         if(_target)
         {
            tx = _target.world.n14;
            ty = _target.world.n24;
            tz = _target.world.n34;
         }
         var vx:Number = this.x - tx;
         var vy:Number = this.y - ty;
         var vz:Number = this.z - tz;
         var f:Number = this.focus;
         var z:Number = this.zoom;
         var d:Number = Math.sqrt(vx * vx + vy * vy + vz * vz) + f;
         var h:Number = viewport.height / 2;
         var r:Number = 180 / Math.PI;
         return Math.atan(d / f / z * h / d) * r * 2;
      }
      
      public function set near(value:Number) : void
      {
         if(value > 0)
         {
            this.focus = value;
         }
      }
      
      public function set useCulling(value:Boolean) : void
      {
         _useCulling = value;
      }
      
      public function set orthoScale(value:Number) : void
      {
         _orthoScale = value > 0 ? value : 0.0001;
         _orthoScaleMatrix.n11 = _orthoScale;
         _orthoScaleMatrix.n22 = _orthoScale;
         _orthoScaleMatrix.n33 = _orthoScale;
      }
      
      public function unproject(mX:Number, mY:Number) : Number3D
      {
         var persp:Number = focus * zoom / focus;
         var vector:Number3D = new Number3D(mX / persp,-mY / persp,focus);
         Matrix3D.multiplyVector3x3(transform,vector);
         return vector;
      }
      
      public function set ortho(value:Boolean) : void
      {
         _ortho = value;
      }
      
      public function projectVertices(vertices:Array, object:DisplayObject3D, renderSessionData:RenderSessionData) : Number
      {
         return 0;
      }
      
      public function get orthoScale() : Number
      {
         return _orthoScale;
      }
   }
}

