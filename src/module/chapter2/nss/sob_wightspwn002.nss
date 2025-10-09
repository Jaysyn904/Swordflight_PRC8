void main()
{
 object oTrigger=GetNearestObjectByTag("tg_wightspwn001");
 int nDone=GetLocalInt(GetArea(oTrigger),"WIGHTSPWN");

 if (nDone==FALSE)
  {
   SignalEvent(oTrigger,EventUserDefined(150));
   SetLocalInt(GetArea(oTrigger),"WIGHTSPWN",TRUE);
  }
}
