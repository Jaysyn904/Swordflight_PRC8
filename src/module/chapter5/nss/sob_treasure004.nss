//Place a randomized sum of gold in a container
//For reference:
//NW_IT_GEM001
//NW_IT_GOLD001
//NW_IT_MNECK021
//NW_IT_MRING022
void main()
{
 object oSelf=OBJECT_SELF;
 int nRndA=d100(10)+d10(10)+Random(10);
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 int nGold=500+nRndA;
 int nWealth=GetGold(GetFirstPC());
 int nStart=GetLocalInt(GetModule(),"STARTGOLD");

 if (nStart < 25000)
  nGold=nGold+250+d100();

 if (nWealth > 200000)
  nGold=nGold/3;

 else if (nWealth > 100000)
  nGold=nGold/2;

 else if (nWealth < 30000)
  nGold=nGold*2;

 else if (nWealth < 10000)
  nGold=nGold*3;

 if (nDone==TRUE)
  return;

 nGold=25000+nGold;
 CreateItemOnObject("nw_it_gold001",oSelf,nGold);
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
