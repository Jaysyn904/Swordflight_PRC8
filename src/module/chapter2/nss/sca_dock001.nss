void main()
{
 int nOpen=GetLocalInt(GetModule(),"DOCKAREA");

 if (nOpen==FALSE)
  {
   SetLocalInt(GetModule(),"DOCKAREA",TRUE);
   SendMessageToPC(GetPCSpeaker(),"You now have access to the Docks District.");
  }
}
