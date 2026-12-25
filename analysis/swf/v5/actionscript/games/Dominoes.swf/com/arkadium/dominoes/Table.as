package com.arkadium.dominoes
{
   import com.arkadium.dominoes.audio.Sounds;
   import com.arkadium.dominoes.bone.TableBone;
   import com.arkadium.dominoes.bone.iBone;
   import com.arkadium.dominoes.typography.ComicSansMS;
   import flash.events.Event;
   import flash.filters.BlurFilter;
   import flash.filters.GlowFilter;
   import gs.TweenMax;
   import gs.easing.Elastic;
   import org.papervision3d.cameras.Camera3D;
   import org.papervision3d.core.proto.CameraObject3D;
   import org.papervision3d.events.InteractiveScene3DEvent;
   import org.papervision3d.lights.PointLight3D;
   import org.papervision3d.materials.ColorMaterial;
   import org.papervision3d.materials.shadematerials.FlatShadeMaterial;
   import org.papervision3d.materials.special.Letter3DMaterial;
   import org.papervision3d.materials.utils.MaterialsList;
   import org.papervision3d.objects.primitives.Cube;
   import org.papervision3d.objects.primitives.Plane;
   import org.papervision3d.render.BasicRenderEngine;
   import org.papervision3d.scenes.Scene3D;
   import org.papervision3d.typography.Text3D;
   import org.papervision3d.view.BasicView;
   import org.papervision3d.view.Viewport3D;
   import org.papervision3d.view.layer.ViewportLayer;
   
   public class Table extends BasicView
   {
      
      public static var camera3D:CameraObject3D;
      
      public static var LEFT_HIGHLIGHTER_CLICK:String = "leftHighlighterClick";
      
      public static var RIGHT_HIGHLIGHTER_CLICK:String = "rightHighlighterClick";
      
      private var _rightBone:iBone;
      
      private var _txtLeftScore:Text3D;
      
      private var _rightBoneHighlighter:Cube;
      
      private var _grid:Grid;
      
      private const _boneHeight:int = 45;
      
      private var _arrBones:Vector.<TableBone> = new Vector.<TableBone>(0,false);
      
      private var middleLayers:Array = new Array();
      
      public var middleLayer:ViewportLayer;
      
      private var _leftBoneHighlighter:Cube;
      
      private var _shadow:Plane;
      
      private var _isLeftHighlighted:Boolean;
      
      private var _tween1:TweenMax;
      
      private var _tween2:TweenMax;
      
      private var _leftBone:iBone;
      
      private var bottomLayers:Array = new Array();
      
      private const _boneWidth:int = 32;
      
      private var _abstractBone:TableBone;
      
      private var bottomLayer:ViewportLayer;
      
      private var _txtRightScore:Text3D;
      
      private var topLayers:Array = new Array();
      
      private var topLayer:ViewportLayer;
      
      public function Table()
      {
         super();
         x = 400;
         y = 300;
         this._grid = new Grid();
         this._abstractBone = new TableBone(-1,-1,{"index":-1});
         this.init3D();
      }
      
      private function createPointAnimations() : void
      {
         var material:Letter3DMaterial = new Letter3DMaterial(15461098,1);
         material.oneSide = false;
         this._txtLeftScore = new Text3D("",new ComicSansMS(),material);
         this._txtLeftScore.useOwnContainer = true;
         this._txtLeftScore.meshSort = 500;
         this._txtLeftScore.scale = 0.4;
         this._txtLeftScore.filters = [new GlowFilter(16777215,0.5,3,3,1)];
         this._txtRightScore = new Text3D("",new ComicSansMS(),material);
         this._txtRightScore.useOwnContainer = true;
         this._txtRightScore.meshSort = 501;
         this._txtRightScore.scale = 0.4;
         this._txtRightScore.filters = [new GlowFilter(16777215,0.5,3,3,1)];
         scene.addChild(this._txtRightScore);
         scene.addChild(this._txtLeftScore);
      }
      
      public function playEndRoundAnimation() : void
      {
         for(var i:int = 0; i < this._arrBones.length; i++)
         {
            this._arrBones[i].clearMe();
         }
         this._shadow.alpha = 0;
         this._rightBoneHighlighter.visible = false;
         this._leftBoneHighlighter.visible = false;
         this._txtLeftScore.alpha = this._txtRightScore.alpha = 0;
         this._txtLeftScore.visible = this._txtRightScore.visible = false;
      }
      
      public function addBone($bone:iBone, $o:Object = null) : iBone
      {
         Sounds.instance.boneFlying();
         if(this._leftBone == null)
         {
            this.addFirstBone($bone,$o);
            return $bone;
         }
         var prevBone:iBone = this.isLeftHighlighted ? this._leftBone : this._rightBone;
         var bone:TableBone = new TableBone($bone.pipA,$bone.pipB,{"index":$bone.index},scene,this.middleLayer);
         bone.addEventListener(TableBone.RENDER_STAGE,this.render);
         bone.addEventListener(TableBone.BONE_REACHED_PLACE,this.onBoneReachedPlace);
         bone.setSprite($o.reference);
         this._arrBones.push(bone);
         bone.show();
         addChild(bone);
         var prevDirection:String = "";
         if(this.isLeftHighlighted)
         {
            prevDirection = this._leftBone.direction;
            this._leftBone = $bone;
            if($bone.pipA != this._abstractBone.pipA)
            {
               this._abstractBone.pipA = this._leftBone.pipA;
               if(this._grid.leftDirection == "left" || this._grid.leftDirection == "up")
               {
                  bone.flip();
               }
            }
            else
            {
               this._abstractBone.pipA = this._leftBone.pipB;
               if(this._grid.leftDirection == "right" || this._grid.leftDirection == "down")
               {
                  bone.flip();
               }
            }
         }
         else
         {
            prevDirection = this._rightBone.direction;
            this._rightBone = $bone;
            if($bone.pipB != this._abstractBone.pipB)
            {
               if(this._grid.rightDirection == "right" || this._grid.rightDirection == "down")
               {
                  bone.flip();
               }
               this._abstractBone.pipB = this._rightBone.pipB;
            }
            else
            {
               if(this._grid.rightDirection == "left" || this._grid.rightDirection == "up")
               {
                  bone.flip();
               }
               this._abstractBone.pipB = this._rightBone.pipA;
            }
         }
         this.alignBone(bone,prevBone.isPair,prevDirection);
         this.alignHighlighters();
         bone.tween();
         this.render();
         return bone;
      }
      
      private function init3D() : void
      {
         viewport = new Viewport3D(1200,800,false,true,true,true);
         viewport.interactive = true;
         viewport.buttonMode = true;
         viewport.x = -600;
         viewport.y = -400;
         this.middleLayer = new ViewportLayer(viewport,null);
         this.topLayer = this.middleLayer;
         this.bottomLayer = this.middleLayer;
         viewport.containerSprite.addLayer(this.bottomLayer);
         viewport.containerSprite.addLayer(this.middleLayer);
         viewport.containerSprite.addLayer(this.topLayer);
         this.middleLayers.push(this.bottomLayer);
         this.topLayers.push(this.topLayer);
         this.middleLayers.push(this.middleLayer);
         addChild(viewport);
         renderer = new BasicRenderEngine();
         scene = new Scene3D();
         _camera = new Camera3D();
         camera.zoom = 14;
         camera.focus = 100;
         camera.x = 700;
         camera.y = -1000;
         camera.rotationX = -50;
         camera.rotationZ = 35;
         camera3D = _camera;
         this.createShadow();
         this.createCubeHighlighters();
         this.createPointAnimations();
         this.checkAbbleToMove();
      }
      
      private function get isLeftBranchVertical() : Boolean
      {
         return this._grid.leftDirection == "up" || this._grid.leftDirection == "down";
      }
      
      public function checkAbbleToMove($bone:iBone = null) : Boolean
      {
         this._leftBoneHighlighter.visible = this._rightBoneHighlighter.visible = false;
         if($bone == null)
         {
            return false;
         }
         if(this._abstractBone.pipA == $bone.pipA || this._abstractBone.pipA == $bone.pipB)
         {
            this._leftBoneHighlighter.visible = true;
         }
         if(this._abstractBone.pipB == $bone.pipA || this._abstractBone.pipB == $bone.pipB)
         {
            this._rightBoneHighlighter.visible = true;
         }
         if(this._abstractBone.pipA == -1)
         {
            this._leftBoneHighlighter.visible = true;
         }
         this._leftBoneHighlighter.rotationZ = 90 - int(!$bone.isPair + this.isLeftBranchVertical) * 90;
         this._rightBoneHighlighter.rotationZ = 90 - int(!$bone.isPair + this.isRightBranchVertical) * 90;
         this.render();
         return true;
      }
      
      override protected function onRenderTick(event:Event = null) : void
      {
      }
      
      public function addScoreAnimation() : void
      {
         var delay:Number;
         this._txtLeftScore.alpha = this._txtRightScore.alpha = 1;
         this._txtLeftScore.text = "+" + (this._abstractBone.pipA * Board.SCORE_MULTIPILER).toString();
         this._txtRightScore.text = "+" + (this._abstractBone.pipB * Board.SCORE_MULTIPILER).toString();
         this._txtRightScore.x = this._rightBone.x + 25;
         this._txtRightScore.y = this._rightBone.y;
         this._txtRightScore.z = -100;
         this._txtLeftScore.x = this._leftBone.x - 25;
         this._txtLeftScore.y = this._leftBone.y;
         this._txtLeftScore.z = -100;
         if(this._arrBones.length == 1 && Board.SCORE_MULTIPILER == 2)
         {
            this._txtRightScore.x += 13;
            this._txtLeftScore.x -= 13;
         }
         try
         {
            TweenMax.killTweensOf(this._txtLeftScore,true);
            TweenMax.killTweensOf(this._txtRightScore,true);
         }
         catch(e:*)
         {
         }
         delay = 0;
         if(Main.IS_SINGLE)
         {
            delay = 1;
         }
         this._txtLeftScore.visible = this._txtRightScore.visible = true;
         this._tween1 = TweenMax.from(this._txtLeftScore,1,{
            "z":0,
            "alpha":0,
            "x":this._leftBone.x,
            "delay":delay,
            "rotationY":-80,
            "rotationX":-80,
            "rotationZ":280,
            "ease":Elastic.easeOut,
            "onUpdate":this.onUpdateTween
         });
         this._tween2 = TweenMax.from(this._txtRightScore,1.2,{
            "z":0,
            "alpha":0,
            "x":this._rightBone.x,
            "delay":delay + 0.2,
            "rotationY":80,
            "rotationX":-80,
            "rotationZ":-280,
            "ease":Elastic.easeOut,
            "onUpdate":this.onUpdateTween,
            "onComplete":this.onCompleteAnim
         });
      }
      
      private function render(e:* = null) : void
      {
         if(e != null)
         {
            this._shadow.x = TableBone.currentCube.x;
            this._shadow.y = TableBone.currentCube.y;
            this._shadow.alpha = -TableBone.currentCube.z / 50;
            this._shadow.rotationZ = TableBone.currentCube.rotationZ + 90;
         }
         renderer.renderScene(scene,camera,viewport);
      }
      
      private function onStartDrag(e:Event) : void
      {
         camera.x = mouseX;
      }
      
      public function set isLeftHighlighted($value:Boolean) : void
      {
         this._leftBoneHighlighter.visible = $value;
      }
      
      private function createCubeHighlighters() : void
      {
         var light:PointLight3D = new PointLight3D(true);
         light.x = 100;
         light.y = -400;
         var color:int = 16777215;
         var mat:FlatShadeMaterial = new FlatShadeMaterial(light,color,0);
         mat.fillAlpha = 0.5;
         mat.interactive = true;
         var materials:MaterialsList = new MaterialsList({"all":mat});
         this._leftBoneHighlighter = new Cube(materials,TableBone.cubeW,TableBone.cubeD,TableBone.cubeH,1,1);
         this._rightBoneHighlighter = new Cube(materials,TableBone.cubeW,TableBone.cubeD,TableBone.cubeH,1,1);
         this._leftBoneHighlighter.meshSort = 3;
         this._rightBoneHighlighter.meshSort = 3;
         this._leftBoneHighlighter.addEventListener(InteractiveScene3DEvent.OBJECT_PRESS,this.onHighlighterClick);
         this._rightBoneHighlighter.addEventListener(InteractiveScene3DEvent.OBJECT_PRESS,this.onHighlighterClick);
         scene.addChild(this._leftBoneHighlighter);
         scene.addChild(this._rightBoneHighlighter);
         this._rightBoneHighlighter.visible = this._leftBoneHighlighter.visible = false;
         this.render();
      }
      
      private function onHighlighterClick(e:Event) : void
      {
         if(!Board.ABBLE_TO_PRESS)
         {
            return;
         }
         if(e.target == this._leftBoneHighlighter)
         {
            this._isLeftHighlighted = true;
            this._rightBoneHighlighter.visible = false;
            dispatchEvent(new Event(LEFT_HIGHLIGHTER_CLICK));
         }
         else
         {
            this._isLeftHighlighted = false;
            this._leftBoneHighlighter.visible = false;
            dispatchEvent(new Event(RIGHT_HIGHLIGHTER_CLICK));
         }
         if(Main.IS_SINGLE)
         {
            this.addScoreAnimation();
         }
         this.checkAbbleToMove(null);
         this.render();
      }
      
      public function get oppScore() : int
      {
         return int(this._txtRightScore.text);
      }
      
      private function onBoneReachedPlace(e:Event) : void
      {
         dispatchEvent(new Event(TableBone.BONE_REACHED_PLACE));
      }
      
      public function get isLeftHighlighted() : Boolean
      {
         return this._leftBoneHighlighter.visible;
      }
      
      public function get tableStateBone() : iBone
      {
         return this._abstractBone;
      }
      
      private function createShadow() : void
      {
         this._shadow = new Plane(new ColorMaterial(16896),TableBone.cubeW,TableBone.cubeH,1,1);
         this._shadow.useOwnContainer = true;
         this._shadow.filters = [new BlurFilter(10,10)];
         this._shadow.y = 5000;
         scene.addChild(this._shadow);
      }
      
      public function forceHighLighterClick() : void
      {
         if(this.availableHighlighter == this._leftBoneHighlighter)
         {
            dispatchEvent(new Event(LEFT_HIGHLIGHTER_CLICK));
         }
         else
         {
            dispatchEvent(new Event(RIGHT_HIGHLIGHTER_CLICK));
         }
         if(Main.IS_SINGLE)
         {
            this.addScoreAnimation();
         }
         this.addScoreAnimation();
         this.render();
      }
      
      public function startNewLevel() : void
      {
         for(var i:int = 0; i < this._arrBones.length; i++)
         {
            this._arrBones[i].removeEventListener(TableBone.RENDER_STAGE,this.render);
            this._arrBones[i].removeEventListener(TableBone.BONE_REACHED_PLACE,this.onBoneReachedPlace);
            this._arrBones[i].clearMe();
         }
         this._arrBones = new Vector.<TableBone>(0,false);
         this._abstractBone = new TableBone(-1,-1,{"index":-1});
         this._leftBoneHighlighter.x = this._rightBoneHighlighter.x = 0;
         this._leftBoneHighlighter.y = this._rightBoneHighlighter.y = 0;
         this._leftBone = null;
         this._rightBone = null;
         this._grid.startNewLevel();
         this._txtLeftScore.visible = this._txtRightScore.visible = false;
         this._txtLeftScore.x = this._txtRightScore.x = 5000;
      }
      
      private function alignHighlighters() : void
      {
         var oDirection:Object = null;
         oDirection = this._grid.getDirectionXY(true);
         this._leftBoneHighlighter.x = this._leftBone.x + oDirection.x * this._boneHeight;
         this._leftBoneHighlighter.y = this._leftBone.y + oDirection.y * this._boneHeight;
         oDirection = this._grid.getDirectionXY(false);
         this._rightBoneHighlighter.x = this._rightBone.x + oDirection.x * this._boneHeight;
         this._rightBoneHighlighter.y = this._rightBone.y + oDirection.y * this._boneHeight;
         this.render();
      }
      
      public function get availableHighlighter() : Cube
      {
         if(this._leftBoneHighlighter.visible)
         {
            return this._leftBoneHighlighter;
         }
         if(this._rightBoneHighlighter.visible)
         {
            return this._rightBoneHighlighter;
         }
         return null;
      }
      
      private function onUpdateTween() : void
      {
         this.render();
      }
      
      public function get myScore() : int
      {
         return int(this._txtLeftScore.text);
      }
      
      private function alignBone($bone:iBone, $isPair:Boolean = false, $prevDirection:String = "") : void
      {
         var oDirection:Object = null;
         var currentDir:String = this.isLeftHighlighted ? this._grid.leftDirection : this._grid.rightDirection;
         var isVertical:Boolean = false;
         isVertical = true;
         isVertical = currentDir == "up" || currentDir == "down" ? (isVertical) : (isVertical);
         var xShift:int = 0;
         var yShift:int = 0;
         var shifted:Number = 0;
         $bone.direction = currentDir;
         oDirection = this._grid.getDirectionXY(this.isLeftHighlighted);
         if($bone.direction != $prevDirection)
         {
            shifted = 10;
         }
         if($prevDirection == "")
         {
            shifted = 0;
         }
         if($isPair && shifted == 10)
         {
            shifted = -8;
         }
         if(this.isLeftHighlighted)
         {
            this._grid.stepLeft($bone.isPair);
            $bone.x = this._leftBoneHighlighter.x - int($isPair + $bone.isPair) * oDirection.x * 9 - oDirection.x * shifted;
            $bone.y = this._leftBoneHighlighter.y - int($isPair + $bone.isPair) * oDirection.y * 9 - oDirection.y * shifted;
            this._leftBone = $bone;
            this._leftBone.direction = currentDir;
         }
         else
         {
            this._grid.stepRight($bone.isPair);
            $bone.x = this._rightBoneHighlighter.x - int($isPair + $bone.isPair) * oDirection.x * 9 - oDirection.x * shifted;
            $bone.y = this._rightBoneHighlighter.y - int($isPair + $bone.isPair) * oDirection.y * 9 - oDirection.y * shifted;
            this._rightBone = $bone;
            this._rightBone.direction = currentDir;
         }
         $bone.rotation = int(!$bone.isPair + isVertical) * 90;
         this.render();
      }
      
      private function get isRightBranchVertical() : Boolean
      {
         return this._grid.rightDirection == "up" || this._grid.rightDirection == "down";
      }
      
      public function hideLetters() : void
      {
         this._rightBoneHighlighter.visible = this._leftBoneHighlighter.visible = false;
      }
      
      private function onCompleteAnim() : void
      {
         if(!this._tween2.active)
         {
            this._txtLeftScore.visible = false;
            this._txtRightScore.visible = false;
         }
      }
      
      private function addFirstBone($bone:iBone, $o:Object = null) : iBone
      {
         var bone:TableBone = new TableBone($bone.pipA,$bone.pipB,{"index":$bone.index},scene,this.middleLayer);
         bone.addEventListener(TableBone.RENDER_STAGE,this.render);
         bone.addEventListener(TableBone.BONE_REACHED_PLACE,this.onBoneReachedPlace);
         this._leftBone = bone;
         this._rightBone = bone;
         this._abstractBone.pipA = this._leftBone.pipA;
         this._abstractBone.pipB = this._leftBone.pipB;
         bone.setSprite($o.reference);
         bone.tween();
         bone.show();
         this._arrBones.push(bone);
         this._leftBone.direction = "";
         this._rightBone.direction = "";
         addChild(bone);
         bone.rotation = int(!bone.isPair) * 90;
         this.alignHighlighters();
         this.render();
         return bone;
      }
   }
}

