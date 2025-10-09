//User-Defined Event for Ettercap
//Randomly Create Silk Gland ("NW_IT_MSMLMISC07") on Creature

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(100)+1;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRnd > 55)
   {
    object oBelly=CreateItemOnObject("nw_it_msmlmisc07");
    SetDroppableFlag(oBelly,TRUE);
   }
 }
}
