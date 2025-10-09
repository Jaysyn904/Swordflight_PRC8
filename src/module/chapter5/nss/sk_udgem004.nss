//Create some gems on the creature as loot.

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oSelf=OBJECT_SELF;
 int nRndA=Random(3)+1;
 int nRndB=Random(150)+1;
 string sGemA="nw_it_gem00"+IntToString(Random(9)+1);
 string sGemB="nw_it_gem0"+IntToString(Random(5)+10);
 int nGold=(50+d10())-(nRndA*10);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   CreateItemOnObject("nw_it_gold001",OBJECT_SELF,nGold);
   CreateItemOnObject(sGemA,OBJECT_SELF,nRndA);
   CreateItemOnObject(sGemB,OBJECT_SELF,nRndA);

   if (nRndB > 148)
    CreateItemOnObject("nw_it_msmlmisc17",OBJECT_SELF);
  }
}
