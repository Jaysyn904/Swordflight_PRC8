//Difficult Lore Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_LORE,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/3.5;
 int nAdjust=FloatToInt(fAdjust)+1;

 if (GetSkillRank(SKILL_LORE,oPC,TRUE) < 1)
  return FALSE;

 int nDC=(nAdjust+nLevel+17);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
