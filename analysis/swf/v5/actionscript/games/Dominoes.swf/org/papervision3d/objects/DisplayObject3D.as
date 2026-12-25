package org.papervision3d.objects
{
   import org.papervision3d.Papervision3D;
   import org.papervision3d.core.data.UserData;
   import org.papervision3d.core.geom.renderables.Triangle3D;
   import org.papervision3d.core.log.PaperLogger;
   import org.papervision3d.core.material.AbstractLightShadeMaterial;
   import org.papervision3d.core.math.Matrix3D;
   import org.papervision3d.core.math.Number3D;
   import org.papervision3d.core.math.Quaternion;
   import org.papervision3d.core.proto.CameraObject3D;
   import org.papervision3d.core.proto.DisplayObjectContainer3D;
   import org.papervision3d.core.proto.GeometryObject3D;
   import org.papervision3d.core.proto.MaterialObject3D;
   import org.papervision3d.core.proto.SceneObject3D;
   import org.papervision3d.core.render.data.RenderSessionData;
   import org.papervision3d.materials.shaders.ShadedMaterial;
   import org.papervision3d.materials.utils.MaterialsList;
   import org.papervision3d.view.Viewport3D;
   import org.papervision3d.view.layer.ViewportLayer;
   
   public class DisplayObject3D extends DisplayObjectContainer3D
   {
      
      public static var faceLevelMode:Boolean;
      
      public static const MESH_SORT_CENTER:uint = 1;
      
      public static const MESH_SORT_FAR:uint = 2;
      
      public static const MESH_SORT_CLOSE:uint = 3;
      
      public static var sortedArray:Array = new Array();
      
      private static const FORWARD:Number3D = new Number3D(0,0,1);
      
      private static const BACKWARD:Number3D = new Number3D(0,0,-1);
      
      private static const LEFT:Number3D = new Number3D(-1,0,0);
      
      private static const RIGHT:Number3D = new Number3D(1,0,0);
      
      private static const UP:Number3D = new Number3D(0,1,0);
      
      private static const DOWN:Number3D = new Number3D(0,-1,0);
      
      private static var _tempMatrix:Matrix3D = Matrix3D.IDENTITY;
      
      private static var _tempQuat:Quaternion = new Quaternion();
      
      private static var _newID:int = 0;
      
      private static var toDEGREES:Number = 180 / Math.PI;
      
      private static var toRADIANS:Number = Math.PI / 180;
      
      private static var entry_count:uint = 0;
      
      public var extra:Object;
      
      public var frustumTestMethod:int = 0;
      
      private var _rot:Quaternion = new Quaternion();
      
      public var id:int;
      
      private var _rotationY:Number;
      
      private var _rotationZ:Number;
      
      public var cullTest:Number = 0;
      
      private var _lookatTarget:Number3D = Number3D.ZERO;
      
      public var materials:MaterialsList;
      
      public var meshSort:uint = 1;
      
      private var _rotationX:Number;
      
      private var _qYaw:Quaternion = new Quaternion();
      
      private var _xAxis:Number3D = Number3D.ZERO;
      
      private var _zAxis:Number3D = Number3D.ZERO;
      
      private var _scaleDirty:Boolean = false;
      
      private var _autoCalcScreenCoords:Boolean = false;
      
      private var _tempScale:Number3D;
      
      private var _numClones:uint = 0;
      
      public var alpha:Number = 1;
      
      public var useClipping:Boolean = true;
      
      public var screen:Number3D = new Number3D();
      
      private var _scaleX:Number;
      
      private var _scaleY:Number;
      
      private var _scaleZ:Number;
      
      public var geometry:GeometryObject3D;
      
      private var _qPitch:Quaternion = new Quaternion();
      
      public var visible:Boolean;
      
      protected var _userData:UserData;
      
      public var screenZ:Number;
      
      public var container:ViewportLayer;
      
      protected var _useOwnContainer:Boolean = false;
      
      public var transform:Matrix3D;
      
      private var _material:MaterialObject3D;
      
      private var _position:Number3D = Number3D.ZERO;
      
      public var name:String;
      
      protected var _scene:SceneObject3D = null;
      
      private var _qRoll:Quaternion = new Quaternion();
      
      private var _localRotationZ:Number = 0;
      
      public var culled:Boolean;
      
      public var world:Matrix3D;
      
      public var blendMode:String = "normal";
      
      private var _localRotationX:Number = 0;
      
      private var _localRotationY:Number = 0;
      
      public var view:Matrix3D;
      
      public var parent:DisplayObjectContainer3D;
      
      public var faces:Array = new Array();
      
      private var _yAxis:Number3D = Number3D.ZERO;
      
      public var flipLightDirection:Boolean = false;
      
      private var _rotation:Number3D = Number3D.ZERO;
      
      protected var _transformDirty:Boolean = false;
      
      protected var _sorted:Array;
      
      private var _rotationDirty:Boolean = false;
      
      public var parentContainer:DisplayObject3D;
      
      public var testQuad:Boolean = true;
      
      public var filters:Array = [];
      
      public function DisplayObject3D(name:String = null, geometry:GeometryObject3D = null)
      {
         super();
         if(name != null)
         {
            PaperLogger.info("DisplayObject3D: " + name);
         }
         this.culled = false;
         this.transform = Matrix3D.IDENTITY;
         this.world = Matrix3D.IDENTITY;
         this.view = Matrix3D.IDENTITY;
         this.x = 0;
         this.y = 0;
         this.z = 0;
         rotationX = 0;
         rotationY = 0;
         rotationZ = 0;
         _localRotationX = _localRotationY = _localRotationZ = 0;
         var scaleDefault:Number = Papervision3D.usePERCENT ? 100 : 1;
         scaleX = scaleDefault;
         scaleY = scaleDefault;
         scaleZ = scaleDefault;
         _tempScale = new Number3D();
         this.visible = true;
         this.id = _newID++;
         this.name = name || String(this.id);
         _numClones = 0;
         if(geometry)
         {
            addGeometry(geometry);
         }
      }
      
      public static function get ZERO() : DisplayObject3D
      {
         return new DisplayObject3D();
      }
      
      public function set localRotationX(angle:Number) : void
      {
         angle = Papervision3D.useDEGREES ? angle * toRADIANS : angle;
         if(this._transformDirty)
         {
            updateTransform();
         }
         _qPitch.setFromAxisAngle(transform.n11,transform.n21,transform.n31,_localRotationX - angle);
         this.transform.calculateMultiply3x3(_qPitch.matrix,transform);
         _localRotationX = angle;
         _rotationDirty = true;
      }
      
      public function set y(value:Number) : void
      {
         this.transform.n24 = value;
      }
      
      public function set z(value:Number) : void
      {
         this.transform.n34 = value;
      }
      
      override public function addChild(child:DisplayObject3D, name:String = null) : DisplayObject3D
      {
         child = super.addChild(child,name);
         if(child.scene == null)
         {
            child.scene = scene;
         }
         if(this.useOwnContainer)
         {
            child.parentContainer = this;
         }
         return child;
      }
      
      public function setChildMaterialByName(childName:String, material:MaterialObject3D) : void
      {
         setChildMaterial(getChildByName(childName,true),material);
      }
      
      public function moveDown(distance:Number) : void
      {
         translate(distance,DOWN);
      }
      
      public function project(parent:DisplayObject3D, renderSessionData:RenderSessionData) : Number
      {
         var child:DisplayObject3D = null;
         if(this._transformDirty)
         {
            updateTransform();
         }
         this.world.calculateMultiply(parent.world,this.transform);
         if(renderSessionData.camera.culler)
         {
            if(this === renderSessionData.camera)
            {
               this.culled = true;
            }
            else
            {
               this.culled = renderSessionData.camera.culler.testObject(this) < 0;
            }
            if(this.culled)
            {
               ++renderSessionData.renderStatistics.culledObjects;
               return 0;
            }
         }
         else
         {
            this.culled = false;
         }
         if(parent !== renderSessionData.camera)
         {
            if(renderSessionData.camera.useProjectionMatrix)
            {
               this.view.calculateMultiply4x4(parent.view,this.transform);
            }
            else
            {
               this.view.calculateMultiply(parent.view,this.transform);
            }
         }
         else if(renderSessionData.camera.useProjectionMatrix)
         {
            this.view.calculateMultiply4x4(renderSessionData.camera.eye,this.transform);
         }
         else
         {
            this.view.calculateMultiply(renderSessionData.camera.eye,this.transform);
         }
         if(_autoCalcScreenCoords)
         {
            calculateScreenCoords(renderSessionData.camera);
         }
         var screenZs:Number = 0;
         var children:Number = 0;
         for each(child in this._childrenByName)
         {
            if(child.visible)
            {
               screenZs += child.project(this,renderSessionData);
               children++;
            }
         }
         return this.screenZ = screenZs / children;
      }
      
      public function set scene(p_scene:SceneObject3D) : void
      {
         var child:DisplayObject3D = null;
         _scene = p_scene;
         for each(child in this._childrenByName)
         {
            if(child.scene == null)
            {
               child.scene = _scene;
            }
         }
      }
      
      public function setChildMaterial(child:DisplayObject3D, material:MaterialObject3D, existingMaterial:MaterialObject3D = null) : void
      {
         var triangle:Triangle3D = null;
         if(!child)
         {
            return;
         }
         if(!existingMaterial || child.material === existingMaterial)
         {
            child.material = material;
         }
         if(Boolean(child.geometry) && Boolean(child.geometry.faces))
         {
            for each(triangle in child.geometry.faces)
            {
               if(!existingMaterial || triangle.material === existingMaterial)
               {
                  triangle.material = material;
               }
            }
         }
      }
      
      public function get userData() : UserData
      {
         return _userData;
      }
      
      public function get material() : MaterialObject3D
      {
         return _material;
      }
      
      public function set userData(userData:UserData) : void
      {
         _userData = userData;
      }
      
      public function set rotationX(rot:Number) : void
      {
         this._rotationX = Papervision3D.useDEGREES ? rot * toRADIANS : rot;
         this._transformDirty = true;
      }
      
      public function calculateScreenCoords(camera:CameraObject3D) : void
      {
         var vx:Number = NaN;
         var vy:Number = NaN;
         var vz:Number = NaN;
         var w:Number = NaN;
         var vpw:Number = NaN;
         var vph:Number = NaN;
         var persp:Number = NaN;
         if(camera.useProjectionMatrix)
         {
            vx = 0;
            vy = 0;
            vz = 0;
            w = vx * view.n41 + vy * view.n42 + vz * view.n43 + view.n44;
            vpw = camera.viewport.width / 2;
            vph = camera.viewport.height / 2;
            screen.x = (vx * view.n11 + vy * view.n12 + vz * view.n13 + view.n14) / w;
            screen.y = (vx * view.n21 + vy * view.n22 + vz * view.n23 + view.n24) / w;
            screen.z = vx * view.n31 + vy * view.n32 + vz * view.n33 + view.n34;
            screen.x *= vpw;
            screen.y *= vph;
         }
         else
         {
            persp = camera.focus * camera.zoom / (camera.focus + view.n34);
            screen.x = view.n14 * persp;
            screen.y = view.n24 * persp;
            screen.z = view.n34;
         }
      }
      
      public function lookAt(targetObject:DisplayObject3D, upAxis:Number3D = null) : void
      {
         var parent:DisplayObject3D = null;
         var look:Matrix3D = null;
         if(this is CameraObject3D)
         {
            _position.reset(this.x,this.y,this.z);
         }
         else
         {
            parent = this.parent as DisplayObject3D;
            if(parent)
            {
               world.calculateMultiply(parent.world,transform);
            }
            else
            {
               world.copy(transform);
            }
            _position.reset(world.n14,world.n24,world.n34);
         }
         if(targetObject is CameraObject3D)
         {
            _lookatTarget.reset(targetObject.x,targetObject.y,targetObject.z);
         }
         else
         {
            parent = targetObject.parent as DisplayObject3D;
            if(parent)
            {
               targetObject.world.calculateMultiply(parent.world,targetObject.transform);
            }
            else
            {
               targetObject.world.copy(targetObject.transform);
            }
            _lookatTarget.reset(targetObject.world.n14,targetObject.world.n24,targetObject.world.n34);
         }
         _zAxis.copyFrom(_lookatTarget);
         _zAxis.minusEq(_position);
         _zAxis.normalize();
         if(_zAxis.modulo > 0.1)
         {
            _xAxis = Number3D.cross(_zAxis,upAxis || UP,_xAxis);
            _xAxis.normalize();
            _yAxis = Number3D.cross(_zAxis,_xAxis,_yAxis);
            _yAxis.normalize();
            look = this.transform;
            look.n11 = _xAxis.x * _scaleX;
            look.n21 = _xAxis.y * _scaleX;
            look.n31 = _xAxis.z * _scaleX;
            look.n12 = -_yAxis.x * _scaleY;
            look.n22 = -_yAxis.y * _scaleY;
            look.n32 = -_yAxis.z * _scaleY;
            look.n13 = _zAxis.x * _scaleZ;
            look.n23 = _zAxis.y * _scaleZ;
            look.n33 = _zAxis.z * _scaleZ;
            _localRotationX = _localRotationY = _localRotationZ = 0;
            this._transformDirty = false;
            this._rotationDirty = true;
         }
         else
         {
            PaperLogger.error("lookAt error");
         }
      }
      
      public function set rotationZ(rot:Number) : void
      {
         this._rotationZ = Papervision3D.useDEGREES ? rot * toRADIANS : rot;
         this._transformDirty = true;
      }
      
      public function pitch(angle:Number) : void
      {
         angle = Papervision3D.useDEGREES ? angle * toRADIANS : angle;
         if(this._transformDirty)
         {
            updateTransform();
         }
         _qPitch.setFromAxisAngle(transform.n11,transform.n21,transform.n31,angle);
         this.transform.calculateMultiply3x3(_qPitch.matrix,transform);
         _localRotationX += angle;
         _rotationDirty = true;
      }
      
      public function set rotationY(rot:Number) : void
      {
         this._rotationY = Papervision3D.useDEGREES ? rot * toRADIANS : rot;
         this._transformDirty = true;
      }
      
      public function get position() : Number3D
      {
         _position.reset(this.x,this.y,this.z);
         return _position;
      }
      
      public function get sceneX() : Number
      {
         return this.world.n14;
      }
      
      public function get scaleX() : Number
      {
         if(Papervision3D.usePERCENT)
         {
            return this._scaleX * 100;
         }
         return this._scaleX;
      }
      
      public function get scaleY() : Number
      {
         if(Papervision3D.usePERCENT)
         {
            return this._scaleY * 100;
         }
         return this._scaleY;
      }
      
      public function get scaleZ() : Number
      {
         if(Papervision3D.usePERCENT)
         {
            return this._scaleZ * 100;
         }
         return this._scaleZ;
      }
      
      public function get scale() : Number
      {
         if(this._scaleX == this._scaleY && this._scaleX == this._scaleZ)
         {
            if(Papervision3D.usePERCENT)
            {
               return this._scaleX * 100;
            }
            return this._scaleX;
         }
         return NaN;
      }
      
      public function set position(n:Number3D) : void
      {
         this.x = n.x;
         this.y = n.y;
         this.z = n.z;
      }
      
      public function moveUp(distance:Number) : void
      {
         translate(distance,UP);
      }
      
      public function get sceneZ() : Number
      {
         return this.world.n34;
      }
      
      public function get sceneY() : Number
      {
         return this.world.n24;
      }
      
      public function distanceTo(obj:DisplayObject3D) : Number
      {
         var x:Number = this.x - obj.x;
         var y:Number = this.y - obj.y;
         var z:Number = this.z - obj.z;
         return Math.sqrt(x * x + y * y + z * z);
      }
      
      public function addGeometry(geometry:GeometryObject3D = null) : void
      {
         if(geometry)
         {
            this.geometry = geometry;
         }
      }
      
      protected function setParentContainer(parent:DisplayObject3D, assign:Boolean = true) : void
      {
         var do3d:DisplayObject3D = null;
         if(assign && parent != this)
         {
            parentContainer = parent;
         }
         for each(do3d in children)
         {
            do3d.setParentContainer(parent,assign);
         }
      }
      
      private function updateMaterials(do3d:DisplayObject3D, existingMaterial:MaterialObject3D, newMaterial:MaterialObject3D) : void
      {
         var child:DisplayObject3D = null;
         var triangle:Triangle3D = null;
         existingMaterial.unregisterObject(do3d);
         if(newMaterial is AbstractLightShadeMaterial || newMaterial is ShadedMaterial)
         {
            newMaterial.registerObject(do3d);
         }
         if(do3d.material === existingMaterial)
         {
            do3d.material = newMaterial;
         }
         if(Boolean(do3d.geometry) && Boolean(do3d.geometry.faces) && Boolean(do3d.geometry.faces.length))
         {
            for each(triangle in do3d.geometry.faces)
            {
               if(triangle.material === existingMaterial)
               {
                  triangle.material = newMaterial;
               }
            }
         }
         for each(child in do3d.children)
         {
            updateMaterials(child,existingMaterial,newMaterial);
         }
      }
      
      public function clone() : DisplayObject3D
      {
         var child:DisplayObject3D = null;
         var name:String = this.name + "_" + _numClones++;
         var object:DisplayObject3D = new DisplayObject3D(name);
         if(this.material)
         {
            object.material = this.material;
         }
         if(this.materials)
         {
            object.materials = this.materials.clone();
         }
         if(this.geometry)
         {
            object.geometry = this.geometry.clone(object);
            object.geometry.ready = true;
         }
         object.copyTransform(this.transform);
         for each(child in this.children)
         {
            object.addChild(child.clone());
         }
         return object;
      }
      
      public function set material(material:MaterialObject3D) : void
      {
         if(_material)
         {
            _material.unregisterObject(this);
         }
         _material = material;
         if(_material)
         {
            _material.registerObject(this);
         }
      }
      
      private function updateRotation() : void
      {
         _tempScale.x = Papervision3D.usePERCENT ? _scaleX * 100 : _scaleX;
         _tempScale.y = Papervision3D.usePERCENT ? _scaleY * 100 : _scaleY;
         _tempScale.z = Papervision3D.usePERCENT ? _scaleZ * 100 : _scaleZ;
         _rotation = Matrix3D.matrix2euler(this.transform,_rotation,_tempScale);
         this._rotationX = _rotation.x * toRADIANS;
         this._rotationY = _rotation.y * toRADIANS;
         this._rotationZ = _rotation.z * toRADIANS;
         this._rotationDirty = false;
      }
      
      public function hitTestObject(obj:DisplayObject3D, multiplier:Number = 1) : Boolean
      {
         var dx:Number = this.x - obj.x;
         var dy:Number = this.y - obj.y;
         var dz:Number = this.z - obj.z;
         var d2:Number = dx * dx + dy * dy + dz * dz;
         var sA:Number = this.geometry ? this.geometry.boundingSphere.maxDistance : 0;
         var sB:Number = obj.geometry ? obj.geometry.boundingSphere.maxDistance : 0;
         sA *= multiplier;
         return sA + sB > d2;
      }
      
      public function translate(distance:Number, axis:Number3D) : void
      {
         var vector:Number3D = axis.clone();
         if(this._transformDirty)
         {
            updateTransform();
         }
         Matrix3D.rotateAxis(transform,vector);
         this.x += distance * vector.x;
         this.y += distance * vector.y;
         this.z += distance * vector.z;
      }
      
      public function get localRotationZ() : Number
      {
         return Papervision3D.useDEGREES ? _localRotationZ * toDEGREES : _localRotationZ;
      }
      
      public function get localRotationY() : Number
      {
         return Papervision3D.useDEGREES ? _localRotationY * toDEGREES : _localRotationY;
      }
      
      public function get z() : Number
      {
         return this.transform.n34;
      }
      
      public function get localRotationX() : Number
      {
         return Papervision3D.useDEGREES ? _localRotationX * toDEGREES : _localRotationX;
      }
      
      public function get x() : Number
      {
         return this.transform.n14;
      }
      
      public function get y() : Number
      {
         return this.transform.n24;
      }
      
      public function moveLeft(distance:Number) : void
      {
         translate(distance,LEFT);
      }
      
      public function replaceMaterialByName(material:MaterialObject3D, name:String) : void
      {
         if(!this.materials)
         {
            return;
         }
         var existingMaterial:MaterialObject3D = this.materials.getMaterialByName(name);
         if(!existingMaterial)
         {
            return;
         }
         if(this.material === existingMaterial)
         {
            this.material = material;
         }
         existingMaterial = this.materials.removeMaterial(existingMaterial);
         material = this.materials.addMaterial(material,name);
         updateMaterials(this,existingMaterial,material);
      }
      
      public function get scene() : SceneObject3D
      {
         return _scene;
      }
      
      public function set useOwnContainer(value:Boolean) : void
      {
         _useOwnContainer = value;
         setParentContainer(this,true);
      }
      
      public function getMaterialByName(name:String) : MaterialObject3D
      {
         var child:DisplayObject3D = null;
         var material:MaterialObject3D = this.materials ? this.materials.getMaterialByName(name) : null;
         if(material)
         {
            return material;
         }
         for each(child in this._childrenByName)
         {
            material = child.getMaterialByName(name);
            if(material)
            {
               return material;
            }
         }
         return null;
      }
      
      public function copyTransform(reference:*) : void
      {
         var do3d:DisplayObject3D = null;
         if(reference is DisplayObject3D)
         {
            do3d = DisplayObject3D(reference);
            if(do3d._transformDirty)
            {
               do3d.updateTransform();
            }
         }
         var trans:Matrix3D = this.transform;
         var matrix:Matrix3D = reference is DisplayObject3D ? reference.transform : reference;
         trans.n11 = matrix.n11;
         trans.n12 = matrix.n12;
         trans.n13 = matrix.n13;
         trans.n14 = matrix.n14;
         trans.n21 = matrix.n21;
         trans.n22 = matrix.n22;
         trans.n23 = matrix.n23;
         trans.n24 = matrix.n24;
         trans.n31 = matrix.n31;
         trans.n32 = matrix.n32;
         trans.n33 = matrix.n33;
         trans.n34 = matrix.n34;
         this._transformDirty = false;
         this._rotationDirty = true;
      }
      
      public function get rotationY() : Number
      {
         if(this._rotationDirty)
         {
            updateRotation();
         }
         return Papervision3D.useDEGREES ? this._rotationY * toDEGREES : this._rotationY;
      }
      
      public function get rotationZ() : Number
      {
         if(this._rotationDirty)
         {
            updateRotation();
         }
         return Papervision3D.useDEGREES ? this._rotationZ * toDEGREES : this._rotationZ;
      }
      
      public function set scaleY(scale:Number) : void
      {
         if(this._rotationDirty)
         {
            updateRotation();
         }
         if(Papervision3D.usePERCENT)
         {
            this._scaleY = scale / 100;
         }
         else
         {
            this._scaleY = scale;
         }
         this._transformDirty = true;
      }
      
      public function roll(angle:Number) : void
      {
         angle = Papervision3D.useDEGREES ? angle * toRADIANS : angle;
         if(_transformDirty)
         {
            updateTransform();
         }
         _qRoll.setFromAxisAngle(transform.n13,transform.n23,transform.n33,angle);
         transform.calculateMultiply3x3(_qRoll.matrix,transform);
         _localRotationZ += angle;
         _rotationDirty = true;
      }
      
      public function set scaleZ(scale:Number) : void
      {
         if(this._rotationDirty)
         {
            updateRotation();
         }
         if(Papervision3D.usePERCENT)
         {
            this._scaleZ = scale / 100;
         }
         else
         {
            this._scaleZ = scale;
         }
         this._transformDirty = true;
      }
      
      public function get rotationX() : Number
      {
         if(this._rotationDirty)
         {
            updateRotation();
         }
         return Papervision3D.useDEGREES ? this._rotationX * toDEGREES : this._rotationX;
      }
      
      public function set scale(scale:Number) : void
      {
         if(this._rotationDirty)
         {
            updateRotation();
         }
         if(Papervision3D.usePERCENT)
         {
            scale /= 100;
         }
         this._scaleX = this._scaleY = this._scaleZ = scale;
         this._transformDirty = true;
      }
      
      public function get autoCalcScreenCoords() : Boolean
      {
         return _autoCalcScreenCoords;
      }
      
      public function yaw(angle:Number) : void
      {
         angle = Papervision3D.useDEGREES ? angle * toRADIANS : angle;
         if(_transformDirty)
         {
            updateTransform();
         }
         _qYaw.setFromAxisAngle(transform.n12,transform.n22,transform.n32,angle);
         transform.calculateMultiply3x3(_qYaw.matrix,transform);
         _localRotationY += angle;
         _rotationDirty = true;
      }
      
      public function set scaleX(scale:Number) : void
      {
         if(this._rotationDirty)
         {
            updateRotation();
         }
         if(Papervision3D.usePERCENT)
         {
            this._scaleX = scale / 100;
         }
         else
         {
            this._scaleX = scale;
         }
         this._transformDirty = true;
      }
      
      public function createViewportLayer(viewport:Viewport3D, recurse:Boolean = true) : ViewportLayer
      {
         var layer:ViewportLayer = viewport.getChildLayer(this,true);
         if(recurse)
         {
            addChildrenToLayer(this,layer);
         }
         return layer;
      }
      
      override public function toString() : String
      {
         return this.name + ": x:" + Math.round(this.x) + " y:" + Math.round(this.y) + " z:" + Math.round(this.z);
      }
      
      public function moveForward(distance:Number) : void
      {
         translate(distance,FORWARD);
      }
      
      public function addChildrenToLayer(do3d:DisplayObject3D, layer:ViewportLayer) : void
      {
         var obj:DisplayObject3D = null;
         for each(obj in do3d.children)
         {
            layer.addDisplayObject3D(obj);
            obj.addChildrenToLayer(obj,layer);
         }
      }
      
      public function copyPosition(reference:*) : void
      {
         var trans:Matrix3D = this.transform;
         var matrix:Matrix3D = reference is DisplayObject3D ? reference.transform : reference;
         trans.n14 = matrix.n14;
         trans.n24 = matrix.n24;
         trans.n34 = matrix.n34;
      }
      
      public function get useOwnContainer() : Boolean
      {
         return _useOwnContainer;
      }
      
      public function updateTransform() : void
      {
         _rot.setFromEuler(_rotationY,_rotationZ,_rotationX);
         this.transform.copy3x3(_rot.matrix);
         _tempMatrix.reset();
         _tempMatrix.n11 = this._scaleX;
         _tempMatrix.n22 = this._scaleY;
         _tempMatrix.n33 = this._scaleZ;
         this.transform.calculateMultiply(this.transform,_tempMatrix);
         _transformDirty = false;
      }
      
      public function hitTestPoint(x:Number, y:Number, z:Number) : Boolean
      {
         var dx:Number = this.x - x;
         var dy:Number = this.y - y;
         var dz:Number = this.z - z;
         var d2:Number = dx * dx + dy * dy + dz * dz;
         var sA:Number = this.geometry ? this.geometry.boundingSphere.maxDistance : 0;
         return sA > d2;
      }
      
      public function moveBackward(distance:Number) : void
      {
         translate(distance,BACKWARD);
      }
      
      public function set localRotationY(angle:Number) : void
      {
         angle = Papervision3D.useDEGREES ? angle * toRADIANS : angle;
         if(_transformDirty)
         {
            updateTransform();
         }
         _qYaw.setFromAxisAngle(transform.n12,transform.n22,transform.n32,_localRotationY - angle);
         transform.calculateMultiply3x3(_qYaw.matrix,transform);
         _localRotationY = angle;
         _rotationDirty = true;
      }
      
      public function set localRotationZ(angle:Number) : void
      {
         angle = Papervision3D.useDEGREES ? angle * toRADIANS : angle;
         if(_transformDirty)
         {
            updateTransform();
         }
         _qRoll.setFromAxisAngle(transform.n13,transform.n23,transform.n33,_localRotationZ - angle);
         transform.calculateMultiply3x3(_qRoll.matrix,transform);
         _localRotationZ = angle;
         _rotationDirty = true;
      }
      
      public function moveRight(distance:Number) : void
      {
         translate(distance,RIGHT);
      }
      
      public function set x(value:Number) : void
      {
         this.transform.n14 = value;
      }
      
      public function materialsList() : String
      {
         var name:String = null;
         var child:DisplayObject3D = null;
         var list:String = "";
         for(name in this.materials)
         {
            list += name + "\n";
         }
         for each(child in this._childrenByName)
         {
            for(name in child.materials.materialsByName)
            {
               list += "+ " + name + "\n";
            }
         }
         return list;
      }
      
      public function set autoCalcScreenCoords(autoCalculateScreenCoords:Boolean) : void
      {
         _autoCalcScreenCoords = autoCalculateScreenCoords;
      }
   }
}

