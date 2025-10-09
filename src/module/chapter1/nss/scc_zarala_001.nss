int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetXP(oPC);
 int nZar=GetLocalInt(GetModule(),"ZARPLOT");

 //int nAdv=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_advice");
 int nRat=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_rats");
 int nZat=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zatbook");
 int nSewA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sewer1");
 int nSewB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sewer2");
 int nSlv=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gaduish");

 if (nZar < 1 && nRat >=9 && nZat >=6 && nSewA >=5 && nSewB >=2 && nSlv >=2)
  return TRUE;

 //if (nLevel >= 1750 && nZar < 1)
  //return TRUE;

 return FALSE;
}
