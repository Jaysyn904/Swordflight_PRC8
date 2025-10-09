void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oPC);
 string sName=GetName(oItem);

 if (GetIsObjectValid(oItem))
  {
   SetCustomToken(402,sName);
   SetLocalString(OBJECT_SELF,"ACTIVEITEM",sName);
  }
}
