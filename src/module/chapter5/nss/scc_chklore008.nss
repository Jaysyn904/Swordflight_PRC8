//Special Lore Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_LORE,oPC);

 if (nBonus < 51)
  return TRUE;

 return FALSE;
}
