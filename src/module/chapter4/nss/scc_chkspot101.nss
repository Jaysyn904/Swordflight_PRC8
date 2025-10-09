//Somewhat Difficult Spot Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_SPOT,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/6.5; //4.5, 5.5
 int nAdjust=FloatToInt(fAdjust)+1;

 int nDC=(nAdjust+nLevel+15); //17

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
