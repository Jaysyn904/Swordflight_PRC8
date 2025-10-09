int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nFey=GetLocalInt(OBJECT_SELF,"FEYALLY");
 int nSkill=GetSkillRank(SKILL_ANIMAL_EMPATHY,oPC,TRUE);

 if (nFey==FALSE)
  return FALSE;

 if (nSkill > 0)
  return TRUE;

 return FALSE;
}
