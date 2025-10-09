int StartingConditional()
{
 int nPers=GetSkillRank(SKILL_PERSUADE,GetPCSpeaker());

 if(nPers >= 1)
     return TRUE;

   return FALSE;
}
