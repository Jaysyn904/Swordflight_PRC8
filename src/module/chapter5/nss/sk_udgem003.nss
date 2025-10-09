//Create some emeralds on the creature as loot.

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(10)+1;
 int nStack=Random(3)+2;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRnd > 5)
   {
    object oLoot=CreateItemOnObject("nw_it_gem012",OBJECT_SELF,nStack); //Emeralds
    SetDroppableFlag(oLoot,TRUE);
   }
 }
}
