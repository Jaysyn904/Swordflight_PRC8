//Place a large randomized sum of gold and some random gems and jewelry in a container
//For reference:
//NW_IT_GEM001
//NW_IT_GOLD001
//NW_IT_MNECK021
//NW_IT_MRING022
void main()
{
 object oSelf=OBJECT_SELF;
 int nRndA=d100(20)+d10(15)+Random(10);
 //int nRndB=Random(9)+1;
 //int nRndC=10+Random(6);
 string sGemA="nw_it_gem00"+IntToString(Random(4)+1);
 string sGemB="nw_it_gem00"+IntToString(Random(2)+7);
 string sGemC="nw_it_gem0"+IntToString(Random(2)+10);
 string sGemD="nw_it_gem0"+IntToString(Random(3)+13);
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 int nGold=7777+nRndA;
 int nWealth=GetGold(GetFirstPC());

 if (nWealth > 200000)
  nGold=nGold/2;

 else if (nWealth < 10000)
  nGold=nGold*2;

 if (nDone==TRUE)
  return;

 CreateItemOnObject("nw_it_gold001",oSelf,nGold);
 CreateItemOnObject(sGemA,oSelf,d4());
 CreateItemOnObject(sGemB,oSelf,d4());
 CreateItemOnObject(sGemC,oSelf,d4());
 CreateItemOnObject(sGemD,oSelf,d4());

 switch (Random(5))
  {
   case 0:
   CreateItemOnObject("nw_it_gem005",oSelf,d3());
   CreateItemOnObject("nw_it_mneck021",oSelf);
   CreateItemOnObject("nw_it_mring023",oSelf);
   break;

   case 1:
   CreateItemOnObject("nw_it_gem009",oSelf,d2());
   CreateItemOnObject("nw_it_mneck022",oSelf);
   CreateItemOnObject("nw_it_mring022",oSelf);
   break;

   case 2:
   CreateItemOnObject("nw_it_gem006",oSelf,d2());
   CreateItemOnObject("nw_it_mneck021",oSelf);
   CreateItemOnObject("nw_it_mring023",oSelf);
   break;

   case 3:
   CreateItemOnObject("nw_it_gem012",oSelf,d2());
   CreateItemOnObject("nw_it_mneck021",oSelf);
   CreateItemOnObject("nw_it_mring022",oSelf);
   break;

   case 4:
   CreateItemOnObject("nw_it_gem005",oSelf,d2());
   CreateItemOnObject("nw_it_gem009",oSelf,d2());
   CreateItemOnObject("nw_it_mneck022",oSelf);
   break;
  }

 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
