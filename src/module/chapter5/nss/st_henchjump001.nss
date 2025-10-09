#include "x0_i0_henchman"

void main()
{
 object oPC=GetEnteringObject();
 object oHenchA=GetHenchman(oPC,1);
 object oHenchB=GetHenchman(oPC,2);
 object oHenchC=GetHenchman(oPC,3);
 object oSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oFam=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oCmpn=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oDom=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);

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

  if (GetIsObjectValid(oSummon) && !GetIsInCombat(oSummon) && GetAssociateState(NW_ASC_MODE_STAND_GROUND,oSummon)==FALSE
     && !GetHasEffect(EFFECT_TYPE_PETRIFY,oSummon) && !GetIsDead(oSummon))
  AssignCommand(oSummon,JumpToObject(oPC));

  if (GetIsObjectValid(oFam) && !GetIsInCombat(oFam) && GetAssociateState(NW_ASC_MODE_STAND_GROUND,oFam)==FALSE
     && !GetHasEffect(EFFECT_TYPE_PETRIFY,oFam) && !GetIsDead(oFam))
  AssignCommand(oFam,JumpToObject(oPC));

  if (GetIsObjectValid(oCmpn) && !GetIsInCombat(oCmpn) && GetAssociateState(NW_ASC_MODE_STAND_GROUND,oCmpn)==FALSE
     && !GetHasEffect(EFFECT_TYPE_PETRIFY,oCmpn) && !GetIsDead(oCmpn))
  AssignCommand(oCmpn,JumpToObject(oPC));

  if (GetIsObjectValid(oDom) && !GetIsInCombat(oDom) && GetAssociateState(NW_ASC_MODE_STAND_GROUND,oDom)==FALSE
     && !GetHasEffect(EFFECT_TYPE_PETRIFY,oDom) && !GetIsDead(oDom))
  AssignCommand(oDom,JumpToObject(oPC));
}
