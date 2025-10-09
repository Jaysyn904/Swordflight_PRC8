//X2_PLC_HOLE_B
void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oHole=GetObjectByTag("wp_vehlarr003");
 object oDrop=GetObjectByTag("wp_vehlarr001");
 location lHole=GetLocation(oHole);
 location lDrop=GetLocation(oDrop);
 effect eHitA=EffectKnockdown();
 effect eHitB=EffectDamage(d6(3),DAMAGE_TYPE_BLUDGEONING);
 int nDC=36+d4();

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 int nCheck=ReflexSave(oPC,nDC);

 CreateObject(OBJECT_TYPE_PLACEABLE,"x2_plc_hole_b",lHole);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

 if (nCheck > 0)
  {
   FloatingTextStringOnCreature("[Reflex] Part of the floor here collapses, but you manage to jump back in time to avoid falling through.",oPC);
   GiveXPToCreature(oPC,75+d10());
  }

 else
  {
   FloatingTextStringOnCreature("Part of the floor collapses, dropping you to the level below.",oPC);
   DelayCommand(1.5,AssignCommand(oPC,JumpToLocation(lDrop)));
   DelayCommand(4.0,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eHitA,oPC,4.0));
   DelayCommand(4.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC));
   GiveXPToCreature(oPC,15+d6());
  }
}
