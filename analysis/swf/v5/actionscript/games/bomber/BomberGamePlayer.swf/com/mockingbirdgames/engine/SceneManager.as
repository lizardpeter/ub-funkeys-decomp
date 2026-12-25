package com.mockingbirdgames.engine
{
   import com.mockingbirdgames.document.GoalInstance;
   import com.mockingbirdgames.document.Layer;
   import com.mockingbirdgames.document.ObjectInstance;
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.SoundResource;
   import com.mockingbirdgames.document.Tile;
   import com.mockingbirdgames.events.GestureEvent;
   import com.mockingbirdgames.events.InstanceEvent;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.events.RenderEvent;
   import com.mockingbirdgames.events.SceneEvent;
   import com.mockingbirdgames.gestures.Gesture;
   import com.mockingbirdgames.gestures.KeyboardMapper;
   import com.mockingbirdgames.physics.BoxPhysicsManager;
   import com.mockingbirdgames.physics.IPhysicsManager;
   import com.mockingbirdgames.tags.goals.GoalStatus;
   import com.mockingbirdgames.utils.MemoryUtils;
   import com.mockingbirdgames.views.GoalView;
   import com.mockingbirdgames.views.InstanceView;
   import com.mockingbirdgames.views.LayerView;
   import com.mockingbirdgames.views.SceneView;
   import com.mockingbirdgames.views.TileView;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.KeyboardEvent;
   import flash.events.TimerEvent;
   import flash.filters.DropShadowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import flash.utils.*;
   
   public class SceneManager extends EventDispatcher
   {
      
      private var instanceViewResurrectionList:Dictionary = new Dictionary(true);
      
      private var _muteMusic:Boolean = false;
      
      private var instanceViewKillList:Dictionary = new Dictionary(true);
      
      private var _lives:int = -1;
      
      private var musicChannel:SoundChannel;
      
      private var instanceViewDisposeList:Dictionary = new Dictionary(true);
      
      public var finishLine:String = "none";
      
      public var modelLocator:ModelLocator = new ModelLocator();
      
      private var _musicSoundResourceId:String = "";
      
      public var gameBbox:Rectangle = new Rectangle();
      
      private var _layerViews:Object = {};
      
      private var HIDDEN_PHYSICS_LAYER:String = "hiddenPhysicsLayer";
      
      private var keyboardGestureMapper:KeyboardMapper = new KeyboardMapper();
      
      private var defaultLayerView:LayerView;
      
      private var _muteSounds:Boolean = false;
      
      public var finishLineDistance:Number = 128;
      
      public var goalsEnabled:Boolean = true;
      
      private var _goalStatus:String = "possible";
      
      private var _physicsManager:IPhysicsManager = new BoxPhysicsManager();
      
      private var _timeLimitCountdown:Number = -1;
      
      private var _keepScore:Boolean = false;
      
      private var _score:int = 0;
      
      private var _goalViews:Object = {};
      
      public var musicVolume:Number = 1;
      
      private var tickTimer:Timer = new Timer(1000 / 24);
      
      public var targetScore:int = 0;
      
      private var lastTextLocation:Point;
      
      private var lastTickTime:Number = 0;
      
      private var gcTimer:Timer;
      
      private var _fixedTimeStep:Boolean = true;
      
      private var _sceneView:SceneView = new SceneView();
      
      private var _instanceViews:Object = {};
      
      private var _tileViews:Object = {};
      
      private var stopSceneAtEndOfTick:Boolean = false;
      
      public var sfxVolume:Number = 1;
      
      public function SceneManager()
      {
         super();
         defaultLayerView = new LayerView(this);
         tickTimer.addEventListener(TimerEvent.TIMER,handleTickTimerEvent);
         gcTimer = new Timer(5 * 60 * 1000);
         gcTimer.addEventListener(TimerEvent.TIMER,handleGcTimer,false,0,true);
      }
      
      public function get lives() : int
      {
         return _lives;
      }
      
      public function removeAllTiles() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in tileViews)
         {
            removeTile(tileViews[_loc1_].tile);
         }
      }
      
      public function isInstanceViewAlive(param1:InstanceView) : Boolean
      {
         if(param1)
         {
            return instanceViews.hasOwnProperty(param1.id);
         }
         return false;
      }
      
      public function set lives(param1:int) : void
      {
         _lives = param1;
      }
      
      public function get keepScore() : Boolean
      {
         return _keepScore;
      }
      
      public function set muteMusic(param1:Boolean) : void
      {
         _muteMusic = param1;
         if(_muteMusic)
         {
            stopMusic();
         }
         else
         {
            playMusic(musicSoundResourceId);
         }
      }
      
      public function addInstanceView(param1:InstanceView) : void
      {
         if(instanceViews.hasOwnProperty(param1.id))
         {
            trace(param1.id,"already added to scene, disposing.");
            param1.dispose();
            return;
         }
         instanceViews[param1.id] = param1;
         moveInstanceViewToItsLayer(param1);
      }
      
      public function get tickRate() : Number
      {
         return 1000 / tickTimer.delay;
      }
      
      public function removeAllLayers() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in layerViews)
         {
            removeLayerAt(sceneView.layers.getChildIndex(layerViews[_loc1_]));
         }
      }
      
      private function handleTickTimerEvent(param1:TimerEvent) : void
      {
         var _loc4_:Number = NaN;
         var _loc6_:Object = null;
         var _loc7_:String = null;
         var _loc8_:InstanceView = null;
         var _loc9_:String = null;
         var _loc10_:GoalView = null;
         var _loc11_:String = null;
         var _loc2_:Number = getTimer();
         var _loc3_:Number = _loc2_ - lastTickTime;
         if(fixedTimeStep || lastTickTime == 0)
         {
            _loc4_ = 1 / tickRate;
         }
         else
         {
            _loc4_ = (_loc2_ - lastTickTime) / 1000;
         }
         lastTickTime = _loc2_;
         dispatchEvent(new LogicEvent(LogicEvent.PRE_LOGIC,_loc4_));
         var _loc5_:Gesture = keyboardGestureMapper.getGesture();
         if(_loc5_.hasInfo)
         {
            dispatchEvent(new GestureEvent(GestureEvent.GESTURE,_loc5_));
         }
         dispatchEvent(new LogicEvent(LogicEvent.LOGIC,_loc4_));
         physicsManager.stepSimulation(_loc4_);
         dispatchEvent(new LogicEvent(LogicEvent.POST_LOGIC,_loc4_));
         dispatchEvent(new RenderEvent(RenderEvent.PRE_RENDER,null,_loc4_));
         dispatchEvent(new RenderEvent(RenderEvent.RENDER,null,_loc4_));
         dispatchEvent(new RenderEvent(RenderEvent.POST_RENDER,null,_loc4_));
         for(_loc6_ in instanceViewKillList)
         {
            _loc8_ = InstanceView(_loc6_);
            if(_loc8_.playerFocus)
            {
               var _loc15_:int = int(lives - 1);
               lives = _loc15_;
               if(!goalsEnabled || lives != 0)
               {
                  setTimeout(resurrectInstanceView,3000,_loc8_);
                  instanceViewResurrectionList[_loc8_] = _loc8_;
               }
               else
               {
                  instanceViewDisposeList[_loc8_] = _loc8_;
               }
            }
            else
            {
               rewardPoints(_loc8_);
               if(_loc8_.regenerates > 0 || Boolean(_loc8_.phoenixObjectResource))
               {
                  if(_loc8_.regenerates > 0)
                  {
                     --_loc8_.regenerates;
                  }
                  setTimeout(resurrectInstanceView,_loc8_.regenerateDelay * 1000,_loc8_);
                  instanceViewResurrectionList[_loc8_] = _loc8_;
               }
               else
               {
                  instanceViewDisposeList[_loc8_] = _loc8_;
               }
            }
            delete instanceViewKillList[_loc6_];
         }
         for(_loc6_ in instanceViewDisposeList)
         {
            _loc8_ = InstanceView(_loc6_);
            _loc8_.dispose();
            delete instanceViewDisposeList[_loc6_];
         }
         for(_loc7_ in instanceViews)
         {
            _loc8_ = InstanceView(instanceViews[_loc7_]);
            if(_loc8_.x > sceneView.width)
            {
               _loc8_.x = sceneView.width;
            }
            else if(_loc8_.x < 0)
            {
               _loc8_.x = 0;
            }
            if(_loc8_.y > sceneView.height)
            {
               _loc8_.y = sceneView.height;
            }
            else if(_loc8_.y < 0)
            {
               _loc8_.y = 0;
            }
         }
         if(goalsEnabled)
         {
            _loc9_ = "";
            for each(_loc10_ in goalViews)
            {
               _loc11_ = _loc10_.status;
               if(_loc11_ == GoalStatus.IMPOSSIBLE)
               {
                  _loc9_ = GoalStatus.IMPOSSIBLE;
                  break;
               }
               if(_loc11_ == GoalStatus.POSSIBLE)
               {
                  _loc9_ = GoalStatus.POSSIBLE;
               }
               else if(_loc11_ == GoalStatus.ACCOMPLISHED)
               {
                  if(_loc9_ == "")
                  {
                     _loc9_ = GoalStatus.ACCOMPLISHED;
                  }
               }
            }
            if(keepScore && targetScore > 0)
            {
               if(score >= targetScore)
               {
                  if(_loc9_ == "")
                  {
                     _loc9_ = GoalStatus.ACCOMPLISHED;
                  }
               }
               else
               {
                  _loc9_ = GoalStatus.POSSIBLE;
               }
            }
            if(_loc9_ == GoalStatus.ACCOMPLISHED)
            {
               _goalStatus = GoalStatus.ACCOMPLISHED;
            }
            else if(_loc9_ == GoalStatus.IMPOSSIBLE)
            {
               _goalStatus = GoalStatus.IMPOSSIBLE;
            }
            else
            {
               _goalStatus = GoalStatus.POSSIBLE;
            }
            if(_timeLimitCountdown > 0)
            {
               _timeLimitCountdown -= _loc4_;
            }
         }
         if(stopSceneAtEndOfTick)
         {
            stopSceneAtEndOfTick = false;
            tickTimer.stop();
            dispatchEvent(new SceneEvent(SceneEvent.STOP));
            stopMusic();
         }
      }
      
      public function get goalViews() : Object
      {
         return _goalViews;
      }
      
      public function collectInstanceView(param1:InstanceView) : void
      {
         dispatchEvent(new InstanceEvent(InstanceEvent.COLLECTED,param1));
         instanceViewKillList[param1] = param1;
         if(param1.physicsObject)
         {
            param1.physicsObject.layer = HIDDEN_PHYSICS_LAYER;
         }
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
         if(instanceViews[param1.id])
         {
            delete instanceViews[param1.id];
         }
      }
      
      public function set keepScore(param1:Boolean) : void
      {
         _keepScore = param1;
      }
      
      private function resurrectInstanceView(param1:InstanceView) : void
      {
         trace("resurrecting ",param1.id);
         if(param1.disposed)
         {
            trace("not resurrecting because disposed",param1.id);
            return;
         }
         var _loc2_:ObjectResource = param1.objectResource;
         param1.objectResource = null;
         if(param1.phoenixObjectResource)
         {
            param1.objectResource = param1.phoenixObjectResource;
         }
         else
         {
            param1.objectResource = _loc2_;
         }
         addInstanceView(param1);
         param1.triggerInvincibility();
         if(param1.physicsObject)
         {
            param1.physicsObject.layer = param1.layerId;
         }
         if(instanceViewResurrectionList[param1])
         {
            delete instanceViewResurrectionList[param1];
         }
      }
      
      public function set score(param1:int) : void
      {
         _score = param1;
      }
      
      public function get isRunning() : Boolean
      {
         return tickTimer.running;
      }
      
      private function updateTextAnimDown(param1:Event) : void
      {
         var _loc2_:TextField = TextField(param1.target);
         if(_loc2_.alpha > 0)
         {
            _loc2_.alpha -= 0.025;
            _loc2_.y += 2;
         }
         else
         {
            sceneView.removeChild(_loc2_);
            _loc2_.removeEventListener(Event.ENTER_FRAME,updateTextAnimDown);
         }
      }
      
      public function removeInstance(param1:ObjectInstance) : void
      {
         removeInstanceView(instanceViews[param1.id]);
      }
      
      public function set tickRate(param1:Number) : void
      {
         tickTimer.delay = 1000 / param1;
      }
      
      public function removeLayerAt(param1:int) : Layer
      {
         var _loc2_:LayerView = LayerView(sceneView.layers.removeChildAt(param1));
         delete layerViews[_loc2_.id];
         while(_loc2_.instances.numChildren > 0)
         {
            defaultLayerView.instances.addChild(_loc2_.instances.removeChildAt(0));
         }
         while(_loc2_.tiles.numChildren > 0)
         {
            defaultLayerView.tiles.addChild(_loc2_.tiles.removeChildAt(0));
         }
         return _loc2_.layer;
      }
      
      public function removeAllGoals() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in goalViews)
         {
            delete goalViews[_loc1_];
         }
      }
      
      public function get sceneView() : SceneView
      {
         return _sceneView;
      }
      
      public function removeTile(param1:Tile) : void
      {
         var _loc2_:TileView = tileViews[param1.id];
         if(_loc2_.parent)
         {
            _loc2_.parent.removeChild(_loc2_);
         }
         if(tileViews[_loc2_.id])
         {
            delete tileViews[_loc2_.id];
         }
      }
      
      public function get musicSoundResourceId() : String
      {
         return _musicSoundResourceId;
      }
      
      public function addGoal(param1:GoalInstance) : void
      {
         var _loc2_:GoalView = new GoalView(this);
         _loc2_.goalInstance = param1;
         goalViews[_loc2_.id] = _loc2_;
      }
      
      public function addInstance(param1:ObjectInstance) : void
      {
         var _loc2_:InstanceView = new InstanceView(this);
         _loc2_.objectInstance = param1;
         _loc2_.id = param1.id;
         addInstanceView(_loc2_);
      }
      
      public function killInstanceView(param1:InstanceView) : void
      {
         instanceViewKillList[param1] = param1;
         if(param1.physicsObject)
         {
            param1.physicsObject.layer = HIDDEN_PHYSICS_LAYER;
         }
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
         if(instanceViews[param1.id])
         {
            delete instanceViews[param1.id];
         }
         dispatchEvent(new InstanceEvent(InstanceEvent.KILLED,param1));
      }
      
      public function startScene() : void
      {
         if(!tickTimer.running)
         {
            playMusic(musicSoundResourceId);
            tickTimer.start();
            lastTickTime = 0;
            dispatchEvent(new SceneEvent(SceneEvent.START));
         }
         stopSceneAtEndOfTick = false;
      }
      
      private function stopMusic() : void
      {
         if(musicChannel)
         {
            musicChannel.stop();
         }
         musicChannel = null;
      }
      
      public function get tileViews() : Object
      {
         return _tileViews;
      }
      
      public function get physicsManager() : IPhysicsManager
      {
         return _physicsManager;
      }
      
      private function playMusic(param1:String) : void
      {
         var _loc2_:Sound = null;
         var _loc3_:SoundResource = null;
         if(muteSounds || muteMusic)
         {
            return;
         }
         if(param1)
         {
            stopMusic();
            _loc3_ = modelLocator.resourceLibrary.getSoundResourceById(param1);
            if(_loc3_)
            {
               _loc2_ = _loc3_.sound;
            }
            else
            {
               _loc2_ = null;
            }
            if(_loc2_)
            {
               musicChannel = _loc2_.play(0,int.MAX_VALUE,new SoundTransform(musicVolume));
            }
         }
      }
      
      public function set muteSounds(param1:Boolean) : void
      {
         _muteSounds = param1;
         if(_muteSounds)
         {
            stopMusic();
         }
      }
      
      public function removeInstanceView(param1:InstanceView) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(instanceViewKillList[param1])
         {
            delete instanceViewKillList[param1];
         }
         if(instanceViewResurrectionList[param1])
         {
            delete instanceViewResurrectionList[param1];
         }
         instanceViewDisposeList[param1] = param1;
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
         if(instanceViews[param1.id])
         {
            delete instanceViews[param1.id];
         }
      }
      
      private function handleGcTimer(param1:TimerEvent) : void
      {
         MemoryUtils.forceGarbageCollection();
      }
      
      public function getNumLiveInstances() : int
      {
         var _loc2_:InstanceView = null;
         var _loc1_:int = 0;
         for each(_loc2_ in instanceViews)
         {
            _loc1_++;
         }
         for each(_loc2_ in instanceViewResurrectionList)
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function addLayerAt(param1:Layer, param2:int) : void
      {
         var _loc5_:InstanceView = null;
         var _loc6_:TileView = null;
         var _loc3_:LayerView = new LayerView(this,param1);
         layerViews[_loc3_.id] = _loc3_;
         sceneView.layers.addChildAt(_loc3_,param2);
         var _loc4_:* = int(defaultLayerView.instances.numChildren - 1);
         while(_loc4_ >= 0)
         {
            _loc5_ = defaultLayerView.instances.getChildAt(_loc4_) as InstanceView;
            if((Boolean(_loc5_)) && _loc5_.layerId == _loc3_.id)
            {
               _loc3_.instances.addChild(_loc5_);
            }
            _loc4_--;
         }
         _loc4_ = int(defaultLayerView.tiles.numChildren - 1);
         while(_loc4_ >= 0)
         {
            _loc6_ = defaultLayerView.tiles.getChildAt(_loc4_) as TileView;
            if((Boolean(_loc6_)) && _loc6_.layerId == _loc3_.id)
            {
               _loc3_.tiles.addChild(_loc6_);
            }
            _loc4_--;
         }
      }
      
      public function get muteMusic() : Boolean
      {
         return _muteMusic;
      }
      
      public function removeAllInstances() : void
      {
         var _loc1_:InstanceView = null;
         var _loc2_:Object = null;
         for each(_loc1_ in instanceViews)
         {
            removeInstanceView(_loc1_);
         }
         for each(_loc1_ in instanceViewResurrectionList)
         {
            removeInstanceView(_loc1_);
         }
         for(_loc2_ in instanceViewDisposeList)
         {
            _loc1_ = InstanceView(_loc2_);
            _loc1_.dispose();
            delete instanceViewDisposeList[_loc2_];
         }
      }
      
      public function get score() : int
      {
         return _score;
      }
      
      public function set fixedTimeStep(param1:Boolean) : void
      {
         _fixedTimeStep = param1;
      }
      
      public function get layerViews() : Object
      {
         return _layerViews;
      }
      
      public function set musicSoundResourceId(param1:String) : void
      {
         _musicSoundResourceId = param1;
         if(isRunning)
         {
            playMusic(_musicSoundResourceId);
         }
      }
      
      public function handleKeyboardEvent(param1:KeyboardEvent) : void
      {
         keyboardGestureMapper.handleKeyboardEvent(param1);
      }
      
      public function stopScene() : void
      {
         if(tickTimer.running)
         {
            stopMusic();
            stopSceneAtEndOfTick = true;
         }
      }
      
      public function removeGoal(param1:GoalInstance) : void
      {
         delete goalViews[param1.id];
      }
      
      public function get muteSounds() : Boolean
      {
         return _muteSounds;
      }
      
      public function set timeLimitCountdown(param1:int) : void
      {
         _timeLimitCountdown = param1;
      }
      
      private function updateTextAnim(param1:Event) : void
      {
         var _loc2_:TextField = TextField(param1.target);
         if(_loc2_.alpha > 0)
         {
            _loc2_.alpha -= 0.025;
            _loc2_.y -= 2;
         }
         else
         {
            sceneView.removeChild(_loc2_);
            _loc2_.removeEventListener(Event.ENTER_FRAME,updateTextAnim);
         }
      }
      
      public function set goalStatus(param1:String) : void
      {
         _goalStatus = param1;
      }
      
      public function get fixedTimeStep() : Boolean
      {
         return _fixedTimeStep;
      }
      
      public function moveInstanceViewToItsLayer(param1:InstanceView) : void
      {
         var _loc2_:String = param1.layerId;
         if(layerViews[_loc2_])
         {
            LayerView(layerViews[_loc2_]).instances.addChild(param1);
         }
         else
         {
            defaultLayerView.instances.addChild(param1);
         }
      }
      
      public function get instanceViews() : Object
      {
         return _instanceViews;
      }
      
      public function shout(param1:String, param2:Number, param3:Number, param4:uint = 16777215, param5:Boolean = true, param6:Boolean = false, param7:Boolean = false) : void
      {
         var _loc8_:TextField = new TextField();
         _loc8_.defaultTextFormat = new TextFormat("Arial",24,param4,param5,param6,param7,null,null,TextFormatAlign.CENTER);
         _loc8_.autoSize = TextFieldAutoSize.LEFT;
         _loc8_.text = param1;
         _loc8_.filters = [new DropShadowFilter(2,45,0,1,2,2)];
         _loc8_.x = param2 - _loc8_.textWidth;
         _loc8_.y = param3 - _loc8_.textHeight;
         if(param3 < 128)
         {
            _loc8_.addEventListener(Event.ENTER_FRAME,updateTextAnimDown);
         }
         else
         {
            _loc8_.addEventListener(Event.ENTER_FRAME,updateTextAnim);
         }
         sceneView.addChild(_loc8_);
      }
      
      public function get timeLimitCountdown() : int
      {
         return Math.ceil(_timeLimitCountdown);
      }
      
      public function get goalStatus() : String
      {
         return _goalStatus;
      }
      
      public function addTile(param1:Tile) : void
      {
         var _loc2_:TileView = new TileView(this,param1);
         tileViews[_loc2_.id] = _loc2_;
         var _loc3_:String = _loc2_.layerId;
         if(layerViews[_loc3_])
         {
            LayerView(layerViews[_loc3_]).tiles.addChild(_loc2_);
         }
         else
         {
            defaultLayerView.tiles.addChild(_loc2_);
         }
      }
      
      public function rewardPoints(param1:InstanceView) : void
      {
         if(keepScore && param1.points != 0)
         {
            if(targetScore == 0 || score < targetScore)
            {
               score += param1.points;
               shout(param1.points.toString(),param1.x,param1.y);
            }
         }
      }
   }
}

