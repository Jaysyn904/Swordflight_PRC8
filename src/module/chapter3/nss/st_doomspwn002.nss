void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oSkelA=GetObjectByTag("pl_doomskel101");
 object oSkelB=GetObjectByTag("pl_doomskel102");
 object oSkelC=GetObjectByTag("pl_doomskel103");
 object oSkelD=GetObjectByTag("pl_doomskel104");
 object oSkelE=GetObjectByTag("pl_doomskel105");
 object oSkelF=GetObjectByTag("pl_doomskel106");
 object oSkelG=GetObjectByTag("pl_doomskel107");
 object oSkelH=GetObjectByTag("pl_doomskel108");
 object oSkelI=GetObjectByTag("pl_doomskel109");
 object oSkelJ=GetObjectByTag("pl_doomskel110");
 object oSkelK=GetObjectByTag("pl_doomskel111");
 object oSkelL=GetObjectByTag("pl_doomskel112");
 object oSkelM=GetObjectByTag("pl_doomskel113");
 location lWraithA=GetLocation(GetObjectByTag("wp_doomspwn101"));
 location lWraithB=GetLocation(GetObjectByTag("wp_doomspwn102"));
 location lWraithC=GetLocation(GetObjectByTag("wp_doomspwn103"));
 location lWraithD=GetLocation(GetObjectByTag("wp_doomspwn104"));
 location lWraithE=GetLocation(GetObjectByTag("wp_doomspwn105"));
 location lWraithF=GetLocation(GetObjectByTag("wp_doomspwn106"));


 if (nUser==150)
  {
   SignalEvent(oSkelA,EventUserDefined(100));
   SignalEvent(oSkelB,EventUserDefined(100));
   SignalEvent(oSkelC,EventUserDefined(100));
   SignalEvent(oSkelD,EventUserDefined(100));
   SignalEvent(oSkelE,EventUserDefined(100));
   SignalEvent(oSkelF,EventUserDefined(100));
   SignalEvent(oSkelG,EventUserDefined(100));
   SignalEvent(oSkelH,EventUserDefined(100));
   SignalEvent(oSkelI,EventUserDefined(100));
   SignalEvent(oSkelJ,EventUserDefined(100));
   SignalEvent(oSkelK,EventUserDefined(100));
   SignalEvent(oSkelL,EventUserDefined(100));
   SignalEvent(oSkelM,EventUserDefined(100));
   CreateObject(OBJECT_TYPE_CREATURE,"wraith001",lWraithA,TRUE);
   CreateObject(OBJECT_TYPE_CREATURE,"wraith001",lWraithB,TRUE);
   CreateObject(OBJECT_TYPE_CREATURE,"wraith001",lWraithC,TRUE);
   CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lWraithD,TRUE);
   CreateObject(OBJECT_TYPE_CREATURE,"wraith003",lWraithE,TRUE);
   CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lWraithF,TRUE);
  }
}

