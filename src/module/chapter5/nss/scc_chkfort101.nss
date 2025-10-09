#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nRace=MyPRCGetRacialType(oPC);
 int nLevel=GetHitDice(oPC);
 int nDiff=nLevel+8;

 if (GetIsImmune(oPC,IMMUNITY_TYPE_POISON) || GetIsImmune(oPC,IMMUNITY_TYPE_DISEASE))
  nDiff=nDiff-4;

 if (nRace==RACIAL_TYPE_HALFORC)
  nDiff=nDiff-4;

 int nSave=FortitudeSave(oPC,nDiff,SAVING_THROW_TYPE_POISON);

 if (nSave < 1)
  return FALSE;

 return TRUE;
}
