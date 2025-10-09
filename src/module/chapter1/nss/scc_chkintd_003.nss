//Difficult Intimidate Check
#include "s_library001"
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_INTIMIDATE,oPC);
 int nLevel=GetHitDice(oPC);
 int nCharm=GetEasyMark(OBJECT_SELF,oPC);
 float fAdjust=IntToFloat(nLevel)/3.5;
 int nAdjust=FloatToInt(fAdjust)+1;

 if (GetSkillRank(SKILL_INTIMIDATE,oPC,TRUE) < 1 && nCharm==0)
  return FALSE;

 int nDC=(nAdjust+nLevel+17)-nCharm;

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
