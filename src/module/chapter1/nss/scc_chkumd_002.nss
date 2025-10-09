//Medium Use Magic Device Check
int StartingConditional()
{
 if(!GetHasSkill(SKILL_USE_MAGIC_DEVICE, GetPCSpeaker()))
   return FALSE;

 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjustA=IntToFloat(nLevel)/2.0;
 float fAdjustB=IntToFloat(nLevel)/4.5;
 int nAdjustA=FloatToInt(fAdjustA);
 int nAdjustB=FloatToInt(fAdjustB)+1;

 int nDC=(nAdjustA+nAdjustB+13);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
