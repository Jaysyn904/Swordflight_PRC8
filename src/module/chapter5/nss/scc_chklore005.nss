//Special Lore Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_LORE,oPC);

 if (nBonus > 30)
  return TRUE;

 return FALSE;
}
