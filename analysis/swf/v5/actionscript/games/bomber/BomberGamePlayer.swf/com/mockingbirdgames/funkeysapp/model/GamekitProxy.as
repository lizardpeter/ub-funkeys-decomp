package com.mockingbirdgames.funkeysapp.model
{
   import com.mockingbirdgames.document.BackgroundResource;
   import com.mockingbirdgames.document.GameDocument;
   import com.mockingbirdgames.document.GoalInstance;
   import com.mockingbirdgames.document.ObjectInstance;
   import com.mockingbirdgames.document.ObjectResource;
   import com.mockingbirdgames.document.Resource;
   import com.mockingbirdgames.document.SceneDocument;
   import com.mockingbirdgames.engine.AssetService;
   import com.mockingbirdgames.funkeysapp.ApplicationFacade;
   import com.mockingbirdgames.funkeysapp.model.vo.LoadedGameVO;
   import com.mockingbirdgames.funkeysapp.model.vo.SceneGoalsVO;
   import com.mockingbirdgames.funkeysapp.model.vo.SceneSizeVO;
   import com.mockingbirdgames.funkeysapp.model.vo.SettingsVO;
   import flash.display.BitmapData;
   import mx.collections.ArrayCollection;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IStartupProxy;
   
   public class GamekitProxy extends Proxy implements IStartupProxy
   {
      
      public static const NAME:String = "GamekitProxy";
      
      public static const SRNAME:String = "GamekitSRProxy";
      
      public static const FOREGROUND_LAYER_ID:String = "foreground";
      
      public static const BACKGROUND_LAYER_ID:String = "background";
      
      public static const TAG_FINISH_LINE:String = "arriveGoal";
      
      public static const TAG_OBSTACLE:String = "obstacle";
      
      public static const TAG_OBJECT:String = "object";
      
      public static const TAG_COLLECTABLE:String = "collectable";
      
      public static const TAG_HAZARD:String = "hazard";
      
      public static const TAG_FUNKEY:String = "funkey";
      
      public static const TAG_KIT:String = "kit";
      
      public static const SHORT_MAP_SCREEN_COUNT:int = 2;
      
      public static const LONG_MAP_SCREEN_COUNT:int = 4;
      
      public var obstacles:ArrayCollection = new ArrayCollection();
      
      public var backgrounds:ArrayCollection = new ArrayCollection();
      
      public var scene:SceneDocument;
      
      public var objects:ArrayCollection = new ArrayCollection();
      
      public var sceneGoals:ArrayCollection = new ArrayCollection();
      
      public var numChanges:int;
      
      public var player:ObjectResource;
      
      public var sceneSizes:ArrayCollection = new ArrayCollection();
      
      public var finishLine:ObjectResource;
      
      public var isBasedOnAGame:Boolean = false;
      
      public var thumbnail:BitmapData;
      
      public var collectables:ArrayCollection = new ArrayCollection();
      
      public var hazards:ArrayCollection = new ArrayCollection();
      
      public var game:GameDocument;
      
      public var funkeySpecifics:ArrayCollection = new ArrayCollection();
      
      public function GamekitProxy()
      {
         super(NAME);
      }
      
      public function eraseInstance(param1:ObjectInstance) : void
      {
         var _loc2_:int = scene.instances.getItemIndex(param1);
         if(param1.resourceId == player.id || param1.resourceId == finishLine.id)
         {
            return;
         }
         scene.instances.removeItemAt(_loc2_);
         var _loc4_:int = int(numChanges + 1);
         numChanges = _loc4_;
      }
      
      public function flipInstance(param1:ObjectInstance) : void
      {
         param1.scaleX *= -1;
         var _loc3_:int = int(numChanges + 1);
         numChanges = _loc3_;
      }
      
      public function load() : void
      {
         var _loc5_:SceneDocument = null;
         var _loc6_:ObjectResource = null;
         var _loc7_:BackgroundResource = null;
         var _loc8_:int = 0;
         sendNotification(ApplicationFacade.GAMEKIT_LOADING);
         var _loc1_:FunkeysProxy = facade.retrieveProxy(FunkeysProxy.NAME) as FunkeysProxy;
         var _loc2_:SettingsVO = _loc1_.getSettings();
         AssetService.instance.baseUrl = _loc2_.assetsBaseUrl;
         var _loc3_:GameDocument = new GameDocument();
         _loc3_.readFromXml(_loc2_.gameXml);
         var _loc4_:LoadedGameVO = _loc1_.loadGame();
         _loc5_ = new SceneDocument();
         _loc5_.readFromXml(_loc4_.xml);
         _loc3_.scenes.addItemAt(_loc5_,0);
         this.game = _loc3_;
         this.scene = _loc3_.scenes[0];
         this.game.title = this.scene.title;
         for each(_loc6_ in _loc3_.resourceLibrary.objectResources)
         {
            if(_loc6_.playerFocus)
            {
               player = _loc6_;
            }
            else if(_loc6_.hasTag(TAG_FINISH_LINE))
            {
               finishLine = _loc6_;
            }
            else if(_loc6_.hasTag(TAG_OBSTACLE))
            {
               obstacles.addItem(_loc6_);
            }
            else if(_loc6_.hasTag(TAG_OBJECT))
            {
               objects.addItem(_loc6_);
            }
            else if(_loc6_.hasTag(TAG_COLLECTABLE))
            {
               collectables.addItem(_loc6_);
            }
            else if(_loc6_.hasTag(TAG_HAZARD))
            {
               hazards.addItem(_loc6_);
            }
            else if(_loc6_.hasTag(TAG_FUNKEY))
            {
               funkeySpecifics.addItem(_loc6_);
            }
         }
         for each(_loc7_ in _loc3_.resourceLibrary.backgroundResources)
         {
            if(_loc7_.hasTag(TAG_KIT))
            {
               backgrounds.addItem(_loc7_);
            }
            else if(_loc7_.hasTag(TAG_FUNKEY))
            {
               funkeySpecifics.addItem(_loc7_);
            }
         }
         _loc8_ = 1;
         while(_loc8_ < _loc3_.scenes.length)
         {
            _loc5_ = _loc3_.scenes.getItemAt(_loc8_) as SceneDocument;
            sceneSizes.addItem(new SceneSizeVO(_loc5_.id,_loc5_.width,_loc5_.height,_loc5_.title));
            _loc8_++;
         }
         createSceneGoals();
         this.scene.winMessage = "";
         this.scene.loseMessage = "GAME OVER";
         if(this.game.title)
         {
            isBasedOnAGame = true;
         }
         sendNotification(ApplicationFacade.GAMEKIT_LOADED,NAME);
         if(!isBasedOnAGame)
         {
            sendNotification(ApplicationFacade.CHANGE_SCENE_SIZE,0);
            sendNotification(ApplicationFacade.CHANGE_SCENE_BACKGROUND,_loc3_.resourceLibrary.backgroundResources.getItemAt(0));
            sendNotification(ApplicationFacade.CHANGE_SCENE_GOAL,0);
            sendNotification(ApplicationFacade.CLEAR_SCENE);
         }
         else
         {
            sendNotification(ApplicationFacade.RESET_SCENE);
         }
      }
      
      public function getFunkeyResource(param1:String) : Resource
      {
         var _loc2_:Resource = null;
         for each(_loc2_ in funkeySpecifics)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function stampInstance(param1:ObjectResource, param2:Number, param3:Number) : ObjectInstance
      {
         var _loc4_:ObjectInstance = scene.createInstance();
         _loc4_.layerId = FOREGROUND_LAYER_ID;
         _loc4_.playerFocus = param1.playerFocus;
         _loc4_.resourceId = param1.id;
         _loc4_.x = param2;
         _loc4_.y = param3;
         var _loc6_:int = int(numChanges + 1);
         numChanges = _loc6_;
         return _loc4_;
      }
      
      private function createSceneGoals() : void
      {
         var _loc3_:ObjectResource = null;
         var _loc4_:GoalInstance = null;
         var _loc5_:SceneGoalsVO = null;
         var _loc6_:SceneGoalsVO = null;
         var _loc7_:ObjectResource = null;
         var _loc8_:SceneGoalsVO = null;
         var _loc9_:ObjectResource = null;
         var _loc10_:SceneGoalsVO = null;
         var _loc11_:GoalInstance = null;
         var _loc1_:Array = [];
         var _loc2_:Array = [];
         for each(_loc3_ in game.resourceLibrary.objectResources)
         {
            if(_loc3_.hasTag("collectGoal"))
            {
               _loc1_.push(_loc3_);
            }
            if(_loc3_.hasTag("destroyGoal"))
            {
               _loc2_.push(_loc3_);
            }
         }
         _loc4_ = new GoalInstance(game.resourceLibrary.getGoalResourceById("arrive_at"));
         _loc4_.propertyValues["target"] = finishLine.id;
         _loc5_ = new SceneGoalsVO("Simply arrive at the finish line!");
         _loc5_.timeLimit = 120;
         _loc5_.keepScore = true;
         _loc5_.lives = 3;
         _loc6_ = new SceneGoalsVO("Arrive at the finish line, but collect all the good stuff first!");
         _loc6_.timeLimit = 120;
         _loc6_.keepScore = true;
         _loc6_.lives = 3;
         for each(_loc7_ in _loc1_)
         {
            _loc11_ = new GoalInstance(game.resourceLibrary.getGoalResourceById("collect"));
            _loc11_.propertyValues["target"] = _loc7_.id;
            _loc6_.instances.push(_loc11_);
         }
         _loc8_ = new SceneGoalsVO("Arrive at the finish line, but defeat all of the bad guys first!");
         _loc8_.timeLimit = 120;
         _loc8_.keepScore = true;
         _loc8_.lives = 3;
         for each(_loc9_ in _loc2_)
         {
            _loc11_ = new GoalInstance(game.resourceLibrary.getGoalResourceById("eliminate"));
            _loc11_.propertyValues["target"] = _loc9_.id;
            _loc8_.instances.push(_loc11_);
         }
         _loc10_ = new SceneGoalsVO("Arrive at the finish line, but collect all of the good stuff and defeat all the bad guys first!");
         _loc10_.timeLimit = 120;
         _loc10_.keepScore = true;
         _loc10_.lives = 3;
         _loc10_.instances = _loc10_.instances.concat(_loc6_.instances,_loc8_.instances);
         _loc5_.instances.push(_loc4_);
         _loc6_.instances.push(_loc4_);
         _loc8_.instances.push(_loc4_);
         _loc10_.instances.push(_loc4_);
         sceneGoals.addItem(_loc5_);
         sceneGoals.addItem(_loc6_);
         sceneGoals.addItem(_loc8_);
         sceneGoals.addItem(_loc10_);
      }
   }
}

