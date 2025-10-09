//Easy Lore Check for elves
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_LORE,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/3.0;
 int nDC=(FloatToInt(fAdjust)+d4()+6);

 if (!GetHasFeat(FEAT_HARDINESS_VERSUS_ENCHANTMENTS,oPC))
  return FALSE;

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
