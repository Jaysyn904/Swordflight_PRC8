int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nAdjust=nLevel/2;
 int nDC=50+nAdjust+d4();//25

 if (GetHasFeat(FEAT_AURA_OF_COURAGE,oPC))
  return TRUE;

 if (WillSave(oPC,nDC,SAVING_THROW_TYPE_FEAR) >= 1)
  return TRUE;

 if (WillSave(oPC,nDC,SAVING_THROW_TYPE_MIND_SPELLS) >= 1)
  return TRUE;

 return FALSE;
}
