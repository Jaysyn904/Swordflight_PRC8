//Special Kadath Intimidate Check
#include "s_library001"
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nIntdone=GetLocalInt(OBJECT_SELF,"INTGOLD");
 int nBonus=GetSkillRank(SKILL_INTIMIDATE,oPC);
 int nLevel=GetHitDice(oPC);
 int nCharm=GetEasyMark(OBJECT_SELF,oPC);
 float fAdjust=IntToFloat(nLevel)/3.0;
 int nDC=(FloatToInt(fAdjust)+7)-nCharm;

 if (nIntdone==1 && (d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
