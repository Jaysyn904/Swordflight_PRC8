//User-Defined Event for random droppable Ammo

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nStack=Random(44)+12;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   object oAmmo=CreateItemOnObject("nw_wammar009",OBJECT_SELF,nStack); //Arrows +1
   SetIdentified(oAmmo,FALSE);
   //SetDroppableFlag(oAmmo,TRUE);
  }
}
