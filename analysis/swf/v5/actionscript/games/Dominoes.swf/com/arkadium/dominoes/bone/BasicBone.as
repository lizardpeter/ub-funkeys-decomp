package com.arkadium.dominoes.bone
{
   import com.arkadium.dominoes.audio.Sounds;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.utils.getDefinitionByName;
   import gs.TweenMax;
   
   public class BasicBone extends Sprite implements iBone
   {
      
      public static const CLICK:String = "click_on_bone";
      
      private var _direction:String;
      
      protected var _pipShift:int = 12;
      
      public var sprBone:DisplayObject;
      
      protected var _sprPipA:Sprite;
      
      protected var _sprPipB:Sprite;
      
      protected var _index:int;
      
      protected var _pipA:int;
      
      protected var _pipB:int;
      
      private var _isHighlight:Boolean;
      
      public function BasicBone($pipA:int = -1, $pipB:int = -1, $o:Object = null)
      {
         super();
         this.pipA = $pipA;
         this.pipB = $pipB;
         this.index = $o.index;
         addEventListener(MouseEvent.CLICK,this.onBoneClick);
         addEventListener(MouseEvent.MOUSE_OVER,this.onRollOver);
      }
      
      public function show() : void
      {
         var cls:Class = null;
         if(!this._sprPipA)
         {
            cls = getDefinitionByName("pip" + this._pipA) as Class;
            this._sprPipA = new cls() as Sprite;
            cls = getDefinitionByName("pip" + this._pipB) as Class;
            this._sprPipB = new cls() as Sprite;
            this._sprPipA.y = -this._pipShift;
            this._sprPipB.y = this._pipShift;
            addChild(this._sprPipA);
            addChild(this._sprPipB);
         }
      }
      
      protected function onBoneClick(e:Event) : void
      {
         if(this._isHighlight)
         {
            dispatchEvent(new Event(CLICK));
         }
         else
         {
            Sounds.instance.boneCanNotMove();
         }
      }
      
      public function set direction(value:String) : void
      {
         this._direction = value;
      }
      
      public function get pipB() : int
      {
         return this._pipB;
      }
      
      public function set pipB($value:int) : void
      {
         this._pipB = $value;
      }
      
      public function set pipA($value:int) : void
      {
         this._pipA = $value;
      }
      
      public function get pipA() : int
      {
         return this._pipA;
      }
      
      public function get isPair() : Boolean
      {
         return this._pipA == this._pipB;
      }
      
      private function onRollOut(e:Event) : void
      {
         --this.y;
      }
      
      public function highlight($bln:Boolean) : iBone
      {
         if($bln)
         {
            if(this.sprBone is mcMyBone)
            {
               this.filters = [new GlowFilter(4521728)];
            }
            this._isHighlight = true;
         }
         else
         {
            this.filters = null;
            this._isHighlight = false;
         }
         return this;
      }
      
      public function set index(value:int) : void
      {
         this._index = value;
      }
      
      public function isCross($bone:iBone) : Boolean
      {
         if($bone == null)
         {
            return false;
         }
         return this._pipA == $bone.pipA || this._pipB == $bone.pipB || this._pipA == $bone.pipB || this._pipB == $bone.pipA;
      }
      
      public function clearMe() : void
      {
         this.hide();
         removeChild(this.sprBone);
      }
      
      public function setSprite($cls:Class) : void
      {
         var cls:Class = $cls;
         this.sprBone = new cls() as DisplayObject;
         addChildAt(this.sprBone,0);
      }
      
      public function hide() : void
      {
         if(this._sprPipA)
         {
            removeChild(this._sprPipA);
            removeChild(this._sprPipB);
         }
      }
      
      public function unselect() : void
      {
         this.y = 0;
      }
      
      public function get index() : int
      {
         return this._index;
      }
      
      public function tween() : void
      {
         TweenMax.from(this,0.4,{"z":-20 * Math.random()});
      }
      
      override public function toString() : String
      {
         return super.toString();
      }
      
      public function flip() : void
      {
         var sprAy:int = this._sprPipA.y;
         this._sprPipA.y = this._sprPipB.y;
         this._sprPipB.y = sprAy;
      }
      
      public function get value() : int
      {
         return this.pipA + this.pipB + 100 * int(this.isPair);
      }
      
      private function onRollOver(e:Event) : void
      {
         this.parent.setChildIndex(this,this.parent.numChildren - 1);
      }
      
      public function select() : void
      {
         this.y = -3;
      }
      
      public function get direction() : String
      {
         return this._direction;
      }
   }
}

