void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 location lPC=GetLocation(oPC);
 location lret=GetLocalLocation(GetModule(),"DEATHPOINT");
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 effect ePoints=EffectTemporaryHitpoints(nLevel+5);
 effect eSave=EffectSavingThrowIncrease(SAVING_THROW_ALL,2);
 effect eArmor=EffectACIncrease(2);

 /*if (GetLocalInt(OBJECT_SELF,"PCTALK") < 1)
  {
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }*/

 SetLocalInt(OBJECT_SELF,"SETTOGO",FALSE);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePoints,oPC,150.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSave,oPC,150.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eArmor,oPC,150.0);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eJump,lPC);
 AssignCommand(oPC,JumpToLocation(lret));
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eJump,lret);
}
