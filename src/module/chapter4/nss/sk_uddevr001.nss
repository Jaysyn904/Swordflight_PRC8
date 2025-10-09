//User-Defined Event for Intellect Devourer

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(10)+1;
 int nDone=GetLocalInt(GetModule(),"BRAINDONE")+1;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nDone < 2)
   {
    object oBrain=CreateItemOnObject("devrbrain001");
    SetDroppableFlag(oBrain,TRUE);
    SetLocalInt(GetModule(),"BRAINDONE",nDone);
   }

  else if (nRnd > 6)
   {
    object oBrain=CreateItemOnObject("devrbrain001");
    SetDroppableFlag(oBrain,TRUE);
   }
 }
}
