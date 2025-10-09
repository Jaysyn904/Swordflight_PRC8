void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 string sName=GetName(oItem);

 if (GetIsObjectValid(oItem))
  {
   SetCustomToken(202,sName);
   SetLocalString(OBJECT_SELF,"ACTIVEITEM",sName);
  }
}
