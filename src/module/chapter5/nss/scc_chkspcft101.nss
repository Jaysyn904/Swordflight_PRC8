//Medium Spellcraft Check
#include "s_library001"
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjustA=IntToFloat(nLevel)/2.0;
 //float fAdjustB=IntToFloat(nLevel)/7.5; //4.5, 5.5
 int nAdjustA=FloatToInt(fAdjustA);
 int nAdjustB=d3();//FloatToInt(fAdjustB)+1;

 int nDC=(nAdjustA+nAdjustB+13);

 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return FALSE;

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
