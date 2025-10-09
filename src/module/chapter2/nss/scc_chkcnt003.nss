//Difficult Concentration Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_CONCENTRATION,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/4.5;
 int nAdjust=FloatToInt(fAdjust)+1;

 int nDC=(nAdjust+nLevel+17);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
