//Difficult Use Magic Device Check
int StartingConditional()
{
 if(!GetHasSkill(SKILL_USE_MAGIC_DEVICE, GetPCSpeaker()))
   return FALSE;

 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/3.5;
 int nAdjust=FloatToInt(fAdjust)+1;

 int nDC=(nAdjust+nLevel+17);

 if ((d20()+nBonus) >= nDC)
  return TRUE;


 return FALSE;
}
