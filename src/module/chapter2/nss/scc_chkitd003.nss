//Difficult Intimidate Check
#include "s_library001"
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_INTIMIDATE,oPC);
 int nLevel=GetHitDice(oPC);
 int nCharm=GetEasyMark(OBJECT_SELF,oPC);
 float fAdjust=IntToFloat(nLevel)/4.5;
 int nAdjust=FloatToInt(fAdjust)+1;

 int nDC=(nAdjust+nLevel+17)-nCharm;

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
