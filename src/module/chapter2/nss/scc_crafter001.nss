//Checks if PC has any skill points (apart from Int or item bonus)invested in the Craft Weapon or Craft Armor Skill
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetSkillRank(SKILL_CRAFT_WEAPON,oPC,TRUE) >= 1)
  return TRUE;

 if (GetSkillRank(SKILL_CRAFT_ARMOR,oPC,TRUE) >= 1)
  return TRUE;

 return FALSE;
}
