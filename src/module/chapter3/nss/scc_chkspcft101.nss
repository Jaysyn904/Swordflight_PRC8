int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nSkillA=GetSkillRank(SKILL_SPELLCRAFT,oPC,TRUE);
 int nSkillB=GetSkillRank(SKILL_SPELLCRAFT,oPC,FALSE);

 if (nSkillA < 1)
  return TRUE;

 if (nSkillB < 15)
  return TRUE;

 return FALSE;
}
