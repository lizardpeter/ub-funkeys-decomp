class MoviePanel extends MovieClip
{
   var _smcOppBar;
   var _smcYourBar;
   var clock;
   var controlsMenu;
   var cpu_head;
   var cpu_health;
   var cpu_name;
   var cpu_wins;
   var keyCombo;
   var m_clock_mc;
   var m_combobar;
   var m_lifebar;
   var m_my_name;
   var m_resource;
   var m_wins;
   var you_head;
   var you_health;
   var you_name;
   var you_wins;
   function MoviePanel()
   {
      super();
      this.m_wins = new Array();
      this.m_wins.push(this.you_wins);
      this.m_wins.push(this.cpu_wins);
      this.m_lifebar = new Array();
      this.m_lifebar.push(this.you_health);
      this.m_lifebar.push(this.cpu_health);
      this.m_combobar = new Array();
      this.m_combobar.push(this._smcYourBar);
      this.m_combobar.push(this._smcOppBar);
      this.m_clock_mc = this.clock;
   }
   function setupPlayeraName(char1_name, char2_name)
   {
      this.you_name.text = char1_name;
      this.cpu_name.text = char2_name;
      this.fixLength(this.you_name);
      this.fixLength(this.cpu_name);
   }
   function Setup(char1_name, char2_name, my_name, resource_instance)
   {
      _global.echo("MOVIE PANEL[Setup]::char1_name:" + char1_name + " char2_name:" + char2_name);
      this.swapDepths(5);
      this._y = 0;
      this.m_resource = resource_instance;
      this.m_my_name = my_name;
      this.controlsMenu._visible = false;
      this.you_head.gotoAndStop(char1_name);
      this.cpu_head.gotoAndStop(char2_name);
      this.UpdateWinHearts(0,0);
      this.UpdateWinHearts(1,0);
      this.UpdateHealthBar(0,100);
      this.UpdateHealthBar(1,100);
      this.m_clock_mc.n1.gotoAndStop(1);
      this.m_clock_mc.n2.gotoAndStop(1);
   }
   function setUpPunchesPl(_id)
   {
      this.keyCombo.gotoAndStop("F" + _id);
   }
   function UpdateHealthBar(char_index, health_value)
   {
      var _loc4_ = int(health_value * (_global.GW_HEALTH_BAR_WIDTH / _global.GW_HEALTH_MAX));
      this.m_lifebar[char_index].centre._x = this.m_lifebar[char_index].lower._x;
      this.m_lifebar[char_index].centre._width = _loc4_;
      this.m_lifebar[char_index].upper._x = this.m_lifebar[char_index].centre._x + this.m_lifebar[char_index].centre._width;
      this.m_lifebar[char_index].centre._visible = this.m_lifebar[char_index].upper._visible = this.m_lifebar[char_index].lower._visible = _loc4_ > 0;
   }
   function UpdateWinHearts(char_index, win_value)
   {
      if(win_value != undefined)
      {
         this.m_wins[char_index].gotoAndStop(win_value + 1);
      }
      else
      {
         this.m_wins[char_index].gotoAndStop(this.m_wins[char_index]._currentframe + 1);
      }
   }
   function UpdateTimer(seconds)
   {
      var _loc2_ = int(seconds / 10);
      var _loc3_ = seconds - _loc2_ * 10 + 1;
      _loc2_ = _loc2_ + 1;
      if(_loc3_ == 0)
      {
         _loc3_ = 1;
      }
      if(_loc2_ == 0)
      {
         _loc2_ = 1;
      }
      this.m_clock_mc.n1.gotoAndStop(_loc2_);
      this.m_clock_mc.n2.gotoAndStop(_loc3_);
   }
   function Reset()
   {
      this.UpdateWinHearts(0,0);
      this.UpdateWinHearts(1,0);
      this.UpdateHealthBar(0,100);
      this.UpdateHealthBar(1,100);
      this.m_clock_mc.n1.gotoAndStop(1);
      this.m_clock_mc.n2.gotoAndStop(1);
   }
   function getExtBarState(char_index, bDoNotResetBar)
   {
      _global.echo("[getExtBarState]::char_index:" + char_index);
      _global.echo("m_combobar[char_index]" + this.m_combobar[char_index]);
      _global.echo("m_combobar[char_index].mcBar.mcMeter._currentframe" + this.m_combobar[char_index].mcBar.mcMeter._currentframe);
      if(this.m_combobar[char_index].mcBar.mcMeter._currentframe != this.m_combobar[char_index].mcBar.mcMeter._totalframes)
      {
         _global.echo("return false");
         return false;
      }
      if(!bDoNotResetBar)
      {
         this.m_combobar[char_index].mcBar.mcMeter.play();
      }
      _global.echo("return true");
      return true;
   }
   function get_contols(controls_mc)
   {
      controls_mc.gotoAndStop(this.m_my_name);
   }
   function fixLength(tf)
   {
      var _loc4_ = tf.text;
      var _loc5_ = tf.textWidth;
      var _loc3_;
      var _loc2_;
      if(tf.textWidth + 10 > tf._width)
      {
         tf.text = ".";
         _loc3_ = tf.textWidth;
         tf.text = "";
         _loc2_ = 0;
         while(tf.textWidth + _loc3_ * 3 < tf._width - _loc3_ * 3)
         {
            _loc2_ = _loc2_ + 1;
            tf.text = _loc4_.substr(0,_loc2_);
         }
         tf.text = _loc4_.substr(0,_loc2_) + "...";
      }
   }
}
