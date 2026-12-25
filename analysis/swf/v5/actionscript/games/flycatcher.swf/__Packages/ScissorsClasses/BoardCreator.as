class ScissorsClasses.BoardCreator
{
   var ArToOpen;
   var CheckFillBD;
   var CheckFillmc;
   var FrameAr;
   var PathBD;
   var aCloseBoard;
   var aGrid;
   var aPart1Board;
   var aPart2Board;
   var bmCuttingPiece;
   var bmPaper;
   var boardH;
   var boardW;
   var fillMatr;
   var glDir;
   var glFirstP;
   var glLastP;
   var glP;
   var glP1;
   var glP2;
   var gridCreated;
   var gridSize;
   var mBoard;
   var mBoardPaper;
   var mBoardPaperMask;
   var mCuttingPiece;
   var mDrawPath;
   var mDrawPathFilters;
   var mDrawPathLine;
   var mDrawPathLineFill;
   var mPathL;
   var myParent;
   var numGridsLoaded;
   var rApp;
   var removeMovieClip;
   function BoardCreator(_app, _boardW, _boardH, _gridSize)
   {
      this.rApp = _app;
      this.boardW = _boardW;
      this.boardH = _boardH;
      this.gridSize = _gridSize;
      this.init();
   }
   function init()
   {
      this.gridCreated = false;
      this.aGrid = new Array();
      this.aCloseBoard = new Array();
      this.ArToOpen = new Array();
      this.aPart1Board = new Array();
      this.aPart2Board = new Array();
      this.FrameAr = new Array();
      this.mBoard = this.rApp.root.createEmptyMovieClip("Board",this.rApp.BoardDepth,{_x:this.rApp.X0,_y:this.rApp.Y0});
      this.mPathL = this.rApp.root.createEmptyMovieClip("PathL",this.rApp.PathLDepth,{_x:this.rApp.X0,_y:this.rApp.Y0});
      this.mBoardPaper = this.rApp.root.createEmptyMovieClip("BoardPaper",this.rApp.BoardPaperDepth,{_x:this.rApp.X0,_y:this.rApp.Y0});
      this.mDrawPath = this.rApp.root.mask.createEmptyMovieClip("DrawPath",this.rApp.DrawPathDepth,{_x:this.rApp.X0,_y:this.rApp.Y0});
      this.mDrawPathLine = this.rApp.root.createEmptyMovieClip("DrawPathLine",this.rApp.DrawPathLineDepth,{_x:this.rApp.X0,_y:this.rApp.Y0});
      this.mBoardPaperMask = this.rApp.root.createEmptyMovieClip("mBoardPaperMask",this.rApp.BoardPaperMask,{_x:this.rApp.X0,_y:this.rApp.Y0});
      this.PathBD = this.mBoard.createEmptyMovieClip("PathBD",this.rApp.PathBDdepth);
      this.fillMatr = new flash.geom.Matrix();
      this.fillMatr.translate(- this.rApp.X0 - this.gridSize,- this.rApp.Y0 - this.gridSize);
      this.mDrawPathLineFill = this.rApp.root.createEmptyMovieClip("mDrawPathLineFill",11);
      this.CheckFillBD = new flash.display.BitmapData(this.boardW * this.gridSize - 2 * this.gridSize,this.boardH * this.gridSize - 2 * this.gridSize,false,0);
      this.CheckFillmc = this.rApp.root.createEmptyMovieClip("CheckFill",10);
      this.rApp.root.paper.swapDepths(20);
      this.rApp.root.paper._x = this.rApp.X0 + this.gridSize;
      this.rApp.root.paper._y = this.rApp.Y0 + this.gridSize;
      this.rApp.root.paper._width = this.boardW * this.gridSize - 2 * this.gridSize;
      this.rApp.root.paper._height = this.boardH * this.gridSize - 2 * this.gridSize;
      this.rApp.root.nakleyki.swapDepths(4950);
      this.CheckFillmc.attachBitmap(this.CheckFillBD,100);
      this.CheckFillmc._x = this.rApp.X0 + this.gridSize;
      this.CheckFillmc._y = this.rApp.Y0 + this.gridSize;
      var _loc2_ = new flash.filters.DropShadowFilter();
      _loc2_.quality = 3;
      _loc2_.distance = 2;
      var _loc4_ = new Array();
      _loc4_.push(_loc2_);
      var _loc3_ = new flash.filters.DropShadowFilter();
      _loc3_.quality = 3;
      var _loc6_ = 16777215;
      var _loc12_ = 0.5;
      var _loc9_ = 35;
      var _loc8_ = 35;
      var _loc10_ = 0.5;
      var _loc5_ = 3;
      var _loc7_ = false;
      var _loc11_ = false;
      var _loc13_ = new flash.filters.GlowFilter(_loc6_,_loc12_,_loc9_,_loc8_,_loc10_,_loc5_,_loc7_,_loc11_);
      _loc3_.distance = 1;
      this.mDrawPathFilters = new Array();
      this.mDrawPathFilters.push(_loc2_);
      this.mDrawPath.cacheAsBitmap = true;
      this.mBoard.cacheAsBitmap = true;
      this.mCuttingPiece.cacheAsBitmap = true;
   }
   function getGridRef(Void)
   {
      return this.aGrid;
   }
   function createSlowLoadingGrid(Void)
   {
      var _loc2_ = this.rApp.root.getTimer();
      this.numGridsLoaded = 0;
      this.rApp.root.createEmptyMovieClip("gridLoader",67);
      this.rApp.root.gridLoader.myParent = this;
      this.rApp.root.gridLoader.onEnterFrame = function()
      {
         if(this.myParent.runThroughGrid())
         {
            this.myParent.endedGridCreation();
            this.removeMovieClip();
         }
      };
   }
   function runThroughGrid(Void)
   {
      var _loc4_ = this.numGridsLoaded;
      var _loc3_;
      var _loc2_;
      while(_loc4_ < this.numGridsLoaded + 7)
      {
         if(_loc4_ >= this.boardW)
         {
            break;
         }
         _loc3_ = 0;
         while(_loc3_ < this.boardH)
         {
            this.aGrid[_loc4_ + "_" + _loc3_] = {i:_loc4_,j:_loc3_,id:_loc4_ + "_" + _loc3_,flag:0};
            _loc2_ = this.aGrid[_loc4_ + "_" + _loc3_];
            _loc2_.p0 = {x:_loc4_ * this.gridSize + this.rApp.X0,y:_loc3_ * this.gridSize + this.rApp.Y0};
            _loc2_.p1 = {x:(_loc4_ + 1) * this.gridSize + this.rApp.X0,y:_loc3_ * this.gridSize + this.rApp.Y0};
            _loc2_.p2 = {x:(_loc4_ + 1) * this.gridSize + this.rApp.X0,y:(_loc3_ + 1) * this.gridSize + this.rApp.Y0};
            _loc2_.p3 = {x:_loc4_ * this.gridSize + this.rApp.X0,y:(_loc3_ + 1) * this.gridSize + this.rApp.Y0};
            _loc2_.paint = 0;
            _loc2_.cenX = this.getCenterNode(_loc2_).cenX;
            _loc2_.cenY = this.getCenterNode(_loc2_).cenY;
            _loc2_.cenTransX = _loc2_.cenX - this.rApp.X0 - this.gridSize;
            _loc2_.cenTransY = _loc2_.cenY - this.rApp.Y0 - this.gridSize;
            _loc2_.checked = false;
            _loc2_.even = !(_loc4_ % 2 == 0 && _loc3_ % 2 == 0) ? false : true;
            _loc2_.bonus = false;
            if(_loc4_ == 0 || _loc4_ == this.boardW - 1 || _loc3_ == 0 || _loc3_ == this.boardH - 1)
            {
               _loc2_.flag = 1;
               this.FrameAr.push(_loc2_);
            }
            else
            {
               this.aCloseBoard.push(_loc2_);
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      this.numGridsLoaded += 7;
      if(this.numGridsLoaded > this.boardW)
      {
         return true;
      }
      return false;
   }
   function endedGridCreation(Void)
   {
      var _loc2_ = 0;
      for(var _loc3_ in this.aGrid)
      {
         _loc2_ = _loc2_ + 1;
         this.aGrid[_loc3_].aNeigh = this.getNeghb(this.aGrid[_loc3_]);
         this.aGrid[_loc3_].depth = _loc2_;
      }
      this.ArToOpen = this.FrameAr;
      this.gridCreated = true;
   }
   function getByNumbers(x, y)
   {
      return this.aGrid[x + "_" + y];
   }
   function getCenterNode(oNode)
   {
      var _loc2_ = {};
      _loc2_.cenX = oNode.p0.x + this.gridSize / 2;
      _loc2_.cenY = oNode.p0.y + this.gridSize / 2;
      return _loc2_;
   }
   function getById(id)
   {
      return this.aGrid[id];
   }
   function getByCoord(nX, nY)
   {
      var _loc3_;
      var _loc2_;
      _loc3_ = UtilsClasses.Utils.SnapToGrid(nX - this.rApp.X0,this.gridSize);
      _loc2_ = UtilsClasses.Utils.SnapToGrid(nY - this.rApp.Y0,this.gridSize);
      return this.aGrid[_loc3_ + "_" + _loc2_];
   }
   function drawGrid(Void)
   {
      var _loc4_ = this.mBoard.createEmptyMovieClip("grid",this.rApp.gridDepth);
      _loc4_.lineStyle(1,16711680,10);
      var _loc3_ = 0;
      while(_loc3_ <= this.boardH)
      {
         _loc4_.moveTo(this.rApp.X0,this.rApp.Y0 + _loc3_ * this.gridSize);
         _loc4_.lineTo(this.rApp.X0 + this.boardW * this.gridSize,this.rApp.Y0 + _loc3_ * this.gridSize);
         _loc3_ = _loc3_ + 1;
      }
      var _loc2_ = 0;
      while(_loc2_ <= this.boardW)
      {
         _loc4_.moveTo(this.rApp.X0 + _loc2_ * this.gridSize,this.rApp.Y0);
         _loc4_.lineTo(this.rApp.X0 + _loc2_ * this.gridSize,this.rApp.Y0 + this.boardH * this.gridSize);
         _loc2_ = _loc2_ + 1;
      }
   }
   function fillBoard(_mBD, btm, p0, p1, p2, p3)
   {
      _mBD.beginBitmapFill(btm,this.rApp.oLevel.tranMtrx,false,false);
      _mBD.moveTo(p0.x,p0.y);
      _mBD.lineTo(p1.x,p1.y);
      _mBD.lineTo(p2.x,p2.y);
      _mBD.lineTo(p3.x,p3.y);
      _mBD.lineTo(p0.x,p0.y);
      _mBD.endFill();
   }
   function fillBoardOptimize($mBD, btm, $path)
   {
      var _loc9_ = new Array();
      var _loc5_;
      var _loc4_;
      var _loc2_ = this.glLastP;
      if(this.glDir == "DU")
      {
         _loc5_ = 0;
         _loc4_ = this.glP.j - _loc2_.j;
      }
      if(this.glDir == "RL")
      {
         _loc5_ = this.glP.i - _loc2_.i;
         _loc4_ = 0;
      }
      var _loc3_ = this.rApp.oLevel.oBoardCreator.getById(_loc2_.i + _loc5_ + "_" + (_loc2_.j + _loc4_));
      var _loc13_ = 0;
      var _loc11_;
      var _loc10_;
      while(_loc3_ != this.glFirstP && _loc3_ != null && _loc13_ < 100000)
      {
         _loc13_ = _loc13_ + 1;
         _loc3_ = this.rApp.oLevel.oBoardCreator.getById(_loc2_.i + _loc5_ + "_" + (_loc2_.j + _loc4_));
         if(!this.IsEdge(_loc3_))
         {
            _loc11_ = _loc5_;
            _loc5_ = - _loc4_;
            _loc4_ = _loc11_;
            _loc10_ = this.rApp.oLevel.oBoardCreator.getById(_loc2_.i + _loc5_ + "_" + (_loc2_.j + _loc4_));
            if(!this.IsEdge(_loc10_))
            {
               _loc5_ *= -1;
               _loc4_ *= -1;
               _loc10_ = this.rApp.oLevel.oBoardCreator.getById(_loc2_.i + _loc5_ + "_" + (_loc2_.j + _loc4_));
            }
            _loc3_ = _loc10_;
         }
         _loc2_ = _loc3_;
         _loc9_.push(_loc3_);
      }
      $mBD.beginBitmapFill(btm,this.rApp.oLevel.tranMtrx,false,false);
      $mBD.moveTo(this.glLastP.cenX,this.glLastP.cenY);
      var _loc6_ = 0;
      while(_loc6_ < _loc9_.length)
      {
         $mBD.lineTo(_loc9_[_loc6_].cenX,_loc9_[_loc6_].cenY);
         _loc6_ = _loc6_ + 1;
      }
      var _loc7_ = 0;
      while(_loc7_ < $path.length)
      {
         $mBD.lineTo($path[_loc7_].cenX,$path[_loc7_].cenY);
         _loc7_ = _loc7_ + 1;
      }
      $mBD.lineTo(this.glLastP.cenX,this.glLastP.cenY);
      $mBD.endFill();
      _loc7_ = 0;
      while(_loc7_ < $path.length)
      {
         UtilsClasses.Utils.DrawBitmapSquare(this.mPathL,$path[_loc7_]);
         _loc7_ = _loc7_ + 1;
      }
   }
   function IsEdge(o)
   {
      if(o.flag != 1)
      {
         return false;
      }
      var _loc2_ = o.aNeigh;
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         if(_loc2_[_loc1_].flag == 5)
         {
            return true;
         }
         _loc1_ = _loc1_ + 1;
      }
      return false;
   }
   function fillBoardMask(p0, p1, p2, p3)
   {
      this.mBoardPaperMask.beginFill(16777215);
      this.mBoardPaperMask.moveTo(p0.x,p0.y);
      this.mBoardPaperMask.lineTo(p1.x,p1.y);
      this.mBoardPaperMask.lineTo(p2.x,p2.y);
      this.mBoardPaperMask.lineTo(p3.x,p3.y);
      this.mBoardPaperMask.lineTo(p0.x,p0.y);
      this.mBoardPaperMask.endFill();
   }
   function DrawPathLine(l0, l1, color)
   {
      this.mDrawPathLine.lineStyle(3,color);
      this.mDrawPathLine.moveTo(l0.cenX,l0.cenY);
      this.mDrawPathLine.lineTo(l1.cenX,l1.cenY);
   }
   function DrawPathLineForFill(l0, l1)
   {
      this.mDrawPathLineFill.lineStyle(this.gridSize,16711680);
      this.mDrawPathLineFill.moveTo(l0.cenX,l0.cenY);
      this.mDrawPathLineFill.lineTo(l1.cenX,l1.cenY);
   }
   function ErasePath(cnt)
   {
      this.mDrawPath["box" + cnt].clear();
   }
   function ClearPath(aPath)
   {
      this.mDrawPath.clear();
      this.mDrawPathLine.clear();
      this.mDrawPathLineFill.clear();
      this.rApp.root.Qix.PathBD.dispose();
      this.rApp.root.Qix.PathBD = new flash.display.BitmapData(this.boardW * this.gridSize,this.boardH * this.gridSize,true,0);
      this.PathBD.attachBitmap(this.rApp.root.Qix.PathBD,100);
   }
   function find2Points(aQixpath, Vx, Vy)
   {
      var _loc2_ = aQixpath[aQixpath.length - 1];
      this.glLastP = this.getById(_loc2_.i + Vx + "_" + (_loc2_.j + Vy));
      var _loc6_ = new Array();
      if(Vy == 0)
      {
         this.glDir = "DU";
         this.glP1 = this.getById(_loc2_.i + "_" + (_loc2_.j + 1));
         this.glP2 = this.getById(_loc2_.i + "_" + (_loc2_.j - 1));
         if(aQixpath[0].j > _loc2_.j)
         {
            this.glP = this.glP1;
            return this.glP1;
         }
         this.glP = this.glP2;
         return this.glP2;
      }
      if(Vx == 0)
      {
         this.glDir = "RL";
         this.glP1 = this.getById(_loc2_.i + 1 + "_" + _loc2_.j);
         this.glP2 = this.getById(_loc2_.i - 1 + "_" + _loc2_.j);
         if(aQixpath[0].i > _loc2_.i)
         {
            this.glP = this.glP1;
            return this.glP1;
         }
         this.glP = this.glP2;
         return this.glP2;
      }
   }
   function checkEvent(aQixpath)
   {
      this.ArToOpen = new Array();
      this.rApp.oEnemyWalker.bKilledQix = false;
      var _loc7_ = getTimer();
      var _loc3_ = 0;
      while(_loc3_ < aQixpath.length - 1)
      {
         this.DrawPathLineForFill(aQixpath[_loc3_],aQixpath[_loc3_ + 1]);
         _loc3_ = _loc3_ + 1;
      }
      this.CheckFillBD.draw(this.mDrawPathLineFill,this.fillMatr);
      this.bmPaper.draw(this.mDrawPathLineFill,this.fillMatr);
      var _loc6_ = this.find2Points(aQixpath,this.rApp.root.Qix.Vx,this.rApp.root.Qix.Vy);
      if(_loc6_.flag != 0)
      {
         _loc6_ = this.aCloseBoard[0];
      }
      this.CheckFillBD.floodFill(_loc6_.cenTransX,_loc6_.cenTransY,3355596);
      var _loc5_;
      var _loc2_ = this.aCloseBoard.length - 1;
      while(_loc2_ >= 0)
      {
         _loc5_ = this.CheckFillBD.getPixel(this.aCloseBoard[_loc2_].cenTransX,this.aCloseBoard[_loc2_].cenTransY);
         if(_loc5_ == 3355596)
         {
            this.aPart1Board.push(this.aCloseBoard[_loc2_]);
         }
         if(_loc5_ == 0)
         {
            this.aPart2Board.push(this.aCloseBoard[_loc2_]);
         }
         _loc2_ = _loc2_ - 1;
      }
      if(this.aPart2Board.length < this.aPart1Board.length)
      {
         this.ArToOpen = this.aPart2Board.concat(aQixpath);
         this.aCloseBoard = this.aPart1Board;
      }
      else
      {
         this.ArToOpen = this.aPart1Board.concat(aQixpath);
         this.aCloseBoard = this.aPart2Board;
      }
      this.fillOpenCell(this.ArToOpen,aQixpath);
      this.rApp.countPercent(this.ArToOpen.length,this.aCloseBoard.length);
      this.updateFillBitmap(this.ArToOpen,this.aCloseBoard);
      this.ClearAll();
      if(!this.rApp.bPause)
      {
         this.rApp.root.Qix.setActive(true);
      }
   }
   function fillTestOpenCell(ar)
   {
      this.mBoardPaper.clear();
      this.mBoardPaperMask.clear();
      var _loc2_ = 0;
      while(_loc2_ < ar.length)
      {
         this.fillBoard(this.mBoardPaper,this.rApp.oLevel.imageCover,ar[_loc2_].p0,ar[_loc2_].p1,ar[_loc2_].p2,ar[_loc2_].p3);
         this.fillBoardMask(ar[_loc2_].p0,ar[_loc2_].p1,ar[_loc2_].p2,ar[_loc2_].p3);
         this.mDrawPath.setMask(this.mBoardPaperMask);
         _loc2_ = _loc2_ + 1;
      }
   }
   function fillOpenCell(ar, qixpath)
   {
      var _loc7_ = getTimer();
      var _loc6_ = ar.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc6_)
      {
         ar[_loc3_].flag = 5;
         _loc3_ = _loc3_ + 1;
      }
      if(!UtilsClasses.Utils.belongArraySimple(ar,this.glP))
      {
         if(this.glP == this.glP1)
         {
            this.glP = this.glP2;
         }
         else
         {
            this.glP = this.glP1;
         }
      }
      var _loc2_;
      if(this.glLastP.id != this.glFirstP.id)
      {
         this.fillBoardOptimize(this.mBoard,this.rApp.oLevel.imageBG,qixpath);
      }
      else
      {
         this.mBoard.beginBitmapFill(this.rApp.oLevel.imageBG,this.rApp.oLevel.tranMtrx,false,false);
         this.mBoard.moveTo(this.glLastP.cenX,this.glLastP.cenY);
         _loc2_ = 0;
         while(_loc2_ < qixpath.length)
         {
            this.mBoard.lineTo(qixpath[_loc2_].cenX,qixpath[_loc2_].cenY);
            UtilsClasses.Utils.DrawBitmapSquare(this.mPathL,qixpath[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
         this.mBoard.lineTo(this.glLastP.cenX,this.glLastP.cenY);
         this.mBoard.endFill();
      }
      updateAfterEvent();
      _loc3_ = 0;
      while(_loc3_ < _loc6_)
      {
         ar[_loc3_].flag = 1;
         if(ar[_loc3_].bonus)
         {
            this.rApp.oBonus.DoBonusAction(ar[_loc3_].sBonus);
         }
         _loc3_ = _loc3_ + 1;
      }
      this.rApp.oEnemyWalker.removeAfterClose();
   }
   function ClearAfterAnimation(Void)
   {
      this.bmCuttingPiece.dispose();
      this.bmCuttingPiece = new flash.display.BitmapData(this.boardW * this.gridSize - 2 * this.gridSize,this.boardH * this.gridSize - 2 * this.gridSize,true,0);
      this.mCuttingPiece.attachBitmap(this.bmCuttingPiece,100);
      this.mCuttingPiece._y = this.rApp.Y0;
      this.mCuttingPiece._alpha = 100;
   }
   function updateFillBitmap(opA, clA)
   {
      this.mDrawPathLineFill.clear();
      var _loc2_ = 0;
      while(_loc2_ < clA.length)
      {
         UtilsClasses.Utils.DrawSimpleSquare(this.mDrawPathLineFill,clA[_loc2_],0);
         _loc2_ = _loc2_ + 1;
      }
      var _loc3_ = 0;
      while(_loc3_ < opA.length)
      {
         UtilsClasses.Utils.DrawSimpleSquare(this.mDrawPathLineFill,opA[_loc3_],39219);
         _loc3_ = _loc3_ + 1;
      }
      this.CheckFillBD.draw(this.mDrawPathLineFill,this.fillMatr);
      this.mDrawPathLineFill.clear();
   }
   function getNeghb(oPoint)
   {
      var _loc4_ = new Array({x:1,y:0},{x:0,y:1},{x:-1,y:1},{x:1,y:1},{x:1,y:-1},{x:-1,y:0},{x:0,y:-1},{x:-1,y:-1});
      var _loc6_ = [];
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = this.aGrid[oPoint.i + _loc4_[_loc2_].x + "_" + (oPoint.j + _loc4_[_loc2_].y)];
         if(_loc3_ != null)
         {
            _loc3_.d = _loc2_ >= 5 ? 1 : -1;
            _loc6_.push(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc6_;
   }
   function ClearAll(Void)
   {
      this.aPart1Board = new Array();
      this.aPart2Board = new Array();
   }
   function OpenAll(Void)
   {
      this.fillBoard(this.mBoard,this.rApp.oLevel.imageBG,this.aGrid["0_0"].p0,this.aGrid[this.boardW - 1 + "_0"].p1,this.aGrid[this.boardW - 1 + "_" + (this.boardH - 1)].p2,this.aGrid["0_" + (this.boardH - 1)].p3);
      this.rApp.oEnemyWalker.PocketAllEnemies();
      this.rApp.root.Qix.stopQix();
      this.rApp.root.Qix.CurrentAddr = this.rApp.oLevel.oBoardCreator.getById("0_0");
      this.rApp.root.Qix._x = this.rApp.root.Qix.CurrentAddr.p0.x;
      this.rApp.root.Qix._y = this.rApp.root.Qix.CurrentAddr.p0.y;
      this.rApp.root.Qix.setActive(false);
   }
   function ClearAllBeforeNewRound(Void)
   {
      this.rApp.oEnemyWalker.RemoveAllEnemies();
      this.aCloseBoard = new Array();
      this.FrameAr = new Array();
      for(var _loc2_ in this.aGrid)
      {
         this.aGrid[_loc2_].bonus = false;
         this.aGrid[_loc2_].flag = 0;
         if(this.aGrid[_loc2_].i == 0 || this.aGrid[_loc2_].i == this.boardW - 1 || this.aGrid[_loc2_].j == 0 || this.aGrid[_loc2_].j == this.boardH - 1)
         {
            this.aGrid[_loc2_].flag = 1;
            this.FrameAr.push(this.aGrid[_loc2_]);
         }
         else
         {
            this.aCloseBoard.push(this.aGrid[_loc2_]);
         }
      }
      this.ArToOpen = this.FrameAr;
      this.mDrawPathLineFill.clear();
      this.mBoard.clear();
      this.mDrawPathLine.clear();
      this.mPathL.clear();
      this.CheckFillBD.dispose();
      this.CheckFillBD = new flash.display.BitmapData(this.boardW * this.gridSize - 2 * this.gridSize,this.boardH * this.gridSize - 2 * this.gridSize,false,0);
      this.CheckFillmc.attachBitmap(this.CheckFillBD,100);
      this.rApp.root.Answer.tf.text = "";
   }
}
