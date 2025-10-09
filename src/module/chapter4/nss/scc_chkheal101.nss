//Special Heal Skill Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_HEAL,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjustA=IntToFloat(nLevel)/3.0;
 int nAdjustA=FloatToInt(fAdjustA);
 int nAdjustB=d4();

 int nDC=(nAdjustA+nAdjustB+10);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
