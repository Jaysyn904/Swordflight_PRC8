//Easy Perform Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (!GetHasSkill(SKILL_PERFORM,oPC))
  return FALSE;

 int nBonus=GetSkillRank(SKILL_PERFORM,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/3.0;
 int nDC=(FloatToInt(fAdjust)+d4()+6);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
