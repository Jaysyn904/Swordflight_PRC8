void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oPillarA=GetObjectByTag("pl_glab004");
 object oPillarB=GetObjectByTag("pl_glab006");
 object oPillarC=GetObjectByTag("pl_glab011");
 object oPillarD=GetObjectByTag("pl_glab012");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   SignalEvent(oPillarA,EventUserDefined(100));
   SignalEvent(oPillarB,EventUserDefined(100));
   SignalEvent(oPillarC,EventUserDefined(100));
   SignalEvent(oPillarD,EventUserDefined(100));

   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate101")),FALSE,"pl_shaftglab101");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate102")),FALSE,"pl_shaftglab102");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate103")),FALSE,"pl_shaftglab103");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate104")),FALSE,"pl_shaftglab104");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate105")),FALSE,"pl_shaftglab105");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate106")),FALSE,"pl_shaftglab106");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate107")),FALSE,"pl_shaftglab107");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate108")),FALSE,"pl_shaftglab108");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate109")),FALSE,"pl_shaftglab109");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate110")),FALSE,"pl_shaftglab110");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate111")),FALSE,"pl_shaftglab111");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate112")),FALSE,"pl_shaftglab112");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftyel001",GetLocation(GetObjectByTag("pl_pressplate113")),FALSE,"pl_shaftglab113");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftblue001",GetLocation(GetObjectByTag("pl_pressplate114")),FALSE,"pl_shaftglab114");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftblue001",GetLocation(GetObjectByTag("pl_pressplate115")),FALSE,"pl_shaftglab115");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftblue001",GetLocation(GetObjectByTag("pl_pressplate116")),FALSE,"pl_shaftglab116");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftblue001",GetLocation(GetObjectByTag("pl_pressplate117")),FALSE,"pl_shaftglab117");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftblue001",GetLocation(GetObjectByTag("pl_pressplate118")),FALSE,"pl_shaftglab118");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftblue001",GetLocation(GetObjectByTag("pl_pressplate119")),FALSE,"pl_shaftglab119");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftblue001",GetLocation(GetObjectByTag("pl_pressplate120")),FALSE,"pl_shaftglab120");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftblue001",GetLocation(GetObjectByTag("pl_pressplate121")),FALSE,"pl_shaftglab121");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftblue001",GetLocation(GetObjectByTag("pl_pressplate122")),FALSE,"pl_shaftglab122");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftred001",GetLocation(GetObjectByTag("pl_pressplate123")),FALSE,"pl_shaftglab123");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftred001",GetLocation(GetObjectByTag("pl_pressplate124")),FALSE,"pl_shaftglab124");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftred001",GetLocation(GetObjectByTag("pl_pressplate125")),FALSE,"pl_shaftglab125");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftred001",GetLocation(GetObjectByTag("pl_pressplate126")),FALSE,"pl_shaftglab126");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftred001",GetLocation(GetObjectByTag("pl_pressplate127")),FALSE,"pl_shaftglab127");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftred001",GetLocation(GetObjectByTag("pl_pressplate128")),FALSE,"pl_shaftglab128");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftred001",GetLocation(GetObjectByTag("pl_pressplate129")),FALSE,"pl_shaftglab129");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftred001",GetLocation(GetObjectByTag("pl_pressplate130")),FALSE,"pl_shaftglab130");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftred001",GetLocation(GetObjectByTag("pl_pressplate131")),FALSE,"pl_shaftglab131");
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_shaftred001",GetLocation(GetObjectByTag("pl_pressplate132")),FALSE,"pl_shaftglab132");

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
