//Very Difficult Lore Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_LORE,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/3.0;
 int nAdjust=FloatToInt(fAdjust)+1;

 if (GetSkillRank(SKILL_LORE,oPC,TRUE) < 1)
  return FALSE;

 int nDC=(nAdjust+nLevel+22);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
