void main()
{
 object oPC=GetFirstPC();
 object oItem=GetInventoryDisturbItem();
 int nType=GetInventoryDisturbType();
 string sTag=GetTag(oItem);
 int nState=GetLocalInt(OBJECT_SELF,"PUZZLESTATE");
 location lSelf=GetLocation(OBJECT_SELF);
 effect eVis=EffectVisualEffect(VFX_FNF_LOS_NORMAL_10);
 object oArea=GetArea(OBJECT_SELF);
 int nItemA=GetLocalInt(oArea,"PUZZLEPIECEA");
 int nItemB=GetLocalInt(oArea,"PUZZLEPIECEB");
 int nItemC=GetLocalInt(oArea,"PUZZLEPIECEC");
 int nItemD=GetLocalInt(oArea,"PUZZLEPIECED");
 effect eDamage=EffectDamage(d6(3)+2,DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);

 if (nType != INVENTORY_DISTURB_TYPE_ADDED)
  return;

 if (nState > 0)
  {
   SpeakString("This pedestal has already been set. Placing further objects on it has no effect.");
  }

 else if (sTag=="ablsculpt001" && nItemA==FALSE)
  {
   DestroyObject(oItem);
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",1);
   SetLocalInt(oArea,"PUZZLEPIECEA",TRUE);
   GiveXPToCreature(oPC,25);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lSelf);
   SpeakString("When this object is placed on the pedestal, it suddenly disappears and the pedestal itself begins to glow with magical light. It would seem you used an appropriate object.");
  }

 else if (sTag=="demonheart001" && nItemB==FALSE)
  {
   DestroyObject(oItem);
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",1);
   SetLocalInt(oArea,"PUZZLEPIECEB",TRUE);
   GiveXPToCreature(oPC,25);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lSelf);
   SpeakString("When this object is placed on the pedestal, it suddenly disappears and the pedestal itself begins to glow with magical light. It would seem you used an appropriate object.");
  }

 else if (sTag=="airsummon001" && nItemC==FALSE)
  {
   DestroyObject(oItem);
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",1);
   SetLocalInt(oArea,"PUZZLEPIECEC",TRUE);
   GiveXPToCreature(oPC,25);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lSelf);
   SpeakString("When this object is placed on the pedestal, it suddenly disappears and the pedestal itself begins to glow with magical light. It would seem you used an appropriate object.");
  }

 else if (sTag=="NW_WMGWN002" && nItemD==FALSE)
  {
   DestroyObject(oItem);
   SetLocalInt(OBJECT_SELF,"PUZZLESTATE",1);
   SetLocalInt(oArea,"PUZZLEPIECED",TRUE);
   GiveXPToCreature(oPC,25);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lSelf);
   SpeakString("When this object is placed on the pedestal, it suddenly disappears and the pedestal itself begins to glow with magical light. It would seem you used an appropriate object.");
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   SpeakString("The pedestal blasts you with magical force. Apparently you should not have placed that object on it.");
  }
}
