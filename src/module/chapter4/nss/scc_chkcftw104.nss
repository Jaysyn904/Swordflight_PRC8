int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonusA=GetSkillRank(SKILL_CRAFT_WEAPON,oPC,TRUE);
 int nBonusB=GetSkillRank(SKILL_CRAFT_ARMOR,oPC,TRUE);

 if (nBonusA > 0)
  return TRUE;

 if (nBonusB > 0)
  return TRUE;

 return FALSE;
}
