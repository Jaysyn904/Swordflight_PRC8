void main()
{
 object oPC=GetLastUsedBy();
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(oSelf);
 effect eDamageA=EffectDamage(d6(),DAMAGE_TYPE_MAGICAL);
 effect eDamageB=EffectDamage(d6(6),DAMAGE_TYPE_ACID);
 effect eHit=EffectVisualEffect(VFX_IMP_ACID_L);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nRed=GetLocalInt(oArea,"RED");
 int nYellow=GetLocalInt(oArea,"YELLOW");
 int nBlue=GetLocalInt(oArea,"BLUE");
 object oDoor=GetObjectByTag("dr_aboleth031");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nDone==TRUE)
  {
   SpeakString("The door has been unlocked. There is no need to do anything more with this lever.");
  }

 else if (nBlue==2 && nYellow==2)
  {
   SetLocked(oDoor,FALSE);
   DelayCommand(0.5,PlaySound("gui_picklockopen"));
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
   SpeakString("You have unlocked this door!");
   GiveXPToCreature(oPC,300);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   SpeakString("Magically charged acids spews out of the lever, a rather dramatic indication that you have not yet met the conditions under which it will work correctly.");
  }

  ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
