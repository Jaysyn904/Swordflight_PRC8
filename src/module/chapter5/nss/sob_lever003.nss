void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetNearestObjectByTag("dr_mnkquest014");
 object oUrnA=GetNearestObjectByTag("pl_puzzlemnk001");
 object oUrnB=GetNearestObjectByTag("pl_puzzlemnk002");
 object oUrnC=GetNearestObjectByTag("pl_puzzlemnk003");
 object oUrnD=GetNearestObjectByTag("pl_puzzlemnk004");
 object oUrnE=GetNearestObjectByTag("pl_puzzlemnk005");
 object oUrnF=GetNearestObjectByTag("pl_puzzlemnk006");
 object oUrnG=GetNearestObjectByTag("pl_puzzlemnk007");
 int nStateA=GetLocalInt(oUrnA,"PUZZLESTATE");
 int nStateB=GetLocalInt(oUrnB,"PUZZLESTATE");
 int nStateC=GetLocalInt(oUrnC,"PUZZLESTATE");
 int nStateD=GetLocalInt(oUrnD,"PUZZLESTATE");
 int nStateE=GetLocalInt(oUrnE,"PUZZLESTATE");
 int nStateF=GetLocalInt(oUrnF,"PUZZLESTATE");
 int nStateG=GetLocalInt(oUrnG,"PUZZLESTATE");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eDamage=EffectDamage(d6(6)+18,DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nDone==TRUE)
  {
   SpeakString("The door has been unlocked. There is no need to do anything more with this lever.");
  }

 else if (nStateA==2 && nStateB==2 && nStateC==2 && nStateD==2 && nStateE==2
          && nStateF==2 && nStateG==2 && nDone==FALSE)
  {
   SetLocked(oDoor,FALSE);
   DelayCommand(0.5,PlaySound("gui_picklockopen"));
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
   SpeakString("You have solved the puzzle, passed the Test of Mind, and unlocked this door!");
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
