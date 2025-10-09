void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nPrice=GetJournalQuestExperience("j_magicmaterial");
 int nItem=0;
 int nXP=5;

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="NW_IT_MSMLMISC08" || GetTag(oItem)=="NW_IT_MSMLMISC19" || GetTag(oItem)=="NW_IT_MSMLMISC07"
       || GetTag(oItem)=="nw_it_msmlmisc25" || GetTag(oItem)=="NW_IT_MSMLMISC12" || GetTag(oItem)=="basiliskeye001"
       || GetTag(oItem)=="NW_IT_MSMLMISC14" || GetTag(oItem)=="quartzblue001")
    {
     nItem=nItem+1;
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
  }

 GiveGoldToCreature(oPC,nPrice*nItem);
 GiveXPToCreature(oPC,nItem*nXP);
}
