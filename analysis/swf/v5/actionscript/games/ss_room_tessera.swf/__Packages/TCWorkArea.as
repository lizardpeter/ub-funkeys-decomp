class TCWorkArea
{
   var ContainerFigure;
   var ContainerPart;
   var ContainerPartCopyForCheckSolution;
   var Height;
   var VisualFigure;
   var Width;
   var aDifficulty;
   var aFigure;
   var aPart;
   var content;
   var deltaMouseX;
   var deltaMouseY;
   var mcParts;
   var rApp;
   var totalTime;
   var translateMatrix;
   static var sizegrid = 30;
   static var sizegrid4 = sizegrid / 4;
   function TCWorkArea(__app)
   {
      this.rApp = __app;
   }
   function init(Void)
   {
      trace("initWorkArea");
      this.Width = Math.round(this.rApp.PlayAreaWidth / sizegrid);
      this.Height = Math.round(this.rApp.PlayAreaHeight / sizegrid);
      var _loc2_ = 0;
      while(_loc2_ < 7)
      {
         this.rApp.rDC["part" + _loc2_].swapDepths(7500 + _loc2_);
         _loc2_ = _loc2_ + 1;
      }
      this.ContainerPart = this.rApp.rDC.createEmptyMovieClip("ContainerPart",5000);
      this.ContainerFigure = this.rApp.rDC.createEmptyMovieClip("ContainerFigure",30);
      this.VisualFigure = this.rApp.rDC.createEmptyMovieClip("VisualFigure",3000);
      this.ContainerPartCopyForCheckSolution = this.rApp.rDC.createEmptyMovieClip("ContainerPartCopyForCheckSolution",40);
      this.rApp.rDC.mcVisualFigure.setMask(this.VisualFigure);
      this.deltaMouseX = this.deltaMouseY = 0;
      this.aPart = new Array();
      this.aFigure = new Array();
      this.translateMatrix = new flash.geom.Matrix();
      this.aDifficulty = new Array();
   }
   function BuildContentMc(Void)
   {
      this.content = this.rApp.rDC.createEmptyMovieClip("contentMC",50);
      this.content._x = this.content._y = 0;
      this.content.lineStyle(1,16777215,100);
      var _loc3_ = 0;
      while(_loc3_ < 20)
      {
         this.content.moveTo(_loc3_ * sizegrid,0);
         this.content.lineTo(_loc3_ * sizegrid,19 * sizegrid);
         _loc3_ = _loc3_ + 1;
      }
      var _loc2_ = 0;
      while(_loc2_ < 20)
      {
         this.content.moveTo(0,_loc2_ * sizegrid);
         this.content.lineTo(19 * sizegrid,_loc2_ * sizegrid);
         _loc2_ = _loc2_ + 1;
      }
   }
   function ArrayCopy(AR1, AR2)
   {
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.Width)
      {
         _loc2_ = 0;
         while(_loc2_ < this.Height)
         {
            AR1[_loc3_][_loc2_] = AR2[_loc3_][_loc2_];
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function arrangeDepths()
   {
   }
   function SwapToGrid(nC, lsizegrid)
   {
      var _loc4_;
      var _loc1_ = Math.floor(nC / lsizegrid);
      var _loc3_ = _loc1_ * lsizegrid;
      var _loc2_ = (_loc1_ + 1) * lsizegrid;
      var _loc8_ = Math.abs(_loc3_ - nC);
      var _loc7_ = Math.abs(_loc2_ - nC);
      if(_loc8_ <= _loc7_)
      {
         _loc4_ = _loc3_;
      }
      else
      {
         _loc4_ = _loc2_;
      }
      return _loc4_;
   }
   function LoadPart(Void)
   {
      var _loc2_ = new XML("<tangram><parts><part cx=\"180\" cy=\"120\"><point x=\"60\" y=\"60\"/><point x=\"300\" y=\"60\"/><point x=\"180\" y=\"180\"/><point x=\"60\" y=\"60\"/></part><part cx=\"150\" cy=\"120\"><point x=\"90\" y=\"90\"/><point x=\"210\" y=\"90\"/><point x=\"150\" y=\"150\"/><point x=\"90\" y=\"90\"/></part><part cx=\"180\" cy=\"150\"><point x=\"180\" y=\"90\"/><point x=\"120\" y=\"150\"/><point x=\"180\" y=\"210\"/><point x=\"240\" y=\"150\"/><point x=\"180\" y=\"90\"/></part><part cx=\"210\" cy=\"180\"><point x=\"120\" y=\"210\"/><point x=\"180\" y=\"150\"/><point x=\"300\" y=\"150\"/><point x=\"240\" y=\"210\"/><point x=\"120\" y=\"210\"/></part><part cx=\"150\" cy=\"150\"><point x=\"120\" y=\"60\"/><point x=\"120\" y=\"180\"/><point x=\"240\" y=\"180\"/><point x=\"120\" y=\"60\"/></part><part cx=\"180\" cy=\"120\"><point x=\"120\" y=\"90\"/><point x=\"240\" y=\"90\"/><point x=\"180\" y=\"150\"/><point x=\"120\" y=\"90\"/></part><part cx=\"240\" cy=\"150\"><point x=\"120\" y=\"90\"/><point x=\"360\" y=\"90\"/><point x=\"240\" y=\"210\"/><point x=\"120\" y=\"90\"/></part></parts><figures timeTotal=\"100\"><figure name=\"0\" x=\"75\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"60\" bonus=\"10\"><figurepart x=\"360\" y=\"240\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"210\" sf=\"2\" sr=\"45\"/><figurepart x=\"300\" y=\"270\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"390\" sy=\"75\" sf=\"8\" sr=\"-45\"/><figurepart x=\"240\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"450\" sy=\"210\" sf=\"2\" sr=\"45\"/><figurepart x=\"390\" y=\"30\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"270\" sy=\"60\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"570\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"180\" y=\"270\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"90\" sy=\"345\" sf=\"2\" sr=\"45\"/><figurepart x=\"120\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"225\" sy=\"180\" sf=\"1\" sr=\"0\"/></figure><figure name=\"1\" x=\"75\" y=\"75\" difficulty=\"1\" score=\"200\" time=\"45\" bonus=\"10\"><figurepart x=\"300\" y=\"240\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"105\" sy=\"345\" sf=\"2\" sr=\"45\"/><figurepart x=\"180\" y=\"210\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"270\" sy=\"375\" sf=\"1\" sr=\"0\"/><figurepart x=\"420\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"435\" sy=\"120\" sf=\"1\" sr=\"0\"/><figurepart x=\"150\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"570\" sy=\"180\" sf=\"3\" sr=\"90\"/><figurepart x=\"270\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"60\" sy=\"135\" sf=\"3\" sr=\"90\"/><figurepart x=\"120\" y=\"210\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"495\" sy=\"180\" sf=\"3\" sr=\"90\"/><figurepart x=\"120\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"315\" sy=\"90\" sf=\"1\" sr=\"0\"/></figure><figure name=\"2\" x=\"135\" y=\"120\" difficulty=\"1\" score=\"300\" time=\"30\" bonus=\"10\"><figurepart x=\"240\" y=\"60\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"225\" sy=\"135\" sf=\"1\" sr=\"0\"/><figurepart x=\"240\" y=\"150\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"570\" sy=\"135\" sf=\"6\" sr=\"-135\"/><figurepart x=\"360\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"420\" sy=\"90\" sf=\"1\" sr=\"0\"/><figurepart x=\"210\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"495\" sy=\"300\" sf=\"8\" sr=\"-45\"/><figurepart x=\"30\" y=\"90\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"570\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"300\" y=\"150\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"60\" sy=\"150\" sf=\"3\" sr=\"90\"/><figurepart x=\"120\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"315\" sf=\"2\" sr=\"45\"/></figure><figure name=\"3\" x=\"135\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"60\" bonus=\"10\"><figurepart x=\"240\" y=\"60\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"495\" sy=\"135\" sf=\"5\" sr=\"-180\"/><figurepart x=\"240\" y=\"210\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"90\" sy=\"195\" sf=\"5\" sr=\"-180\"/><figurepart x=\"180\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"180\" sy=\"150\" sf=\"1\" sr=\"0\"/><figurepart x=\"90\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"330\" sy=\"45\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"270\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"60\" sy=\"270\" sf=\"3\" sr=\"90\"/><figurepart x=\"300\" y=\"150\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"450\" sy=\"285\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"555\" sy=\"345\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"4\" x=\"90\" y=\"120\" difficulty=\"1\" score=\"100\" time=\"45\" bonus=\"10\"><figurepart x=\"285\" y=\"105\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"90\" sy=\"345\" sf=\"2\" sr=\"45\"/><figurepart x=\"120\" y=\"150\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"195\" sy=\"45\" sf=\"5\" sr=\"180\"/><figurepart x=\"60\" y=\"120\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"135\" sf=\"1\" sr=\"0\"/><figurepart x=\"375\" y=\"135\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"345\" sy=\"75\" sf=\"1\" sr=\"0\"/><figurepart x=\"150\" y=\"90\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"480\" sy=\"75\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"150\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"465\" sy=\"300\" sf=\"1\" sr=\"0\"/><figurepart x=\"240\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"555\" sy=\"345\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"5\" x=\"90\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"30\" bonus=\"10\"><figurepart x=\"300\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"330\" sy=\"75\" sf=\"1\" sr=\"0\"/><figurepart x=\"120\" y=\"150\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"555\" sy=\"360\" sf=\"8\" sr=\"-45\"/><figurepart x=\"60\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"405\" sy=\"135\" sf=\"1\" sr=\"0\"/><figurepart x=\"390\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"525\" sy=\"165\" sf=\"1\" sr=\"0\"/><figurepart x=\"210\" y=\"90\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"60\" sy=\"330\" sf=\"1\" sr=\"0\"/><figurepart x=\"360\" y=\"270\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"480\" sy=\"90\" sf=\"1\" sr=\"0\"/><figurepart x=\"180\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"120\" sy=\"120\" sf=\"4\" sr=\"135\"/></figure><figure name=\"6\"  x=\"120\" y=\"45\" difficulty=\"1\" score=\"100\" time=\"60\" bonus=\"10\"><figurepart x=\"120\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"435\" sy=\"150\" sf=\"1\" sr=\"0\"/><figurepart x=\"375\" y=\"240\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"345\" sy=\"360\" sf=\"5\" sr=\"-180\"/><figurepart x=\"315\" y=\"210\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"555\" sy=\"300\" sf=\"1\" sr=\"0\"/><figurepart x=\"210\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"345\" sy=\"45\" sf=\"5\" sr=\"180\"/><figurepart x=\"75\" y=\"270\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"540\" sy=\"195\" sf=\"7\" sr=\"-90\"/><figurepart x=\"375\" y=\"180\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"90\" sy=\"315\" sf=\"6\" sr=\"-135\"/><figurepart x=\"165\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"105\" sy=\"120\" sf=\"4\" sr=\"135\"/></figure><figure name=\"7\"  x=\"105\" y=\"135\" difficulty=\"1\" score=\"100\" time=\"45\" bonus=\"10\"><figurepart x=\"120\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"555\" sy=\"315\" sf=\"8\" sr=\"-45\"/><figurepart x=\"360\" y=\"150\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"300\" sy=\"50\" sf=\"1\" sr=\"0\"/><figurepart x=\"180\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"195\" sy=\"75\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"420\" sy=\"45\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"525\" sy=\"165\" sf=\"7\" sr=\"-90\"/><figurepart x=\"210\" y=\"120\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"330\" sy=\"375\" sf=\"1\" sr=\"0\"/><figurepart x=\"300\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"120\" sy=\"315\" sf=\"2\" sr=\"45\"/></figure><figure name=\"8\" x=\"165\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"30\" bonus=\"10\"><figurepart x=\"240\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"150\" sy=\"180\" sf=\"6\" sr=\"-135\"/><figurepart x=\"150\" y=\"120\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"570\" sy=\"210\" sf=\"6\" sr=\"-135\"/><figurepart x=\"120\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"360\" sy=\"75\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"510\" sy=\"105\" sf=\"2\" sr=\"45\"/><figurepart x=\"270\" y=\"270\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"525\" sy=\"300\" sf=\"1\" sr=\"0\"/><figurepart x=\"60\" y=\"30\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"330\" sy=\"360\" sf=\"8\" sr=\"-45\"/><figurepart x=\"120\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"330\" sf=\"2\" sr=\"45\"/></figure><figure name=\"9\"  x=\"180\" y=\"105\" difficulty=\"1\" score=\"100\" time=\"60\" bonus=\"10\"><figurepart x=\"60\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"570\" sy=\"330\" sf=\"8\" sr=\"-45\"/><figurepart x=\"210\" y=\"60\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"375\" sy=\"375\" sf=\"1\" sr=\"0\"/><figurepart x=\"60\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"495\" sy=\"90\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"345\" sy=\"45\" sf=\"1\" sr=\"0\"/><figurepart x=\"210\" y=\"210\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"525\" sy=\"195\" sf=\"3\" sr=\"90\"/><figurepart x=\"180\" y=\"30\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"165\" sy=\"360\" sf=\"2\" sr=\"45\"/><figurepart x=\"180\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"105\" sy=\"210\" sf=\"7\" sr=\"-90\"/></figure><figure name=\"10\"  x=\"135\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"45\" bonus=\"10\"><figurepart x=\"240\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"135\" sy=\"135\" sf=\"1\" sr=\"0\"/><figurepart x=\"240\" y=\"330\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"570\" sy=\"255\" sf=\"7\" sr=\"-90\"/><figurepart x=\"180\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"525\" sy=\"120\" sf=\"1\" sr=\"0\"/><figurepart x=\"150\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"495\" sy=\"225\" sf=\"3\" sr=\"90\"/><figurepart x=\"90\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"255\" sy=\"345\" sf=\"7\" sr=\"-90\"/><figurepart x=\"300\" y=\"270\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"480\" sy=\"375\" sf=\"1\" sr=\"0\"/><figurepart x=\"240\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"150\" sy=\"300\" sf=\"1\" sr=\"0\"/></figure><figure name=\"11\"  x=\"135\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"30\" bonus=\"10\"><figurepart x=\"300\" y=\"60\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"210\" sy=\"90\" sf=\"4\" sr=\"135\"/><figurepart x=\"240\" y=\"150\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"420\" sy=\"330\" sf=\"4\" sr=\"135\"/><figurepart x=\"300\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"510\" sy=\"225\" sf=\"1\" sr=\"0\"/><figurepart x=\"150\" y=\"270\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"120\" sy=\"375\" sf=\"1\" sr=\"0\"/><figurepart x=\"90\" y=\"270\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"90\" sy=\"255\" sf=\"3\" sr=\"90\"/><figurepart x=\"360\" y=\"150\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"120\" sy=\"135\" sf=\"6\" sr=\"-135\"/><figurepart x=\"240\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"555\" sy=\"345\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"12\"  x=\"150\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"60\" bonus=\"10\"><figurepart x=\"180\" y=\"60\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"150\" sy=\"135\" sf=\"6\" sr=\"-135\"/><figurepart x=\"210\" y=\"180\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"570\" sy=\"255\" sf=\"6\" sr=\"-135\"/><figurepart x=\"240\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"480\" sy=\"285\" sf=\"1\" sr=\"0\"/><figurepart x=\"150\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"510\" sy=\"90\" sf=\"6\" sr=\"-135\"/><figurepart x=\"330\" y=\"90\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"60\" sy=\"225\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"60\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"555\" sy=\"345\" sf=\"5\" sr=\"180\"/><figurepart x=\"120\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"135\" sy=\"330\" sf=\"1\" sr=\"0\"/></figure><figure name=\"13\"  x=\"180\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"45\" bonus=\"10\"><figurepart x=\"240\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"60\" sy=\"360\" sf=\"2\" sr=\"45\"/><figurepart x=\"30\" y=\"60\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"345\" sy=\"105\" sf=\"7\" sr=\"-90\"/><figurepart x=\"270\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"240\" sy=\"330\" sf=\"1\" sr=\"0\"/><figurepart x=\"90\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"465\" sy=\"45\" sf=\"1\" sr=\"0\"/><figurepart x=\"30\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"105\" sy=\"225\" sf=\"1\" sr=\"0\"/><figurepart x=\"150\" y=\"330\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"555\" sy=\"135\" sf=\"6\" sr=\"-135\"/><figurepart x=\"150\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"570\" sy=\"345\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"14\" x=\"60\" y=\"150\" difficulty=\"1\" score=\"100\" time=\"130\" bonus=\"10\"><figurepart x=\"300\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"345\" sy=\"105\" sf=\"5\" sr=\"180\"/><figurepart x=\"90\" y=\"60\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"165\" sy=\"360\" sf=\"1\" sr=\"0\"/><figurepart x=\"60\" y=\"120\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"210\" sy=\"90\" sf=\"1\" sr=\"0\"/><figurepart x=\"150\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"495\" sy=\"120\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"90\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"270\" sy=\"360\" sf=\"4\" sr=\"135\"/><figurepart x=\"240\" y=\"90\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"375\" sy=\"360\" sf=\"1\" sr=\"0\"/><figurepart x=\"420\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"555\" sy=\"330\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"15\" x=\"210\" y=\"120\" difficulty=\"1\" score=\"100\" time=\"100\" bonus=\"10\"><figurepart x=\"60\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"70\" sy=\"110\" sf=\"4\" sr=\"135\"/><figurepart x=\"240\" y=\"150\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"120\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"300\" sy=\"50\" sf=\"1\" sr=\"0\"/><figurepart x=\"210\" y=\"90\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"540\" sy=\"250\" sf=\"6\" sr=\"-135\"/><figurepart x=\"60\" y=\"210\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"60\" sy=\"300\" sf=\"4\" sr=\"135\"/><figurepart x=\"120\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"580\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"16\" x=\"150\" y=\"120\" difficulty=\"1\" score=\"100\" time=\"45\" bonus=\"10\"><figurepart x=\"240\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"375\" sf=\"2\" sr=\"45\"/><figurepart x=\"180\" y=\"30\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"475\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"60\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"500\" sy=\"210\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"330\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"120\" y=\"30\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"110\" sf=\"4\" sr=\"135\"/><figurepart x=\"120\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"435\" sy=\"355\" sf=\"1\" sr=\"0\"/></figure><figure name=\"17\" x=\"135\" y=\"105\" difficulty=\"1\" score=\"100\" time=\"90\" bonus=\"10\"><figurepart x=\"300\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"60\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"475\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"180\" y=\"120\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"525\" sy=\"190\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"90\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"270\" y=\"60\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"120\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"435\" sy=\"355\" sf=\"1\" sr=\"0\"/></figure><figure name=\"18\" x=\"195\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"40\" bonus=\"10\"><figurepart x=\"120\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"60\" y=\"210\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"475\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"120\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"100\" sy=\"190\" sf=\"2\" sr=\"45\"/><figurepart x=\"90\" y=\"30\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"30\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"180\" y=\"270\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"100\" sy=\"100\" sf=\"5\" sr=\"180\"/><figurepart x=\"180\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"475\" sy=\"225\" sf=\"4\" sr=\"135\"/></figure><figure name=\"19\" x=\"165\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"30\" bonus=\"10\"><figurepart x=\"135\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"300\" sf=\"2\" sr=\"45\"/><figurepart x=\"60\" y=\"90\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"475\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"255\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"30\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"165\" y=\"270\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"120\" y=\"90\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"240\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"475\" sy=\"275\" sf=\"4\" sr=\"135\"/></figure><figure name=\"20\" x=\"150\" y=\"105\" difficulty=\"1\" score=\"100\" time=\"100\" bonus=\"10\"><figurepart x=\"120\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"120\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"475\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"330\" y=\"150\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"440\" sy=\"355\" sf=\"2\" sr=\"45\"/><figurepart x=\"90\" y=\"30\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"30\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"270\" y=\"120\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"200\" sf=\"2\" sr=\"45\"/><figurepart x=\"180\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"565\" sy=\"180\" sf=\"7\" sr=\"-90\"/></figure><figure name=\"21\" x=\"120\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"45\" bonus=\"10\"><figurepart x=\"120\" y=\"240\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"330\" y=\"120\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"500\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"300\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"525\" sy=\"190\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"90\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"330\" y=\"60\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"240\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"200\" sy=\"130\" sf=\"4\" sr=\"135\"/></figure><figure name=\"22\" x=\"120\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"75\" bonus=\"10\"><figurepart x=\"60\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"120\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"500\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"240\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"190\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"470\" sy=\"300\" sf=\"1\" sr=\"0\"/><figurepart x=\"210\" y=\"270\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"210\" y=\"120\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"300\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"260\" sy=\"70\" sf=\"4\" sr=\"135\"/></figure><figure name=\"23\" x=\"135\" y=\"120\" difficulty=\"1\" score=\"100\" time=\"30\" bonus=\"10\"><figurepart x=\"360\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"180\" y=\"30\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"500\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"60\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"190\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"90\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"240\" y=\"30\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"320\" sy=\"350\" sf=\"5\" sr=\"180\"/><figurepart x=\"180\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"95\" sy=\"105\" sf=\"4\" sr=\"135\"/></figure><figure name=\"24\" x=\"180\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"60\" bonus=\"10\"><figurepart x=\"240\" y=\"240\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"295\" sf=\"3\" sr=\"90\"/><figurepart x=\"150\" y=\"120\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"500\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"180\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"525\" sy=\"190\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"30\" y=\"270\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"150\" y=\"240\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"60\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"200\" sy=\"130\" sf=\"4\" sr=\"135\"/></figure><figure name=\"25\" x=\"135\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"45\" bonus=\"10\"><figurepart x=\"240\" y=\"60\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"65\" sy=\"375\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"120\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"520\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"180\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"525\" sy=\"190\" sf=\"2\" sr=\"45\"/><figurepart x=\"90\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"90\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"210\" y=\"120\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"240\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"490\" sy=\"290\" sf=\"4\" sr=\"135\"/></figure><figure name=\"26\" x=\"105\" y=\"150\" difficulty=\"1\" score=\"100\" time=\"120\" bonus=\"10\"><figurepart x=\"120\" y=\"60\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"240\" y=\"210\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"520\" sy=\"100\" sf=\"6\" sr=\"-135\"/><figurepart x=\"180\" y=\"120\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"390\" sy=\"360\" sf=\"2\" sr=\"45\"/><figurepart x=\"270\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"90\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"360\" sf=\"7\" sr=\"-90\"/><figurepart x=\"330\" y=\"60\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"75\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"420\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"150\" sy=\"250\" sf=\"6\" sr=\"-135\"/></figure><figure name=\"27\" x=\"180\" y=\"75\" difficulty=\"1\" score=\"100\" time=\"100\" bonus=\"10\"><figurepart x=\"60\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"500\" sy=\"140\" sf=\"2\" sr=\"45\"/><figurepart x=\"180\" y=\"210\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"50\" sy=\"300\" sf=\"3\" sr=\"90\"/><figurepart x=\"60\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"525\" sy=\"240\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"270\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"270\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"575\" sy=\"350\" sf=\"7\" sr=\"-90\"/><figurepart x=\"120\" y=\"150\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"50\" sy=\"130\" sf=\"3\" sr=\"90\"/><figurepart x=\"300\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"280\" sy=\"170\" sf=\"6\" sr=\"-135\"/></figure><figure name=\"28\" x=\"150\" y=\"120\" difficulty=\"1\" score=\"100\" time=\"30\" bonus=\"10\"><figurepart x=\"240\" y=\"240\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"90\" y=\"120\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"500\" sy=\"100\" sf=\"8\" sr=\"-45\"/><figurepart x=\"60\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"525\" sy=\"180\" sf=\"2\" sr=\"45\"/><figurepart x=\"270\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"330\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"175\" sy=\"300\" sf=\"1\" sr=\"0\"/><figurepart x=\"300\" y=\"30\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"60\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"500\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"29\" x=\"90\" y=\"120\" difficulty=\"1\" score=\"100\" time=\"45\" bonus=\"10\"><figurepart x=\"120\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"300\" y=\"150\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"240\" y=\"120\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"280\" sf=\"2\" sr=\"45\"/><figurepart x=\"390\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"320\" sy=\"40\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"210\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"175\" sy=\"300\" sf=\"1\" sr=\"0\"/><figurepart x=\"360\" y=\"150\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"60\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"300\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"480\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"30\" x=\"165\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"60\" bonus=\"10\"><figurepart x=\"120\" y=\"240\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"60\" y=\"210\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"300\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"280\" sf=\"2\" sr=\"45\"/><figurepart x=\"90\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"180\" sy=\"95\" sf=\"8\" sr=\"-45\"/><figurepart x=\"210\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"480\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"240\" y=\"210\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"60\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"480\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"31\" x=\"135\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"25\" bonus=\"10\"><figurepart x=\"60\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"240\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"180\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"165\" sy=\"95\" sf=\"8\" sr=\"-45\"/><figurepart x=\"330\" y=\"270\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"480\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"210\" y=\"240\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"50\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"300\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"570\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"32\" x=\"195\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"40\" bonus=\"10\"><figurepart x=\"180\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"90\" y=\"240\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"60\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"280\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"270\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"350\" sy=\"280\" sf=\"8\" sr=\"-45\"/><figurepart x=\"30\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"480\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"60\" y=\"210\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"40\" sy=\"130\" sf=\"3\" sr=\"90\"/><figurepart x=\"180\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"480\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"33\" x=\"135\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"80\" bonus=\"10\"><figurepart x=\"300\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"120\" y=\"210\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"180\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"280\" sf=\"2\" sr=\"45\"/><figurepart x=\"30\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"200\" sy=\"70\" sf=\"1\" sr=\"0\"/><figurepart x=\"90\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"500\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"60\" y=\"90\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"60\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"480\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"34\" x=\"165\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"40\" bonus=\"10\"><figurepart x=\"300\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"225\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"180\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"120\" y=\"120\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"575\" sy=\"280\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"180\" sy=\"95\" sf=\"8\" sr=\"-45\"/><figurepart x=\"30\" y=\"210\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"480\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"150\" y=\"60\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"50\" sy=\"350\" sf=\"7\" sr=\"-90\"/><figurepart x=\"120\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"480\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"35\" x=\"135\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"30\" bonus=\"10\"><figurepart x=\"180\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"360\" sy=\"75\" sf=\"6\" sr=\"-135\"/><figurepart x=\"105\" y=\"90\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"165\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"280\" sf=\"2\" sr=\"45\"/><figurepart x=\"90\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"180\" sy=\"95\" sf=\"8\" sr=\"-45\"/><figurepart x=\"30\" y=\"210\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"500\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"225\" y=\"90\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"60\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"300\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"480\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"36\" x=\"150\" y=\"30\" difficulty=\"1\" score=\"100\" time=\"30\" bonus=\"10\"><figurepart x=\"60\" y=\"240\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"270\" y=\"180\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"300\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"280\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"180\" sy=\"95\" sf=\"8\" sr=\"-45\"/><figurepart x=\"150\" y=\"330\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"480\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"270\" y=\"300\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"60\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"480\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"37\" x=\"135\" y=\"75\" difficulty=\"1\" score=\"100\" time=\"60\" bonus=\"10\"><figurepart x=\"120\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"295\" sf=\"3\" sr=\"90\"/><figurepart x=\"210\" y=\"240\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"240\" y=\"180\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"130\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"280\" sy=\"95\" sf=\"2\" sr=\"45\"/><figurepart x=\"90\" y=\"30\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"480\" sy=\"120\" sf=\"5\" sr=\"180\"/><figurepart x=\"150\" y=\"240\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"60\" sy=\"160\" sf=\"4\" sr=\"135\"/><figurepart x=\"285\" y=\"255\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"500\" sy=\"260\" sf=\"6\" sr=\"-135\"/></figure><figure name=\"38\" x=\"150\" y=\"45\" difficulty=\"1\" score=\"100\" time=\"80\" bonus=\"10\"><figurepart x=\"300\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"250\" sf=\"4\" sr=\"135\"/><figurepart x=\"60\" y=\"270\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"300\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"300\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"90\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"180\" sy=\"95\" sf=\"8\" sr=\"-45\"/><figurepart x=\"210\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"480\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"120\" y=\"150\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"60\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"550\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"39\" x=\"180\" y=\"30\" difficulty=\"1\" score=\"100\" time=\"100\" bonus=\"10\"><figurepart x=\"240\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"75\" sy=\"250\" sf=\"4\" sr=\"135\"/><figurepart x=\"60\" y=\"330\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"240\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"280\" sf=\"2\" sr=\"45\"/><figurepart x=\"90\" y=\"270\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"180\" sy=\"95\" sf=\"8\" sr=\"-45\"/><figurepart x=\"150\" y=\"210\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"480\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"270\" y=\"300\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"60\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"300\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"450\" sy=\"350\" sf=\"2\" sr=\"45\"/></figure><figure name=\"40\" x=\"150\" y=\"75\" difficulty=\"1\" score=\"100\" time=\"40\" bonus=\"10\"><figurepart x=\"60\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"180\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"180\" y=\"120\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"575\" sy=\"280\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"380\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"30\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"480\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"210\" y=\"240\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"60\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"300\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"480\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"41\" x=\"135\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"30\" bonus=\"10\"><figurepart x=\"300\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"75\" sy=\"350\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"180\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"60\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"280\" sy=\"50\" sf=\"1\" sr=\"0\"/><figurepart x=\"30\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"480\" sy=\"130\" sf=\"5\" sr=\"180\"/><figurepart x=\"270\" y=\"120\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"60\" sy=\"130\" sf=\"4\" sr=\"135\"/><figurepart x=\"120\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"580\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"42\" x=\"165\" y=\"120\" difficulty=\"1\" score=\"100\" time=\"60\" bonus=\"10\"><figurepart x=\"240\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"75\" sy=\"120\" sf=\"4\" sr=\"135\"/><figurepart x=\"240\" y=\"210\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-180\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"60\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"300\" sy=\"50\" sf=\"1\" sr=\"0\"/><figurepart x=\"90\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"520\" sy=\"250\" sf=\"6\" sr=\"-135\"/><figurepart x=\"210\" y=\"180\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"60\" sy=\"300\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"60\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"580\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"43\" x=\"180\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"130\" bonus=\"10\"><figurepart x=\"60\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"200\" sy=\"350\" sf=\"5\" sr=\"180\"/><figurepart x=\"240\" y=\"90\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"120\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"270\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"300\" sy=\"50\" sf=\"1\" sr=\"0\"/><figurepart x=\"210\" y=\"210\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"470\" sy=\"310\" sf=\"7\" sr=\"-90\"/><figurepart x=\"210\" y=\"120\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"60\" sy=\"300\" sf=\"4\" sr=\"135\"/><figurepart x=\"120\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"580\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"44\" x=\"180\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"30\" bonus=\"10\"><figurepart x=\"240\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"70\" sy=\"200\" sf=\"7\" sr=\"-90\"/><figurepart x=\"150\" y=\"180\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"180\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"300\" sy=\"50\" sf=\"1\" sr=\"0\"/><figurepart x=\"90\" y=\"210\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"520\" sy=\"250\" sf=\"6\" sr=\"-135\"/><figurepart x=\"210\" y=\"120\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"60\" sy=\"350\" sf=\"4\" sr=\"135\"/><figurepart x=\"60\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"580\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"45\" x=\"195\" y=\"60\" difficulty=\"1\" score=\"100\" time=\"40\" bonus=\"10\"><figurepart x=\"60\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"75\" sy=\"120\" sf=\"4\" sr=\"135\"/><figurepart x=\"60\" y=\"270\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"120\" y=\"300\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"210\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"125\" sy=\"375\" sf=\"1\" sr=\"0\"/><figurepart x=\"150\" y=\"30\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"520\" sy=\"250\" sf=\"6\" sr=\"-135\"/><figurepart x=\"210\" y=\"240\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"60\" sy=\"300\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"580\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"46\" x=\"150\" y=\"45\" difficulty=\"1\" score=\"100\" time=\"60\" bonus=\"10\"><figurepart x=\"60\" y=\"180\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"75\" sy=\"120\" sf=\"4\" sr=\"135\"/><figurepart x=\"210\" y=\"180\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"240\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"150\" y=\"150\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"300\" sy=\"50\" sf=\"1\" sr=\"0\"/><figurepart x=\"150\" y=\"270\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"520\" sy=\"250\" sf=\"6\" sr=\"-135\"/><figurepart x=\"180\" y=\"330\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"60\" sy=\"300\" sf=\"4\" sr=\"135\"/><figurepart x=\"240\" y=\"120\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"580\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"47\" x=\"120\" y=\"120\" difficulty=\"1\" score=\"100\" time=\"80\" bonus=\"10\"><figurepart x=\"120\" y=\"60\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"75\" sy=\"120\" sf=\"4\" sr=\"135\"/><figurepart x=\"210\" y=\"60\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"180\" y=\"240\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"330\" y=\"90\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"300\" sy=\"50\" sf=\"1\" sr=\"0\"/><figurepart x=\"270\" y=\"30\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"90\" sx=\"490\" sy=\"280\" sf=\"7\" sr=\"-90\"/><figurepart x=\"180\" y=\"30\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"60\" sy=\"300\" sf=\"4\" sr=\"135\"/><figurepart x=\"240\" y=\"180\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"580\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure><figure name=\"48\" x=\"150\" y=\"90\" difficulty=\"1\" score=\"100\" time=\"40\" bonus=\"10\"><figurepart x=\"240\" y=\"120\" type=\"0\" xscale=\"100\" yscale=\"100\" rot=\"180\" sx=\"75\" sy=\"120\" sf=\"4\" sr=\"135\"/><figurepart x=\"180\" y=\"90\" type=\"1\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"500\" sy=\"50\" sf=\"5\" sr=\"180\"/><figurepart x=\"300\" y=\"60\" type=\"2\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"575\" sy=\"150\" sf=\"2\" sr=\"45\"/><figurepart x=\"210\" y=\"30\" type=\"3\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"300\" sy=\"50\" sf=\"1\" sr=\"0\"/><figurepart x=\"90\" y=\"150\" type=\"4\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"520\" sy=\"250\" sf=\"6\" sr=\"-135\"/><figurepart x=\"150\" y=\"120\" type=\"5\" xscale=\"100\" yscale=\"100\" rot=\"-90\" sx=\"60\" sy=\"340\" sf=\"4\" sr=\"135\"/><figurepart x=\"120\" y=\"240\" type=\"6\" xscale=\"100\" yscale=\"100\" rot=\"0\" sx=\"580\" sy=\"350\" sf=\"8\" sr=\"-45\"/></figure></figures></tangram>");
      _loc2_.load("xmlName");
      _loc2_.ignoreWhite = true;
      var parent = this;
      _loc2_.onLoad = function(success)
      {
         parent.ParsePuzzle(this);
      };
   }
   function solve(count)
   {
      _root.mActivePart = null;
      var _loc5_ = 0;
      while(_loc5_ < this.aPart.length)
      {
         this.rApp.ColorMc(this.rApp.rDC.ContainerPart["PartTangram" + _loc5_].butPart,16777215);
         _loc5_ = _loc5_ + 1;
      }
      var _loc3_ = 0;
      while(_loc3_ < this.aFigure[count].point.length)
      {
         this.ContainerPart["PartTangram" + _loc3_]._x = this.aFigure[count].point[_loc3_].x + this.rApp.Xf;
         this.ContainerPart["PartTangram" + _loc3_]._y = this.aFigure[count].point[_loc3_].y + this.rApp.Yf;
         this.ContainerPart["PartTangram" + _loc3_].mPart._rotation = this.aFigure[count].point[_loc3_].rot;
         this.ContainerPart["PartTangram" + _loc3_].butPart._rotation = this.aFigure[count].point[_loc3_].rot;
         this.ContainerPart["PartTangram" + _loc3_]._xscale = this.aFigure[count].point[_loc3_].xscale;
         this.ContainerPart["PartTangram" + _loc3_]._yscale = this.aFigure[count].point[_loc3_].yscale;
         _loc3_ = _loc3_ + 1;
      }
   }
   function ParsePuzzle(xTan)
   {
      var _loc5_ = 0;
      var _loc4_;
      var _loc2_;
      var _loc3_;
      while(_loc5_ < xTan.firstChild.childNodes.length)
      {
         _loc4_ = xTan.firstChild.childNodes[_loc5_];
         switch(_loc4_.nodeName)
         {
            case "parts":
               _loc2_ = 0;
               while(_loc2_ < _loc4_.childNodes.length)
               {
                  this.aPart[_loc2_] = _loc4_.childNodes[_loc2_];
                  this.aPart[_loc2_] = {};
                  this.aPart[_loc2_].cx = _loc4_.childNodes[_loc2_].attributes.cx;
                  this.aPart[_loc2_].cy = _loc4_.childNodes[_loc2_].attributes.cy;
                  this.aPart[_loc2_].point = [];
                  _loc3_ = 0;
                  while(_loc3_ < _loc4_.childNodes[_loc2_].childNodes.length)
                  {
                     this.aPart[_loc2_].point[_loc3_] = {};
                     this.aPart[_loc2_].point[_loc3_].X = _loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.x;
                     this.aPart[_loc2_].point[_loc3_].Y = _loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.y;
                     _loc3_ = _loc3_ + 1;
                  }
                  _loc2_ = _loc2_ + 1;
               }
               break;
            case "figures":
               this.totalTime = Number(_loc4_.attributes.timeTotal);
               _loc2_ = 0;
               while(_loc2_ < _loc4_.childNodes.length)
               {
                  this.aFigure[_loc2_] = _loc4_.childNodes[_loc2_];
                  this.aFigure[_loc2_] = {};
                  this.aFigure[_loc2_].difficulty = _loc4_.childNodes[_loc2_].attributes.difficulty;
                  if(this.rApp.nGameDifficulty == this.aFigure[_loc2_].difficulty)
                  {
                     this.aDifficulty.push(_loc2_);
                  }
                  this.aFigure[_loc2_].name = _loc4_.childNodes[_loc2_].attributes.name;
                  this.aFigure[_loc2_].x = Number(_loc4_.childNodes[_loc2_].attributes.x);
                  this.aFigure[_loc2_].y = Number(_loc4_.childNodes[_loc2_].attributes.y);
                  this.aFigure[_loc2_].score = Number(_loc4_.childNodes[_loc2_].attributes.score);
                  this.aFigure[_loc2_].time = Number(_loc4_.childNodes[_loc2_].attributes.time);
                  this.aFigure[_loc2_].bonus = Number(_loc4_.childNodes[_loc2_].attributes.bonus);
                  this.aFigure[_loc2_].point = [];
                  _loc3_ = 0;
                  while(_loc3_ < _loc4_.childNodes[_loc2_].childNodes.length)
                  {
                     this.aFigure[_loc2_].point[_loc3_] = {};
                     this.aFigure[_loc2_].point[_loc3_].x = parseInt(_loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.x);
                     this.aFigure[_loc2_].point[_loc3_].y = parseInt(_loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.y);
                     this.aFigure[_loc2_].point[_loc3_].rot = parseInt(_loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.rot);
                     this.aFigure[_loc2_].point[_loc3_].type = parseInt(_loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.type);
                     this.aFigure[_loc2_].point[_loc3_].xscale = parseInt(_loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.xscale);
                     this.aFigure[_loc2_].point[_loc3_].yscale = parseInt(_loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.yscale);
                     this.aFigure[_loc2_].point[_loc3_].sx = parseInt(_loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.sx);
                     this.aFigure[_loc2_].point[_loc3_].sy = parseInt(_loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.sy);
                     this.aFigure[_loc2_].point[_loc3_].sr = parseInt(_loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.sr);
                     this.aFigure[_loc2_].point[_loc3_].sf = parseInt(_loc4_.childNodes[_loc2_].childNodes[_loc3_].attributes.sf);
                     _loc3_ = _loc3_ + 1;
                  }
                  _loc2_ = _loc2_ + 1;
               }
         }
         _loc5_ = _loc5_ + 1;
      }
      this.rApp.nLevelTime = this.totalTime;
      this.createParts();
      this.createFigures(this.rApp.nLevel);
      this.rApp.rDC.mcVisualFigure._visible = true;
      new mx.transitions.Tween(this.rApp.rDC.ContainerPart,"_alpha",mx.transitions.easing.None.easeNone,0,100,0.5,true);
      new mx.transitions.Tween(this.rApp.rDC.mcVisualFigure,"_alpha",mx.transitions.easing.None.easeNone,0,100,0.5,true);
   }
   function arrangeFigures(nFigure)
   {
      this.rApp.Xf = Math.round(this.aFigure[nFigure].x);
      this.rApp.Yf = Math.round(this.aFigure[nFigure].y);
      this.VisualFigure._x = this.rApp.Xf;
      this.VisualFigure._y = this.rApp.Yf;
      this.translateMatrix = new flash.geom.Matrix();
      this.translateMatrix.translate(-1 * this.rApp.Xf,-1 * this.rApp.Yf);
   }
   function createFigures(nFigure)
   {
      this.arrangeFigures(nFigure);
      this.rApp.rDC.tfNameFigure.text = this.aFigure[nFigure].name;
      var _loc5_ = 0;
      var _loc2_;
      var _loc8_;
      var _loc7_;
      var _loc4_;
      while(_loc5_ < this.aPart.length)
      {
         _loc2_ = this.ContainerFigure.createEmptyMovieClip("part" + _loc5_,100 + _loc5_);
         _loc8_ = this.aPart[_loc5_].point[0].X;
         _loc7_ = this.aPart[_loc5_].point[0].Y;
         _loc2_.lineStyle(0.25,16777215,0);
         _loc2_.beginFill(16777215,30);
         _loc2_.centerX = this.aPart[_loc5_].cx - this.aPart[_loc5_].point[0].X;
         _loc2_.centerY = this.aPart[_loc5_].cy - this.aPart[_loc5_].point[0].Y;
         _loc2_.moveTo(- _loc2_.centerX,- _loc2_.centerY);
         _loc4_ = 1;
         while(_loc4_ < this.aPart[_loc5_].point.length)
         {
            _loc2_.lineTo(this.aPart[_loc5_].point[_loc4_].X - this.aPart[_loc5_].point[0].X - _loc2_.centerX,this.aPart[_loc5_].point[_loc4_].Y - this.aPart[_loc5_].point[0].Y - _loc2_.centerY);
            _loc4_ = _loc4_ + 1;
         }
         _loc2_.endFill();
         _loc2_._x = this.aFigure[nFigure].point[_loc5_].x;
         _loc2_._y = this.aFigure[nFigure].point[_loc5_].y;
         _loc2_._rotation = this.aFigure[nFigure].point[_loc5_].rot;
         _loc2_._xscale = this.aFigure[nFigure].point[_loc5_].xscale;
         _loc2_._yscale = this.aFigure[nFigure].point[_loc5_].yscale;
         _loc5_ = _loc5_ + 1;
      }
      this.rApp.ToBitmap();
      _loc5_ = 0;
      while(_loc5_ < this.aPart.length)
      {
         _loc2_ = this.VisualFigure.createEmptyMovieClip("part" + _loc5_,100 + _loc5_);
         _loc8_ = this.aPart[_loc5_].point[0].X;
         _loc7_ = this.aPart[_loc5_].point[0].Y;
         _loc2_.lineStyle(0.25,16777215,0);
         _loc2_.beginFill(16777215,100);
         _loc2_.centerX = this.aPart[_loc5_].cx - this.aPart[_loc5_].point[0].X;
         _loc2_.centerY = this.aPart[_loc5_].cy - this.aPart[_loc5_].point[0].Y;
         _loc2_.moveTo(- _loc2_.centerX,- _loc2_.centerY);
         _loc4_ = 1;
         while(_loc4_ < this.aPart[_loc5_].point.length)
         {
            _loc2_.lineTo(this.aPart[_loc5_].point[_loc4_].X - this.aPart[_loc5_].point[0].X - _loc2_.centerX,this.aPart[_loc5_].point[_loc4_].Y - this.aPart[_loc5_].point[0].Y - _loc2_.centerY);
            _loc4_ = _loc4_ + 1;
         }
         _loc2_.endFill();
         _loc2_._x = this.aFigure[nFigure].point[_loc5_].x;
         _loc2_._y = this.aFigure[nFigure].point[_loc5_].y;
         _loc2_._rotation = this.aFigure[nFigure].point[_loc5_].rot;
         _loc2_._xscale = this.aFigure[nFigure].point[_loc5_].xscale;
         _loc2_._yscale = this.aFigure[nFigure].point[_loc5_].yscale;
         _loc5_ = _loc5_ + 1;
      }
      this.VisualFigure._visible = true;
      _loc5_ = 0;
      var _loc6_;
      while(_loc5_ < this.aPart.length)
      {
         _loc6_ = this.ContainerPart["PartTangram" + _loc5_];
         _loc6_.sx = this.aFigure[nFigure].point[_loc5_].sx;
         _loc6_.sy = this.aFigure[nFigure].point[_loc5_].sy;
         _loc6_.sr = this.aFigure[nFigure].point[_loc5_].sr;
         _loc6_.sf = this.aFigure[nFigure].point[_loc5_].sf;
         _loc6_.placePartsOnGrass();
         _loc5_ = _loc5_ + 1;
      }
   }
   function createParts(Void)
   {
      trace("createParts::" + this.aPart.length);
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      var _loc6_;
      var _loc7_;
      while(_loc2_ < this.aPart.length)
      {
         _loc3_ = this.ContainerPart.attachMovie("PartTangram","PartTangram" + _loc2_,100 + _loc2_,{_x:300,_y:_loc2_ * 50});
         _loc4_ = this.ContainerPartCopyForCheckSolution.createEmptyMovieClip("PartTangram" + _loc2_,100 + _loc2_);
         _loc3_.mPart = _loc3_.createEmptyMovieClip("part",100);
         if(_loc2_ == 0)
         {
            _loc3_.bitmapFigure = _loc3_.attachMovie("Part0","Partnew",190);
         }
         if(_loc2_ == 6)
         {
            _loc3_.bitmapFigure = _loc3_.attachMovie("Part6","Partnew",190);
         }
         if(_loc2_ == 3)
         {
            _loc3_.bitmapFigure = _loc3_.attachMovie("Part3","Partnew",190);
         }
         if(_loc2_ == 1)
         {
            _loc3_.bitmapFigure = _loc3_.attachMovie("Part1","Partnew",190);
         }
         if(_loc2_ == 5)
         {
            _loc3_.bitmapFigure = _loc3_.attachMovie("Part5","Partnew",190);
         }
         if(_loc2_ == 2)
         {
            _loc3_.bitmapFigure = _loc3_.attachMovie("Part2","Partnew",190);
         }
         if(_loc2_ == 4)
         {
            _loc3_.bitmapFigure = _loc3_.attachMovie("Part4","Partnew",190);
         }
         _loc3_.bitmapFigure._xscale = _loc3_.bitmapFigure._yscale;
         _loc3_.mPart.bRoll = false;
         _loc3_.mPart.lineStyle(0.25,16711680,0);
         _loc3_.mPart.beginFill(0,40);
         _loc3_.mPart.centerX = this.aPart[_loc2_].cx - this.aPart[_loc2_].point[0].X;
         _loc3_.mPart.centerY = this.aPart[_loc2_].cy - this.aPart[_loc2_].point[0].Y;
         _loc3_.mPart.moveTo(- _loc3_.mPart.centerX,- _loc3_.mPart.centerY);
         _loc5_ = 1;
         while(_loc5_ < this.aPart[_loc2_].point.length)
         {
            _loc6_ = this.aPart[_loc2_].point[_loc5_].X - this.aPart[_loc2_].point[0].X - _loc3_.mPart.centerX;
            _loc7_ = this.aPart[_loc2_].point[_loc5_].Y - this.aPart[_loc2_].point[0].Y - _loc3_.mPart.centerY;
            _loc3_.mPart.lineTo(_loc6_,_loc7_);
            _loc5_ = _loc5_ + 1;
         }
         _loc3_.mPart.endFill();
         _loc4_.lineStyle(0.25,16711680,0);
         _loc4_.beginFill(0,40);
         _loc4_.centerX = this.aPart[_loc2_].cx - this.aPart[_loc2_].point[0].X;
         _loc4_.centerY = this.aPart[_loc2_].cy - this.aPart[_loc2_].point[0].Y;
         _loc4_.moveTo(- _loc4_.centerX,- _loc4_.centerY);
         _loc5_ = 1;
         while(_loc5_ < this.aPart[_loc2_].point.length)
         {
            _loc6_ = this.aPart[_loc2_].point[_loc5_].X - this.aPart[_loc2_].point[0].X - _loc4_.centerX;
            _loc7_ = this.aPart[_loc2_].point[_loc5_].Y - this.aPart[_loc2_].point[0].Y - _loc4_.centerY;
            _loc4_.lineTo(_loc6_,_loc7_);
            _loc5_ = _loc5_ + 1;
         }
         _loc4_.endFill();
         _loc3_.setTypeRotation(_loc2_,0);
         _loc2_ = _loc2_ + 1;
      }
   }
   function checkSolution(Void)
   {
      var _loc4_ = getTimer();
      this.mcParts.removeMovieClip();
      if(Math.floor(this.ContainerPartCopyForCheckSolution._width) != Math.floor(this.rApp.nFWidth) || Math.floor(this.ContainerPartCopyForCheckSolution._height) != Math.floor(this.rApp.nFHeight))
      {
         return false;
      }
      this.rApp.BDParts = new flash.display.BitmapData(this.rApp.nFWidth,this.rApp.nFHeight,false,13421772);
      this.mcParts = this.rApp.rDC.createEmptyMovieClip("mc2",700);
      this.mcParts._x = this.rApp.Xf;
      this.mcParts._y = this.rApp.Yf;
      this.mcParts.attachBitmap(this.rApp.BDParts,100);
      this.rApp.BDParts.draw(this.rApp.rDC.ContainerPartCopyForCheckSolution,this.translateMatrix);
      var _loc5_ = 0;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.rApp.nFWidth)
      {
         _loc2_ = 0;
         while(_loc2_ < this.rApp.nFHeight)
         {
            if(this.rApp.BDFigure.getPixel(_loc3_,_loc2_) != 13421772 && this.rApp.BDParts.getPixel(_loc3_,_loc2_) == 13421772)
            {
               this.rApp.BDParts.dispose();
               trace("time exucate:: " + (getTimer() - _loc4_));
               return false;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      this.rApp.BDParts.dispose();
      new mx.transitions.Tween(this.rApp.rDC.ContainerPart,"_alpha",mx.transitions.easing.None.easeNone,100,0,0.5,true);
      new mx.transitions.Tween(this.rApp.rDC.mcVisualFigure,"_alpha",mx.transitions.easing.None.easeNone,100,0,1,true);
      trace("time exucate:: " + (getTimer() - _loc4_));
      this.VisualFigure._visible = false;
      return true;
   }
   function checkSolution1(Void)
   {
      var _loc4_ = getTimer();
      this.mcParts.removeMovieClip();
      var _loc3_ = 0;
      while(_loc3_ < this.aPart.length)
      {
         this.ContainerPart["PartTangram" + _loc3_].Partnew._visible = false;
         _loc3_ = _loc3_ + 1;
      }
      trace("posle ContainerPart._width=" + this.ContainerPart._width);
      this.rApp.BDParts = new flash.display.BitmapData(this.rApp.nFWidth,this.rApp.nFHeight,false,13421772);
      this.mcParts = this.rApp.rDC.createEmptyMovieClip("mc2",700);
      this.mcParts._x = this.rApp.Xf;
      this.mcParts._y = this.rApp.Yf;
      this.mcParts.attachBitmap(this.rApp.BDParts,100);
      this.rApp.BDParts.draw(this.rApp.rDC.ContainerPart,this.translateMatrix);
      var _loc5_ = 0;
      _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.rApp.nFWidth)
      {
         _loc2_ = 0;
         while(_loc2_ < this.rApp.nFHeight)
         {
            if(this.rApp.BDFigure.getPixel(_loc3_,_loc2_) != 13421772 && this.rApp.BDParts.getPixel(_loc3_,_loc2_) == 13421772)
            {
               _loc3_ = 0;
               while(_loc3_ < this.aPart.length)
               {
                  this.ContainerPart["PartTangram" + _loc3_].Partnew._visible = true;
                  _loc3_ = _loc3_ + 1;
               }
               this.rApp.BDParts.dispose();
               trace("time exucate:: " + (getTimer() - _loc4_));
               return false;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      _loc3_ = 0;
      while(_loc3_ < this.aPart.length)
      {
         this.ContainerPart["PartTangram" + _loc3_].Partnew._visible = true;
         _loc3_ = _loc3_ + 1;
      }
      this.rApp.BDParts.dispose();
      new mx.transitions.Tween(this.rApp.rDC.ContainerPart,"_alpha",mx.transitions.easing.None.easeNone,100,0,0.5,true);
      new mx.transitions.Tween(this.rApp.rDC.mcVisualFigure,"_alpha",mx.transitions.easing.None.easeNone,100,0,1,true);
      trace("time exucate:: " + (getTimer() - _loc4_));
      this.VisualFigure._visible = false;
      return true;
   }
}
