//User-Defined Event for Standard Commoner

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(3)+1;
 object oOutfitA=GetItemPossessedBy(OBJECT_SELF,"outfit005");
 object oOutfitB=GetItemPossessedBy(OBJECT_SELF,"outfit007");

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRnd==2)
   {
    ActionEquipItem(oOutfitA,INVENTORY_SLOT_CHEST);
   }

  if (nRnd==3)
   {
    ActionEquipItem(oOutfitB,INVENTORY_SLOT_CHEST);
   }
 }
}
