class ScissorsClasses.Bonus
{
   var BonusArray;
   var lastBonus;
   var lastBonusTime;
   var mBonus;
   var rApp;
   function Bonus(__app)
   {
      this.rApp = __app;
      this.init();
   }
   function init(Void)
   {
      this.lastBonusTime = 0;
      this.mBonus = this.rApp.root.createEmptyMovieClip("Bonus",this.rApp.BonusDepth);
      this.BonusArray = ["freeze","turbo"];
   }
   function createPickUpBonus()
   {
      var _loc5_ = this.BonusArray[random(this.BonusArray.length)];
      if(this.lastBonus == _loc5_)
      {
         return undefined;
      }
      this.lastBonus = _loc5_;
      var _loc3_ = this.mBonus.getNextHighestDepth();
      if(_loc3_ <= 0)
      {
         _loc3_ = 10;
      }
      var _loc2_ = this.rApp.oLevel.oBoardCreator.aCloseBoard[random(this.rApp.oLevel.oBoardCreator.aCloseBoard.length)];
      while(_loc2_.bonus)
      {
         _loc2_ = this.rApp.oLevel.oBoardCreator.aCloseBoard[random(this.rApp.oLevel.oBoardCreator.aCloseBoard.length)];
      }
      var _loc4_;
      switch(_loc5_)
      {
         case "freeze":
            if(this.mBonus.freeze == undefined)
            {
               _loc4_ = this.mBonus.attachMovie("freeze","freeze",_loc3_);
               _loc2_.bonus = true;
               _loc2_.sBonus = "freeze";
               this.setNeghbBonus(_loc2_,true,"freeze");
               _loc4_.addr = _loc2_;
               _loc4_._x = _loc2_.cenX;
               _loc4_._y = _loc2_.cenY;
            }
            break;
         case "turbo":
            if(this.mBonus.turbo == undefined)
            {
               _loc4_ = this.mBonus.attachMovie("turbo","turbo",_loc3_);
               _loc2_.bonus = true;
               _loc2_.sBonus = "turbo";
               this.setNeghbBonus(_loc2_,true,"turbo");
               _loc4_.addr = _loc2_;
               _loc4_._x = _loc2_.cenX;
               _loc4_._y = _loc2_.cenY;
            }
         default:
            return;
      }
   }
   function DoBonusAction(sBonus)
   {
      if(sBonus == "freeze")
      {
         this.rApp.root.pickup1Sound.start();
         this.mBonus.freeze.addr.bonus = false;
         this.setNeghbBonus(this.mBonus.freeze.addr,false,"");
         this.mBonus.freeze.removeMovieClip();
         this.rApp.oEnemyWalker.stopAllEnemies();
         this.rApp.oEnemyWalker.freezeBonus();
         _global.setTimeout(this,"EndBonus",5000,sBonus);
      }
      if(sBonus == "turbo")
      {
         this.rApp.root.pickup2Sound.start();
         this.mBonus.turbo.addr.bonus = false;
         this.setNeghbBonus(this.mBonus.turbo.addr,false,"");
         this.mBonus.turbo.removeMovieClip();
         this.rApp.root.Qix.setSpeed(2);
         _global.setTimeout(this,"EndBonus",5000,sBonus);
      }
   }
   function DeleteBonus(sBonus)
   {
      this.mBonus[sBonus].addr.bonus = false;
      this.setNeghbBonus(this.mBonus[sBonus].addr,false,"");
      this.mBonus[sBonus].removeMovieClip();
   }
   function EndBonus(sBonus)
   {
      if(sBonus == "freeze" && !this.rApp.bPause)
      {
         this.rApp.oEnemyWalker.startAllEnemies();
      }
      if(sBonus == "turbo")
      {
         this.rApp.root.Qix.setSpeed(1);
      }
   }
   function setNeghbBonus(oPoint, flag, str)
   {
      var _loc4_ = new Array({x:1,y:0},{x:0,y:1},{x:-1,y:0},{x:0,y:-1},{x:1,y:1},{x:1,y:-1},{x:-1,y:1},{x:-1,y:-1});
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = this.rApp.oLevel.oBoardCreator.aGrid[oPoint.i + _loc4_[_loc2_].x + "_" + (oPoint.j + _loc4_[_loc2_].y)];
         if(_loc3_ != null)
         {
            _loc3_.bonus = flag;
            _loc3_.sBonus = str;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
