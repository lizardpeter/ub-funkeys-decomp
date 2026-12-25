function effectRandomText(tField, tString, sec, lang) /*: 6 0 0 0 5 */
{
   var _loc2_ = Array("1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "й", "ц", "у", "к", "е", "н", "г", "ш", "щ", "з", "х", "ъ", "э", "ж", "д", "л", "о", "р", "п", "а", "в", "ы", "ф", "я", "ч", "с", "м", "и", "т", "ь", "б", "ю", ".", ",", "", " ");
   var _loc4_ = Array("1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "q", "w", "e", "r", "t", "y", "u", "i", "o", "p", "[", "a", "s", "d", "f", "g", "h", "j", "k", "l", ";", "\"", "z", "x", "c", "v", "b", "n", "m", "@", ".", ",", "", " ");
   var _loc3_ = Array("1", "2", "3", "4", "5", "6", "7", "8", "9", "0");
   var trueArr = new Array();
   var tempcount = 0;
   if(lang == "cyr")
   {
      trueArr = trueArr.concat(_loc2_);
   }
   if(lang == "lat")
   {
      trueArr = trueArr.concat(_loc4_);
   }
   if(lang == "num")
   {
      trueArr = trueArr.concat(_loc3_);
   }
   tField._parent._alpha = 0;
   tField._parent.onEnterFrame = function()
   {
      var _loc1_ = "";
      tempcount++;
      tField._parent._alpha += 100 / sec;
      for(i = 0; i < tString.length; i++)
      {
         _loc1_ += trueArr[Math.floor(Math.random() * trueArr.length)];
      }
      tField.text = _loc1_;
      if(tempcount > sec)
      {
         tField.text = tString;
         delete tField._parent.onEnterFrame;
         tField._parent._alpha = 100;
      }
   };
}
function effectClearText(tField, tString, sec, lang) /*: 6 0 0 0 5 */
{
   var _loc2_ = Array("1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "й", "ц", "у", "к", "е", "н", "г", "ш", "щ", "з", "х", "ъ", "э", "ж", "д", "л", "о", "р", "п", "а", "в", "ы", "ф", "я", "ч", "с", "м", "и", "т", "ь", "б", "ю", ".", ",", "", " ");
   var _loc4_ = Array("q", "w", "e", "r", "t", "y", "u", "i", "o", "p", "a", "s", "d", "f", "g", "h", "j", "k", "l", "z", "x", "c", "v", "b", "n", "m", "", " ");
   var _loc3_ = Array("1", "2", "3", "4", "5", "6", "7", "8", "9", "0");
   var trueArr = new Array();
   var tempcount = 0;
   var stringLength = tString.length;
   var stringLengthTemp = 1;
   if(lang == "cyr")
   {
      trueArr = trueArr.concat(_loc2_);
   }
   if(lang == "lat")
   {
      trueArr = trueArr.concat(_loc4_);
   }
   if(lang == "num")
   {
      trueArr = trueArr.concat(_loc3_);
   }
   tField._parent._alpha = 0;
   tField._parent.onEnterFrame = function()
   {
      var _loc1_ = "";
      tempcount++;
      if(tempcount < sec - 10)
      {
         for(i = 0; i < stringLengthTemp; i++)
         {
            _loc1_ += trueArr[Math.floor(Math.random() * trueArr.length)];
         }
         if(stringLengthTemp < stringLength)
         {
            stringLengthTemp++;
         }
         tField._parent._alpha += 100 / (sec - 10);
         tField.text = _loc1_;
      }
      if(tempcount > sec - 10 && tempcount < sec * 2)
      {
         tField.text = tString;
         tField._parent._alpha = 100;
      }
      if(tempcount >= sec * 2)
      {
         stringLength--;
         for(i = 0; i < stringLength; i++)
         {
            _loc1_ += trueArr[Math.floor(Math.random() * trueArr.length)];
         }
         tField._parent._alpha -= 100 / sec;
         tField.text = _loc1_;
      }
      if(tempcount >= sec * 3)
      {
         delete tField._parent.onEnterFrame;
      }
   };
}
function smartRandom(num1, num2) /*: 3 2 1 */
{
   obj = Math.floor(Math.random() * (num2 - num1));
   return obj;
}
_quality = "BEST";
stop();
startX = 0;
startY = 0;
msgX = 0;
msgY = 0;
gameWidth = 800;
gameHeight = 600;
frameRate = 30;
var game_obj = {};
game_obj._lives = 3;
var timeWarningAt = 10;
g_fSetGameSize(gameWidth, gameHeight);
xmlName = "Amped_skate_puzzle.xml";
userVars = SharedObject.getLocal("Amped_skate_user_vars");
timeWarningAt = 5;
blnStartGame = false;
blnGameOver = false;
blnGameOn = false;
level = 0;
templevel = 0;
points = 0;
currentpoints = 0;
highestPoints = 0;
lives = 3;
timer = 450;
var levelArray = new Array();
var moveArray = new Array();
var numPlays = 0;
var numWins = 0;
var hero;
var trickString = "";
radius = 250;
leftCenterLoc = -80;
rightCenterLoc = 80;
pxlPerFt = 50;
startBackgroundMove = -50;
layer1Depth = 1;
layer2Depth = 1.5;
layer3Depth = 8;
friction = startingFriction = 0.06;
gravity = 0.9;
terminalVelocity = 40;
tvDamping = 0.2;
var my_date = new Date();
blnMouseDown = false;
startSpotX = 0;
startSpotY = 0;
releaseSpotX = 0;
releaseSpotY = 0;
vDamper = 1.2;
vDamperInstant = 120;
maxPowerDamper = 300;
pressTime = 0;
numSplashes = 100;
numQuads = 3;
quadNameArr = new Array("center", "up", "right", "down", "left");
pixelSpace = 30;
var loseSound = new Sound("sndController");
loseSound.attachSound("loseSound");
var winSound = new Sound("sndController");
winSound.attachSound("winSound");
var tiu = new Sound("sndController");
tiu.attachSound("tiu");
var clicksSound = new Sound("sndController");
clicksSound.attachSound("clickSound");
var trickCompleted = new Sound("sndController");
trickCompleted.attachSound("trickCompleted");
var clockSound = new Sound("sndController");
clockSound.attachSound("clockSound");
var sndTrick_arr = new Array();
var Trick_1 = new Sound("sndController");
Trick_1.attachSound("Trick_1");
var Trick_2 = new Sound("sndController");
Trick_2.attachSound("Trick_2");
var Trick_3 = new Sound("sndController");
Trick_3.attachSound("Trick_3");
var Trick_4 = new Sound("sndController");
Trick_4.attachSound("Trick_4");
sndTrick_arr.push(Trick_1);
sndTrick_arr.push(Trick_2);
sndTrick_arr.push(Trick_3);
sndTrick_arr.push(Trick_4);
var bigAir = new Sound("sndController");
bigAir.attachSound("bigAir");
var wipeOut = new Sound("sndController");
wipeOut.attachSound("wipeOut");
