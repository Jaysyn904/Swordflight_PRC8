int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_LISTEN,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjustA=IntToFloat(nLevel)/2.0;
 //float fAdjustB=IntToFloat(nLevel)/7.5;
 int nAdjustA=FloatToInt(fAdjustA);
 int nAdjustB=d3();//FloatToInt(fAdjustB)+1;
 int nOccupied=GetLocalInt(OBJECT_SELF,"OCCUPIED");

 int nDC=(nAdjustA+nAdjustB+13);

 if (nOccupied==FALSE)
  return FALSE;

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
