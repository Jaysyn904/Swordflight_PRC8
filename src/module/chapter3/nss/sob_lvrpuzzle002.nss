void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetNearestObjectByTag("drtrp_htomb001");
 object oStatueA=GetNearestObjectByTag("pl_htomb001");
 object oStatueB=GetNearestObjectByTag("pl_htomb002");
 object oStatueC=GetNearestObjectByTag("pl_htomb003");
 object oStatueD=GetNearestObjectByTag("pl_htomb004");
 int nStateA=GetLocalInt(oStatueA,"PUZZLESTATE");
 int nStateB=GetLocalInt(oStatueB,"PUZZLESTATE");
 int nStateC=GetLocalInt(oStatueC,"PUZZLESTATE");
 int nStateD=GetLocalInt(oStatueD,"PUZZLESTATE");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eDamage=EffectDamage(d6(8),DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nXP=GetJournalQuestExperience("j_puzzleB");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nDone==TRUE)
  {
   SpeakString("The trap door has been unlocked. There is no need to do anything more with this lever.");
  }

 else if (nStateA==3 && nStateB==3 && nStateC==3 && nStateD==3 && nDone==FALSE)
  {
   SetLocked(oDoor,FALSE);
   DelayCommand(0.5,PlaySound("gui_picklockopen"));
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
   SpeakString("You have unlocked the trap door.");
   AddJournalQuestEntry("j_puzzleB",2,oPC);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   SpeakString("The lever blasts you with magical force. You have not yet met the conditions under which it will work correctly.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
