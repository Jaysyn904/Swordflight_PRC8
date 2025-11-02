void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetObjectByTag("dr_behold011");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oStatueA=GetObjectByTag("pl_puzzbehold001");
 object oStatueB=GetObjectByTag("pl_puzzbehold002");
 object oStatueC=GetObjectByTag("pl_puzzbehold003");
 int nColorAR=GetLocalInt(oStatueA,"RIGHT");
 int nColorAL=GetLocalInt(oStatueA,"LEFT");
 int nColorBR=GetLocalInt(oStatueB,"RIGHT");
 int nColorBL=GetLocalInt(oStatueB,"LEFT");
 int nColorCR=GetLocalInt(oStatueC,"RIGHT");
 int nColorCL=GetLocalInt(oStatueC,"LEFT");
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 effect eMagic=EffectLinkEffects(EffectDamage(d6(3)),EffectBeam(VFX_BEAM_ODD,oStatueA,BODY_NODE_CHEST));
 effect eZap=EffectLinkEffects(EffectDamage(d6(3),DAMAGE_TYPE_ELECTRICAL),EffectBeam(VFX_BEAM_LIGHTNING,oStatueB,BODY_NODE_CHEST));
 effect eFire=EffectLinkEffects(EffectDamage(d6(3),DAMAGE_TYPE_FIRE),EffectBeam(VFX_BEAM_FIRE_W,oStatueC,BODY_NODE_CHEST));

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nDone==TRUE)
  {
   SpeakString("The door has been unlocked. There is no need to do anything more with this lever.");
  }

 else if (nColorAR==2 && nColorCL==2 && nColorBL==1 && nColorCR==1  && nColorAL > 0 && nColorBR > 0)
  {
   SetLocked(oDoor,FALSE);
   DelayCommand(0.5,PlaySound("gui_picklockopen"));
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
   SpeakString("You have unlocked this door!");
   GiveXPToCreature(oPC,300);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   SetLocalInt(oStatueA,"PCTALK",1);
   SetLocalInt(oStatueB,"PCTALK",1);
   SetLocalInt(oStatueC,"PCTALK",1);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eMagic,oPC,1.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eZap,oPC,1.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFire,oPC,1.0);
   PlayVoiceChat(VOICE_CHAT_PAIN3,oPC);
   SpeakString("Magical beams strike at you from the statues when you operate the lever. Apparently you have not yet met the conditions allowing it to be operated to useful effect.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
