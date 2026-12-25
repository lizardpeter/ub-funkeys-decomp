class game.SequenceTile extends MovieClip
{
   var m_nBridgeEntry;
   var m_nDominoCount;
   var m_nEntryPosition;
   var m_nSequenceIndex;
   var m_nSequenceRotation;
   var m_nSequenceType;
   var m_pBridgeExit;
   var m_pExitPositions;
   var onEnterFrame;
   var stg_mcDot;
   var stg_mcSequence;
   function SequenceTile()
   {
      super();
      this.stg_mcDot._visible = false;
   }
   function onInitialize(nSequenceIndex, nSequenceType)
   {
      this.m_nSequenceIndex = nSequenceIndex;
      this.gotoAndStop("seq" + nSequenceType);
      this.initializeNewType(nSequenceType);
   }
   function initializeNewType(nSequenceType)
   {
      this.m_nSequenceType = nSequenceType;
      this.m_nSequenceRotation = 0;
      this.m_nBridgeEntry = null;
      this.m_pBridgeExit = null;
      this.m_nDominoCount = 0;
      if(nSequenceType == 0)
      {
         this.m_nEntryPosition = 2;
         this.m_pExitPositions = [0];
         this.m_nDominoCount = 7;
         this.rotateSequence();
         this.rotateSequence();
      }
      else if(nSequenceType == 1)
      {
         this.m_nEntryPosition = 1;
         this.m_pExitPositions = [0];
         this.m_nDominoCount = 6;
         this.rotateSequence();
         this.rotateSequence();
         this.rotateSequence();
      }
      else if(nSequenceType == 2)
      {
         this.m_nEntryPosition = 3;
         this.m_pExitPositions = [0];
         this.m_nDominoCount = 6;
         this.rotateSequence();
      }
      else if(nSequenceType == 3)
      {
         this.m_nEntryPosition = 2;
         this.m_pExitPositions = [1,3];
         this.m_nDominoCount = 12;
         this.rotateSequence();
         this.rotateSequence();
      }
      else if(nSequenceType == 4)
      {
         this.m_nEntryPosition = 2;
         this.m_pExitPositions = [0];
         this.m_nBridgeEntry = 1;
         this.m_pBridgeExit = [3];
         this.m_nDominoCount = 14;
         this.rotateSequence();
         this.rotateSequence();
      }
      else if(nSequenceType == 5)
      {
         this.m_nEntryPosition = 2;
         this.m_pExitPositions = [0];
         this.m_nBridgeEntry = 3;
         this.m_pBridgeExit = [1];
         this.m_nDominoCount = 14;
         this.rotateSequence();
         this.rotateSequence();
      }
   }
   function isASplitPiece()
   {
      return this.m_nSequenceType != 3 ? false : true;
   }
   function isABridgePiece()
   {
      return this.m_nSequenceType <= 3 ? false : true;
   }
   function wasClipPlayed(bBridge)
   {
      return this.stg_mcSequence.wasClipPlayed(bBridge);
   }
   function getDominoCount()
   {
      return this.m_nDominoCount;
   }
   function getEntryPosition()
   {
      return this.m_nEntryPosition;
   }
   function getBridgeEntry()
   {
      return this.m_nBridgeEntry;
   }
   function changeSequence(nSequenceType)
   {
      if(nSequenceType != this.m_nSequenceType)
      {
         this.stg_mcSequence._rotation = 0;
         this.gotoAndStop("seq" + nSequenceType);
         this.initializeNewType(nSequenceType);
      }
   }
   function rotateSequence()
   {
      trace("rotateSequence " + this.stg_mcSequence._rotation);
      this.m_nSequenceRotation = arkadium.Utility.updateLoopingIndex(true,this.m_nSequenceRotation,4);
      this.m_nEntryPosition = arkadium.Utility.updateLoopingIndex(true,this.m_nEntryPosition,4);
      var _loc2_ = 0;
      while(_loc2_ < this.m_pExitPositions.length)
      {
         this.m_pExitPositions[_loc2_] = arkadium.Utility.updateLoopingIndex(true,this.m_pExitPositions[_loc2_],4);
         _loc2_ = _loc2_ + 1;
      }
      this.m_nBridgeEntry = arkadium.Utility.updateLoopingIndex(true,this.m_nBridgeEntry,4);
      _loc2_ = 0;
      while(_loc2_ < this.m_pBridgeExit.length)
      {
         this.m_pBridgeExit[_loc2_] = arkadium.Utility.updateLoopingIndex(true,this.m_pBridgeExit[_loc2_],4);
         _loc2_ = _loc2_ + 1;
      }
      this.stg_mcSequence._rotation += 90;
   }
   function performTileRotations()
   {
   }
   function resetSequence()
   {
      this.stg_mcSequence.resetSequence();
   }
   function playSequence()
   {
      this.stg_mcDot._visible = true;
      this.stg_mcSequence.playSequence();
   }
   function playBridgeSequence()
   {
      this.stg_mcDot._visible = true;
      this.stg_mcSequence.playBridgeSequence();
   }
   function sequenceComplete()
   {
      this._parent._parent.sequenceComplete(this.m_nSequenceIndex,this.m_pExitPositions);
   }
   function bridgSequenceComplete()
   {
      this._parent._parent.sequenceComplete(this.m_nSequenceIndex,this.m_pBridgeExit);
   }
   function showArrows(bShow)
   {
      this.stg_mcSequence.showArrows(bShow);
   }
   function hideArrows()
   {
      this.stg_mcSequence.onEnterFrame = function()
      {
         this.showArrows(false);
         delete this.onEnterFrame;
      };
   }
   function getTileData(pXMLNode)
   {
      pXMLNode.attributes.r = this.m_nSequenceRotation;
      pXMLNode.attributes.t = this.m_nSequenceType;
      pXMLNode.attributes.i = this.m_nSequenceIndex;
   }
}
