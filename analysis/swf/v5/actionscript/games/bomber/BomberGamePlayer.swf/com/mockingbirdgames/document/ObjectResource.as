package com.mockingbirdgames.document
{
   import mx.collections.ArrayCollection;
   import mx.events.PropertyChangeEvent;
   
   public class ObjectResource extends Resource
   {
      
      private var _1611765721spritePlaybackSpeed:Number = 1;
      
      private var _1332108546deathSpriteResourceId:String = "";
      
      private var _1025079327invincible:Boolean = false;
      
      private var _1222741189facingDirection:Number = 0;
      
      private var _109618859solid:Boolean = true;
      
      private var _533884535playerFocus:Boolean = false;
      
      private var _106289099gravityY:Number = 0;
      
      private var _1626445087collidable:Boolean = true;
      
      private var _1221262756health:int = 1;
      
      private var _106289098gravityX:Number = 0;
      
      private var _1851584110spriteResourceId:String = "";
      
      private var _982754077points:int = 0;
      
      private var _343554161collisionShape:CollisionShape = null;
      
      private var _behaviors:ArrayCollection = new ArrayCollection();
      
      public function ObjectResource()
      {
         super();
      }
      
      [Bindable(event="propertyChange")]
      public function get deathSpriteResourceId() : String
      {
         return this._1332108546deathSpriteResourceId;
      }
      
      public function set deathSpriteResourceId(param1:String) : void
      {
         var _loc2_:Object = this._1332108546deathSpriteResourceId;
         if(_loc2_ !== param1)
         {
            this._1332108546deathSpriteResourceId = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"deathSpriteResourceId",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get collisionShape() : CollisionShape
      {
         return this._343554161collisionShape;
      }
      
      public function set gravityX(param1:Number) : void
      {
         var _loc2_:Object = this._106289098gravityX;
         if(_loc2_ !== param1)
         {
            this._106289098gravityX = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gravityX",_loc2_,param1));
         }
      }
      
      public function set gravityY(param1:Number) : void
      {
         var _loc2_:Object = this._106289099gravityY;
         if(_loc2_ !== param1)
         {
            this._106289099gravityY = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gravityY",_loc2_,param1));
         }
      }
      
      override public function readFromXml(param1:XML) : void
      {
         var _loc2_:XML = null;
         var _loc3_:BehaviorInstance = null;
         super.readFromXml(param1);
         if("spriteResourceId" in param1)
         {
            spriteResourceId = param1.spriteResourceId[0];
         }
         if("deathSpriteResourceId" in param1)
         {
            deathSpriteResourceId = param1.deathSpriteResourceId[0];
         }
         if("health" in param1)
         {
            health = Number(param1.health[0]);
         }
         if("invincible" in param1)
         {
            invincible = param1.invincible[0].toString().toLowerCase() == "true";
         }
         if("points" in param1)
         {
            points = Number(param1.points[0]);
         }
         if("solid" in param1)
         {
            solid = param1.solid[0].toString().toLowerCase() == "true";
         }
         if("collidable" in param1)
         {
            collidable = param1.collidable[0].toString().toLowerCase() == "true";
         }
         if("gravityX" in param1)
         {
            gravityX = Number(param1.gravityX[0]);
         }
         if("gravityY" in param1)
         {
            gravityY = Number(param1.gravityY[0]);
         }
         if("facingDirection" in param1)
         {
            facingDirection = Number(param1.facingDirection[0]);
         }
         if("spritePlaybackSpeed" in param1)
         {
            spritePlaybackSpeed = Number(param1.spritePlaybackSpeed[0]);
         }
         if("playerFocus" in param1)
         {
            playerFocus = param1.playerFocus[0].toString().toLowerCase() == "true";
         }
         if("collisionShape" in param1)
         {
            collisionShape = new CollisionShape();
            collisionShape.readFromXml(XML(param1.collisionShape[0]));
         }
         for each(_loc2_ in param1.behavior)
         {
            _loc3_ = new BehaviorInstance();
            _loc3_.readFromXml(_loc2_);
            behaviors.addItem(_loc3_);
         }
      }
      
      public function set facingDirection(param1:Number) : void
      {
         var _loc2_:Object = this._1222741189facingDirection;
         if(_loc2_ !== param1)
         {
            this._1222741189facingDirection = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"facingDirection",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get invincible() : Boolean
      {
         return this._1025079327invincible;
      }
      
      [Bindable(event="propertyChange")]
      public function get spritePlaybackSpeed() : Number
      {
         return this._1611765721spritePlaybackSpeed;
      }
      
      override public function writeToXml(param1:XML) : void
      {
         var _loc2_:BehaviorInstance = null;
         var _loc3_:XML = null;
         var _loc4_:XML = null;
         super.writeToXml(param1);
         if(spriteResourceId)
         {
            param1.spriteResourceId = spriteResourceId;
         }
         if(deathSpriteResourceId)
         {
            param1.deathSpriteResourceId = deathSpriteResourceId;
         }
         if(health)
         {
            param1.health = health;
         }
         param1.invincible = invincible ? "true" : "false";
         if(points)
         {
            param1.points = points;
         }
         param1.collidable = collidable ? "true" : "false";
         param1.solid = solid ? "true" : "false";
         if(gravityX)
         {
            param1.gravityX = gravityX;
         }
         if(gravityY)
         {
            param1.gravityY = gravityY;
         }
         if(facingDirection)
         {
            param1.facingDirection = facingDirection;
         }
         if(spritePlaybackSpeed)
         {
            param1.spritePlaybackSpeed = spritePlaybackSpeed;
         }
         if(playerFocus)
         {
            param1.playerFocus = playerFocus ? "true" : "false";
         }
         if(collisionShape)
         {
            _loc3_ = <collisionShape/>;
            collisionShape.writeToXml(_loc3_);
            param1.appendChild(_loc3_);
         }
         for each(_loc2_ in behaviors)
         {
            _loc4_ = <behavior/>;
            _loc2_.writeToXml(_loc4_);
            param1.appendChild(_loc4_);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get solid() : Boolean
      {
         return this._109618859solid;
      }
      
      public function set collisionShape(param1:CollisionShape) : void
      {
         var _loc2_:Object = this._343554161collisionShape;
         if(_loc2_ !== param1)
         {
            this._343554161collisionShape = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"collisionShape",_loc2_,param1));
         }
      }
      
      public function set health(param1:int) : void
      {
         var _loc2_:Object = this._1221262756health;
         if(_loc2_ !== param1)
         {
            this._1221262756health = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"health",_loc2_,param1));
         }
      }
      
      public function set invincible(param1:Boolean) : void
      {
         var _loc2_:Object = this._1025079327invincible;
         if(_loc2_ !== param1)
         {
            this._1025079327invincible = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"invincible",_loc2_,param1));
         }
      }
      
      public function set collidable(param1:Boolean) : void
      {
         var _loc2_:Object = this._1626445087collidable;
         if(_loc2_ !== param1)
         {
            this._1626445087collidable = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"collidable",_loc2_,param1));
         }
      }
      
      public function set points(param1:int) : void
      {
         var _loc2_:Object = this._982754077points;
         if(_loc2_ !== param1)
         {
            this._982754077points = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"points",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get gravityX() : Number
      {
         return this._106289098gravityX;
      }
      
      [Bindable(event="propertyChange")]
      public function get gravityY() : Number
      {
         return this._106289099gravityY;
      }
      
      [Bindable(event="propertyChange")]
      public function get facingDirection() : Number
      {
         return this._1222741189facingDirection;
      }
      
      public function set spritePlaybackSpeed(param1:Number) : void
      {
         var _loc2_:Object = this._1611765721spritePlaybackSpeed;
         if(_loc2_ !== param1)
         {
            this._1611765721spritePlaybackSpeed = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"spritePlaybackSpeed",_loc2_,param1));
         }
      }
      
      public function set solid(param1:Boolean) : void
      {
         var _loc2_:Object = this._109618859solid;
         if(_loc2_ !== param1)
         {
            this._109618859solid = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"solid",_loc2_,param1));
         }
      }
      
      public function set spriteResourceId(param1:String) : void
      {
         var _loc2_:Object = this._1851584110spriteResourceId;
         if(_loc2_ !== param1)
         {
            this._1851584110spriteResourceId = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"spriteResourceId",_loc2_,param1));
         }
      }
      
      override public function clone() : Object
      {
         var _loc1_:ObjectResource = new ObjectResource();
         var _loc2_:XML = <object/>;
         writeToXml(_loc2_);
         _loc1_.readFromXml(_loc2_);
         return _loc1_;
      }
      
      public function get behaviors() : ArrayCollection
      {
         return _behaviors;
      }
      
      [Bindable(event="propertyChange")]
      public function get health() : int
      {
         return this._1221262756health;
      }
      
      [Bindable(event="propertyChange")]
      public function get collidable() : Boolean
      {
         return this._1626445087collidable;
      }
      
      [Bindable(event="propertyChange")]
      public function get points() : int
      {
         return this._982754077points;
      }
      
      [Bindable(event="propertyChange")]
      public function get spriteResourceId() : String
      {
         return this._1851584110spriteResourceId;
      }
      
      public function set playerFocus(param1:Boolean) : void
      {
         var _loc2_:Object = this._533884535playerFocus;
         if(_loc2_ !== param1)
         {
            this._533884535playerFocus = param1;
            this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playerFocus",_loc2_,param1));
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get playerFocus() : Boolean
      {
         return this._533884535playerFocus;
      }
   }
}

