//User-Defined Event for Fire Beetle
//Randomly Create Fire Beetle Belly on Creature

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(10)+1;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRnd > 7)
   {
    object oBelly=CreateItemOnObject("nw_it_msmlmisc08");
    SetDroppableFlag(oBelly,TRUE);
   }
 }
}
