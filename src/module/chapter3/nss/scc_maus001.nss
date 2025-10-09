int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nBaseSkill=GetSkillRank(SKILL_OPEN_LOCK,oPC,TRUE);
 int nSkill=GetSkillRank(SKILL_OPEN_LOCK,oPC);

 if (nAlign != ALIGNMENT_EVIL)
  return FALSE;

 if (nBaseSkill > 0 && nSkill > 3)
  return TRUE;

 return FALSE;
}
