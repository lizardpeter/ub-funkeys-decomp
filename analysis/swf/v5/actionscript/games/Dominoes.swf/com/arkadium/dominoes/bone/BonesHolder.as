package com.arkadium.dominoes.bone
{
   import com.arkadium.dominoes.Stack;
   import com.arkadium.dominoes.audio.Sounds;
   import flash.display.Sprite;
   import flash.events.Event;
   import gs.TweenMax;
   
   public class BonesHolder extends Sprite implements iBonesHolder
   {
      
      protected static const DISTANCE_BETWEEN_BONES:int = 30;
      
      protected var _reference:Class = mcMyBone;
      
      protected var _selectedBone:iBone;
      
      private var _alreadyMoved:Boolean = false;
      
      protected var _arrAcceptableBones:Array;
      
      protected var _arrBones:Array;
      
      private var _isMoveAvailable:Boolean;
      
      public function BonesHolder()
      {
         super();
         this._arrBones = new Array();
         this._isMoveAvailable = false;
      }
      
      public function getBone($bone:iBone) : iBone
      {
         var bone:iBone = this._arrBones[this._arrBones.indexOf($bone)] as iBone;
         removeChild(this._arrBones[this._arrBones.indexOf($bone)]);
         this._arrBones.splice(this._arrBones.indexOf($bone),1);
         this.alignBones();
         return bone;
      }
      
      public function get alreadyMoved() : Boolean
      {
         return this._alreadyMoved;
      }
      
      public function highlightSuitableBones($bone:iBone) : Boolean
      {
         var isMoveAvailable:Boolean = false;
         var bone:iBone = null;
         this._arrAcceptableBones = new Array();
         if(Boolean($bone) && $bone.pipA == -1)
         {
            this.weightyBone.highlight(true);
            this._arrAcceptableBones.push(this.weightyBone);
            return true;
         }
         var length:int = int(this._arrBones.length);
         for(var i:int = 0; i < length; i++)
         {
            bone = this._arrBones[i] as iBone;
            bone.highlight(bone.isCross($bone));
            isMoveAvailable += bone.isCross($bone);
            if(bone.isCross($bone))
            {
               this._arrAcceptableBones.push(bone);
            }
         }
         return isMoveAvailable;
      }
      
      public function addBone($bone:iBone) : void
      {
         this._arrBones.push($bone);
         $bone.addEventListener(BasicBone.CLICK,this.onBoneClick);
         TweenMax.from($bone,0.1 + Math.random() / 5,{
            "delay":Math.random() / 5,
            "y":830
         });
         this.alignBones();
      }
      
      public function get selectedBone() : iBone
      {
         return this._selectedBone;
      }
      
      public function showTiles() : void
      {
         var bone:iBone = null;
         var length:int = int(this._arrBones.length);
         for(var i:int = 0; i < length; i++)
         {
            bone = this._arrBones[i] as iBone;
            bone.show();
         }
      }
      
      public function get reference() : *
      {
         return this._reference;
      }
      
      public function setPips($arrPips:Array) : void
      {
         var bone:iBone = null;
         var length:int = int(this._arrBones.length);
         for(var i:int = 0; i < length; i++)
         {
            bone = this._arrBones[i] as iBone;
            bone.pipA = Stack.getBoneObjectById($arrPips[i]).a;
            bone.pipB = Stack.getBoneObjectById($arrPips[i]).b;
            bone.show();
         }
      }
      
      public function get score() : int
      {
         var counter:int = 0;
         for(var i:int = 0; i < this._arrBones.length; i++)
         {
            counter += (this._arrBones[i] as BasicBone).pipA + (this._arrBones[i] as BasicBone).pipB;
            trace("counter ",counter);
         }
         return counter;
      }
      
      public function highlight($bone:iBone) : iBone
      {
         return $bone.highlight(true);
      }
      
      public function get isEmpty() : Boolean
      {
         return this._arrBones.length == 0;
      }
      
      public function clearMe() : void
      {
         for(var i:int = 0; i < this._arrBones.length; i++)
         {
            this._arrBones[i].clearMe();
            this._arrBones[i] = null;
         }
         this._arrBones = new Array();
      }
      
      public function set move($bln:Boolean) : void
      {
         this._isMoveAvailable = $bln;
      }
      
      public function get randomAcceptableBone() : iBone
      {
         var length:int = int(this._arrAcceptableBones.length);
         return this._arrAcceptableBones[int(Math.random() * length)];
      }
      
      private function alignBones() : void
      {
         for(var i:int = 0; i < this._arrBones.length; i++)
         {
            if(this._arrBones.length > 6)
            {
               TweenMax.to(this._arrBones[i],0.3 + i / 10,{"x":i * DISTANCE_BETWEEN_BONES * (1 - (this._arrBones.length - 5) / 20)});
            }
            else
            {
               TweenMax.to(this._arrBones[i],0.3 + i / 10,{"x":i * DISTANCE_BETWEEN_BONES});
            }
         }
      }
      
      public function get weightyBone() : iBone
      {
         var bone:iBone = null;
         var highestBone:iBone = this._arrBones[0] as iBone;
         var length:int = int(this._arrBones.length);
         for(var i:int = 1; i < length; i++)
         {
            bone = this._arrBones[i] as iBone;
            if(highestBone.value < bone.value)
            {
               highestBone = bone;
            }
         }
         return highestBone;
      }
      
      public function get randomBone() : iBone
      {
         var length:int = int(this._arrBones.length);
         return this._arrBones[int(Math.random() * length)];
      }
      
      protected function onBoneClick(e:Event) : void
      {
         var i:int = 0;
         this._selectedBone = e.target as iBone;
         if(this._arrAcceptableBones.indexOf(this._selectedBone) != -1)
         {
            for(i = 0; i < this._arrBones.length; i++)
            {
               if(this._arrBones[i] != this._selectedBone)
               {
                  this._arrBones[i].unselect();
               }
            }
            this._selectedBone.select();
            Sounds.instance.clickBone();
         }
         dispatchEvent(new Event(BasicBone.CLICK));
      }
      
      public function set alreadyMoved(value:Boolean) : void
      {
         this._alreadyMoved = true;
      }
   }
}

