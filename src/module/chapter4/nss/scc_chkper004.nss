//Very Easy Persuade Check
#include "s_library001"
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_PERSUADE,oPC);
 int nLevel=GetHitDice(oPC);
 int nCharm=GetEasyMark(OBJECT_SELF,oPC);
 int nDC=(8+d6())-nCharm;

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
