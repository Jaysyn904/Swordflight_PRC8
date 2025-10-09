#include "X0_I0_SPELLS"

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"INACTIVE");
 effect ePlant=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_ENTANGLE,"ss_plantfog001","ss_plantfog002","****"));
 location lPC=GetLocation(oPC);

 if (nDone==TRUE)
  return;

 if (GetObjectType(oPC) != OBJECT_TYPE_CREATURE)
  return;

 if (!spellsIsTarget(oPC,SPELL_TARGET_STANDARDHOSTILE,OBJECT_SELF))
  return;

 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,ePlant,lPC,45.0);
 FloatingTextStringOnCreature("The surrounding vegetation suddenly becomes active, striking at and attempting to entangle you.",oPC);
 SetLocalInt(OBJECT_SELF,"INACTIVE",TRUE);
 DelayCommand(300.0,ExecuteScript("st_zap004",OBJECT_SELF));
}
