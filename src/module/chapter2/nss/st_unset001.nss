void main()
{
 object oPC=GetEnteringObject();
 object oTrig=GetObjectByTag("tg_swrtrsmsg001");

 if (GetIsPC(oPC) && GetLocalInt(oTrig,"ONCEDONE")==FALSE)
  {
   SetLocalInt(oTrig,"ONCEDONE",TRUE);
  }
}
