#include "nw_i0_generic"

void main()
{
 object oPC=GetPCSpeaker();
 effect ePenaltyA=EffectACDecrease(1);
 effect ePenaltyB=EffectAttackDecrease(1);

 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
 FloatingTextStringOnCreature("For Deviousness: Chaotic +1",oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyA,OBJECT_SELF,12.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePenaltyB,OBJECT_SELF,24.0);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 AssignCommand(oPC,ActionAttack(OBJECT_SELF));
}
