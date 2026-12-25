class MovieEffects extends MovieClip
{
   var _action;
   var _bHoney;
   var _bKeep;
   var _category;
   var body;
   var m_active;
   var mcEffect;
   var mcEnemy;
   var mcHoneyBorder;
   var noMoving;
   var onEnterFrame;
   var bKeepWaiting = false;
   var bHoneyStop = false;
   var bHoneyWaiting = false;
   function MovieEffects()
   {
      super();
      this.gotoAndStop(1);
      this.m_active = false;
      this.noMoving = false;
      this._x = -1000;
      this._category = "";
      this._action = "";
      this._bKeep = false;
      this._bHoney = false;
   }
   function get IsActive()
   {
      return this.m_active;
   }
   function Initialize(category_id, action_id, bKeep, bHoney, mcEnemyChar)
   {
      _global.echo("MovieEffects::[Initialize]::category_id:" + category_id + " action_id:" + action_id + " bKeep:" + bKeep + " bHoney:" + bHoney);
      this._category = category_id != _global.CCI_PROJECTILE ? "s" : "p";
      this.m_active = true;
      this._action = action_id != 1 ? "2" : "1";
      this._bKeep = bKeep;
      this._bHoney = bHoney;
      this.mcEnemy = mcEnemyChar;
      _global.echo("this._bKeep  = " + this._bKeep);
      _global.echo("_bKeep  = " + this._bKeep);
      _global.echo("this._bHoney  = " + this._bHoney);
      _global.echo("_bHoney  = " + this._bHoney);
      _global.echo("this.mcEnemy  = " + this.mcEnemy);
   }
   function Activate(character_facialVector)
   {
      _global.echo("[Activate]");
      var _loc3_ = this._category + "_" + this._action;
      this.gotoAndStop(_loc3_);
      this._xscale = 100 * character_facialVector;
      this._visible = true;
      if(this._category == "s")
      {
         this.FinishCurrentAnimation();
      }
   }
   function ActivateHit()
   {
      _global.echo("[ActivateHit]");
      trace("MovieEffects::ActivateHit");
      var _loc3_ = this._category + "_hit" + this._action;
      this.noMoving = true;
      this.ActivatePostHit();
   }
   function ActivatePostHit()
   {
      var _loc3_ = this._category + "_post" + this._action;
      this.noMoving = false;
      _global.echo("[ActivatePostHit]");
      _global.echo("this._category = " + this._category);
      if(this._category == "s")
      {
         this.Deactivate();
      }
      else
      {
         _global.echo("_bKeep = " + this._bKeep);
         _global.echo("_bHoney = " + this._bHoney);
         if(!this._bKeep && !this._bHoney)
         {
            this.gotoAndStop(_loc3_);
         }
         else
         {
            if(this._bKeep)
            {
               this.gotoAndStop("p_1");
               this.bKeepWaiting = true;
            }
            if(this._bHoney)
            {
               this.mcEffect.gotoAndPlay(2);
               this.bHoneyStop = true;
               _global.echo("mcEnemy._x = " + this.mcEnemy._x);
               this._x = this.mcEnemy._x;
               this.FinishHoneyBallAnimation();
            }
         }
      }
      trace("MovieEffects::ActivatePostHit _frameToPlay " + _loc3_);
   }
   function ActivateHoneyCatch()
   {
      this.mcEnemy.bHoneyCatch = true;
      this.mcEnemy.gotoAndStop("ready");
      this.mcEnemy.body.gotoAndStop(1);
      this.gotoAndStop("honeyBorder");
      this._x = this.mcEnemy._x;
      this._y = this.mcEnemy._y;
      this._xscale = this.mcEnemy._xscale;
      this.FinishHoneyCatchAnimation();
   }
   function FinishHoneyCatchAnimation()
   {
      _global.echo("FinishHoneyCatchAnimation");
      this.mcHoneyBorder.onEnterFrame = function()
      {
         _global.echo("curr:" + this._currentframe + " total:" + this._totalframes);
         if(this._currentframe == this._totalframes)
         {
            _global.echo("_parent = " + this._parent);
            this._parent.bHoneyStop = false;
            this._parent.mcEnemy.bHoneyCatch = false;
            this._parent.mcEnemy.body.gotoAndPlay(2);
            this._parent.Deactivate();
            this.onEnterFrame = null;
         }
      };
   }
   function FinishHoneyBallAnimation()
   {
      this.mcEffect.onEnterFrame = function()
      {
         if(this._currentframe == this._totalframes)
         {
            this._parent.ActivateHoneyCatch();
            this.onEnterFrame = null;
         }
      };
   }
   function getBKeepWaiting()
   {
      if(this.bKeepWaiting)
      {
         _global.echo("[getBKeepWaiting] true");
         this.bKeepWaiting = false;
         return true;
      }
      false;
   }
   function ChangePosition(x, y)
   {
      if(this.noMoving || this.bHoneyStop)
      {
         return undefined;
      }
      this._x = x;
      this._y = y;
   }
   function FinishCurrentAnimation()
   {
      this.body.onEnterFrame = function()
      {
         if(this._currentframe == this._totalframes)
         {
            this._parent.ActivatePostHit();
            this.onEnterFrame = null;
         }
      };
   }
   function GetAttackBox(attack_box)
   {
      attack_box[0] = attack_box[1] = attack_box[2] = attack_box[3] = 0;
      var _loc3_ = this.body.attack;
      if(_loc3_ == undefined)
      {
         return this.m_active;
      }
      var _loc4_ = this._xscale / Math.abs(this._xscale);
      attack_box[0] = _loc4_ * (_loc3_._x + this.body._x) + this._x;
      attack_box[1] = _loc3_._y + this.body._y + this._y;
      attack_box[2] = _loc3_._width;
      attack_box[3] = _loc3_._height;
      return this.m_active;
   }
   function Deactivate()
   {
      if(this.bHoneyStop)
      {
         return undefined;
      }
      this.gotoAndStop(1);
      this.m_active = false;
      this.noMoving = false;
      this._visible = false;
      this._category = "";
      this._action = "";
      this._xscale = 100;
      this.bHoneyStop = false;
   }
}
