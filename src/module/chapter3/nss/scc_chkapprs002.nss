//Medium Appraise Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_APPRAISE,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjustA=IntToFloat(nLevel)/2.0;
 int nAdjustA=FloatToInt(fAdjustA);
 //float fAdjustB=IntToFloat(nLevel)/7.5;
 //int nAdjustB=FloatToInt(fAdjustB)+1;

 int nDC=(nAdjustA+13); //+nAdjustB

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
