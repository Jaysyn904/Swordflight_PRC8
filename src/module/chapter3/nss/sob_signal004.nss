void main()
{
 object oTrigger=GetNearestObjectByTag("tg_doomspwn001");
 int nCount=GetLocalInt(GetArea(oTrigger),"DOOMSPWN");

 if (nCount==0)
  {
   SignalEvent(oTrigger,EventUserDefined(150));
   SetLocalInt(GetArea(oTrigger),"DOOMSPWN",nCount+1);
  }
}
