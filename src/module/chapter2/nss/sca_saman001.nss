void main()
{
 object oPC=GetPCSpeaker();
 int nGuard=GetLocalInt(GetModule(),"WATCHHQAREA");
 object oGuard=GetObjectByTag("guardofficer002");
 object oCert=GetItemPossessedBy(oGuard,"certificate001");

 CreateItemOnObject("samanletter001",oPC);
 SetPickpocketableFlag(oCert,TRUE);

 if (nGuard==FALSE)
  {
   SetLocalInt(GetModule(),"WATCHHQAREA",TRUE);
   SendMessageToPC(oPC,"You now have access to the City Watch Headquarters Area.");
  }
}
