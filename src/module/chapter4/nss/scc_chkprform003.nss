//Difficult Perform Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (!GetHasSkill(SKILL_PERFORM,oPC))
  return FALSE;

 int nBonus=GetSkillRank(SKILL_PERFORM,oPC);
 int nLevel=GetHitDice(oPC);
 //float fAdjust=IntToFloat(nLevel)/6.5;
 int nAdjust=d3();//FloatToInt(fAdjust)+1;

 int nDC=(nAdjust+nLevel+17);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
