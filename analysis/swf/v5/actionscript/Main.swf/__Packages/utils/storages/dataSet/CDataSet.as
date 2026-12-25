class utils.storages.dataSet.CDataSet
{
   var _dataMng;
   var _mcRoot;
   var VERSION = "4.0.01";
   function CDataSet(Void)
   {
      this._mcRoot = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
   }
   function setDataMng(DataMng)
   {
      this._dataMng = DataMng;
   }
   function getCategoryData(__id)
   {
      return this._dataMng.getCategoryData(__id);
   }
   function getStaffData(__id)
   {
      return this._dataMng.getItemData[__id];
   }
   function getStaffDataByType(__id, __type)
   {
      return this._dataMng.getItemsByCatAll(__type);
   }
   function getGameData(__id)
   {
      return this._dataMng.getGameData(__id).xmlData;
   }
   function getGameDataObj(__id)
   {
      return this._dataMng.getGameData(__id);
   }
   function getChatData(__id)
   {
      return this._dataMng.getChatRoomData(__id).xmlData;
   }
   function getChatDataObj(__id)
   {
      return this._dataMng.getChatRoomData(__id);
   }
   function getGameRoomData(__id)
   {
      return this._dataMng.getGameRoomData(__id).xmlData;
   }
   function getBittyData(__id)
   {
      return this._dataMng.getFunkeyData(__id);
   }
   function getBittyNormalByName(__name)
   {
      return this._dataMng.getNormalFunkeyByName(__name);
   }
   function getTrophyData(__id)
   {
      return this._dataMng.getTrophyData(__id);
   }
   function getMessageData(__id)
   {
      return this._dataMng.getMessageData(__id);
   }
   function getMessageDataXML(__id)
   {
      return this._dataMng.getMessageData(__id).data_xml;
   }
   function getStoreData(__id)
   {
      return this._dataMng.getMartData(__id).xmlData;
   }
   function getStoreDataObj(__id)
   {
      return this._dataMng.getMartData(__id);
   }
   function getSettings(__id)
   {
      return this._dataMng.getParams(__id);
   }
   function getGemData(__id)
   {
      return this._dataMng.getGemData(__id);
   }
   function getSoundData(__id)
   {
      return this._dataMng.getSoundData(__id);
   }
   function getMusicData(__id)
   {
      return this._dataMng.getMusicData(__id);
   }
   function getHelpData(__id)
   {
      return this._dataMng.getHelpData(__id);
   }
   function getRandomHelpData(Void)
   {
      return this._dataMng.getRandomHelpData();
   }
   function getMilestoneData(__id)
   {
      return this._dataMng.getMilestoneData(__id);
   }
   function getPostCardData(__id)
   {
      return this._dataMng.getPostCardData(__id);
   }
   function getPostCardDataByZone(__id, __zone)
   {
      return this._dataMng.getPostCardsByZone(__zone);
   }
   function getZoneData(sId)
   {
      return this._dataMng.getZoneData(sId);
   }
   function getCategoriesAll(Void)
   {
      return this._dataMng.getCategoriesAll();
   }
   function getClassAll(Void)
   {
      return this._dataMng.getCategoriesAll();
   }
   function getItemsAll(Void)
   {
      return this._dataMng.getItemsAll();
   }
   function getStaffByCatAll(__type)
   {
      return this._dataMng.getItemsByCat(__type);
   }
   function getBittiesAll(Void)
   {
      return this._dataMng.getFunkeysAll();
   }
   function getGamesAll(Void)
   {
      return this._dataMng.getGamesAll();
   }
   function getChatsAll(Void)
   {
      return this._dataMng.getChatRoomsAll();
   }
   function getGameRoomsAll(Void)
   {
      return this._dataMng.getGameRoomsAll();
   }
   function getTrophyAll(Void)
   {
      return this._dataMng.getTrophiesAll();
   }
   function getStoreAll(Void)
   {
      return this._dataMng.getMartsAll();
   }
   function getMessageAll(Void)
   {
      return this._dataMng.getMessagesAll();
   }
   function getHelpsAll(Void)
   {
      return this._dataMng.getHelpsAll();
   }
   function getMilestonesAll(Void)
   {
      return this._dataMng.getMilestonesAll();
   }
   function getPostCardAll(Void)
   {
      return this._dataMng.getPostCardsAll();
   }
   function getPostCardDataByZoneAll(__zone)
   {
      return this._dataMng.getPostCardsByZone();
   }
}
