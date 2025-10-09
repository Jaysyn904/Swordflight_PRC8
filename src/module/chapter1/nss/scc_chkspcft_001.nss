//Easy Spellcraft Check
int StartingConditional()
{
 if(!GetHasSkill(SKILL_SPELLCRAFT, GetPCSpeaker()))
  return FALSE;

 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/3.0;
 int nDC=(FloatToInt(fAdjust)+d4()+6);

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
