//User-Defined Event for random droppable Ammo

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(10)+1;
 int nStack=Random(22)+1;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRnd > 7)
   {
    object oAmmo=CreateItemOnObject("nw_wammar004",OBJECT_SELF,nStack); //Arrows of Piercing
    SetIdentified(oAmmo,FALSE);
    //SetDroppableFlag(oAmmo,TRUE);
   }
 }
}
