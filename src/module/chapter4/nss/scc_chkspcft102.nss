//Has Zarala make a Spellcraft Check
#include "s_library001"
int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 int nBonus=GetSkillRank(SKILL_SPELLCRAFT,oZar);
 int nLevel=GetHitDice(oZar);
 int nAdjust=d4();

 int nDC=(nAdjust+nLevel+17);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
