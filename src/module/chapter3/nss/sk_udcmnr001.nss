//User-Defined Event for Standard Commoner

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(2)+1;
 object oOutfit=GetItemPossessedBy(OBJECT_SELF,"outfit005");

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRnd==2)
   {
    ActionEquipItem(oOutfit,INVENTORY_SLOT_CHEST);
   }
 }
}
