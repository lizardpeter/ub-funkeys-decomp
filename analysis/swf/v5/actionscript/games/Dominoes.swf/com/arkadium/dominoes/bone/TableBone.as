package com.arkadium.dominoes.bone
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   import gs.TweenMax;
   import org.papervision3d.lights.PointLight3D;
   import org.papervision3d.materials.MovieMaterial;
   import org.papervision3d.materials.shadematerials.FlatShadeMaterial;
   import org.papervision3d.materials.utils.MaterialsList;
   import org.papervision3d.objects.DisplayObject3D;
   import org.papervision3d.objects.primitives.Cube;
   import org.papervision3d.objects.primitives.Plane;
   import org.papervision3d.scenes.Scene3D;
   import org.papervision3d.view.layer.ViewportLayer;
   
   public class TableBone extends BasicBone implements iBone
   {
      
      public static var currentCube:Cube;
      
      public static const RENDER_STAGE:String = "render_stage";
      
      public static const BONE_REACHED_PLACE:String = "bone_reached_place";
      
      public static const cubeW:int = 42;
      
      public static const cubeH:int = 20;
      
      public static const cubeD:int = 10;
      
      private static const _pipShiftY:int = 11;
      
      private static const USER_BONE_COLOR:int = 16711680;
      
      private static const OPPONENT_BONE_COLOR:int = 93653;
      
      private var _cubeDash:Plane;
      
      private var _scene:Scene3D;
      
      private var _cube:Cube;
      
      private var _light:PointLight3D;
      
      private var _name:String;
      
      private var materials:MaterialsList;
      
      private var _vpl:ViewportLayer;
      
      private var _cubePipA:Plane;
      
      private var _cubePipB:Plane;
      
      public function TableBone($pipA:int = -1, $pipB:int = -1, $o:Object = null, $scene:Scene3D = null, $vpl:ViewportLayer = null)
      {
         this._name = "bone" + $pipA + $pipB;
         super($pipA,$pipB,$o);
         visible = false;
         this._scene = $scene;
         this._vpl = $vpl;
      }
      
      public function flyAway() : void
      {
      }
      
      private function onUpdateTween(e:Event = null) : void
      {
         dispatchEvent(new Event(RENDER_STAGE));
      }
      
      override public function clearMe() : void
      {
         removeEventListener(MouseEvent.CLICK,onBoneClick);
         this.materials = null;
         this._cube.destroy();
         this._light = null;
         this._scene.removeChild(this._cube as DisplayObject3D);
      }
      
      override public function setSprite($cls:Class) : void
      {
         var cls:Class = $cls;
         sprBone = new cls() as DisplayObject;
         addChildAt(sprBone,0);
         this.createCube($cls == mcMyBone ? USER_BONE_COLOR : OPPONENT_BONE_COLOR);
      }
      
      override public function set rotation($num:Number) : void
      {
         super.rotation = $num;
         this._cube.rotationZ = $num;
      }
      
      private function createCube($color:Number) : void
      {
         this._light = new PointLight3D(true);
         this._light.x = 500;
         this._light.y = -500;
         this.materials = new MaterialsList({
            "top":new FlatShadeMaterial(this._light,$color,0),
            "front":new FlatShadeMaterial(this._light,10066329,0),
            "back":new FlatShadeMaterial(this._light,$color,0),
            "right":new FlatShadeMaterial(this._light,$color,0),
            "left":new FlatShadeMaterial(this._light,$color,0),
            "bottom":new FlatShadeMaterial(this._light,$color,0)
         });
         this._cube = new Cube(this.materials,cubeH,cubeD,cubeW,1,1);
         this._scene.addChild(this._cube);
      }
      
      private function mousePressHandler(e:Event) : void
      {
         trace(this);
      }
      
      override public function tween() : void
      {
         var xTween:int = 0;
         if(sprBone is mcOpponentBone)
         {
            xTween = 300;
         }
         currentCube = this._cube;
         this._cube.rotationY = -90 * Math.random() + 45;
         TweenMax.from(this._cube,1,{
            "rotationZ":-1500 * Math.random() + 750,
            "rotationX":-1500 * Math.random() + 750,
            "rotationY":-1500 * Math.random() + 750,
            "z":-200,
            "x":200 + xTween,
            "y":-500,
            "onUpdate":this.onUpdateTween
         });
         TweenMax.to(this._cube,0.3,{
            "z":0,
            "delay":1,
            "rotationX":0,
            "rotationY":0,
            "onUpdate":this.onUpdateTween,
            "onComplete":this.onBoneReachedPlace
         });
      }
      
      override public function flip() : void
      {
         var sprAy:int = this._cubePipA.y;
         this._cubePipA.y = this._cubePipB.y;
         this._cubePipB.y = sprAy;
      }
      
      override public function set x($num:Number) : void
      {
         super.x = $num;
         this._cube.x = $num;
      }
      
      private function onEnterFrame(e:Event) : void
      {
         ++this._cube.rotationX;
         ++this._cube.rotationY;
         ++this._cube.rotationZ;
      }
      
      private function addPip($plane:Plane, $pip:Sprite) : Plane
      {
         var mam:MovieMaterial = new MovieMaterial($pip,true);
         mam.smooth = true;
         $plane = new Plane(mam);
         $plane.z = -cubeD / 2;
         $plane.y = -_pipShiftY;
         $plane.meshSort = 0;
         $plane.useOwnContainer = true;
         this._cube.addChild($plane);
         return $plane;
      }
      
      private function onBoneReachedPlace() : void
      {
         dispatchEvent(new Event(BONE_REACHED_PLACE));
      }
      
      override public function set y($num:Number) : void
      {
         super.y = $num;
         this._cube.y = $num;
      }
      
      override public function show() : void
      {
         var cls:Class = null;
         if(!_sprPipA)
         {
            cls = getDefinitionByName("pip" + _pipA) as Class;
            _sprPipA = new cls() as Sprite;
            cls = getDefinitionByName("pip" + _pipB) as Class;
            _sprPipB = new cls() as Sprite;
            this._cubePipA = this.addPip(this._cubePipA,_sprPipA);
            this._cubePipB = this.addPip(this._cubePipB,_sprPipB);
            this._cubePipB.y = _pipShiftY;
         }
      }
   }
}

