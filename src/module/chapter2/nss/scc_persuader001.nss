//Checks if PC has any skill points (apart from CHA or item bonus)invested in the Persuade Skill
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetSkillRank(SKILL_PERSUADE,oPC,TRUE) >= 1)
  return TRUE;

 return FALSE;
}
