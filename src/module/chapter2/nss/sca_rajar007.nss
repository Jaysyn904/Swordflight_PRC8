void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_tgkrakinn001");
 int nOpen=GetLocalInt(GetModule(),"DOCKAREA");

 SetPlotFlag(oDoor,FALSE);
 SetLockKeyRequired(oDoor,FALSE);

 if (nOpen==FALSE)
  {
   SetLocalInt(GetModule(),"DOCKAREA",TRUE);
   SendMessageToPC(oPC,"You now have access to the Docks area.");
  }
}
