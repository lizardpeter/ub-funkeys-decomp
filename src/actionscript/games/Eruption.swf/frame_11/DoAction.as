function gamePause(joke)
{
   flag = joke;
}
function toRound(n)
{
   round = n;
   save.push(Math.floor(Math.random() * nButtons));
   cur = -1;
   show();
}
function show()
{
   cur++;
   if(cur <= save.length - 1)
   {
      tID = setInterval(down,a);
      a = 200;
   }
   else
   {
      cur = 0;
      flag = false;
   }
}
function down()
{
   clearInterval(tID);
   trace(cur);
   trace("b" + save[cur]);
   eval("b" + save[cur]).volcan.gotoAndPlay(2);
   eval("mel" + save[cur]).start();
   tID = setInterval(up,200);
}
function up()
{
   clearInterval(tID);
   eval("b" + save[cur]);
   show();
}
function gameOver()
{
   flag = true;
   leftIndicator.play();
   error_s.start();
   _parent.gameOver(round);
}
stop();
q3_but.onRelease = exit;
var save = new Array();
nButtons = 8;
var round = 0;
var flag = new Boolean();
var flag = true;
var mel0 = new Sound(_root);
var mel1 = new Sound(_root);
var mel2 = new Sound(_root);
var mel3 = new Sound(_root);
var mel4 = new Sound(_root);
var mel5 = new Sound(_root);
var mel6 = new Sound(_root);
var mel7 = new Sound(_root);
var error_s = new Sound(_root);
var start_s = new Sound(_root);
var the_end_s = new Sound(_root);
mel0.attachSound("note0");
mel1.attachSound("note1");
mel2.attachSound("note2");
mel3.attachSound("note3");
mel4.attachSound("note4");
mel5.attachSound("note5");
mel6.attachSound("note6");
mel7.attachSound("note7");
error_s.attachSound("error");
start_s.attachSound("start");
the_end_s.attachSound("the_end");
var playSound = new Boolean();
playSound = true;
start_s.start();
start_s.onSoundComplete = function()
{
   toRound(0);
};
b0.btVolcan.onPress = function()
{
   if(flag || flag1)
   {
      return undefined;
   }
   this._parent.volcan.gotoAndPlay(2);
   a = 1200;
   flag1 = true;
   if(save[cur] != 0)
   {
      gameOver();
      return undefined;
   }
   mel0.start();
   cur++;
   if(cur == save.length)
   {
      rightIndicator.play();
      flag = true;
   }
};
b1.btVolcan.onPress = function()
{
   trace(this);
   if(flag || flag1)
   {
      return undefined;
   }
   this._parent.volcan.gotoAndPlay(2);
   a = 1200;
   flag1 = true;
   if(save[cur] != 1)
   {
      gameOver();
      return undefined;
   }
   cur++;
   mel1.start();
   if(cur == save.length)
   {
      rightIndicator.play();
      flag = true;
   }
};
b2.btVolcan.onPress = function()
{
   if(flag || flag1)
   {
      return undefined;
   }
   this._parent.volcan.gotoAndPlay(2);
   a = 1200;
   flag1 = true;
   if(save[cur] != 2)
   {
      gameOver();
      return undefined;
   }
   cur++;
   mel2.start();
   if(cur == save.length)
   {
      rightIndicator.play();
      flag = true;
   }
};
b3.btVolcan.onPress = function()
{
   if(flag || flag1)
   {
      return undefined;
   }
   this._parent.volcan.gotoAndPlay(2);
   a = 1200;
   flag1 = true;
   if(save[cur] != 3)
   {
      gameOver();
      return undefined;
   }
   cur++;
   mel3.start();
   if(cur == save.length)
   {
      rightIndicator.play();
      flag = true;
   }
};
b4.btVolcan.onPress = function()
{
   if(flag || flag1)
   {
      return undefined;
   }
   this._parent.volcan.gotoAndPlay(2);
   a = 1200;
   flag1 = true;
   if(save[cur] != 4)
   {
      gameOver();
      return undefined;
   }
   cur++;
   mel4.start();
   if(cur == save.length)
   {
      rightIndicator.play();
      flag = true;
   }
};
b5.btVolcan.onPress = function()
{
   if(flag || flag1)
   {
      return undefined;
   }
   this._parent.volcan.gotoAndPlay(2);
   a = 1200;
   flag1 = true;
   if(save[cur] != 5)
   {
      gameOver();
      return undefined;
   }
   cur++;
   mel5.start();
   if(cur == save.length)
   {
      rightIndicator.play();
      flag = true;
   }
};
b6.btVolcan.onPress = function()
{
   if(flag || flag1)
   {
      return undefined;
   }
   this._parent.volcan.gotoAndPlay(2);
   a = 1200;
   flag1 = true;
   if(save[cur] != 6)
   {
      gameOver();
      return undefined;
   }
   cur++;
   mel6.start();
   if(cur == save.length)
   {
      rightIndicator.play();
      flag = true;
   }
};
b7.btVolcan.onPress = function()
{
   if(flag || flag1)
   {
      return undefined;
   }
   this._parent.volcan.gotoAndPlay(2);
   a = 1200;
   flag1 = true;
   if(save[cur] != 7)
   {
      gameOver();
      return undefined;
   }
   cur++;
   mel7.start();
   if(cur == save.length)
   {
      rightIndicator.play();
      flag = true;
   }
};
error_s.onSoundComplete = function()
{
   the_end_s.start();
};
the_end_s.onSoundComplete = function()
{
   save.length = 0;
   gotoAndStop("frameGameOver");
};
