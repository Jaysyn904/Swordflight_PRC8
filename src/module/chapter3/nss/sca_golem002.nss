#include "nw_i0_plot"
void main()
{
 object oPC=GetPCSpeaker();
 object oGol=GetObjectByTag("golemdf002");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oGol));
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 GiveXPToCreature(oPC,300);
 SetLocalInt(oGol,"NORAISE",FALSE);
 AssignCommand(oGol,SetIsDestroyable(FALSE,TRUE,TRUE));
 DelayCommand(0.3,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oGol));
 DelayCommand(0.3,RemoveEffects(oGol));
 DelayCommand(0.4,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oGol)),oGol));
 DelayCommand(0.3,ClearPersonalReputation(oPC,oGol));
 DelayCommand(0.3,AssignCommand(oGol,SurrenderToEnemies()));
 DelayCommand(0.3,AssignCommand(oGol,ClearAllActions(TRUE)));
}
