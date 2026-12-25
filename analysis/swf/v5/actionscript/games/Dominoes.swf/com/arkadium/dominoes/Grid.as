package com.arkadium.dominoes
{
   import com.arkadium.dominoes.bone.iBone;
   import flash.utils.Dictionary;
   
   public class Grid
   {
      
      private var _direction:String;
      
      private var _rightBone:iBone;
      
      private var _leftDirection:String;
      
      private var _arrBoneWay:Array;
      
      private var _leftBone:iBone;
      
      private var _stepLeft:int;
      
      private var isLeftWayAngle:Boolean = false;
      
      private var isRightWayAngle:Boolean = false;
      
      private var _rightDirection:String;
      
      private var _stepRight:int;
      
      private var _dictBonesWay:Dictionary;
      
      private var _anglePaths:Array;
      
      public function Grid()
      {
         super();
         this.startNewLevel();
      }
      
      public function get rightDirection() : String
      {
         if(this._stepRight > this._anglePaths[3])
         {
            return this._dictBonesWay["r_" + this._anglePaths[3]];
         }
         if(this._stepRight > this._anglePaths[2])
         {
            return this._dictBonesWay["r_" + this._anglePaths[2]];
         }
         if(this._stepRight > this._anglePaths[1])
         {
            return this._dictBonesWay["r_" + this._anglePaths[1]];
         }
         if(this._stepRight > this._anglePaths[0])
         {
            return this._dictBonesWay["r_" + this._anglePaths[0]];
         }
         return "right";
      }
      
      public function startNewLevel() : void
      {
         this._stepLeft = 1;
         this._stepRight = 1;
         this.isLeftWayAngle = false;
         this.isRightWayAngle = false;
         this._leftDirection = "left";
         this._rightDirection = "right";
         this._anglePaths = [10,20,41,45];
         this.createWay();
      }
      
      public function stepLeft($isPair:Boolean) : void
      {
         if(!$isPair)
         {
            ++this._stepLeft;
         }
         ++this._stepLeft;
      }
      
      public function get rightBone() : iBone
      {
         return this._rightBone;
      }
      
      public function getDirection($isLeft:Boolean) : String
      {
         if($isLeft)
         {
            return this.leftDirection;
         }
         return this.rightDirection;
      }
      
      public function getDirectionXY($isLeft:Boolean) : Object
      {
         var XX:Number = 0;
         var YY:Number = 0;
         var currentDir:String = $isLeft ? this.leftDirection : this.rightDirection;
         switch(currentDir)
         {
            case "left":
               XX = -1;
               break;
            case "up":
               YY = -1;
               break;
            case "right":
               XX = 1;
               break;
            case "down":
               YY = 1;
         }
         return {
            "x":XX,
            "y":YY
         };
      }
      
      private function createWay() : void
      {
         this._dictBonesWay = new Dictionary();
         this._dictBonesWay["l_" + this._anglePaths[0]] = "up";
         this._dictBonesWay["l_" + this._anglePaths[1]] = "right";
         this._dictBonesWay["l_" + this._anglePaths[2]] = "down";
         this._dictBonesWay["l_" + this._anglePaths[3]] = "left";
         this._dictBonesWay["r_" + this._anglePaths[0]] = "down";
         this._dictBonesWay["r_" + this._anglePaths[1]] = "left";
         this._dictBonesWay["r_" + this._anglePaths[2]] = "up";
         this._dictBonesWay["r_" + this._anglePaths[3]] = "right";
      }
      
      public function set rightBone(value:iBone) : void
      {
         this._rightBone = value;
      }
      
      public function set leftBone($value:iBone) : void
      {
         this._leftBone = $value;
      }
      
      public function get leftBone() : iBone
      {
         return this._leftBone;
      }
      
      public function stepRight($isPair:Boolean) : void
      {
         if(!$isPair)
         {
            ++this._stepRight;
         }
         ++this._stepRight;
      }
      
      public function get leftDirection() : String
      {
         this.isLeftWayAngle = Boolean(this._anglePaths.indexOf(this._stepLeft));
         if(this._stepLeft > this._anglePaths[3])
         {
            return this._dictBonesWay["l_" + this._anglePaths[3]];
         }
         if(this._stepLeft > this._anglePaths[2])
         {
            return this._dictBonesWay["l_" + this._anglePaths[2]];
         }
         if(this._stepLeft > this._anglePaths[1])
         {
            return this._dictBonesWay["l_" + this._anglePaths[1]];
         }
         if(this._stepLeft > this._anglePaths[0])
         {
            return this._dictBonesWay["l_" + this._anglePaths[0]];
         }
         return "left";
      }
   }
}

