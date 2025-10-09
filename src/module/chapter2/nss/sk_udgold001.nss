//Create random # of gold coins on creature
//For reference, gold coin: NW_IT_GOLD001

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRnd=d10(10);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   CreateItemOnObject("nw_it_gold001",OBJECT_SELF,nRnd);
  }
}
