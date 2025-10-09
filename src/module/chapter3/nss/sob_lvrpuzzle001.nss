void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetNearestObjectByTag("dr_dhallb019");
 object oPedA=GetNearestObjectByTag("pl_dhallped001");
 object oPedB=GetNearestObjectByTag("pl_dhallped002");
 object oPedC=GetNearestObjectByTag("pl_dhallped003");
 object oPedD=GetNearestObjectByTag("pl_dhallped004");
 int nStateA=GetLocalInt(oPedA,"PUZZLESTATE");
 int nStateB=GetLocalInt(oPedB,"PUZZLESTATE");
 int nStateC=GetLocalInt(oPedC,"PUZZLESTATE");
 int nStateD=GetLocalInt(oPedD,"PUZZLESTATE");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eDamage=EffectDamage(d6(),DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nXP=GetJournalQuestExperience("j_puzzleA");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nDone==TRUE)
  {
   SpeakString("The door has been unlocked. There is no need to do anything more with this lever.");
  }

 else if (nStateA==3 && nStateB==3 && nStateC==3 && nStateD==3 && nDone==FALSE)
  {
   SetLocked(oDoor,FALSE);
   DelayCommand(0.5,PlaySound("gui_picklockopen"));
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
   SpeakString("You have unlocked this door!");
   AddJournalQuestEntry("j_puzzleA",2,oPC);
   GiveXPToCreature(oPC,nXP);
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
