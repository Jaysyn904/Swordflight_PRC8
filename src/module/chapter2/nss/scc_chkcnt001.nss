//Easy Concentration Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_CONCENTRATION,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/3.0;
 int nDC=(FloatToInt(fAdjust)+d4()+6);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
