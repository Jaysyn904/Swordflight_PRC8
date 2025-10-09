void main()
{
 object oPC=GetEnteringObject();
 object oJump=GetObjectByTag("wp_kaltrap002");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");
 effect eGate=EffectVisualEffect(VFX_FNF_SUMMON_GATE);

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 if (nQuest < 4)
  return;

 AssignCommand(oPC,ClearAllActions());
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eGate,GetLocation(oPC));
 DelayCommand(2.0,AssignCommand(oPC,JumpToObject(oJump)));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
