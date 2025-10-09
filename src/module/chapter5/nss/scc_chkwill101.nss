int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nAdjust=nLevel/2;
 int nDC=23+nAdjust+d4();

 if (WillSave(oPC,nDC,SAVING_THROW_TYPE_MIND_SPELLS) >= 1)
  return TRUE;

 return FALSE;
}
