#include "x0_i0_henchman"

void main()
{
 object oPC=GetEnteringObject();
 object oHenchA=GetHenchman(oPC,1);
 object oHenchB=GetHenchman(oPC,2);
 object oHenchC=GetHenchman(oPC,3);

 if (!GetIsPC(oPC))
  return;

 if (GetIsObjectValid(oHenchA) && !GetIsInCombat(oHenchA) && GetAssociateState(NW_ASC_MODE_STAND_GROUND,oHenchA)==FALSE
     && !GetHasEffect(EFFECT_TYPE_PETRIFY,oHenchA) && !GetIsDead(oHenchA))
  AssignCommand(oHenchA,JumpToObject(oPC));

 if (GetIsObjectValid(oHenchB) && !GetIsInCombat(oHenchB) && GetAssociateState(NW_ASC_MODE_STAND_GROUND,oHenchB)==FALSE
     && !GetHasEffect(EFFECT_TYPE_PETRIFY,oHenchB) && !GetIsDead(oHenchB))
  AssignCommand(oHenchB,JumpToObject(oPC));

 if (GetIsObjectValid(oHenchC) && !GetIsInCombat(oHenchC) && GetAssociateState(NW_ASC_MODE_STAND_GROUND,oHenchC)==FALSE
     && !GetHasEffect(EFFECT_TYPE_PETRIFY,oHenchC) && !GetIsDead(oHenchC))
  AssignCommand(oHenchC,JumpToObject(oPC));
}
