//Creates special loot customized for rangers or druids.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 int nRndA=d100(10)+d10(10)+Random(10);
 int nGold=333+nRndA;
 //string sTag=GetLocalString(OBJECT_SELF,"MYITEM");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 int nBrb=GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC);

 if (nDone==TRUE)
  return;

 if (nBrb >= 1)
  {
   CreateItemOnObject("brbicarmor004");
  }

 else
  {
   CreateItemOnObject("wildwprod002");
  }

 CreateItemOnObject("nw_it_gold001",oSelf,nGold);
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
