void main()
{
 object oTrigger=GetNearestObjectByTag("tg_skelspwn_401");
 int nDone=GetLocalInt(GetArea(oTrigger),"SKELSPWN");

 if (nDone==FALSE)
  {
   SignalEvent(oTrigger,EventUserDefined(150));
   SetLocalInt(GetArea(oTrigger),"SKELSPWN",TRUE);
  }
}
