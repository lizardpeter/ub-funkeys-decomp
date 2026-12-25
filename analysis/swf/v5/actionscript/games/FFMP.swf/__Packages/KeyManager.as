class KeyManager
{
   var m_buffer;
   var m_down_change;
   var m_id;
   var m_position;
   var m_press_time;
   var m_pressed;
   var m_unlock;
   var m_up_change;
   var m_clickTimer = 0;
   var m_keyPress_reset = 0;
   var m_animationStart = false;
   function KeyManager()
   {
      this.m_id = 0;
      this.m_pressed = new Array(false,false,false,false,false,false,false,false,false,false,false,false);
      this.m_press_time = new Array(0,0,0,0,0,0,0,0,0,0,0,0);
      this.m_buffer = new Array();
      this.m_position = _global.CCS_LEFT;
      this.m_down_change = new Array(false,false,false,false,false,false,false,false,false,false,false,false);
      this.m_up_change = new Array(false,false,false,false,false,false,false,false,false,false,false,false);
      this.m_unlock = false;
   }
   function SetCharacter(character_id)
   {
      _global.echo("KET_MANAGER [SetCharacter]::character_id:" + character_id);
      this.m_id = character_id;
   }
   function SetPosition(character_position)
   {
      this.m_position = character_position;
   }
   function UpdateKeysState(unlock)
   {
      this.m_clickTimer += 1;
      this.m_unlock = unlock;
      var _loc6_ = new Array();
      var _loc7_ = new Array();
      if(!this.m_animationStart)
      {
         if(Key.isDown(37))
         {
            _loc6_.push(_global.KEY_L);
            this.m_keyPress_reset = 0;
         }
         else
         {
            _loc7_.push(_global.KEY_L);
         }
         if(Key.isDown(39))
         {
            _loc6_.push(_global.KEY_R);
            this.m_keyPress_reset = 0;
         }
         else
         {
            _loc7_.push(_global.KEY_R);
         }
         if(this.m_clickTimer >= 5)
         {
            if(Key.isDown(38))
            {
               _loc6_.push(_global.KEY_U);
               this.m_keyPress_reset = 0;
            }
            else
            {
               _loc7_.push(_global.KEY_U);
            }
            if(Key.isDown(40))
            {
               _loc6_.push(_global.KEY_D);
               this.m_keyPress_reset = 0;
            }
            else
            {
               _loc7_.push(_global.KEY_D);
            }
            if(Key.isDown(90))
            {
               _loc6_.push(_global.KEY_Z);
               this.m_clickTimer = 0;
               this.m_keyPress_reset = 0;
            }
            else
            {
               _loc7_.push(_global.KEY_Z);
            }
            if(Key.isDown(65))
            {
               _loc6_.push(_global.KEY_A);
               this.m_clickTimer = 0;
               this.m_keyPress_reset = 0;
            }
            else
            {
               _loc7_.push(_global.KEY_A);
            }
            if(Key.isDown(88))
            {
               _loc6_.push(_global.KEY_X);
               this.m_clickTimer = 0;
               this.m_keyPress_reset = 0;
            }
            else
            {
               _loc7_.push(_global.KEY_X);
            }
            if(Key.isDown(67))
            {
               _loc6_.push(_global.KEY_C);
               this.m_clickTimer = 0;
               this.m_keyPress_reset = 0;
            }
            else
            {
               _loc7_.push(_global.KEY_C);
            }
            if(Key.isDown(68))
            {
               _loc6_.push(_global.KEY_DD);
               this.m_clickTimer = 0;
               this.m_keyPress_reset = 0;
            }
            else
            {
               _loc7_.push(_global.KEY_DD);
            }
            if(Key.isDown(83))
            {
               _loc6_.push(_global.KEY_S);
               this.m_clickTimer = 0;
               this.m_keyPress_reset = 0;
            }
            else
            {
               _loc7_.push(_global.KEY_S);
            }
            if(Key.isDown(32))
            {
               _loc6_.push(_global.KEY_SPACE);
               this.m_clickTimer = 0;
               this.m_keyPress_reset = 0;
            }
            else
            {
               _loc7_.push(_global.KEY_SPACE);
            }
         }
      }
      if(Key.isDown(192))
      {
         _loc6_.push(192);
      }
      else
      {
         _loc7_.push(192);
      }
      this.m_keyPress_reset = this.m_keyPress_reset + 1;
      if(this.m_keyPress_reset >= _global.KEY_PRESS_RESET)
      {
         this.m_buffer.splice(0);
      }
      var _loc4_ = 0;
      while(_loc4_ < this.m_down_change.length)
      {
         this.m_down_change[_loc4_] = false;
         this.m_up_change[_loc4_] = false;
         _loc4_ = _loc4_ + 1;
      }
      var _loc9_ = _global.CCO_UNDEFINED;
      var _loc3_ = 0;
      var _loc5_;
      var _loc8_;
      while(_loc3_ < _loc6_.length)
      {
         _loc5_ = _loc6_[_loc3_];
         if(this.m_pressed[_loc5_] == false)
         {
            this.m_down_change[_loc5_] = true;
         }
         _loc8_ = this.IsCombo(_loc5_);
         if(_loc8_ != _global.CCO_UNDEFINED)
         {
            _loc9_ = _loc8_;
         }
         this.RegisterKeyPress(_loc5_);
         _loc3_ = _loc3_ + 1;
      }
      _loc3_ = 0;
      while(_loc3_ < _loc7_.length)
      {
         _loc5_ = _loc7_[_loc3_];
         if(this.m_pressed[_loc5_] == true)
         {
            this.m_up_change[_loc5_] = true;
         }
         this.ResetKeyPress(_loc5_);
         _loc3_ = _loc3_ + 1;
      }
      return !this.m_unlock ? _global.CCO_UNDEFINED : _loc9_;
   }
   function IsKeyDown(key)
   {
      if(key >= _global.KEY_L && key <= _global.KEY_V)
      {
         return this.m_pressed[key] && this.m_unlock;
      }
      return false;
   }
   function IsKeyDownOnce(key)
   {
      return this.m_down_change[key] && this.m_unlock;
   }
   function IsKeyUpOnce(key)
   {
      return this.m_up_change[key] && this.m_unlock;
   }
   function IsTimeElapsed(key, time)
   {
      if(key >= _global.KEY_L && key <= _global.KEY_V)
      {
         return getTimer() - this.m_press_time[key] >= time && this.m_unlock;
      }
      return false;
   }
   function FlushCombo(Void)
   {
      this.m_buffer.splice(0);
   }
   function IsCombo(key_flag)
   {
      if(this.m_pressed[key_flag])
      {
         return _global.CCO_UNDEFINED;
      }
      if(key_flag == _global.KEY_L)
      {
         key_flag = this.m_position != _global.CCS_RIGHT ? _global.KEY_L : _global.KEY_L;
      }
      else if(key_flag == _global.KEY_R)
      {
         key_flag = this.m_position != _global.CCS_RIGHT ? _global.KEY_R : _global.KEY_R;
      }
      this.m_buffer.push(key_flag);
      var _loc4_;
      var _loc3_;
      var _loc7_;
      _loc4_ = 0;
      var _loc5_;
      var _loc6_;
      while(_loc4_ < _global.CCO_COMBO[this.m_id].length)
      {
         _global.echo("_global.CCO_COMBO[" + this.m_id + "][" + _loc4_ + "].combo.length = " + _global.CCO_COMBO[this.m_id][_loc4_].combo.length);
         _global.echo("m_buffer.length = " + this.m_buffer.length);
         if(_global.CCO_COMBO[this.m_id][_loc4_].combo.length <= this.m_buffer.length)
         {
            _loc7_ = true;
            _loc5_ = _global.CCO_COMBO[this.m_id][_loc4_].combo.length;
            _loc6_ = this.m_buffer.length;
            _loc3_ = 0;
            while(_loc3_ < _loc5_)
            {
               _global.echo("_global.CCO_COMBO[m_id][li].combo[lz] = " + _global.CCO_COMBO[this.m_id][_loc4_].combo[_loc3_]);
               _global.echo("m_buffer[lz + (buf_len - c_len)] = " + this.m_buffer[_loc3_ + (_loc6_ - _loc5_)]);
               if(_global.CCO_COMBO[this.m_id][_loc4_].combo[_loc3_] != this.m_buffer[_loc3_ + (_loc6_ - _loc5_)])
               {
                  _global.echo("FALSE");
                  _loc7_ = false;
                  break;
               }
               _loc3_ = _loc3_ + 1;
            }
            _global.echo("");
            if(_loc7_ == true)
            {
               this.m_animationStart = true;
               if(this.m_buffer[this.m_buffer.length - 4] == 3 && this.m_id == 0 && this.m_buffer[this.m_buffer.length - 1] == 4)
               {
                  this.FlushCombo();
                  return 3;
               }
               this.FlushCombo();
               return _global.CCO_COMBO[this.m_id][_loc4_].id;
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      return _global.CCO_UNDEFINED;
   }
   function RegisterKeyPress(key)
   {
      if(!this.m_pressed[key])
      {
         this.m_pressed[key] = true;
         this.m_press_time[key] = getTimer();
      }
   }
   function ResetKeyPress(key)
   {
      this.m_pressed[key] = false;
      this.m_press_time[key] = 0;
   }
   function setAnimationStart()
   {
      this.m_animationStart = false;
   }
}
