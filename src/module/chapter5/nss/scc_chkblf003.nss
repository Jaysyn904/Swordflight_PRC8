//Difficult Bluff Check
#include "s_library001"
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_BLUFF,oPC);
 int nLevel=GetHitDice(oPC);
 int nCharm=GetEasyMark(OBJECT_SELF,oPC);
 //float fAdjust=IntToFloat(nLevel)/6.5; //3.5, 4.5
 int nAdjust=d4();//FloatToInt(fAdjust)+1;

 int nDC=(nAdjust+nLevel+17)-nCharm;

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
