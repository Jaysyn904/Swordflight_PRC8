void main()
{
 object oPC=GetLastUsedBy();
 object oArea=GetArea(OBJECT_SELF);
 object oDoor=GetObjectByTag("dr_aboleth014");
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 effect eDamage=EffectDamage(d6(3)+2,DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 object oStatA=GetObjectByTag("pl_statuepuzzle101");
 object oStatB=GetObjectByTag("pl_statuepuzzle102");
 object oStatC=GetObjectByTag("pl_statuepuzzle103");
 object oStatD=GetObjectByTag("pl_statuepuzzle104");
 int nStatA=GetLocalInt(oStatA,"WEAPONSET");
 int nStatB=GetLocalInt(oStatB,"WEAPONSET");
 int nStatC=GetLocalInt(oStatC,"WEAPONSET");
 int nStatD=GetLocalInt(oStatD,"WEAPONSET");
 int nDone=GetLocalInt(oArea,"PUZZLEDONE");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nStatA >= 1 && nStatB >= 1 && nStatC >= 1 && nStatD >=1 && nDone==FALSE)
  {
   GiveXPToCreature(oPC,300);
   SpeakString("The door unlocks!");
   SetLocked(oDoor,FALSE);
   DelayCommand(1.0,PlaySound("gui_picklockopen"));
   DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
   SetLocalInt(oArea,"PUZZLEDONE",TRUE);
  }

 else if (nDone==TRUE)
  {
   SpeakString("The door has been opened. There is nothing more to be done with this lever.");
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
   SpeakString("You are blasted with magical force. Apparently you have not met the conditions for correct operation of this lever.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
