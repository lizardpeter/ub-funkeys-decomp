package com.mockingbirdgames.document
{
   import mx.events.PropertyChangeEvent;
   
   public class GameDocument extends Document
   {
      
      private var _scenes:SceneDocumentCollection = new SceneDocumentCollection();
      
      private var _1780199429startSceneId:String = "";
      
      private var _resourceLibrary:ResourceLibraryDocument = new ResourceLibraryDocument();
      
      private var _1287124693backgroundColor:uint = 0;
      
      private var _2131537654changeable:Boolean = true;
      
      private var _3552281tags:String = "";
      
      private var _113126854width:int = 0;
      
      private var _1358574529basedOnGameId:String = "";
      
      private var _1930321087howToPlay:String = "";
      
      private var _1447404014published:Boolean = true;
      
      private var _1028633754credits:String = "";
      
      private var _1221029593height:int = 0;
      
      private var _1724546052description:String = "";
      
      private var _1139259734topicId:String = "";
      
      public function GameDocument()
      {
         super();
      }
      
      [Bindable(event="propertyChange")]
      public function get description() : String
      {
         return this._1724546052description;
      }
      
      override public function writeToXml(param1:XML) : void
      {
         var _loc3_:SceneDocument = null;
         var _loc4_:XML = null;
         super.writeToXml(param1);
         param1.published = published ? "true" : "false";
         param1.changeable = changeable ? "true" : "false";
         param1.width = width;
         param1.height = height;
         param1.backgroundColor = backgroundColor;
         param1.startSceneId = startSceneId;
         param1.description = description;
         param1.howToPlay = howToPlay;
         param1.credits = credits;
         param1.tags = tags;
         param1.topicId = topicId;
         param1.basedOnGameId = basedOnGameId;
         var _loc2_:XML = <resources/>;
         resourceLibrary.writeToXml(_loc2_);
         param1.appendChild(_loc2_);
         for each(_loc3_ in scenes)
         {
            _loc4_ = <scene/>;
            _loc3_.writeToXml(_loc4_);
            param1.appendChild(_loc4_);
         }
      }
      
      public function set howToPlay(param1:String) : void
      {
         var _loc2_:Object = this._1930321087howToPlay;
         if(_loc2_ !== param1)
         {
            this._1930321087howToPlay = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"howToPlay",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get changeable() : Boolean
      {
         return this._2131537654changeable;
      }
      
      public function set startSceneId(param1:String) : void
      {
         var _loc2_:Object = this._1780199429startSceneId;
         if(_loc2_ !== param1)
         {
            this._1780199429startSceneId = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"startSceneId",_loc2_,param1));
         }
      }
      
      public function set changeable(param1:Boolean) : void
      {
         var _loc2_:Object = this._2131537654changeable;
         if(_loc2_ !== param1)
         {
            this._2131537654changeable = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"changeable",_loc2_,param1));
         }
      }
      
      override public function readFromXml(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:SceneDocument = null;
         super.readFromXml(param1);
         if("published" in param1)
         {
            published = String(param1.published[0]).toLowerCase() == "true";
         }
         if("changeable" in param1)
         {
            changeable = String(param1.changeable[0]).toLowerCase() == "true";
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
         if("startSceneId" in param1)
         {
            startSceneId = param1.startSceneId[0];
         }
         if("resources" in param1)
         {
            resourceLibrary.readFromXml(param1.resources[0]);
         }
         if("description" in param1)
         {
            description = param1.description[0].toString();
         }
         if("howToPlay" in param1)
         {
            howToPlay = param1.howToPlay[0].toString();
         }
         if("credits" in param1)
         {
            credits = param1.credits[0].toString();
         }
         if("tags" in param1)
         {
            tags = param1.tags[0].toString();
         }
         if("topicId" in param1)
         {
            topicId = param1.topicId[0].toString();
         }
         if("basedOnGameId" in param1)
         {
            basedOnGameId = param1.tags[0].toString();
         }
         for each(_loc2_ in param1.scene)
         {
            _loc3_ = new SceneDocument();
            _loc3_.readFromXml(_loc2_);
            scenes.addItem(_loc3_);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get credits() : String
      {
         return this._1028633754credits;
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
      
      [Bindable(event="propertyChange")]
      public function get startSceneId() : String
      {
         return this._1780199429startSceneId;
      }
      
      [Bindable(event="propertyChange")]
      public function get tags() : String
      {
         return this._3552281tags;
      }
      
      [Bindable(event="propertyChange")]
      public function get height() : int
      {
         return this._1221029593height;
      }
      
      [Bindable(event="propertyChange")]
      public function get topicId() : String
      {
         return this._1139259734topicId;
      }
      
      public function set credits(param1:String) : void
      {
         var _loc2_:Object = this._1028633754credits;
         if(_loc2_ !== param1)
         {
            this._1028633754credits = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"credits",_loc2_,param1));
         }
      }
      
      public function set tags(param1:String) : void
      {
         var _loc2_:Object = this._3552281tags;
         if(_loc2_ !== param1)
         {
            this._3552281tags = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tags",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get basedOnGameId() : String
      {
         return this._1358574529basedOnGameId;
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
      
      public function getSceneById(param1:String) : SceneDocument
      {
         var _loc2_:SceneDocument = null;
         for each(_loc2_ in scenes)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get resourceLibrary() : ResourceLibraryDocument
      {
         return _resourceLibrary;
      }
      
      public function set topicId(param1:String) : void
      {
         var _loc2_:Object = this._1139259734topicId;
         if(_loc2_ !== param1)
         {
            this._1139259734topicId = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topicId",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get width() : int
      {
         return this._113126854width;
      }
      
      [Bindable(event="propertyChange")]
      public function get howToPlay() : String
      {
         return this._1930321087howToPlay;
      }
      
      public function set published(param1:Boolean) : void
      {
         var _loc2_:Object = this._1447404014published;
         if(_loc2_ !== param1)
         {
            this._1447404014published = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"published",_loc2_,param1));
         }
      }
      
      override public function clone() : Object
      {
         var _loc1_:GameDocument = new GameDocument();
         var _loc2_:XML = <game/>;
         writeToXml(_loc2_);
         _loc1_.readFromXml(_loc2_);
         return _loc1_;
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
      
      public function get scenes() : SceneDocumentCollection
      {
         return _scenes;
      }
      
      [Bindable(event="propertyChange")]
      public function get backgroundColor() : uint
      {
         return this._1287124693backgroundColor;
      }
      
      [Bindable(event="propertyChange")]
      public function get published() : Boolean
      {
         return this._1447404014published;
      }
      
      public function createScene(param1:String = null) : SceneDocument
      {
         var _loc2_:SceneDocument = new SceneDocument();
         _loc2_.width = this.width;
         _loc2_.height = this.height;
         _loc2_.id = param1 ? param1 : getUniqueId();
         scenes.addItem(_loc2_);
         return _loc2_;
      }
      
      public function set description(param1:String) : void
      {
         var _loc2_:Object = this._1724546052description;
         if(_loc2_ !== param1)
         {
            this._1724546052description = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"description",_loc2_,param1));
         }
      }
      
      public function set basedOnGameId(param1:String) : void
      {
         var _loc2_:Object = this._1358574529basedOnGameId;
         if(_loc2_ !== param1)
         {
            this._1358574529basedOnGameId = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"basedOnGameId",_loc2_,param1));
         }
      }
   }
}

