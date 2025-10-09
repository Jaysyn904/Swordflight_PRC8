int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nAdjust=nLevel/2;
 int nSpecial=GetLocalInt(OBJECT_SELF,"SPECIALMODIFIER");
 int nDC=12+nAdjust+nSpecial;

 if (FortitudeSave(oPC,nDC) >= 1)
  return TRUE;

 return FALSE;
}
