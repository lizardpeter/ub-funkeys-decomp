package com.arkadium.worms.game.player.body
{
   import com.arkadium.worms.common.SoundManager;
   import com.arkadium.worms.game.display.ExtMovieClip;
   import com.arkadium.worms.game.player.events.MenuEvent;
   import com.arkadium.worms.game.weapon.data.WeaponType;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol189")]
   public class WeaponMenu extends ExtMovieClip
   {
      
      public var _sbtItemJump:MovieClip;
      
      private var _iBigRockets:int = 0;
      
      private var _iLasers:int = 0;
      
      public var _sbtItemMines:MovieClip;
      
      public var _sbtItemLaser:MovieClip;
      
      private var _iExtraMoves:int = 1;
      
      public var _sbtItemBlackHole:MovieClip;
      
      private var _iExtraBonuses:int = 0;
      
      public var _sbtItemRocket:MovieClip;
      
      private var _iWeapon:int;
      
      public var _sbtItemBigRocket:MovieClip;
      
      private var _iMines:int = 0;
      
      private var _iBlackHoles:int = 0;
      
      public function WeaponMenu()
      {
         stop();
         super();
      }
      
      public function set ammoExtraMoves(param1:int) : void
      {
         _iExtraMoves = param1;
         _sbtItemJump._tfNum.text = (_iExtraMoves + _iExtraBonuses).toString();
      }
      
      public function set ammoMines(param1:int) : void
      {
         _iMines = param1;
         _sbtItemMines._tfNum.text = param1.toString();
      }
      
      private function onOpenMenu() : void
      {
         lock(false);
         stop();
      }
      
      override public function init(param1:Event = null) : void
      {
         super.init();
         _sbtItemBigRocket.buttonMode = _sbtItemRocket.buttonMode = _sbtItemBlackHole.buttonMode = true;
         _sbtItemMines.buttonMode = _sbtItemLaser.buttonMode = _sbtItemJump.buttonMode = true;
         removeEventListener(Event.ADDED_TO_STAGE,init);
         gotoAndStop(1);
      }
      
      private function onCloseMenu() : void
      {
         stop();
         dispatchEvent(new MenuEvent(MenuEvent.CLOSE));
      }
      
      public function set ammoBlackHole(param1:int) : void
      {
         _iBlackHoles = param1;
         _sbtItemBlackHole._tfNum.text = param1.toString();
      }
      
      public function set ammoExtraBonuses(param1:int) : void
      {
         _iExtraBonuses = param1;
         _sbtItemJump._tfNum.text = (_iExtraMoves + _iExtraBonuses).toString();
      }
      
      public function set ammoBigRockets(param1:int) : void
      {
         _iBigRockets = param1;
         _sbtItemBigRocket._tfNum.text = param1.toString();
      }
      
      public function lock(param1:Boolean = true) : *
      {
         if(param1)
         {
            _sbtItemJump.removeEventListener(MouseEvent.CLICK,onWeaponSelect);
            _sbtItemRocket.removeEventListener(MouseEvent.CLICK,onWeaponSelect);
            _sbtItemBlackHole.removeEventListener(MouseEvent.CLICK,onWeaponSelect);
            _sbtItemBigRocket.removeEventListener(MouseEvent.CLICK,onWeaponSelect);
            _sbtItemLaser.removeEventListener(MouseEvent.CLICK,onWeaponSelect);
            _sbtItemMines.removeEventListener(MouseEvent.CLICK,onWeaponSelect);
         }
         else
         {
            _sbtItemRocket.addEventListener(MouseEvent.CLICK,onWeaponSelect);
            if(_iExtraMoves + _iExtraBonuses > 0)
            {
               _sbtItemJump.addEventListener(MouseEvent.CLICK,onWeaponSelect);
               _sbtItemJump.buttonMode = true;
            }
            else
            {
               _sbtItemJump.buttonMode = false;
            }
            if(_iBlackHoles > 0)
            {
               _sbtItemBlackHole.addEventListener(MouseEvent.CLICK,onWeaponSelect);
               _sbtItemBlackHole.buttonMode = true;
            }
            else
            {
               _sbtItemBlackHole.buttonMode = false;
            }
            if(_iBigRockets > 0)
            {
               _sbtItemBigRocket.addEventListener(MouseEvent.CLICK,onWeaponSelect);
               _sbtItemBigRocket.buttonMode = true;
            }
            else
            {
               _sbtItemBigRocket.buttonMode = false;
            }
            if(_iLasers > 0)
            {
               _sbtItemLaser.addEventListener(MouseEvent.CLICK,onWeaponSelect);
               _sbtItemLaser.buttonMode = true;
            }
            else
            {
               _sbtItemLaser.buttonMode = false;
            }
            if(_iMines > 0)
            {
               _sbtItemMines.addEventListener(MouseEvent.CLICK,onWeaponSelect);
               _sbtItemMines.buttonMode = true;
            }
            else
            {
               _sbtItemMines.buttonMode = false;
            }
         }
      }
      
      private function onWeaponSelect(param1:MouseEvent) : void
      {
         _iWeapon = 0;
         switch(param1.currentTarget)
         {
            case _sbtItemJump:
               trace(" JUMP! ");
               SoundManager.getInstance().playSound("choose_move");
               _iWeapon = WeaponType.JUMP;
               break;
            case _sbtItemRocket:
               trace(" ROCKET! ");
               SoundManager.getInstance().playSound("aim_weapon");
               _iWeapon = WeaponType.ROCKET;
               break;
            case _sbtItemBlackHole:
               trace(" BLACK HOLE! ");
               SoundManager.getInstance().playSound("aim_weapon");
               _iWeapon = WeaponType.BLACK_HOLE;
               break;
            case _sbtItemBigRocket:
               trace(" ROCKET! ");
               SoundManager.getInstance().playSound("aim_weapon");
               _iWeapon = WeaponType.BIG_ROCKET;
               break;
            case _sbtItemLaser:
               trace(" LASER! ");
               SoundManager.getInstance().playSound("aim_weapon");
               _iWeapon = WeaponType.LASER;
               break;
            case _sbtItemMines:
               trace(" MINES! ");
               SoundManager.getInstance().playSound("aim_weapon");
               _iWeapon = WeaponType.MINE;
         }
         lock(true);
         dispatchEvent(new MenuEvent(MenuEvent.WEAPON_SELECTED,_iWeapon));
         play();
         param1.updateAfterEvent();
      }
      
      public function set ammoLaser(param1:int) : void
      {
         _iLasers = param1;
         _sbtItemLaser._tfNum.text = param1.toString();
      }
   }
}

