#include "nw_i0_plot"

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oDrowA=GetObjectByTag("drowdead101");
 object oDrowB=GetObjectByTag("drowdead102");
 object oDrowC=GetObjectByTag("drowdead103");
 object oDrowD=GetObjectByTag("drowdead104");
 object oDrowE=GetObjectByTag("drowdead105");
 object oDrowF=GetObjectByTag("drowdead106");
 object oDrowG=GetObjectByTag("drowdead107");
 object oDrowH=GetObjectByTag("drowdead108");
 object oDrowI=GetObjectByTag("drowdead109");
 object oDrowJ=GetObjectByTag("drowdead110");
 object oDrowK=GetObjectByTag("drowdead111");
 object oDrowL=GetObjectByTag("drowdead112");
 effect eVisA=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 effect eVisB=EffectVisualEffect(VFX_IMP_HARM);

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 AssignCommand(oDrowA,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowA);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowA);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowA));
 DelayCommand(0.3,RemoveEffects(oDrowA));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowA)),oDrowA));
 AssignCommand(oDrowB,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowB);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowB);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowB));
 DelayCommand(0.3,RemoveEffects(oDrowB));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowB)),oDrowB));
 AssignCommand(oDrowC,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowC);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowC));
 DelayCommand(0.3,RemoveEffects(oDrowC));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowC)),oDrowC));
 AssignCommand(oDrowD,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowD);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowD);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowD));
 DelayCommand(0.3,RemoveEffects(oDrowD));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowD)),oDrowD));
 AssignCommand(oDrowE,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowE);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowE));
 DelayCommand(0.3,RemoveEffects(oDrowE));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowE)),oDrowE));
 AssignCommand(oDrowF,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowF);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowF);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowF));
 DelayCommand(0.3,RemoveEffects(oDrowF));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowF)),oDrowF));
 AssignCommand(oDrowG,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowG);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowG);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowG));
 DelayCommand(0.3,RemoveEffects(oDrowG));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowG)),oDrowG));
 AssignCommand(oDrowH,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowH);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowH);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowH));
 DelayCommand(0.3,RemoveEffects(oDrowH));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowH)),oDrowH));
 AssignCommand(oDrowI,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowI);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowI);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowI));
 DelayCommand(0.3,RemoveEffects(oDrowI));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowI)),oDrowI));
 AssignCommand(oPC,SpeakString("The corpses of these Drow rise up and attack!"));
 AssignCommand(oDrowJ,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowJ);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowJ);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowJ));
 DelayCommand(0.3,RemoveEffects(oDrowJ));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowJ)),oDrowJ));
 AssignCommand(oDrowK,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowK);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowK);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowK));
 DelayCommand(0.3,RemoveEffects(oDrowK));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowK)),oDrowK));
 AssignCommand(oDrowL,SetIsDestroyable(FALSE,TRUE,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oDrowL);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oDrowL);
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oDrowL));
 DelayCommand(0.3,RemoveEffects(oDrowL));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oDrowL)),oDrowL));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
