const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,OBJECT_SELF);
 int nRnd=Random(100)+1;



 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (GetIsObjectValid(oItem) && (nRnd > 95)) //5%
    {
     SetDroppableFlag(oItem,TRUE);
    }
  }
}
