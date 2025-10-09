void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nPrice=GetJournalQuestExperience("j_machine")*2;
 int nItem=0;
 int nRepair=GetLocalInt(GetModule(),"CONTRAPTION");

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="machinepart001" || GetTag(oItem)=="machinepart002" || GetTag(oItem)=="machinepart003")
    {
     nItem=nItem+1;
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
  }

 GiveGoldToCreature(oPC,nPrice*(nItem+nRepair));
 GiveXPToCreature(oPC,nPrice*(nItem+nRepair));
}
