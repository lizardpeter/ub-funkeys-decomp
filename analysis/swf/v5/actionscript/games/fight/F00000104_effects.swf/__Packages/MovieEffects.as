class MovieEffects extends MovieClip
{
   var _action;
   var _category;
   var body;
   var m_active;
   var noMoving;
   var onEnterFrame;
   function MovieEffects()
   {
      super();
      this.gotoAndStop(1);
      this.m_active = false;
      this.noMoving = false;
      this._x = -1000;
      this._category = "";
      this._action = "";
   }
   function get IsActive()
   {
      return this.m_active;
   }
   function Initialize(category_id, action_id)
   {
      _global.echo("MovieEffects::[Initialize]::category_id:" + category_id + " action_id:" + action_id);
      this._category = category_id != _global.CCI_PROJECTILE ? "s" : "p";
      this.m_active = true;
      this._action = action_id != 1 ? "2" : "1";
   }
   function Activate(character_facialVector)
   {
      var _loc2_ = this._category + "_" + this._action;
      this.gotoAndStop(_loc2_);
      this._xscale = 100 * character_facialVector;
      this._visible = true;
      if(this._category == "s")
      {
         this.FinishCurrentAnimation();
      }
   }
   function ActivateHit()
   {
      trace("MovieEffects::ActivateHit");
      var _loc2_ = this._category + "_hit" + this._action;
      this.noMoving = true;
      this.gotoAndStop(_loc2_);
      this.FinishCurrentAnimation();
   }
   function ActivatePostHit()
   {
      var _loc2_ = this._category + "_post" + this._action;
      this.noMoving = false;
      if(this._category == "s")
      {
         this.Deactivate();
      }
      else
      {
         this.gotoAndStop(_loc2_);
      }
      trace("MovieEffects::ActivatePostHit _frameToPlay " + _loc2_);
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
