package com.mockingbirdgames.document
{
   import mx.collections.ArrayCollection;
   import mx.events.PropertyChangeEvent;
   
   public class SceneDocument extends Document
   {
      
      private var _284451022loseMessage:String = "Game Over";
      
      private var _287573165musicSoundResourceId:String = "";
      
      private var _1151282983finishLine:String = "none";
      
      private var _tiles:ArrayCollection = new ArrayCollection();
      
      private var _1287124693backgroundColor:uint = 3355443;
      
      private var _1903757372finishLineDistance:Number = 128;
      
      private var _2096156799targetScore:int = 0;
      
      private var _113126854width:int = 0;
      
      private var _1659241333winMessage:String = "You Win!";
      
      private var _goals:ArrayCollection = new ArrayCollection();
      
      private var _18792686timeLimit:Number = -1;
      
      private var _102984967lives:int = -1;
      
      private var _604792555viewInstanceId:String = "";
      
      private var _1221029593height:int = 0;
      
      private var _layers:ArrayCollection = new ArrayCollection();
      
      private var _1759146483keepScore:Boolean = false;
      
      private var _512462487persistent:Boolean = false;
      
      private var _instances:ArrayCollection = new ArrayCollection();
      
      public function SceneDocument()
      {
         super();
      }
      
      [Bindable(event="propertyChange")]
      public function get targetScore() : int
      {
         return this._2096156799targetScore;
      }
      
      public function get tiles() : ArrayCollection
      {
         return _tiles;
      }
      
      [Bindable(event="propertyChange")]
      public function get lives() : int
      {
         return this._102984967lives;
      }
      
      public function set targetScore(param1:int) : void
      {
         var _loc2_:Object = this._2096156799targetScore;
         if(_loc2_ !== param1)
         {
            this._2096156799targetScore = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"targetScore",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get winMessage() : String
      {
         return this._1659241333winMessage;
      }
      
      public function getLayerById(param1:String) : Layer
      {
         var _loc2_:Layer = null;
         for each(_loc2_ in layers)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function set lives(param1:int) : void
      {
         var _loc2_:Object = this._102984967lives;
         if(_loc2_ !== param1)
         {
            this._102984967lives = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lives",_loc2_,param1));
         }
      }
      
      public function set width(param1:int) : void
      {
         var _loc2_:Object = this._113126854width;
         if(_loc2_ !== param1)
         {
            this._113126854width = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"width",_loc2_,param1));
         }
      }
      
      public function getTileById(param1:String) : Tile
      {
         var _loc2_:Tile = null;
         for each(_loc2_ in tiles)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      override public function readFromXml(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:XML = null;
         var _loc4_:XML = null;
         var _loc5_:XML = null;
         var _loc6_:Layer = null;
         var _loc7_:GoalInstance = null;
         var _loc8_:ObjectInstance = null;
         var _loc9_:Tile = null;
         super.readFromXml(param1);
         if("winMessage" in param1)
         {
            winMessage = param1.winMessage[0];
         }
         if("loseMessage" in param1)
         {
            loseMessage = param1.loseMessage[0];
         }
         if("width" in param1)
         {
            width = Number(param1.width[0]);
         }
         if("height" in param1)
         {
            height = Number(param1.height[0]);
         }
         if("backgroundColor" in param1)
         {
            backgroundColor = Number(param1.backgroundColor[0]);
         }
         if("persistent" in param1)
         {
            persistent = param1.persistent[0].toString().toLowerCase() == "true";
         }
         if("viewInstanceId" in param1)
         {
            viewInstanceId = param1.viewInstanceId[0];
         }
         if("musicSoundResourceId" in param1)
         {
            musicSoundResourceId = param1.musicSoundResourceId[0];
         }
         if("lives" in param1)
         {
            lives = Number(param1.lives[0]);
         }
         if("timeLimit" in param1)
         {
            timeLimit = Number(param1.timeLimit[0]);
         }
         if("keepScore" in param1)
         {
            keepScore = param1.keepScore[0].toString().toLowerCase() == "true";
         }
         if("targetScore" in param1)
         {
            targetScore = Number(param1.targetScore[0]);
         }
         if("finishLine" in param1)
         {
            finishLine = param1.finishLine[0];
         }
         if("finishLineDistance" in param1)
         {
            finishLineDistance = Number(param1.finishLineDistance[0]);
         }
         for each(_loc2_ in param1.layer)
         {
            _loc6_ = new Layer();
            _loc6_.readFromXml(_loc2_);
            layers.addItem(_loc6_);
         }
         for each(_loc3_ in param1.goal)
         {
            _loc7_ = new GoalInstance();
            _loc7_.readFromXml(_loc3_);
            goals.addItem(_loc7_);
         }
         for each(_loc4_ in param1.instance)
         {
            _loc8_ = new ObjectInstance();
            _loc8_.readFromXml(_loc4_);
            instances.addItem(_loc8_);
         }
         for each(_loc5_ in param1.tile)
         {
            _loc9_ = new Tile();
            _loc9_.readFromXml(_loc5_);
            tiles.addItem(_loc9_);
         }
      }
      
      public function set keepScore(param1:Boolean) : void
      {
         var _loc2_:Object = this._1759146483keepScore;
         if(_loc2_ !== param1)
         {
            this._1759146483keepScore = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"keepScore",_loc2_,param1));
         }
      }
      
      public function set winMessage(param1:String) : void
      {
         var _loc2_:Object = this._1659241333winMessage;
         if(_loc2_ !== param1)
         {
            this._1659241333winMessage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"winMessage",_loc2_,param1));
         }
      }
      
      public function getInstanceById(param1:String) : ObjectInstance
      {
         var _loc2_:ObjectInstance = null;
         for each(_loc2_ in instances)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      [Bindable(event="propertyChange")]
      public function get viewInstanceId() : String
      {
         return this._604792555viewInstanceId;
      }
      
      [Bindable(event="propertyChange")]
      public function get keepScore() : Boolean
      {
         return this._1759146483keepScore;
      }
      
      [Bindable(event="propertyChange")]
      public function get persistent() : Boolean
      {
         return this._512462487persistent;
      }
      
      [Bindable(event="propertyChange")]
      public function get height() : int
      {
         return this._1221029593height;
      }
      
      public function set musicSoundResourceId(param1:String) : void
      {
         var _loc2_:Object = this._287573165musicSoundResourceId;
         if(_loc2_ !== param1)
         {
            this._287573165musicSoundResourceId = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"musicSoundResourceId",_loc2_,param1));
         }
      }
      
      public function set persistent(param1:Boolean) : void
      {
         var _loc2_:Object = this._512462487persistent;
         if(_loc2_ !== param1)
         {
            this._512462487persistent = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"persistent",_loc2_,param1));
         }
      }
      
      public function createGoal(param1:String = null) : GoalInstance
      {
         var _loc2_:GoalInstance = new GoalInstance();
         _loc2_.id = param1 ? param1 : getUniqueId();
         goals.addItem(_loc2_);
         return _loc2_;
      }
      
      public function createInstance(param1:String = null) : ObjectInstance
      {
         var _loc2_:ObjectInstance = new ObjectInstance();
         _loc2_.id = param1 ? param1 : getUniqueId();
         instances.addItem(_loc2_);
         return _loc2_;
      }
      
      public function createLayer(param1:String = null) : Layer
      {
         var _loc2_:Layer = new Layer();
         _loc2_.id = param1 ? param1 : getUniqueId();
         layers.addItem(_loc2_);
         return _loc2_;
      }
      
      [Bindable(event="propertyChange")]
      public function get loseMessage() : String
      {
         return this._284451022loseMessage;
      }
      
      [Bindable(event="propertyChange")]
      public function get finishLine() : String
      {
         return this._1151282983finishLine;
      }
      
      public function get goals() : ArrayCollection
      {
         return _goals;
      }
      
      [Bindable(event="propertyChange")]
      public function get width() : int
      {
         return this._113126854width;
      }
      
      public function get layers() : ArrayCollection
      {
         return _layers;
      }
      
      public function createTile(param1:String = null) : Tile
      {
         var _loc2_:Tile = new Tile();
         _loc2_.id = param1 ? param1 : getUniqueId();
         tiles.addItem(_loc2_);
         return _loc2_;
      }
      
      public function set backgroundColor(param1:uint) : void
      {
         var _loc2_:Object = this._1287124693backgroundColor;
         if(_loc2_ !== param1)
         {
            this._1287124693backgroundColor = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundColor",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get musicSoundResourceId() : String
      {
         return this._287573165musicSoundResourceId;
      }
      
      [Bindable(event="propertyChange")]
      public function get finishLineDistance() : Number
      {
         return this._1903757372finishLineDistance;
      }
      
      public function set viewInstanceId(param1:String) : void
      {
         var _loc2_:Object = this._604792555viewInstanceId;
         if(_loc2_ !== param1)
         {
            this._604792555viewInstanceId = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"viewInstanceId",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get backgroundColor() : uint
      {
         return this._1287124693backgroundColor;
      }
      
      public function set height(param1:int) : void
      {
         var _loc2_:Object = this._1221029593height;
         if(_loc2_ !== param1)
         {
            this._1221029593height = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"height",_loc2_,param1));
         }
      }
      
      public function set timeLimit(param1:Number) : void
      {
         var _loc2_:Object = this._18792686timeLimit;
         if(_loc2_ !== param1)
         {
            this._18792686timeLimit = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timeLimit",_loc2_,param1));
         }
      }
      
      public function set loseMessage(param1:String) : void
      {
         var _loc2_:Object = this._284451022loseMessage;
         if(_loc2_ !== param1)
         {
            this._284451022loseMessage = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"loseMessage",_loc2_,param1));
         }
      }
      
      public function set finishLine(param1:String) : void
      {
         var _loc2_:Object = this._1151282983finishLine;
         if(_loc2_ !== param1)
         {
            this._1151282983finishLine = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"finishLine",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get timeLimit() : Number
      {
         return this._18792686timeLimit;
      }
      
      public function set finishLineDistance(param1:Number) : void
      {
         var _loc2_:Object = this._1903757372finishLineDistance;
         if(_loc2_ !== param1)
         {
            this._1903757372finishLineDistance = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"finishLineDistance",_loc2_,param1));
         }
      }
      
      public function getGoalById(param1:String) : GoalInstance
      {
         var _loc2_:GoalInstance = null;
         for each(_loc2_ in goals)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      override public function writeToXml(param1:XML) : void
      {
         var _loc2_:Layer = null;
         var _loc3_:GoalInstance = null;
         var _loc4_:ObjectInstance = null;
         var _loc5_:Tile = null;
         var _loc6_:XML = null;
         var _loc7_:XML = null;
         var _loc8_:XML = null;
         var _loc9_:XML = null;
         super.writeToXml(param1);
         if(winMessage)
         {
            param1.winMessage = winMessage;
         }
         if(loseMessage)
         {
            param1.loseMessage = loseMessage;
         }
         if(width)
         {
            param1.width = width;
         }
         if(height)
         {
            param1.height = height;
         }
         if(backgroundColor)
         {
            param1.backgroundColor = backgroundColor;
         }
         param1.persistent = persistent ? "true" : "false";
         if(viewInstanceId)
         {
            param1.viewInstanceId = viewInstanceId;
         }
         if(musicSoundResourceId)
         {
            param1.musicSoundResourceId = musicSoundResourceId;
         }
         if(lives)
         {
            param1.lives = lives;
         }
         if(timeLimit)
         {
            param1.timeLimit = timeLimit;
         }
         param1.keepScore = keepScore ? "true" : "false";
         if(targetScore)
         {
            param1.targetScore = targetScore;
         }
         if(finishLine)
         {
            param1.finishLine = finishLine;
         }
         if(finishLineDistance)
         {
            param1.finishLineDistance = finishLineDistance;
         }
         for each(_loc2_ in layers)
         {
            _loc6_ = <layer/>;
            _loc2_.writeToXml(_loc6_);
            param1.appendChild(_loc6_);
         }
         for each(_loc3_ in goals)
         {
            _loc7_ = <goal/>;
            _loc3_.writeToXml(_loc7_);
            param1.appendChild(_loc7_);
         }
         for each(_loc4_ in instances)
         {
            _loc8_ = <instance/>;
            _loc4_.writeToXml(_loc8_);
            param1.appendChild(_loc8_);
         }
         for each(_loc5_ in tiles)
         {
            _loc9_ = <tile/>;
            _loc5_.writeToXml(_loc9_);
            param1.appendChild(_loc9_);
         }
      }
      
      public function get instances() : ArrayCollection
      {
         return _instances;
      }
   }
}

