int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sWorg=GetTag(OBJECT_SELF);
 int nSkill=GetSkillRank(SKILL_ANIMAL_EMPATHY,oPC,TRUE);

 if (nSkill < 1)
  return FALSE;

 if (sWorg=="worg001")
  return TRUE;

 return FALSE;
}
