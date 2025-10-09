//Drop some randomized loot
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRndA=Random(7)+1;
 int nRndB=Random(4)+1;
 effect eUvis=ExtraordinaryEffect(EffectUltravision());
 object oDrop;

 if (GetAssociateType(OBJECT_SELF)==ASSOCIATE_TYPE_SUMMONED)
  return;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRndA > 6)
   {
    switch (nRndB)
     {
      case 1:
      oDrop=GetItemInSlot(INVENTORY_SLOT_CLOAK,OBJECT_SELF);
      break;

      case 2:
      oDrop=GetItemInSlot(INVENTORY_SLOT_ARMS,OBJECT_SELF);
      break;

      case 3:
      oDrop=GetItemInSlot(INVENTORY_SLOT_NECK,OBJECT_SELF);
      break;

      case 4:
      oDrop=GetItemInSlot(INVENTORY_SLOT_BOOTS,OBJECT_SELF);
      break;
     }


    SetDroppableFlag(oDrop,TRUE);
   }

  //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eUvis,OBJECT_SELF);
 }
}
