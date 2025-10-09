//Check if PC has basic thief skills.
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetSkillRank(SKILL_OPEN_LOCK,oPC) < 5)
  return FALSE;

 if (GetSkillRank(SKILL_DISABLE_TRAP,oPC) < 5)
  return FALSE;

 if (!GetHasSkill(SKILL_OPEN_LOCK,oPC))
  return FALSE;

 if (!GetHasSkill(SKILL_DISABLE_TRAP,oPC))
  return FALSE;

 return TRUE;
}
