class com.arkadium.pch.managers.CSoundManager
{
   var sndClick;
   var sndIntro;
   var sndSpinClick;
   var sndSpinRollOver;
   var sndWheelSpin;
   static var instance;
   function CSoundManager()
   {
      this.sndClick = new Sound();
      this.sndClick.attachSound("click.wav");
      this.sndSpinRollOver = new Sound();
      this.sndSpinRollOver.attachSound("spin_now_rollover.wav");
      this.sndSpinClick = new Sound();
      this.sndSpinClick.attachSound("spin_now_click.wav");
      this.sndIntro = new Sound();
      this.sndWheelSpin = new Sound();
      this.sndWheelSpin.attachSound("wheel_spin_beep.wav");
   }
   static function getInstance()
   {
      if(instance == null)
      {
         instance = new com.arkadium.pch.managers.CSoundManager();
      }
      return instance;
   }
   function playClickSound()
   {
      this.sndClick.start(0);
   }
   function playSpinRollOverSound()
   {
      this.sndSpinRollOver.start(0);
   }
   function playSpickClickSound()
   {
      this.sndSpinClick.start(0);
   }
   function playIntroSound()
   {
      this.sndIntro.start(0);
   }
   function playWheelSpinSound()
   {
      this.sndWheelSpin.start(0);
   }
}
