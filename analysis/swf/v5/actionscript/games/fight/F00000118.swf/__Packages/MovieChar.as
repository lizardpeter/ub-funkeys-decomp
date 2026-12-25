class MovieChar extends MovieClip
{
   var body;
   var m_is_idle;
   var m_ps_anim;
   var m_state;
   var m_sub_state;
   var onEnterFrame;
   var m_Flag = true;
   var m_ReadyToSend = true;
   var m_isFall = false;
   function MovieChar()
   {
      super();
      this.m_state = _global.CS_IDLE;
      this.m_sub_state = _global.CSS_IDLE;
      this.m_ps_anim = false;
      this.m_is_idle = true;
   }
   function ChangeState(new_state)
   {
      if(this.m_state == new_state)
      {
         return undefined;
      }
      this.m_state = new_state;
      switch(new_state)
      {
         case _global.CS_IDLE:
            this.gotoAndStop("ready");
            this.m_is_idle = true;
            break;
         case _global.CS_MOVE:
            this.gotoAndStop("move");
            this.m_is_idle = false;
            break;
         case _global.CS_RUN:
            this.gotoAndStop("run");
            this.m_is_idle = false;
            break;
         case _global.CS_JUMP:
            this.gotoAndStop("jump");
            this.m_is_idle = false;
            break;
         case _global.CS_TELEPORTATION:
            this.gotoAndStop("teleportation");
            this.m_is_idle = false;
         default:
            return;
      }
   }
   function ChangeSubState(new_sub_state, hitPos)
   {
      if(this.m_sub_state == new_sub_state)
      {
         return undefined;
      }
      this.m_sub_state = new_sub_state;
      this.m_Flag = true;
      var _loc3_;
      switch(new_sub_state)
      {
         case _global.CSS_JUMP_UP:
            this.body.gotoAndPlay(1);
            break;
         case _global.CSS_JUMP_DOWN:
            this.body.gotoAndPlay(18);
            break;
         case _global.CSS_LANDED:
            this.m_isFall = false;
            break;
         case _global.CSS_HIT_BACK:
            this.gotoAndStop("hit");
            if(hitPos == 0)
            {
               this.body.rectPPunch._visible = true;
               this.body.rectPKick._visible = false;
               _loc3_ = random(2);
               _loc3_ = _loc3_ <= 2 ? _loc3_ : 2;
               _global.echo("rectPKick nFrame  = " + _loc3_,1);
               this.body.rectPPunch.gotoAndStop(_loc3_);
               this.body.rectPPunch.mcHit.mcFlash.gotoAndPlay(1);
            }
            if(hitPos == 1)
            {
               this.body.rectPKick._visible = true;
               this.body.rectPPunch._visible = false;
               _loc3_ = random(2);
               _loc3_ = _loc3_ <= 2 ? _loc3_ : 2;
               _global.echo("rectPKick nFrame  = " + _loc3_,1);
               this.body.rectPKick.gotoAndStop(_loc3_);
               this.body.rectPKick.mcHit.mcFlash.gotoAndPlay(1);
            }
            this.m_is_idle = false;
            this.FinishCurrentAnimation();
            break;
         case _global.CSS_JUMP_KICK:
         case _global.CSS_IDLE:
            this.gotoAndStop("ready");
            this.m_is_idle = true;
         default:
            return;
      }
   }
   function ChangePosition(x, y)
   {
      this._x = x;
      this._y = y;
      this.body.shadow._y = _global.GW_GROUND_LEVEL - this._y;
   }
   function ChangeOrientation(face_dir)
   {
      this._xscale = 100 * face_dir;
   }
   function PlayPunch()
   {
      this.gotoAndStop("punch");
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayHeadButt()
   {
      this.gotoAndStop("headbutt");
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayKick()
   {
      this.gotoAndStop("kick");
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayExtendedPunch()
   {
      this.gotoAndStop("ext_punch");
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayExtendedPunch1(n)
   {
      this.gotoAndStop("ext_punch1");
      this.body.bodyF.gotoAndStop("F" + n);
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayAcHeadButtRvr(n)
   {
      this.gotoAndStop("headbuttRVR");
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayKickRVR(n)
   {
      this.gotoAndStop("kickRVR");
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayPunchRVR(n)
   {
      this.gotoAndStop("punchRVR");
      _root.nav.debugMonitor.test.text += 1;
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayInvisible()
   {
      this.gotoAndStop("invisible");
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayBlock()
   {
      if(this.m_Flag)
      {
         this.gotoAndStop("block");
      }
      this.m_is_idle = false;
   }
   function PlayUnblock()
   {
      if(this.m_Flag)
      {
         this.gotoAndStop("ready");
      }
      this.m_is_idle = true;
   }
   function PlayFall()
   {
      this.gotoAndStop("fall");
      this.m_is_idle = false;
      this.m_isFall = true;
      this.FinishCurrentAnimation();
   }
   function PlayDeath()
   {
      this.gotoAndStop("death");
      this.m_is_idle = false;
   }
   function PlayTeleportation()
   {
      this.gotoAndStop("teleportation");
      this.m_is_idle = false;
      this.StartComboAnimation();
   }
   function PlayTransform()
   {
      this.gotoAndStop("transform");
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayProjectileStart(category_id, action_id)
   {
      var _loc5_ = category_id != _global.CCI_PROJECTILE ? "s" : "p";
      var _loc4_ = action_id != 1 ? "2" : "1";
      var _loc3_ = _loc5_ + "_start" + _loc4_;
      this.gotoAndStop(_loc3_);
      _global.echo("MovieChar::PlayProjectileStart _frameToPlay: " + _loc3_);
      this.StartComboAnimation();
      this.m_is_idle = false;
   }
   function PlayWin()
   {
      this.gotoAndStop("win");
      this.m_is_idle = false;
   }
   function GetAttackBox(attack_box)
   {
      attack_box[0] = attack_box[1] = attack_box[2] = attack_box[3] = 0;
      var _loc3_ = this.body.attack;
      if(_loc3_ == undefined)
      {
         return undefined;
      }
      var _loc4_ = this._xscale / Math.abs(this._xscale);
      attack_box[0] = _loc4_ * (_loc3_._x + this.body._x) + this._x;
      attack_box[1] = _loc3_._y + this.body._y + this._y;
      attack_box[2] = _loc3_._width;
      attack_box[3] = _loc3_._height;
   }
   function GetHitBox(hit_box)
   {
      hit_box[0] = hit_box[1] = hit_box[2] = hit_box[3] = 0;
      var _loc3_ = this.body.hit;
      if(_loc3_ == undefined)
      {
         return undefined;
      }
      var _loc4_ = this._xscale / Math.abs(this._xscale);
      hit_box[0] = _loc4_ * (_loc3_._x + this.body._x) + this._x;
      hit_box[1] = _loc3_._y + this.body._y + this._y;
      hit_box[2] = _loc3_._width;
      hit_box[3] = _loc3_._height;
   }
   function FinishCurrentAnimation()
   {
      this.body.onEnterFrame = function()
      {
         if(this._currentframe == this._totalframes)
         {
            this._parent.gotoAndStop("ready");
            this._parent.m_is_idle = true;
            this._parent.m_isFall = false;
            this.onEnterFrame = null;
         }
      };
   }
   function StartComboAnimation()
   {
      this.body.onEnterFrame = mx.utils.Delegate.create(this,this.onEnterFrameFunction);
   }
   function onEnterFrameFunction()
   {
      if(this.body.projectile != undefined)
      {
         _global.echo("body.projectile != undefined",1);
         this.m_ps_anim = true;
         this.body.projectile = undefined;
      }
      else
      {
         this.m_ps_anim = false;
         this.m_Flag = false;
      }
      if(this.body._currentframe == this.body._totalframes)
      {
         this.gotoAndStop("ready");
         this.m_is_idle = true;
         this.m_ReadyToSend = true;
         this._parent.m_isFall = false;
         this.m_ps_anim = false;
         this.body.onEnterFrame = null;
         this.m_Flag = true;
      }
   }
   function get IsReadyToSend()
   {
      return this.m_ReadyToSend;
   }
   function set IsReadyToSend(ready)
   {
      this.m_ReadyToSend = ready;
   }
   function get IsProj()
   {
      return this.m_Flag;
   }
   function setIsProj()
   {
      this.m_Flag = true;
   }
   function BlockHit()
   {
      this.body.rectP._visible = true;
      this.body.rectP.gotoAndPlay(1);
   }
   function get IsPSAnimationOver()
   {
      if(this.m_ps_anim)
      {
         this.m_ps_anim = false;
         return true;
      }
      return false;
   }
   function get IsIdle()
   {
      return this.m_is_idle;
   }
   function get IsFall()
   {
      return this.m_isFall;
   }
   function setIsFall()
   {
      this.m_isFall = false;
   }
}
