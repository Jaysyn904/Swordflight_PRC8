void main()
{
 object oPC=GetLastUsedBy();
 object oArea=GetArea(OBJECT_SELF);
 object oPortal=GetObjectByTag("wp_tomba001");
 location lPortal=GetLocation(oPortal);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 int nCount=GetLocalInt(oArea,"LEVERCOUNT")+1;
 effect eDamage=EffectDamage(d6(3)+12,DAMAGE_TYPE_DIVINE);
 effect eHit=EffectVisualEffect(VFX_IMP_DIVINE_STRIKE_HOLY);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=GetJournalQuestExperience("j_gorzhunA");
 int nReward=nXP/2;


 if (nDone==TRUE)
  {
   SpeakString("It appears this lever can no longer be moved.");
  }

 else if (nCount==1 && sID=="001")
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SpeakString("It feels as if something has clicked into place beneath the lever.");
   SetLocalInt(oArea,"LEVERCOUNT",nCount);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }

 else if (nCount==2 && sID=="002")
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SpeakString("It feels as if something has clicked into place beneath the lever.");
   SetLocalInt(oArea,"LEVERCOUNT",nCount);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }

 else if (nCount==3 && sID=="003")
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SpeakString("It feels as if something has clicked into place beneath the lever.");
   SetLocalInt(oArea,"LEVERCOUNT",nCount);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }

 else if (nCount==4 && sID=="004")
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portal009",lPortal);
   SetMapPinEnabled(oPortal,1);
   GiveXPToCreature(oPC,nReward);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   SpeakString("In the distance, you hear what sounds like some sort of magical effect. Perhaps operating the levers has done something elsewhere that will aid your progress here.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }

 else
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
   SpeakString("You are blasted you with magical force. Apparently this was the wrong lever to operate at this point.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }


}
