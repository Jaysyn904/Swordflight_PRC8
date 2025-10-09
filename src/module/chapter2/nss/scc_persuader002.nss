//Checks if PC has any skill points (apart from CHA or item bonus)invested in Bluff or Intimidate Skill
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetSkillRank(SKILL_BLUFF,oPC,TRUE) >= 1)
  return TRUE;

 if (GetSkillRank(SKILL_INTIMIDATE,oPC,TRUE) >= 1)
  return TRUE;

 return FALSE;
}
