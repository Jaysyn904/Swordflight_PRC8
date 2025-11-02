//Medium Animal Empathy Check
#include "s_library001"
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_ANIMAL_EMPATHY,oPC);
 int nLevel=GetHitDice(oPC);
 int nCharm=GetEasyMark(OBJECT_SELF,oPC);
 float fAdjustA=IntToFloat(nLevel)/2.0;
 //float fAdjustB=IntToFloat(nLevel)/7.5; //5.5
 int nAdjustA=FloatToInt(fAdjustA);
 int nAdjustB=d3();//FloatToInt(fAdjustB)+1;

 int nDC=(nAdjustA+nAdjustB+13)-nCharm;

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
