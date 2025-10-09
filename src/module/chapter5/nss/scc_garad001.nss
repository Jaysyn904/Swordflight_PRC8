// returns TRUE if henchman lore skill is better than his master's

int StartingConditional()
{
 int nHenchLore=GetSkillRank(SKILL_LORE, OBJECT_SELF);
 int nPCLore=GetSkillRank(SKILL_LORE, GetMaster(OBJECT_SELF));
 int nCount=GetLocalInt(OBJECT_SELF,"LORECOUNT");

 if (nHenchLore <= nPCLore)
  return FALSE;

 if (nCount > 2)
  return FALSE;

 return TRUE;
}
