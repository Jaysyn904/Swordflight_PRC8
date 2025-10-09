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

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  switch (Random(3))
   {
    case 0:
    CreateItemOnObject("nw_it_gold001",oSelf,50+d100());
    break;

    case 1:
    CreateItemOnObject(sGemA,oSelf);
    CreateItemOnObject(sGemB,oSelf);
    break;

    case 2:
    CreateItemOnObject(sGemC,oSelf);
    CreateItemOnObject(sGemD,oSelf);
    break;
   }
 }
}
