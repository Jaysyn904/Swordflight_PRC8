int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_SEARCH,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/3.5;
 int nAdjust=FloatToInt(fAdjust)+1;
 int nDC=(nAdjust+nLevel+17);
 string sTag=GetTag(OBJECT_SELF);
 string sID=GetLocalString(GetArea(OBJECT_SELF),"WAGONID");

 if (sTag != sID)
  return FALSE;

 if ((d20()+nBonus) >= nDC)
  return TRUE;

 return FALSE;
}
