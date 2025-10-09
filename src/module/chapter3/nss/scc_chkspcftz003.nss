//Perform a difficult Spellcraft Check for Zarala
int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 int nBonus=GetSkillRank(SKILL_SPELLCRAFT,oZar);
 int nLevel=GetHitDice(oZar);
 float fAdjust=IntToFloat(nLevel)/6.5;
 int nAdjust=FloatToInt(fAdjust)+1;

 int nDC=(nAdjust+nLevel+17);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
