void main()
{
 object oArea=GetObjectByTag("ar_candlekeep001");
 int nCount=GetLocalInt(oArea,"MIIRDEATH");
 object oPC=GetLastKiller();

 int nXP=GetXP(oPC);
 int nPenalty=nCount*25;

 if (GetIsPC(oPC) && nCount > 0)
  {
   SendMessageToPC(oPC,"XP Penalty for requiring multiple kills:");
   SetXP(oPC,nXP-nPenalty);
  }

 SetLocalInt(oArea,"MIIRDEATH",nCount+1);
 SignalEvent(oArea,EventUserDefined(100));

 ExecuteScript("nw_c2_default7", OBJECT_SELF);
}
