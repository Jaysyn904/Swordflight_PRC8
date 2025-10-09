void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 int nPhrase=GetListenPatternNumber();
 object oDoorA=GetObjectByTag("dr_vehlarr001");
 object oDoorB=GetObjectByTag("dr_vehlarr002");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 if (nDone==TRUE)
  return;

 if (nPhrase==100)
  {
   SetLocked(oDoorA,FALSE);
   DelayCommand(0.5,PlaySound("gui_picklockopen"));
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoorA));
   DelayCommand(0.5,AssignCommand(oDoorA,ActionOpenDoor(oDoorA)));
   SetLocked(oDoorB,FALSE);
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoorB));
   DelayCommand(0.5,AssignCommand(oDoorB,ActionOpenDoor(oDoorB)));
   FloatingTextStringOnCreature("The doors open!",oPC);
   GiveXPToCreature(oPC,222);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 //ExecuteScript("nw_c2_default4", OBJECT_SELF);
}
