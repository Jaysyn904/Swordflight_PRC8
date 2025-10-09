void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_rsinn");
 int nAlign=GetAlignmentGoodEvil(oPC);
 object oWally=GetObjectByTag("wally102");
 object oDoor=GetObjectByTag("dr_rsinn009");
 location lCageA=GetLocation(GetObjectByTag("wp_rsinn003"));
 location lCageB=GetLocation(GetObjectByTag("wp_rsinn004"));
 object oCageA=GetObjectByTag("pl_rswall001");
 object oCageB=GetObjectByTag("pl_rswall002");
 effect eBlades=EffectVisualEffect(VFX_FNF_SWINGING_BLADE);
 effect eBlood=EffectVisualEffect(VFX_COM_CHUNK_RED_MEDIUM);
 effect eDeath=SupernaturalEffect(EffectDeath());
 location lWally=GetLocation(oWally);

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 GiveXPToCreature(oPC,nXP/6);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 SetPlotFlag(oWally,FALSE);
 SetImmortal(oWally,FALSE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBlades,lWally);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlood,oWally);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,eDeath,oWally));
 SetLocked(oDoor,FALSE);
 DelayCommand(0.1,AssignCommand(oDoor,ActionOpenDoor(oDoor)));
 DestroyObject(oCageA);
 DestroyObject(oCageB);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_bars001",lCageA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_bars001",lCageB);

 if (nAlign==ALIGNMENT_GOOD)
  {
   AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
   FloatingTextStringOnCreature("Your decision has made you more evil.",oPC);
  }

 else
  {
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
   FloatingTextStringOnCreature("Your decision has made you more evil.",oPC);
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
