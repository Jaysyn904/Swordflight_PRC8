void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetNearestObjectByTag("dr_dragong047");
 object oStatueA=GetNearestObjectByTag("pl_puzzlestat101");
 object oStatueB=GetNearestObjectByTag("pl_puzzlestat102");
 object oStatueC=GetNearestObjectByTag("pl_puzzlestat103");
 object oStatueD=GetNearestObjectByTag("pl_puzzlestat104");
 object oStatueE=GetNearestObjectByTag("pl_puzzlestat105");
 int nStateA=GetLocalInt(oStatueA,"PUZZLESTATE");
 int nStateB=GetLocalInt(oStatueB,"PUZZLESTATE");
 int nStateC=GetLocalInt(oStatueC,"PUZZLESTATE");
 int nStateD=GetLocalInt(oStatueD,"PUZZLESTATE");
 int nStateE=GetLocalInt(oStatueE,"PUZZLESTATE");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eDamage=EffectDamage(d6(3)+12,DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 //int nXP=GetJournalQuestExperience("j_puzzleA");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nDone==TRUE)
  {
   SpeakString("The door has been unlocked. There is no need to do anything more with this lever.");
  }

 else if (nStateA==3 && nStateB==3 && nStateC==3 && nStateD==3 && nStateE==3 && nDone==FALSE)
  {
   SetLocked(oDoor,FALSE);
   DelayCommand(0.5,PlaySound("gui_picklockopen"));
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
   SpeakString("You have unlocked this door!");
   //AddJournalQuestEntry("j_puzzleA",2,oPC);
   AddJournalQuestEntry("j_candlekeep",7,oPC);
   SetLocalFloat(GetModule(),"MAINQUEST",2.2);
   GiveXPToCreature(oPC,300);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
   SpeakString("The lever blasts you with magical force. You have not yet met the conditions under which it will work correctly.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
