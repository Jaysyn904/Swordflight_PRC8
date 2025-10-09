//Medium Craft Weapon Check, with bonus for being a halfling

#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nRace=MyPRCGetRacialType(oPC);
 int nBonus=GetSkillRank(SKILL_CRAFT_WEAPON,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjustA=IntToFloat(nLevel)/2.0;
 //float fAdjustB=IntToFloat(nLevel)/6.5; //3.5
 int nAdjustA=FloatToInt(fAdjustA);
 int nAdjustB=d3();//FloatToInt(fAdjustB)+1;

 int nDC=(nAdjustA+nAdjustB+15);

 if (nRace==RACIAL_TYPE_HALFLING)
  nDC=nDC-10;

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
