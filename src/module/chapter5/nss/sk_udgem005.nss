//Create some minor gems on the creature as loot.

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oSelf=OBJECT_SELF;
 string sGemA="nw_it_gem00"+IntToString(Random(4)+1);
 string sGemB="nw_it_gem00"+IntToString(Random(2)+7);
 string sGemC="nw_it_gem0"+IntToString(Random(2)+10);
 string sGemD="nw_it_gem0"+IntToString(Random(3)+13);
 int nStackA=Random(2)+1;
 int nStackB=Random(2)+1;
 int nRnd=Random(100)+1;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  if (nRnd > 91)
   {
    CreateItemOnObject(sGemA,oSelf,nStackA);
    CreateItemOnObject(sGemB,oSelf,nStackB);
   }

  else if (nRnd > 82)
   {
    CreateItemOnObject(sGemC,oSelf,nStackA);
    CreateItemOnObject(sGemD,oSelf,nStackB);
   }
 }
}
