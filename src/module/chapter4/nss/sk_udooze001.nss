//User-Defined Event for Ooze

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=Random(10)+1;
 object oArea=GetArea(OBJECT_SELF);
 string sArea=GetTag(oArea);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (sArea=="ar_slimelab001")
   {
    if (nRnd > 8)
     {
      object oEye=CreateItemOnObject("nw_it_msmlmisc25"); //Ichor
      SetDroppableFlag(oEye,TRUE);
     }
   }

  else if (nRnd > 5)
   {
    object oEye=CreateItemOnObject("nw_it_msmlmisc25"); //Ichor
    SetDroppableFlag(oEye,TRUE);
   }
 }
}
