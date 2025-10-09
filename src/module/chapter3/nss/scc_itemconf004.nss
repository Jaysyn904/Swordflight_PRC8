int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 string sID=GetStringRight(GetName(oItem),2);
 string sTag=GetTag(oItem);

 if (sID != "+1")
  return FALSE;

 if (sTag=="velss001" || sTag=="velstar001" || sTag=="veldagger001" || sTag=="velrapier001"
       || sTag=="velspear001" || sTag=="veltrident001")
  return TRUE;

 return FALSE;
}
