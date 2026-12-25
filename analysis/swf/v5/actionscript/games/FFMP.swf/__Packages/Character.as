class Character
{
   var C_GRAVITY;
   var C_HALF_WIDTH;
   var C_JUMP_VELOCITY;
   var C_MOVE_SPEED;
   var C_RUN_SPEED;
   var m_acceleration;
   var m_aux_dir;
   var m_aux_state;
   var m_aux_x;
   var m_code;
   var m_current_speed;
   var m_direction;
   var m_face_dir;
   var m_handler;
   var m_health;
   var m_hit_back;
   var m_life_cntr;
   var m_locked;
   var m_move_dir;
   var m_move_stamp;
   var m_my_index;
   var m_opponent_x;
   var m_owner;
   var m_pre_jump_dir;
   var m_prev_face_dir;
   var m_rac;
   var m_resource;
   var m_speed;
   var m_state;
   var m_step_x;
   var m_step_y;
   var m_strike_dir;
   var m_sub_state;
   var m_world;
   var m_x;
   var m_y;
   var strCharType;
   function Character(owner, my_index)
   {
      this.m_owner = owner;
      this.m_my_index = my_index;
      this.m_code = _global.CC_NOAH;
      this.m_state = _global.CS_IDLE;
      this.m_sub_state = _global.CSS_IDLE;
      this.m_face_dir = -1;
      this.m_prev_face_dir = this.m_face_dir * 2;
      this.m_move_stamp = 0;
      this.m_aux_state = _global.CS_IDLE;
      this.m_aux_dir = 0;
      this.m_aux_x = 0;
      this.m_locked = false;
      this.m_x = 0;
      this.m_y = 0;
      this.m_direction = 0;
      this.m_step_x = 0;
      this.m_step_y = 0;
      this.m_opponent_x = 0;
      this.m_hit_back = 0;
      this.m_strike_dir = 0;
      this.m_move_dir = 0;
      this.m_pre_jump_dir = 0;
      this.m_current_speed = 0;
      this.m_health = _global.GW_HEALTH_MAX;
      this.m_acceleration = 0;
      this.m_speed = 0;
      this.m_rac = 0;
   }
   function RegisterHandler(handler_id, handler)
   {
      this.m_handler[handler_id] = handler;
   }
   function RegisterWorldHandler(handler_id, handler)
   {
      this.m_world[handler_id] = handler;
   }
   function SetCharacter(code, resource_class)
   {
      this.m_resource = resource_class;
      _global.echo("[SetCharacter]::code:" + code);
      this.m_code = this.m_resource.CharParams(code).code;
      this.C_HALF_WIDTH = this.m_resource.CharParams(code).half_width;
      this.C_MOVE_SPEED = this.m_resource.CharParams(code).move_speed;
      this.C_RUN_SPEED = this.m_resource.CharParams(code).run_speed;
      this.C_JUMP_VELOCITY = this.m_resource.CharParams(code).jump_velocity;
      this.C_GRAVITY = this.m_resource.CharParams(code).gravity;
      this.strCharType = this.m_resource.CharParams(code).chType;
   }
   function get X()
   {
      return this.m_x;
   }
   function get Y()
   {
      return this.m_y;
   }
   function set X(x)
   {
      var _loc2_ = this.m_x;
      this.m_x = int(x);
      if(_loc2_ != this.m_x)
      {
         this.m_owner.OnCharacterPositionChange(this.m_my_index,this.m_x,this.m_y);
      }
   }
   function set XAfterNW(x)
   {
      var _loc2_ = this.m_x;
      this.m_x = int(x);
      if(_loc2_ != this.m_x)
      {
         this.m_owner.onCharacterPositionChangeAfterNW(this.m_my_index,this.m_x,this.m_y);
      }
   }
   function set Y(y)
   {
      var _loc3_ = this.m_y;
      if(y == undefined)
      {
         this.m_y = _global.GW_GROUND_LEVEL;
      }
      else
      {
         this.m_y = int(y);
      }
      if(_loc3_ != this.m_y)
      {
         this.m_owner.OnCharacterPositionChange(this.m_my_index,this.m_x,this.m_y);
      }
   }
   function get MyIndex()
   {
      return this.m_my_index;
   }
   function get CharacterCode()
   {
      return this.m_code;
   }
   function get FacialVector()
   {
      return !(this.m_direction != 0 && this.m_state != _global.CS_MOVE) ? this.m_face_dir : - this.m_direction;
   }
   function get FacialDirection()
   {
      return this.m_face_dir;
   }
   function get State()
   {
      return this.m_state;
   }
   function get MovementDirection()
   {
      return this.m_move_dir;
   }
   function get CurrentSpeed()
   {
      return this.m_current_speed;
   }
   function get JumpSpeed()
   {
      return this.m_step_y;
   }
   function get Locked()
   {
      return this.m_locked;
   }
   function set Locked(locked)
   {
      this.m_locked = locked;
   }
   function get Health()
   {
      return this.m_health;
   }
   function set Health(health)
   {
      if(health < 0)
      {
         health = 0;
      }
      var _loc2_ = this.m_health;
      this.m_health = health;
      if(_loc2_ != this.m_health)
      {
         this.m_owner.OnHealthChange(this.m_my_index,_loc2_,this.m_health);
      }
   }
   function get RAC()
   {
      return this.m_rac;
   }
   function IncreaseRAC()
   {
      this.m_rac = this.m_rac + 1;
   }
   function get LifeCounter()
   {
      return this.m_life_cntr;
   }
   function set LifeCounter(life_cntr)
   {
      if(life_cntr < 0)
      {
         life_cntr = 0;
      }
      this.m_life_cntr = life_cntr;
      this.m_owner.OnLifeChange(this.m_my_index,this.m_life_cntr);
   }
   function get AuxState()
   {
      return this.m_aux_state;
   }
   function set AuxState(aux_state)
   {
      this.m_aux_state = aux_state;
   }
   function get AuxX()
   {
      return this.m_aux_x;
   }
   function set AuxX(aux_x)
   {
      this.m_aux_x = int(aux_x);
   }
   function get PhysicConstants()
   {
      var _loc2_ = new Object();
      _loc2_ = {half_width:this.C_HALF_WIDTH,move_speed:this.C_MOVE_SPEED,run_speed:this.C_RUN_SPEED,jump_velocity:this.C_JUMP_VELOCITY,gravity:this.C_GRAVITY};
      return _loc2_;
   }
   function ReduceHealth(reduction)
   {
      var _loc3_ = this.m_health;
      this.m_health -= Math.min(this.m_health,reduction);
      _global.GW_CHANGE_HEALTH = this.m_health;
      if(_loc3_ != this.m_health)
      {
         this.m_owner.OnHealthChange(this.m_my_index,_loc3_,this.m_health);
      }
   }
   function RemoveLife()
   {
      if(this.m_life_cntr == 0)
      {
         return undefined;
      }
      this.m_life_cntr = this.m_life_cntr - 1;
      this.m_owner.OnLifeChange(this.m_my_index,this.m_life_cntr);
   }
   function Reset()
   {
      this.m_state = _global.CS_IDLE;
      this.m_sub_state = _global.CSS_IDLE;
      this.m_face_dir = -1;
      this.m_prev_face_dir = this.m_face_dir * 2;
      this.m_move_stamp = 0;
      this.m_aux_state = _global.CS_IDLE;
      this.m_aux_dir = 0;
      this.m_aux_x = 0;
      this.m_locked = false;
      this.m_x = 0;
      this.m_y = 0;
      this.m_direction = 0;
      this.m_step_x = 0;
      this.m_step_y = 0;
      this.m_opponent_x = 0;
      this.m_hit_back = 0;
      this.m_strike_dir = 0;
      this.m_move_dir = 0;
      this.m_pre_jump_dir = 0;
      this.m_current_speed = 0;
      this.m_health = _global.GW_HEALTH_MAX;
      this.m_acceleration = 0;
      this.m_speed = 0;
      this.m_rac = 0;
   }
   function StartMoving(direction)
   {
      if(this.m_hit_back >= 1)
      {
         return undefined;
      }
      if(this.m_state != _global.CS_IDLE && this.m_state != _global.CS_JUMP)
      {
         return undefined;
      }
      direction = int(direction);
      if(direction != -1 && direction != 0 && direction != 1)
      {
         return undefined;
      }
      this.m_step_x = 0;
      this.m_direction = direction;
      this.m_pre_jump_dir = this.m_move_dir = direction;
      var _loc4_;
      if(this.m_state == _global.CS_IDLE)
      {
         _loc4_ = this.m_state;
         this.m_state = _global.CS_MOVE;
         if(_loc4_ != this.m_state)
         {
            this.m_owner.OnCharacterStateChange(this.m_my_index,_loc4_,this.m_state);
         }
         this.m_acceleration = this.C_MOVE_SPEED * _global.GW_ACC_MODIFIER;
         this.m_speed = this.C_MOVE_SPEED;
         this.m_move_stamp = getTimer();
      }
      else
      {
         this.m_acceleration = this.C_RUN_SPEED * _global.GW_JUMP_MODIFIER;
         this.m_speed = this.C_RUN_SPEED * _global.GW_JUMP_MODIFIER;
      }
      _global.echo("Character::StartMoving ()");
   }
   function StartRunning()
   {
      if(this.m_hit_back >= 1)
      {
         return undefined;
      }
      if(this.m_state != _global.CS_MOVE)
      {
         return undefined;
      }
      if(this.m_step_x == 0)
      {
         return undefined;
      }
      var _loc3_ = this.m_state;
      this.m_state = _global.CS_RUN;
      if(_loc3_ != this.m_state)
      {
         this.m_owner.OnCharacterStateChange(this.m_my_index,_loc3_,this.m_state);
      }
      this.m_acceleration = this.C_RUN_SPEED * _global.GW_ACC_MODIFIER;
      this.m_speed = this.C_RUN_SPEED;
      _global.echo("Character::StartRunning ()");
   }
   function StartJumping()
   {
      if(this.m_hit_back >= 1)
      {
         return undefined;
      }
      if(this.m_state == _global.CS_JUMP)
      {
         return undefined;
      }
      var _loc3_ = this.m_state;
      this.m_state = _global.CS_JUMP;
      if(_loc3_ != this.m_state)
      {
         this.m_owner.OnCharacterStateChange(this.m_my_index,_loc3_,this.m_state);
      }
      _loc3_ = this.m_sub_state;
      this.m_sub_state = _global.CSS_JUMP_UP;
      if(_loc3_ != this.m_sub_state)
      {
         this.m_owner.OnCharacterSubStateChange(this.m_my_index,_loc3_,this.m_sub_state);
      }
      this.m_step_y = this.C_JUMP_VELOCITY;
      this.m_pre_jump_dir = this.m_move_dir;
      _global.echo("Character::StartJumping ()");
   }
   function StopMoving()
   {
      if(this.m_hit_back >= 1)
      {
         return undefined;
      }
      this.m_direction = 0;
      if(this.m_state != _global.CS_MOVE && this.m_state != _global.CS_RUN)
      {
         return undefined;
      }
      var _loc3_ = this.m_state;
      this.m_state = _global.CS_IDLE;
      if(_loc3_ != this.m_state)
      {
         this.m_owner.OnCharacterStateChange(this.m_my_index,_loc3_,this.m_state);
      }
      _global.echo("Character::StopMoving ()");
   }
   function StopImmediately()
   {
      var _loc3_;
      if(this.m_state != _global.CS_JUMP)
      {
         _loc3_ = this.m_state;
         this.m_state = _global.CS_IDLE;
         if(_loc3_ != this.m_state)
         {
            this.m_owner.OnCharacterStateChange(this.m_my_index,_loc3_,this.m_state);
         }
      }
      this.m_hit_back = 0;
      this.m_direction = 0;
      this.m_move_dir = 0;
      this.m_step_x = 0;
      this.m_speed = 0;
      this.m_acceleration = 0;
      _global.echo("Character::StopImmediately ()");
   }
   function StopJumping()
   {
      if(this.m_hit_back >= 1)
      {
         return undefined;
      }
      if(this.m_state != _global.CS_JUMP)
      {
         return undefined;
      }
      var _loc3_ = this.m_state;
      this.m_state = _global.CS_IDLE;
      if(_loc3_ != this.m_state)
      {
         this.m_owner.OnCharacterStateChange(this.m_my_index,_loc3_,this.m_state);
      }
      _loc3_ = this.m_sub_state;
      this.m_sub_state = _global.CSS_LANDED;
      if(_loc3_ != this.m_sub_state)
      {
         this.m_owner.OnCharacterSubStateChange(this.m_my_index,_loc3_,this.m_sub_state);
      }
      this.m_step_y = 0;
      this.m_y = _global.GW_GROUND_LEVEL;
      this.m_strike_dir = 0;
      if(this.m_pre_jump_dir != 0)
      {
         if(Key.getCode() == 88 && Key.isDown(37))
         {
            this.StartMoving(-1);
         }
         else if(Key.getCode() == 88 && Key.isDown(39))
         {
            this.StartMoving(1);
         }
         else if(Key.isDown(37) || Key.isDown(39))
         {
            this.StartMoving(this.m_pre_jump_dir);
         }
         else
         {
            this.StartMoving(0);
         }
         this.StartRunning();
      }
      _global.echo("Character::StopJumping ()");
   }
   function Drop(x, y)
   {
      this.X = x;
      this.Y = y;
      var _loc3_ = this.m_sub_state;
      this.m_sub_state = _global.CSS_JUMP_DOWN;
      this.m_owner.OnCharacterSubStateChange(this.m_my_index,_loc3_,this.m_sub_state);
      this.m_step_y = 0;
      this.m_pre_jump_dir = 0;
      _global.echo("Character::Drop ()");
   }
   function TransformCharCode(code)
   {
      this.m_code = code;
   }
   function SetHitBack(hit_back)
   {
      _global.echo("[SetHitBack]");
      if(this.m_hit_back >= 1 || hit_back < 1)
      {
         return undefined;
      }
      this.m_hit_back = hit_back;
      this.m_move_dir = this.m_x == this.m_opponent_x ? - this.m_face_dir : (this.m_x - this.m_opponent_x) / Math.abs(this.m_x - this.m_opponent_x);
      this.m_step_x = hit_back;
      this.m_acceleration = hit_back;
      var _loc3_ = this.m_sub_state;
      this.m_sub_state = _global.CSS_HIT_BACK;
      if(_loc3_ != this.m_sub_state)
      {
         this.m_owner.OnCharacterSubStateChange(this.m_my_index,_loc3_,this.m_sub_state);
      }
   }
   function DoJumpKick()
   {
      if(this.m_state != _global.CS_JUMP)
      {
         return false;
      }
   }
   function UpdatePosition(opponent_x)
   {
      this.m_opponent_x = opponent_x;
      if(getTimer() - this.m_move_stamp >= _global.GW_RUNNING_DELAY)
      {
         this.StartRunning();
      }
      var _loc12_ = !(this.m_state == _global.CS_MOVE || this.m_state == _global.CS_RUN || this.m_state == _global.CS_JUMP) ? 0 : 1;
      var _loc7_ = (this.m_direction + (this.m_step_y >= 0 ? 0 : this.m_strike_dir)) * _loc12_ * Number(this.m_hit_back == 0);
      _loc7_ = Math.min(Math.max(_loc7_,-1),1);
      var _loc8_ = Math.abs(Math.round(this.m_speed * _global.GV_FPS_MODIFIER) * _loc7_ + this.m_hit_back);
      this.m_step_x += Math.abs(Math.round(this.m_acceleration * _global.GV_FPS_MODIFIER) * Number(_loc8_ > this.m_step_x));
      this.m_step_x -= Math.abs(Math.round(this.m_acceleration * _global.GV_FPS_MODIFIER) * Number(_loc8_ < this.m_step_x));
      if(this.m_step_x < 0)
      {
         this.m_step_x = 0;
      }
      var _loc3_ = this.NormalizeStepX();
      this.m_current_speed = _loc3_;
      var _loc4_ = this.m_x;
      this.m_x += _loc3_;
      if(this.m_x <= this.m_opponent_x)
      {
         this.m_face_dir = -1;
      }
      else
      {
         this.m_face_dir = 1;
      }
      var _loc11_ = this.m_y;
      var _loc9_;
      if(this.m_step_y != 0 || this.m_y < _global.GW_GROUND_LEVEL)
      {
         this.m_y -= this.m_step_y * _global.GV_FPS_MODIFIER;
         this.m_step_y -= this.C_GRAVITY * _global.GV_FPS_MODIFIER;
         this.m_y = int(Math.min(this.m_y,_global.GW_GROUND_LEVEL));
         _loc9_ = this.m_sub_state;
         this.m_sub_state = this.m_step_y <= 0 ? (this.m_strike_dir == 0 ? _global.CSS_JUMP_DOWN : _global.CSS_JUMP_KICK) : _global.CSS_JUMP_UP;
         if(_loc9_ != this.m_sub_state)
         {
            this.m_owner.OnCharacterSubStateChange(this.m_my_index,_loc9_,this.m_sub_state);
         }
         if(this.m_y >= _global.GW_GROUND_LEVEL)
         {
            this.StopJumping();
         }
      }
      if(_loc4_ != this.m_x || _loc11_ != this.m_y)
      {
         this.m_owner.OnCharacterPositionChange(this.m_my_index,this.m_x,this.m_y);
      }
      if(_loc3_ == 0 && this.m_state != _global.CS_JUMP)
      {
         _loc9_ = this.m_state;
         this.m_state = _global.CS_IDLE;
         if(_loc9_ != this.m_state)
         {
            this.m_owner.OnCharacterStateChange(this.m_my_index,_loc9_,this.m_state);
         }
         this.m_direction = 0;
         this.m_move_dir = 0;
         this.m_step_x = 0;
         this.m_speed = 0;
         this.m_acceleration = 0;
      }
      var _loc10_;
      if(this.m_hit_back > 0)
      {
         this.m_hit_back *= _global.GW_HITBACK_MODIFIER;
         this.m_acceleration = this.m_hit_back;
         this.m_step_x = this.m_hit_back;
         if(Math.abs(this.m_hit_back) < 1 || _loc3_ == 0)
         {
            _loc10_ = false;
            if(_loc3_ == 0 && Math.abs(this.m_hit_back) >= 1)
            {
               _loc10_ = true;
            }
            _global.echo("HIT_BACK!!!! current_speed:" + _loc3_ + " m_hit_back:" + this.m_hit_back + " bDoNotStopMe:" + _loc10_,1);
            this.m_hit_back = 0;
            this.m_acceleration = 0;
            this.m_step_x = 0;
            _loc9_ = this.m_sub_state;
            this.m_sub_state = _global.CSS_IDLE;
            if(_loc9_ != this.m_sub_state)
            {
               this.m_owner.OnCharacterSubStateChange(this.m_my_index,_loc9_,this.m_sub_state);
            }
         }
      }
      var _loc5_;
      if(this.m_sub_state != _global.CSS_JUMP_KICK)
      {
         _loc5_ = this.FacialVector;
         if(this.m_prev_face_dir != _loc5_)
         {
            this.m_owner.OnCharacterFaceDirectionChange(this.m_my_index,_loc5_);
         }
         this.m_prev_face_dir = _loc5_;
      }
      var _loc6_ = this.m_x == _loc4_ ? 0 : (this.m_x - _loc4_) / Math.abs(this.m_x - _loc4_);
      if(this.m_aux_dir != _loc6_)
      {
         this.m_aux_dir = _loc6_;
         if(this.m_hit_back == 0)
         {
            this.m_owner.OnCharacterMove(this.m_my_index,_loc4_,_loc6_);
         }
      }
   }
   function NormalizeStepX()
   {
      if(this.m_step_x == 0)
      {
         return 0;
      }
      var _loc3_ = this.m_strike_dir == 0 ? this.m_move_dir : this.m_strike_dir;
      var _loc4_ = int(Math.abs(this.m_step_x));
      var _loc11_ = _loc3_ != -1 ? _global.GW_RIGHT_BOUNDARY - this.C_HALF_WIDTH : _global.GW_LEFT_BOUNDARY + this.C_HALF_WIDTH;
      var _loc9_ = Math.abs(_loc11_ - this.m_x);
      var _loc5_ = Math.max(0,this.m_opponent_x + _loc3_ * _global.GW_CAMERA_WIDTH);
      var _loc10_ = (_loc5_ - this.m_x) * _loc3_ <= 0 ? 0 : Math.abs(_loc5_ - this.m_x);
      _loc4_ = Math.min(_loc10_,Math.min(_loc4_,_loc9_));
      var _loc6_;
      var _loc8_;
      var _loc7_;
      if(this.m_y >= _global.GW_GROUND_LEVEL)
      {
         _loc6_ = this.m_opponent_x - _global.GW_OPP_SAFE_AREA * _loc3_;
         _loc8_ = (_loc6_ - this.m_x) * _loc3_ < 0 ? false : true;
         if(_loc8_)
         {
            _loc7_ = Math.abs(_loc6_ - this.m_x);
            _loc4_ = Math.min(_loc4_,_loc7_);
         }
      }
      return _loc4_ * _loc3_;
   }
   function setMaryTeleport()
   {
      this.m_state = _global.CS_JUMP;
   }
}
