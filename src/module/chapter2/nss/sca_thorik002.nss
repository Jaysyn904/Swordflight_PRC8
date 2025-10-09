void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nPrice=0;
 int nMultiplier=GetJournalQuestExperience("j_smithmaterial");

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="adamantine001" || GetTag(oItem)=="mithral001" || GetTag(oItem)=="x2_it_cmat_adam"
       || GetTag(oItem)=="x2_it_cmat_mith" || GetTag(oItem)=="NW_IT_MSMLMISC16")
    {
     nPrice=nPrice+1;
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
  }

 GiveGoldToCreature(oPC,nPrice*500);
 GiveXPToCreature(oPC,nPrice*nMultiplier);
 SetLocalInt(OBJECT_SELF,"SPECITEM",TRUE);
}
