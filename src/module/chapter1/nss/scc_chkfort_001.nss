int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 float fAdjust=IntToFloat(nLevel)/4.5;
 int nAdjust=FloatToInt(fAdjust);
 int nDC=14+nLevel+nAdjust;

 if (FortitudeSave(oPC,nDC) >= 1)
  return TRUE;

 return FALSE;
}
