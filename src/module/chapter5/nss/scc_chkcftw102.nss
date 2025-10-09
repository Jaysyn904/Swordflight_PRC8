int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonusA=GetSkillRank(SKILL_CRAFT_WEAPON,oPC);
 int nBonusB=GetSkillRank(SKILL_CRAFT_ARMOR,oPC);
 int nBonusC=GetSkillRank(SKILL_CRAFT_TRAP,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjustA=IntToFloat(nLevel)/2.0;
 int nAdjustA=FloatToInt(fAdjustA);
 int nAdjustB=d3();
 int nRnd=d20();

 int nDC=(nAdjustA+nAdjustB+13);

 if ((nRnd+nBonusA) >= nDC)
  return TRUE;

 if ((nRnd+nBonusB) >= nDC)
  return TRUE;

 if ((nRnd+nBonusC) >= nDC)
  return TRUE;

 return FALSE;
}
