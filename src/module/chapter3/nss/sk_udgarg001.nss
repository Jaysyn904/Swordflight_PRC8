//User-Defined Event for Gargoyle

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(10)+1;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRnd > 5)
   {
    object oSkull=CreateItemOnObject("nw_it_msmlmisc14");
    SetDroppableFlag(oSkull,TRUE);
   }
 }
}
