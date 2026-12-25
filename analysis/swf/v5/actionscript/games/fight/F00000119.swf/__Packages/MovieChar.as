class MovieChar extends MovieClip
{
   var body;
   var m_is_idle;
   var m_ps_anim;
   var m_state;
   var m_sub_state;
   var oGameWorld;
   var oResource;
   var onEnterFrame;
   var strMyName;
   var m_Flag = true;
   var m_ReadyToSend = true;
   var m_isFall = false;
   var comboSoundId = "";
   var bBlock = false;
   var bDeathAmimation = false;
   var bReadyForNextAnim = true;
   var bOpponent = false;
   var bNeedleworkComplete = true;
   var bHoneyCatch = false;
   function MovieChar()
   {
      super();
      this.m_state = _global.CS_IDLE;
      this.m_sub_state = _global.CSS_IDLE;
      this.m_ps_anim = false;
      this.m_is_idle = true;
   }
   function setGameWorld(oGW)
   {
      _global.echo("[setGameWorld]::oGW:" + oGW,1);
      this.oGameWorld = oGW;
   }
   function setOResource(oRes)
   {
      _global.echo("[setOResource]::oRes:" + oRes,1);
      this.oResource = oRes;
   }
   function setMyName(strMN)
   {
      _global.echo("[setMyName]::strMN:" + strMN,1);
      this.strMyName = !(strMN == "F00000102" || strMN == "F00000106" || strMN == "F0000010D") ? "" : "cinder";
      this.strMyName = this.strMyName != "" ? this.strMyName : (!(strMN == "F00000103" || strMN == "F00000107" || strMN == "F0000010E") ? "" : "raj");
      this.strMyName = this.strMyName != "" ? this.strMyName : (!(strMN == "F00000104" || strMN == "F00000108" || strMN == "F0000010F") ? "" : "yang");
      this.strMyName = this.strMyName != "" ? this.strMyName : (!(strMN == "F00000105" || strMN == "F0000010C" || strMN == "F00000110") ? "" : "squatch");
      this.strMyName = this.strMyName != "" ? this.strMyName : (!(strMN == "F0000011A" || strMN == "F0000011E" || strMN == "F00000125") ? "" : "ted");
      this.strMyName = this.strMyName != "" ? this.strMyName : (!(strMN == "F00000119" || strMN == "F0000011D" || strMN == "F00000124") ? "" : "bee");
      this.strMyName = this.strMyName != "" ? this.strMyName : (strMN != "F00000112" ? "" : "kane");
      this.strMyName = this.strMyName != "" ? this.strMyName : (strMN != "F00000113" ? "" : "oni");
      _global.echo("strMyName = " + this.strMyName,1);
   }
   function ChangeState(new_state)
   {
      if(this.m_state == new_state)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[ChangeState]::bDeathAmimation:" + this.bDeathAmimation,1);
      if(this.bDeathAmimation)
      {
         return undefined;
      }
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      this.m_state = new_state;
      switch(new_state)
      {
         case _global.CS_IDLE:
            this.bReadyForNextAnim = true;
            this.m_is_idle = true;
            this.gotoAndStop("ready");
            break;
         case _global.CS_MOVE:
            this.bReadyForNextAnim = true;
            this.m_is_idle = false;
            this.gotoAndStop("move");
            break;
         case _global.CS_RUN:
            this.bReadyForNextAnim = true;
            this.m_is_idle = false;
            this.gotoAndStop("run");
            break;
         case _global.CS_JUMP:
            this.bReadyForNextAnim = true;
            this.m_is_idle = false;
            this.gotoAndStop("jump");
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
      _global.echo(this.strMyName + "[ChangeSubState]::bDeathAmimation:" + this.bDeathAmimation,1);
      if(this.m_sub_state == new_sub_state)
      {
         return undefined;
      }
      if(this.bDeathAmimation)
      {
         return undefined;
      }
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      this.m_sub_state = new_sub_state;
      this.m_Flag = true;
      var _loc3_;
      switch(new_sub_state)
      {
         case _global.CSS_JUMP_UP:
            this.bReadyForNextAnim = true;
            this.body.gotoAndPlay(1);
            break;
         case _global.CSS_JUMP_DOWN:
         case _global.CSS_LANDED:
            this.gotoAndStop("jump");
            this.m_isFall = false;
            this.body.gotoAndPlay("down");
            this.FinishCurrentAnimation();
            break;
         case _global.CSS_HIT_BACK:
            this.m_is_idle = false;
            this.bReadyForNextAnim = false;
            this.gotoAndStop("hit");
            this.oResource["fx_" + this.comboSoundId].stop();
            _global.echo("hitPos = " + hitPos,1);
            this.comboSoundId = "";
            this.body.rectPKick._visible = true;
            this.body.rectPPunch._visible = false;
            if(hitPos == 0)
            {
               this.oResource.play_sound("punch_land",100,1);
               _loc3_ = random(2);
               _loc3_ = _loc3_ <= 2 ? _loc3_ : 2;
               this.body.rectPPunch.gotoAndStop(_loc3_);
               this.body.rectPPunch.mcHit.mcFlash.gotoAndPlay(1);
            }
            if(hitPos == 1)
            {
               this.oResource.play_sound("kick_land",100,1);
               _loc3_ = random(2);
               _loc3_ = _loc3_ <= 2 ? _loc3_ : 2;
               this.body.rectPKick.gotoAndStop(_loc3_);
               this.body.rectPKick.mcHit.mcFlash.gotoAndPlay(1);
            }
            if(hitPos == 2)
            {
               this.oResource.play_sound("headbutt_land",100,1);
               _loc3_ = random(2);
               _loc3_ = _loc3_ <= 2 ? _loc3_ : 2;
               this.body.rectPKick.gotoAndStop(_loc3_);
               this.body.rectPKick.mcHit.mcFlash.gotoAndPlay(1);
            }
            if(hitPos == 4)
            {
               this.oResource.play_sound("hairball_hit",100,1);
               _loc3_ = random(2);
               _loc3_ = _loc3_ <= 2 ? _loc3_ : 2;
               this.body.rectPKick.gotoAndStop(_loc3_);
               this.body.rectPKick.mcHit.mcFlash.gotoAndPlay(1);
               this.oGameWorld.hitPosition = 0;
            }
            this.FinishCurrentAnimation();
            break;
         case _global.CSS_JUMP_KICK:
         case _global.CSS_IDLE:
            this.bReadyForNextAnim = true;
            this.m_is_idle = true;
            this.gotoAndStop("ready");
         default:
            return;
      }
   }
   function ChangePosition(x, y)
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo("[ChangePosition]",1);
      this._x = x;
      this._y = y;
      this.body.shadow._y = _global.GW_GROUND_LEVEL - this._y;
   }
   function ChangeOrientation(face_dir)
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      this._xscale = 100 * face_dir;
   }
   function makeAlphaTeleport(nMcX, nXmlX)
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo("[makeAlphaTeleport]::nMcX:" + nMcX + " nXmlX:" + nXmlX);
      var _loc5_;
      if(nMcX - nXmlX > 0)
      {
         if(this._xscale > 0)
         {
            _loc5_ = this.attachMovie("teleport","mcTeleport",999);
            _global.echo("[makeAlphaTeleport]::gotoAndStop" + Math.round(Math.abs(nMcX - nXmlX) / 100));
            _loc5_.gotoAndStop("f_" + Math.round(Math.abs(nMcX - nXmlX) / 100));
         }
         else
         {
            _loc5_ = this.attachMovie("teleport","mcTeleport",999);
            _global.echo("[makeAlphaTeleport]::gotoAndStop" + Math.round(Math.abs(nMcX - nXmlX) / 100));
            _loc5_._xscale = -100;
            _loc5_.gotoAndStop("f_" + Math.round(Math.abs(nMcX - nXmlX) / 100));
         }
      }
      else if(this._xscale > 0)
      {
         _loc5_ = this.attachMovie("teleport","mcTeleport",999);
         _global.echo("[makeAlphaTeleport]::gotoAndStop" + Math.round(Math.abs(nMcX - nXmlX) / 100));
         _loc5_._xscale = -100;
         _loc5_.gotoAndStop("f_" + Math.round(Math.abs(nMcX - nXmlX) / 100));
      }
      else
      {
         _loc5_ = this.attachMovie("teleport","mcTeleport",999);
         _global.echo("[makeAlphaTeleport]::gotoAndStop" + Math.round(Math.abs(nMcX - nXmlX) / 100));
         _loc5_.gotoAndStop("f_" + Math.round(Math.abs(nMcX - nXmlX) / 100));
      }
   }
   function checkBOpponent()
   {
      if(this.bOpponent)
      {
         this.bReadyForNextAnim = true;
      }
      _global.echo("[checkBOpponent]::bOpponent:" + this.bOpponent + " bReadyForNextAnim:" + this.bReadyForNextAnim);
   }
   function PlayPunch()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayPunch]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
      this.gotoAndStop("punch");
      this.m_is_idle = false;
      this.bReadyForNextAnim = false;
      this.FinishCurrentAnimation();
   }
   function PlayHeadButt()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayHeadButt]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
      this.gotoAndStop("headbutt");
      this.m_is_idle = false;
      this.bReadyForNextAnim = false;
      this.FinishCurrentAnimation();
   }
   function PlayKick()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayKick]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
      this.gotoAndStop("kick");
      this.m_is_idle = false;
      this.bReadyForNextAnim = false;
      this.FinishCurrentAnimation();
   }
   function PlayExtendedPunch()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayExtendedPunch]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
      this.gotoAndStop("ext_punch");
      if(this.strMyName == "ted")
      {
         this.bNeedleworkComplete = false;
      }
      this.oResource.play_sound(this.strMyName + "_ext_punch",100,1);
      this.comboSoundId = this.strMyName + "_ext_punch";
      this.m_is_idle = false;
      this.bReadyForNextAnim = false;
      this.FinishCurrentAnimation();
   }
   function PlayExtendedPunch1(n)
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayExtendedPunch1]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
      this.gotoAndStop("ext_punch1");
      this.oResource.play_sound(this.strMyName + "_ext_punch1",100,1);
      this.comboSoundId = this.strMyName + "_ext_punch1";
      this.body.bodyF.gotoAndStop("F" + n);
      this.m_is_idle = false;
      this.bReadyForNextAnim = false;
      this.FinishCurrentAnimation();
   }
   function PlayAcHeadButtRvr(n)
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayAcHeadButtRvr]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
      this.gotoAndStop("headbuttRVR");
      this.m_is_idle = false;
      this.bReadyForNextAnim = false;
      this.FinishCurrentAnimation();
   }
   function PlayKickRVR(n)
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayKickRVR]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
      this.gotoAndStop("kickRVR");
      this.m_is_idle = false;
      this.bReadyForNextAnim = false;
      this.FinishCurrentAnimation();
   }
   function PlayPunchRVR(n)
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayPunchRVR]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
      this.gotoAndStop("punchRVR");
      _root.nav.debugMonitor.test.text += 1;
      this.m_is_idle = false;
      this.bReadyForNextAnim = false;
      this.FinishCurrentAnimation();
   }
   function PlayInvisible()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayInvisible]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      if(this.bDeathAmimation)
      {
         return undefined;
      }
      this.gotoAndStop("invisible");
      this.m_is_idle = false;
      this.bReadyForNextAnim = false;
      this.FinishCurrentAnimation();
   }
   function PlayBlock()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayBlock]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      if(this.bDeathAmimation)
      {
         return undefined;
      }
      if(this.m_Flag)
      {
         this.gotoAndStop("block");
         this.bBlock = true;
      }
      this.m_is_idle = false;
   }
   function PlayUnblock()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayUnblock]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      if(this.bDeathAmimation)
      {
         return undefined;
      }
      if(this.m_Flag)
      {
         this.bBlock = false;
         this.gotoAndStop("ready");
      }
      this.m_is_idle = true;
   }
   function PlayFall()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayFall]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      if(this.bDeathAmimation)
      {
         return undefined;
      }
      this.gotoAndStop("fall");
      this.m_is_idle = false;
      this.m_isFall = true;
      this.bReadyForNextAnim = false;
      this.FinishCurrentAnimation();
   }
   function PlayDeath()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayDeath]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.gotoAndStop("death");
      this.m_is_idle = false;
      this.bDeathAmimation = true;
   }
   function PlayTeleportation()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayTeleportation]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
      this.gotoAndStop("teleportation");
      this.m_is_idle = false;
      this.StartComboAnimation();
   }
   function PlayTransform()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayTransform]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
      this.gotoAndStop("transform");
      this.m_is_idle = false;
      this.FinishCurrentAnimation();
   }
   function PlayProjectileStart(category_id, action_id)
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      var _loc5_ = category_id != _global.CCI_PROJECTILE ? "s" : "p";
      var _loc4_ = action_id != 1 ? "2" : "1";
      if(this.strMyName == "ted")
      {
         _loc4_ = "3";
      }
      else if(this.strMyName == "bee")
      {
         _loc4_ = "2";
      }
      var _loc3_ = _loc5_ + "_start" + _loc4_;
      this.gotoAndStop(_loc3_);
      this.oResource.play_sound(this.strMyName + "_" + _loc3_,100,1);
      this.comboSoundId = this.strMyName + "_" + _loc3_;
      _global.echo("MovieChar::PlayProjectileStart _frameToPlay: " + _loc3_ + " strMyName:" + this.strMyName);
      this.StartComboAnimation();
      this.m_is_idle = false;
      this.bReadyForNextAnim = false;
   }
   function PlayWin()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[PlayWin]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      if(this.bDeathAmimation)
      {
         return undefined;
      }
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
         var _loc3_;
         if(this._currentframe == this._totalframes)
         {
            this._parent.m_is_idle = true;
            this._parent.m_isFall = false;
            _global.echo("[FinishCurrentAnimation]",1);
            if(!this._parent.bDeathAmimation)
            {
               _global.echo("bNeedleworkComplete = " + this._parent.bNeedleworkComplete,1);
               _global.echo("_parent.bNeedleworkComplete = " + this._parent.bNeedleworkComplete,1);
               if(!this._parent.bNeedleworkComplete)
               {
                  _global.echo("!!!!!!!!!!!!!!!!!!");
                  _loc3_ = this._parent._x - 578 * (this._parent._xscale / 100);
                  _global.echo("_parent.oGameWorld = " + this._parent.oGameWorld);
                  _global.echo("_parent.oGameWorld.CGameWorld.CharacterPositionChangeAfterNW = " + this._parent.oGameWorld.CGameWorld.CharacterPositionChangeAfterNW);
                  this._parent.oGameWorld.CGameWorld.CharacterPositionChangeAfterNW(this._parent.nMyIndex,_loc3_);
                  this._parent.bNeedleworkComplete = true;
               }
               this._parent.bReadyForNextAnim = true;
               this._parent.gotoAndStop("ready");
            }
            this.onEnterFrame = null;
         }
      };
   }
   function StartComboAnimation()
   {
      if(this.bHoneyCatch)
      {
         return undefined;
      }
      _global.echo(this.strMyName + "[StartComboAnimation]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
      this.checkBOpponent();
      if(this.bDeathAmimation || !this.bReadyForNextAnim)
      {
         return undefined;
      }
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
         _global.echo(this.strMyName + "[onEnterFrameFunction]::bDeathAmimation:" + this.bDeathAmimation + " bReadyForNextAnim:" + this.bReadyForNextAnim,1);
         this.gotoAndStop("ready");
         this.m_is_idle = true;
         this.m_ReadyToSend = true;
         this._parent.m_isFall = false;
         this.m_ps_anim = false;
         this.body.onEnterFrame = null;
         this.m_Flag = true;
         this.bReadyForNextAnim = true;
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
      this.body.rectPKick._visible = true;
      this.body.rectPPunch._visible = false;
      var _loc2_ = random(2);
      _loc2_ = _loc2_ <= 2 ? _loc2_ : 2;
      this.body.rectPPunch.gotoAndStop(_loc2_);
      this.body.rectPPunch.mcHit.mcFlash.gotoAndPlay(1);
      this.oResource.play_sound("punch_block",100,1);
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
