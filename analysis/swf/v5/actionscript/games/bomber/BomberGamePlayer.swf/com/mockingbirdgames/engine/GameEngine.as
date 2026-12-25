package com.mockingbirdgames.engine
{
   import com.mockingbirdgames.document.GameDocument;
   import com.mockingbirdgames.document.GoalInstance;
   import com.mockingbirdgames.document.Layer;
   import com.mockingbirdgames.document.ObjectInstance;
   import com.mockingbirdgames.document.SceneDocument;
   import com.mockingbirdgames.document.Tile;
   import com.mockingbirdgames.events.RenderEvent;
   import com.mockingbirdgames.tags.goals.GoalStatus;
   import com.mockingbirdgames.views.GameView;
   import com.mockingbirdgames.views.InstanceView;
   import com.mockingbirdgames.views.LayerView;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import mx.events.CollectionEvent;
   import mx.events.CollectionEventKind;
   import mx.events.PropertyChangeEvent;
   
   public class GameEngine extends EventDispatcher
   {
      
      private var _gameDocument:GameDocument;
      
      private var gameOverTriggered:Boolean = false;
      
      private var _gameView:GameView = new GameView();
      
      private var _viewCenterPoint:Point = new Point();
      
      private var _activeSceneDocument:SceneDocument;
      
      private var metrics:Metrics;
      
      private var _followViewInstance:Boolean = true;
      
      private var _sceneManager:SceneManager = new SceneManager();
      
      private var _viewZoom:Number = 1;
      
      public function GameEngine()
      {
         super();
         gameView.addChildAt(sceneManager.sceneView,0);
         gameView.addEventListener(Event.ENTER_FRAME,handleEnterFrame);
         sceneManager.addEventListener(RenderEvent.POST_RENDER,handleScenePostRender,false,0,true);
         metrics = new Metrics(gameView);
      }
      
      public function get sceneManager() : SceneManager
      {
         return _sceneManager;
      }
      
      private function addLayerAt(param1:Layer, param2:int) : void
      {
         sceneManager.addLayerAt(param1,param2);
      }
      
      private function handleGoalsCollectionChange(param1:CollectionEvent) : void
      {
         var _loc2_:GoalInstance = null;
         if(param1.kind == CollectionEventKind.ADD)
         {
            for each(_loc2_ in param1.items)
            {
               addGoal(_loc2_);
            }
         }
         else if(param1.kind == CollectionEventKind.REMOVE)
         {
            for each(_loc2_ in param1.items)
            {
               removeGoal(_loc2_);
            }
         }
         else if(param1.kind == CollectionEventKind.RESET)
         {
            resetGoals();
         }
      }
      
      private function set _1167576161activeSceneDocument(param1:SceneDocument) : void
      {
         if(_activeSceneDocument != param1)
         {
            if(_activeSceneDocument)
            {
               _activeSceneDocument.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleScenePropertyChange);
               _activeSceneDocument.instances.removeEventListener(CollectionEvent.COLLECTION_CHANGE,handleInstancesCollectionChange);
               _activeSceneDocument.tiles.removeEventListener(CollectionEvent.COLLECTION_CHANGE,handleTilesCollectionChange);
               _activeSceneDocument.layers.removeEventListener(CollectionEvent.COLLECTION_CHANGE,handleLayersCollectionChange);
               _activeSceneDocument.goals.removeEventListener(CollectionEvent.COLLECTION_CHANGE,handleGoalsCollectionChange);
            }
            _activeSceneDocument = param1;
            sceneManager.sceneView.sceneDocument = param1;
            if(_activeSceneDocument)
            {
               _activeSceneDocument.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleScenePropertyChange,false,0,true);
               _activeSceneDocument.instances.addEventListener(CollectionEvent.COLLECTION_CHANGE,handleInstancesCollectionChange,false,0,true);
               _activeSceneDocument.tiles.addEventListener(CollectionEvent.COLLECTION_CHANGE,handleTilesCollectionChange,false,0,true);
               _activeSceneDocument.layers.addEventListener(CollectionEvent.COLLECTION_CHANGE,handleLayersCollectionChange,false,0,true);
               _activeSceneDocument.goals.addEventListener(CollectionEvent.COLLECTION_CHANGE,handleGoalsCollectionChange,false,0,true);
            }
            resetScene();
         }
      }
      
      private function handleLayersCollectionChange(param1:CollectionEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.kind == CollectionEventKind.ADD)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.items.length)
            {
               addLayerAt(Layer(param1.items[_loc2_]),param1.location + _loc2_);
               _loc2_++;
            }
         }
         else if(param1.kind == CollectionEventKind.REMOVE)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.items.length)
            {
               removeLayerAt(param1.location + _loc2_);
               _loc2_++;
            }
         }
         else if(param1.kind == CollectionEventKind.RESET)
         {
            resetLayers();
         }
         else if(param1.kind == CollectionEventKind.MOVE)
         {
            addLayerAt(removeLayerAt(param1.oldLocation),param1.location);
         }
      }
      
      private function set _1016950573gameDocument(param1:GameDocument) : void
      {
         if(_gameDocument != param1)
         {
            if(_gameDocument)
            {
               _gameDocument.removeEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleGamePropertyChange);
            }
            _gameDocument = param1;
            if(_gameDocument)
            {
               _gameDocument.addEventListener(PropertyChangeEvent.PROPERTY_CHANGE,handleGamePropertyChange);
            }
            resetGame();
         }
      }
      
      public function get viewZoom() : Number
      {
         return _viewZoom;
      }
      
      public function get followViewInstance() : Boolean
      {
         return _followViewInstance;
      }
      
      public function get gameDocument() : GameDocument
      {
         return _gameDocument;
      }
      
      private function set _2103588266viewCenterPoint(param1:Point) : void
      {
         _viewCenterPoint = param1;
         updateCamera();
      }
      
      private function resetGoals() : void
      {
         var _loc1_:GoalInstance = null;
         sceneManager.removeAllGoals();
         if(activeSceneDocument)
         {
            for each(_loc1_ in activeSceneDocument.goals)
            {
               addGoal(_loc1_);
            }
         }
      }
      
      public function get gameView() : GameView
      {
         return _gameView;
      }
      
      private function removeInstance(param1:ObjectInstance) : void
      {
         sceneManager.removeInstance(param1);
      }
      
      private function set _1160334507followViewInstance(param1:Boolean) : void
      {
         _followViewInstance = param1;
         updateCamera();
      }
      
      [Bindable(event="propertyChange")]
      public function set viewCenterPoint(param1:Point) : void
      {
         var _loc2_:Object = this.viewCenterPoint;
         if(_loc2_ !== param1)
         {
            this._2103588266viewCenterPoint = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"viewCenterPoint",_loc2_,param1));
         }
      }
      
      private function handleEnterFrame(param1:Event) : void
      {
         if(sceneManager.goalsEnabled)
         {
            gameView.numLivesToDisplay = sceneManager.lives;
            gameView.scoreToDisplay = sceneManager.keepScore ? sceneManager.score : -1;
            gameView.targetScore = sceneManager.targetScore;
            gameView.timeToDisplay = sceneManager.timeLimitCountdown;
            if(sceneManager.lives == 0 || sceneManager.timeLimitCountdown == 0 || sceneManager.goalStatus == GoalStatus.IMPOSSIBLE)
            {
               gameView.winLoseMessage = activeSceneDocument.loseMessage;
               gameView.showWinLose = true;
               sceneManager.stopScene();
               if(!gameOverTriggered)
               {
                  dispatchEvent(new Event("gameOver"));
                  gameOverTriggered = true;
               }
            }
            else if(sceneManager.goalStatus == GoalStatus.ACCOMPLISHED)
            {
               gameView.winLoseMessage = activeSceneDocument.winMessage;
               gameView.showWinLose = true;
               sceneManager.stopScene();
               sceneManager.goalStatus = GoalStatus.POSSIBLE;
               if(!gameOverTriggered)
               {
                  dispatchEvent(new Event("youWin"));
                  gameOverTriggered = true;
               }
            }
            else if(Boolean(gameDocument && activeSceneDocument) && Boolean(!gameView.showTitle) && !gameView.showWinLose)
            {
               gameView.showPause = !sceneManager.isRunning;
               gameOverTriggered = false;
            }
            else
            {
               gameOverTriggered = false;
            }
         }
         else
         {
            gameView.numLivesToDisplay = -1;
            gameView.scoreToDisplay = -1;
            gameView.targetScore = -1;
            gameView.timeToDisplay = -1;
            if(Boolean(gameDocument && activeSceneDocument) && Boolean(!gameView.showTitle) && !gameView.showWinLose)
            {
               gameView.showPause = !sceneManager.isRunning;
            }
         }
      }
      
      private function removeGoal(param1:GoalInstance) : void
      {
         sceneManager.removeGoal(param1);
      }
      
      private function handleGamePropertyChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "width")
         {
            gameView.width = gameDocument.width;
         }
         else if(param1.property == "height")
         {
            gameView.height = gameDocument.height;
         }
         else if(param1.property == "backgroundColor")
         {
            gameView.backgroundColor = gameDocument.backgroundColor;
         }
      }
      
      private function handleScenePostRender(param1:RenderEvent) : void
      {
         if(Boolean(gameDocument) && Boolean(activeSceneDocument))
         {
            updateCamera();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set activeSceneDocument(param1:SceneDocument) : void
      {
         var _loc2_:Object = this.activeSceneDocument;
         if(_loc2_ !== param1)
         {
            this._1167576161activeSceneDocument = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"activeSceneDocument",_loc2_,param1));
         }
      }
      
      private function removeLayerAt(param1:int) : Layer
      {
         return sceneManager.removeLayerAt(param1);
      }
      
      [Bindable(event="propertyChange")]
      public function set viewZoom(param1:Number) : void
      {
         var _loc2_:Object = this.viewZoom;
         if(_loc2_ !== param1)
         {
            this._1196029976viewZoom = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"viewZoom",_loc2_,param1));
         }
      }
      
      private function handleScenePropertyChange(param1:PropertyChangeEvent) : void
      {
         if(param1.property == "lives")
         {
            sceneManager.lives = activeSceneDocument.lives;
         }
         else if(param1.property == "timeLimit")
         {
            sceneManager.timeLimitCountdown = activeSceneDocument.timeLimit;
         }
         else if(param1.property == "keepScore")
         {
            sceneManager.keepScore = activeSceneDocument.keepScore;
         }
         else if(param1.property == "targetScore")
         {
            sceneManager.targetScore = activeSceneDocument.targetScore;
         }
         else if(param1.property == "finishLine")
         {
            sceneManager.finishLine = activeSceneDocument.finishLine;
         }
         else if(param1.property == "finishLineDistance")
         {
            sceneManager.finishLineDistance = activeSceneDocument.finishLineDistance;
         }
         else if(param1.property == "musicSoundResourceId")
         {
            sceneManager.musicSoundResourceId = activeSceneDocument.musicSoundResourceId;
         }
         resetWalls();
      }
      
      private function handleTilesCollectionChange(param1:CollectionEvent) : void
      {
         var _loc2_:Tile = null;
         if(param1.kind == CollectionEventKind.ADD)
         {
            for each(_loc2_ in param1.items)
            {
               addTile(_loc2_);
            }
         }
         else if(param1.kind == CollectionEventKind.REMOVE)
         {
            for each(_loc2_ in param1.items)
            {
               removeTile(_loc2_);
            }
         }
         else if(param1.kind == CollectionEventKind.RESET)
         {
            resetTiles();
         }
      }
      
      public function updateCamera() : void
      {
         var _loc9_:InstanceView = null;
         if(!activeSceneDocument)
         {
            return;
         }
         var _loc1_:Matrix = new Matrix();
         if(followViewInstance)
         {
            _loc9_ = sceneManager.instanceViews[activeSceneDocument.viewInstanceId] as InstanceView;
            if(_loc9_)
            {
               viewCenterPoint.x = _loc9_.x;
               viewCenterPoint.y = _loc9_.y;
            }
         }
         var _loc2_:Number = gameDocument.width / 2;
         var _loc3_:Number = gameDocument.height / 2;
         var _loc4_:Number = activeSceneDocument.width;
         var _loc5_:Number = activeSceneDocument.height;
         if(viewCenterPoint.x < _loc2_)
         {
            viewCenterPoint.x = _loc2_;
         }
         if(viewCenterPoint.y < _loc3_)
         {
            viewCenterPoint.y = _loc3_;
         }
         if(viewCenterPoint.x > _loc4_ - _loc2_)
         {
            viewCenterPoint.x = _loc4_ - _loc2_;
         }
         if(viewCenterPoint.y > _loc5_ - _loc3_)
         {
            viewCenterPoint.y = _loc5_ - _loc3_;
         }
         _loc1_.translate(-viewCenterPoint.x,-viewCenterPoint.y);
         _loc1_.scale(viewZoom,viewZoom);
         _loc1_.translate(gameDocument.width / 2,gameDocument.height / 2);
         if(viewZoom == 1)
         {
            if(_loc1_.tx > 0)
            {
               _loc1_.tx = 0;
            }
            if(_loc1_.ty > 0)
            {
               _loc1_.ty = 0;
            }
            if(_loc1_.tx < gameDocument.width - activeSceneDocument.width)
            {
               _loc1_.tx = gameDocument.width - activeSceneDocument.width;
            }
            if(_loc1_.ty < gameDocument.height - activeSceneDocument.height)
            {
               _loc1_.ty = gameDocument.height - activeSceneDocument.height;
            }
         }
         var _loc6_:Matrix = _loc1_.clone();
         _loc6_.invert();
         var _loc7_:Point = new Point();
         var _loc8_:Point = new Point(gameDocument.width,gameDocument.height);
         _loc7_ = _loc6_.transformPoint(_loc7_);
         _loc8_ = _loc6_.transformPoint(_loc8_);
         sceneManager.gameBbox = new Rectangle();
         sceneManager.gameBbox.topLeft = _loc7_;
         sceneManager.gameBbox.bottomRight = _loc8_;
         sceneManager.sceneView.transform.matrix = _loc1_;
         sceneManager.physicsManager.debugSprite.transform.matrix = _loc1_;
      }
      
      private function removeTile(param1:Tile) : void
      {
         sceneManager.removeTile(param1);
      }
      
      private function handleInstancesCollectionChange(param1:CollectionEvent) : void
      {
         var _loc2_:ObjectInstance = null;
         var _loc3_:int = 0;
         var _loc4_:PropertyChangeEvent = null;
         var _loc5_:InstanceView = null;
         var _loc6_:LayerView = null;
         if(param1.kind == CollectionEventKind.ADD)
         {
            for each(_loc2_ in param1.items)
            {
               addInstance(_loc2_);
            }
         }
         else if(param1.kind == CollectionEventKind.REMOVE)
         {
            for each(_loc2_ in param1.items)
            {
               removeInstance(_loc2_);
            }
         }
         else if(param1.kind == CollectionEventKind.RESET)
         {
            resetInstances();
         }
         else if(param1.kind == CollectionEventKind.UPDATE)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.items.length)
            {
               _loc4_ = PropertyChangeEvent(param1.items[_loc3_]);
               if(_loc4_.property == "layerId")
               {
                  _loc2_ = ObjectInstance(_loc4_.source);
                  _loc5_ = sceneManager.instanceViews[_loc2_.id] as InstanceView;
                  _loc6_ = sceneManager.layerViews[_loc2_.layerId] as LayerView;
                  if(Boolean(_loc5_) && Boolean(_loc6_))
                  {
                     _loc6_.instances.addChild(_loc5_);
                  }
               }
               _loc3_++;
            }
         }
      }
      
      private function addGoal(param1:GoalInstance) : void
      {
         sceneManager.addGoal(param1);
      }
      
      private function addInstance(param1:ObjectInstance) : void
      {
         sceneManager.addInstance(param1);
      }
      
      private function resetWalls() : void
      {
         if(activeSceneDocument)
         {
            sceneManager.physicsManager.leftEdge = 0;
            sceneManager.physicsManager.rightEdge = activeSceneDocument.width;
            sceneManager.physicsManager.topEdge = 0;
            sceneManager.physicsManager.bottomEdge = activeSceneDocument.height;
         }
      }
      
      public function get viewCenterPoint() : Point
      {
         return _viewCenterPoint;
      }
      
      public function get activeSceneDocument() : SceneDocument
      {
         return _activeSceneDocument;
      }
      
      [Bindable(event="propertyChange")]
      public function set followViewInstance(param1:Boolean) : void
      {
         var _loc2_:Object = this.followViewInstance;
         if(_loc2_ !== param1)
         {
            this._1160334507followViewInstance = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"followViewInstance",_loc2_,param1));
         }
      }
      
      public function resetGame() : void
      {
         sceneManager.stopScene();
         activeSceneDocument = null;
         if(gameDocument)
         {
            sceneManager.modelLocator.resourceLibrary = gameDocument.resourceLibrary;
            gameView.width = gameDocument.width;
            gameView.height = gameDocument.height;
            gameView.backgroundColor = gameDocument.backgroundColor;
            activeSceneDocument = gameDocument.getSceneById(gameDocument.startSceneId);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set gameDocument(param1:GameDocument) : void
      {
         var _loc2_:Object = this.gameDocument;
         if(_loc2_ !== param1)
         {
            this._1016950573gameDocument = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gameDocument",_loc2_,param1));
         }
      }
      
      private function set _1196029976viewZoom(param1:Number) : void
      {
         _viewZoom = param1;
         updateCamera();
      }
      
      private function resetInstances() : void
      {
         var _loc1_:ObjectInstance = null;
         sceneManager.removeAllInstances();
         if(activeSceneDocument)
         {
            for each(_loc1_ in activeSceneDocument.instances)
            {
               addInstance(_loc1_);
            }
         }
      }
      
      private function resetLayers() : void
      {
         var _loc1_:int = 0;
         sceneManager.removeAllLayers();
         if(activeSceneDocument)
         {
            _loc1_ = 0;
            while(_loc1_ < activeSceneDocument.layers.length)
            {
               addLayerAt(Layer(activeSceneDocument.layers[_loc1_]),_loc1_);
               _loc1_++;
            }
         }
      }
      
      private function resetTiles() : void
      {
         var _loc1_:Tile = null;
         sceneManager.removeAllTiles();
         if(activeSceneDocument)
         {
            for each(_loc1_ in activeSceneDocument.tiles)
            {
               addTile(_loc1_);
            }
         }
      }
      
      public function resetScene() : void
      {
         sceneManager.stopScene();
         sceneManager.physicsManager.reboot();
         resetLayers();
         resetInstances();
         resetGoals();
         resetTiles();
         resetWalls();
         if(activeSceneDocument)
         {
            sceneManager.lives = activeSceneDocument.lives;
            sceneManager.keepScore = activeSceneDocument.keepScore;
            sceneManager.targetScore = activeSceneDocument.targetScore;
            sceneManager.score = 0;
            sceneManager.timeLimitCountdown = activeSceneDocument.timeLimit;
            sceneManager.finishLine = activeSceneDocument.finishLine;
            sceneManager.finishLineDistance = activeSceneDocument.finishLineDistance;
            sceneManager.musicSoundResourceId = activeSceneDocument.musicSoundResourceId;
         }
         gameView.showWinLose = false;
      }
      
      private function addTile(param1:Tile) : void
      {
         sceneManager.addTile(param1);
      }
   }
}

