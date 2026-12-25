class MovieEffects extends MovieClip
{
   var _action;
   var _bHoney;
   var _bKeep;
   var _category;
   var body;
   var m_active;
   var noMoving;
   var onEnterFrame;
   var bKeepWaiting = false;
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
   function Initialize(category_id, action_id, bKeep, bHoney)
   {
      _global.echo("MovieEffects::[Initialize]::category_id:" + category_id + " action_id:" + action_id + " bKeep:" + bKeep + " bHoney:" + bHoney);
      this._category = category_id != _global.CCI_PROJECTILE ? "s" : "p";
      this.m_active = true;
      this._action = action_id != 1 ? "2" : "1";
      this._bKeep = bKeep;
      this._bHoney = bHoney;
      _global.echo("this._bKeep  = " + this._bKeep);
      _global.echo("_bKeep  = " + this._bKeep);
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
         if(!this._bKeep && !this._bHoney)
         {
            this.gotoAndStop(_loc3_);
         }
         else if(this._bKeep)
         {
            this.gotoAndStop("p_1");
            this.bKeepWaiting = true;
         }
      }
      trace("MovieEffects::ActivatePostHit _frameToPlay " + _loc3_);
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
      if(this.noMoving)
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
      this.gotoAndStop(1);
      this.m_active = false;
      this.noMoving = false;
      this._visible = false;
      this._category = "";
      this._action = "";
      this._xscale = 100;
   }
}
