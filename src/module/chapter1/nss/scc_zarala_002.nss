int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nDR=d20();
 int nDC=GetSkillRank(SKILL_PERSUADE,OBJECT_SELF) + nDR;
 int nSave=WillSave(oPC,nDC);
 if (nSave >= 1)
  return TRUE;

 return FALSE;
}
