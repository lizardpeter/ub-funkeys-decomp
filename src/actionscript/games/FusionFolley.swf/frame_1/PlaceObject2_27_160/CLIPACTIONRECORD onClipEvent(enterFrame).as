onClipEvent(enterFrame){
   if(_global.myVolleyBall.blnGameOn)
   {
      var §date_str:String§ = _global.myVolleyBall.today_date.getDate() + "/" + (_global.myVolleyBall.today_date.getMonth() + 1) + "/" + _global.myVolleyBall.today_date.getFullYear();
      _global.myVolleyBall.time += 1 / _global.myVolleyBall.frameRate;
      var minutes = 0;
      minutes = Math.floor(_global.myVolleyBall.time / 60);
      var seconds1 = Math.floor(_global.myVolleyBall.time % 60 / 10);
      var seconds0 = Math.floor(_global.myVolleyBall.time % 10);
      _global.myVolleyBall.date.text = date_str;
      _global.myVolleyBall.mintime.text = minutes;
      _global.myVolleyBall.sec1time.text = seconds1;
      if(seconds0 != _global.myVolleyBall.sec0time.text && _global.myVolleyBall.points > 0)
      {
         _global.myVolleyBall.points--;
      }
      _global.myVolleyBall.sec0time.text = seconds0;
   }
}
