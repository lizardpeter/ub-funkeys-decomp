package com.arkadium.dominoes
{
   import com.arkadium.dominoes.audio.Sounds;
   import com.arkadium.dominoes.bone.StackBone;
   import com.arkadium.dominoes.bone.iBone;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.ByteArray;
   import gs.TweenMax;
   
   public class Stack extends Sprite
   {
      
      public static var GET_STACK_BONE:String = "getStackBone";
      
      public static var STACK_IS_EMPTY:String = "stackIsEmpty";
      
      private static var _arrBonesDefs:Array = [{
         "a":0,
         "b":0
      },{
         "a":0,
         "b":1
      },{
         "a":0,
         "b":2
      },{
         "a":0,
         "b":3
      },{
         "a":0,
         "b":4
      },{
         "a":0,
         "b":5
      },{
         "a":0,
         "b":6
      },{
         "a":1,
         "b":1
      },{
         "a":1,
         "b":2
      },{
         "a":1,
         "b":3
      },{
         "a":1,
         "b":4
      },{
         "a":1,
         "b":5
      },{
         "a":1,
         "b":6
      },{
         "a":2,
         "b":2
      },{
         "a":2,
         "b":3
      },{
         "a":2,
         "b":4
      },{
         "a":2,
         "b":5
      },{
         "a":2,
         "b":6
      },{
         "a":3,
         "b":3
      },{
         "a":3,
         "b":4
      },{
         "a":3,
         "b":5
      },{
         "a":3,
         "b":6
      },{
         "a":4,
         "b":4
      },{
         "a":4,
         "b":5
      },{
         "a":4,
         "b":6
      },{
         "a":5,
         "b":5
      },{
         "a":5,
         "b":6
      },{
         "a":6,
         "b":6
      }];
      
      private static const _arrBonesConstantDefs:Array = _arrBonesDefs.slice();
      
      private var _message:MessagePanel;
      
      private var _lock:Boolean;
      
      private const _stepX:Number = 18;
      
      private const _stepY:Number = 31;
      
      private const _totalRow:int = 2;
      
      private var _numLastBone:int;
      
      private var _arrBones:Array;
      
      public const startX:Number = 275;
      
      public const startY:Number = 10;
      
      public function Stack()
      {
         super();
         addEventListener(MouseEvent.CLICK,this.onClick);
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      private static function compareObject(obj1:Object, obj2:Object) : Boolean
      {
         var v1:int = 0;
         var buffer1:ByteArray = new ByteArray();
         buffer1.writeObject(obj1);
         var buffer2:ByteArray = new ByteArray();
         buffer2.writeObject(obj2);
         var size:uint = buffer1.length;
         if(buffer1.length == buffer2.length)
         {
            buffer1.position = 0;
            buffer2.position = 0;
            while(buffer1.position < size)
            {
               v1 = buffer1.readByte();
               if(v1 != buffer2.readByte())
               {
                  return false;
               }
            }
            return true;
         }
         return false;
      }
      
      public static function getBoneObjectById($index:int) : Object
      {
         return _arrBonesConstantDefs[$index];
      }
      
      public static function getBoneId($bone:iBone) : int
      {
         var oBone:Object = {
            "a":$bone.pipA,
            "b":$bone.pipB
         };
         for(var i:int = 0; i < _arrBonesConstantDefs.length; i++)
         {
            if(compareObject(oBone,_arrBonesConstantDefs[i]))
            {
               return i;
            }
         }
         oBone = {
            "a":$bone.pipB,
            "b":$bone.pipA
         };
         for(i = 0; i < _arrBonesConstantDefs.length; i++)
         {
            if(compareObject(oBone,_arrBonesConstantDefs[i]))
            {
               return i;
            }
         }
         return -1;
      }
      
      public function startNewLevel() : void
      {
         for(var i:int = 0; i < this._arrBones.length; i++)
         {
            this._arrBones[i].clearMe();
         }
      }
      
      private function onDealBoneFinish() : void
      {
         var bone:StackBone = this._arrBones[this._arrBones.length - 1];
         try
         {
            removeChild(bone);
         }
         catch(e:*)
         {
         }
         if(Main.IS_SINGLE)
         {
            this._arrBones.pop();
         }
      }
      
      public function formBones() : void
      {
         var j:int = 0;
         var sb:StackBone = null;
         this._arrBones = new Array();
         var cnt:int = 0;
         for(var i:int = 0; i < 28 / this._totalRow; i++)
         {
            for(j = 0; j < this._totalRow; j++)
            {
               sb = new StackBone(_arrBonesDefs[cnt].a,_arrBonesDefs[cnt].b,{"index":cnt});
               sb.x = i * this._stepX;
               sb.y = j * this._stepY;
               addChild(sb);
               this._arrBones.push(sb);
               cnt++;
            }
         }
         this._numLastBone = 28;
      }
      
      public function get score() : int
      {
         var counter:int = this._numLastBone * 12;
         this._message.show("+ " + counter + "points",{
            "x":400,
            "y":100,
            "delay":2
         });
         return counter;
      }
      
      public function set lock($value:Boolean) : void
      {
         this._lock = $value;
      }
      
      public function dealBone($delay:Number = 0) : iBone
      {
         --this._numLastBone;
         Sounds.instance.bonesReFilled();
         TweenMax.to(this._arrBones[this._numLastBone],0.5,{
            "delay":$delay,
            "y":-50,
            "onComplete":this.onDealBoneFinish
         });
         if(this._numLastBone == 0)
         {
            dispatchEvent(new Event(STACK_IS_EMPTY));
            return null;
         }
         return this._arrBones[this._numLastBone];
      }
      
      public function dealInitialBones() : void
      {
      }
      
      private function onAddedToStage(e:Event) : void
      {
         this._message = new MessagePanel(parent as DisplayObjectContainer);
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      public function get empty() : Boolean
      {
         return this._numLastBone == 0;
      }
      
      private function onClick(e:Event) : void
      {
      }
      
      public function get lock() : Boolean
      {
         return this._lock;
      }
      
      public function shuffle() : void
      {
         var rn:int = 0;
         var it:int = 0;
         var el:Object = null;
         if(Main.IS_SINGLE == false)
         {
            return;
         }
         var length:Number = _arrBonesDefs.length;
         var mixed:Array = _arrBonesDefs.slice();
         for(it = 0; it < length; it++)
         {
            el = mixed[it];
            mixed[it] = mixed[rn = int(0 + Math.random() * length)];
            mixed[rn] = el;
         }
         _arrBonesDefs = mixed.slice();
      }
      
      public function getBone($boneId:Number = 0) : iBone
      {
         --this._numLastBone;
         Sounds.instance.bonesReFilled();
         TweenMax.to(this._arrBones[this._numLastBone],0.5,{
            "delay":0.5,
            "y":-50
         });
         return this._arrBones[$boneId];
      }
   }
}

