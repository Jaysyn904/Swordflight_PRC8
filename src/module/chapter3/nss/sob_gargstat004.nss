void main()
{
 object oTrigger=GetNearestObjectByTag("pl_llgarg101");
 int nDone=GetLocalInt(GetArea(oTrigger),"GARGSPWN");

 if (nDone==FALSE)
  {
   SignalEvent(oTrigger,EventUserDefined(150));
   SetLocalInt(GetArea(oTrigger),"GARGSPWN",TRUE);
  }
}
