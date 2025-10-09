void main()
{
 object oPC=GetLastUsedBy();
 object oArmor=GetItemInSlot(INVENTORY_SLOT_CHEST,oPC);
 int nAC=GetItemACValue(oArmor);
 string sAC=IntToString(nAC);

 SpeakString("AC Value="+sAC);
}
