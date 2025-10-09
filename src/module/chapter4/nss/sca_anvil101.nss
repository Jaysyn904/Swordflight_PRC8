#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 string sName=GetName(oItem);

 if (GetIsObjectValid(oItem))
  {
   SetCustomToken(402,sName);
   SetLocalString(OBJECT_SELF,"ACTIVEITEM",sName);

   if (IPGetIsBludgeoningWeapon(oItem))
    SetCustomToken(401,"Apply the Deep Impact property");

   else
    SetCustomToken(401,"Make the weapon Keen");
  }
}
