//User-Defined Event for Basilisk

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
    object oEye=CreateItemOnObject("basiliskeye001");
    SetDroppableFlag(oEye,TRUE);
   }
 }
}
