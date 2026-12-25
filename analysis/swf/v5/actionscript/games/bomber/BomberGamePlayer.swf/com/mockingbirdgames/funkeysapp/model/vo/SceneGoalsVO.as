package com.mockingbirdgames.funkeysapp.model.vo
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import mx.events.PropertyChangeEvent;
   
   public class SceneGoalsVO implements IEventDispatcher
   {
      
      private var _102727412label:String;
      
      private var _1151282983finishLine:String = "none";
      
      private var _18792686timeLimit:Number = -1;
      
      private var _29097598instances:Array;
      
      private var _102984967lives:int = -1;
      
      private var _1903757372finishLineDistance:Number = 128;
      
      private var _2096156799targetScore:int = 0;
      
      private var _1759146483keepScore:Boolean = false;
      
      private var _bindingEventDispatcher:EventDispatcher = new EventDispatcher(IEventDispatcher(this));
      
      public function SceneGoalsVO(param1:String = "Goal", param2:Array = null)
      {
         super();
         this.instances = param2 ? param2 : [];
         this.label = param1;
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return _bindingEventDispatcher.dispatchEvent(param1);
      }
      
      [Bindable(event="propertyChange")]
      public function get targetScore() : int
      {
         return this._2096156799targetScore;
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
      public function get finishLineDistance() : Number
      {
         return this._1903757372finishLineDistance;
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return _bindingEventDispatcher.willTrigger(param1);
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return _bindingEventDispatcher.hasEventListener(param1);
      }
      
      [Bindable(event="propertyChange")]
      public function get keepScore() : Boolean
      {
         return this._1759146483keepScore;
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         _bindingEventDispatcher.removeEventListener(param1,param2,param3);
      }
      
      [Bindable(event="propertyChange")]
      public function get lives() : int
      {
         return this._102984967lives;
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
      
      public function set timeLimit(param1:Number) : void
      {
         var _loc2_:Object = this._18792686timeLimit;
         if(_loc2_ !== param1)
         {
            this._18792686timeLimit = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timeLimit",_loc2_,param1));
         }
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
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         _bindingEventDispatcher.addEventListener(param1,param2,param3,param4,param5);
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
      public function get finishLine() : String
      {
         return this._1151282983finishLine;
      }
      
      [Bindable(event="propertyChange")]
      public function get timeLimit() : Number
      {
         return this._18792686timeLimit;
      }
      
      public function set label(param1:String) : void
      {
         var _loc2_:Object = this._102727412label;
         if(_loc2_ !== param1)
         {
            this._102727412label = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"label",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get label() : String
      {
         return this._102727412label;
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
      
      public function set instances(param1:Array) : void
      {
         var _loc2_:Object = this._29097598instances;
         if(_loc2_ !== param1)
         {
            this._29097598instances = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"instances",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get instances() : Array
      {
         return this._29097598instances;
      }
   }
}

