//Medium Pickpocket Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (!GetHasSkill(SKILL_PICK_POCKET,oPC))
  return FALSE;

 int nBonus=GetSkillRank(SKILL_PICK_POCKET,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjustA=IntToFloat(nLevel)/2.0;
 //float fAdjustB=IntToFloat(nLevel)/7.5;
 int nAdjustA=FloatToInt(fAdjustA);
 int nAdjustB=d3();//FloatToInt(fAdjustB)+1;

 int nDC=(nAdjustA+nAdjustB+13);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
