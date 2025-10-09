void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 object oLvrA=GetObjectByTag("pl_darkelvr001");
 object oLvrB=GetObjectByTag("pl_darkelvr002");
 object oLvrC=GetObjectByTag("pl_darkelvr003");
 object oLvrD=GetObjectByTag("pl_darkelvr004");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eHit=EffectDamage(d6(6));
 effect eDown=EffectKnockdown();
 effect eVis=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eBeam=EffectBeam(VFX_BEAM_ODD,OBJECT_SELF,BODY_NODE_CHEST);
 effect eSet=EffectVisualEffect(VFX_FNF_DISPEL);
 location lSelf=GetLocation(OBJECT_SELF);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist != INVENTORY_DISTURB_TYPE_ADDED)
  return;

 if (nDone==TRUE)
  SpeakString("This device has already been activated. There is nothing more to be done with it.");

 else if (nID==1 && sTag=="darkekey003")
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetLocalInt(oLvrA,"SETTOGO",1);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,50);
   DestroyObject(oItem);
   SpeakString("The rod locks into the device, and seems to acitvate something.");
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSet,lSelf);
  }

 else if (nID==2 && sTag=="darkekey002")
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetLocalInt(oLvrB,"SETTOGO",1);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,50);
   DestroyObject(oItem);
   SpeakString("The rod locks into the device, and seems to acitvate something.");
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSet,lSelf);
  }

 else if (nID==3 && sTag=="darkekey001")
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetLocalInt(oLvrC,"SETTOGO",1);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,50);
   DestroyObject(oItem);
   SpeakString("The rod locks into the device, and seems to acitvate something.");
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSet,lSelf);
  }

 else if (nID==4 && sTag=="darkekey004")
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetLocalInt(oLvrD,"SETTOGO",1);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,50);
   DestroyObject(oItem);
   SpeakString("The rod locks into the device, and seems to acitvate something.");
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSet,lSelf);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDown,oPC,4.0);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oPC,1.0);
   SpeakString("The device shoots a beam of magical energy at you when you attempt to place this object in it! Clearly it does not belong here.");
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
  }

 if (GetLocalInt(OBJECT_SELF,"SPEAKDONE")==FALSE)
  SetLocalInt(OBJECT_SELF,"SPEAKDONE",TRUE);
}
