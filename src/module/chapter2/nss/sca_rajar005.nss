void main()
{
 object oPC=GetPCSpeaker();
 object oKam=GetObjectByTag("saitef001");
 int nGuard=GetLocalInt(GetModule(),"WATCHHQAREA");

 SetPlotFlag(oKam,FALSE);

 if (nGuard==FALSE)
  {
   SetLocalInt(GetModule(),"WATCHHQAREA",TRUE);
   SendMessageToPC(oPC,"You now have access to the City Watch Headquarters Area.");
  }
}
