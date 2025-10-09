#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oArea=GetArea(oSelf);
 int nCount=GetLocalInt(oArea,"ITEMCOUNT")+1;

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (nCount==1)
  CreateItemOnObject("gauntcombat003");

 else if (nCount==2)
  CreateItemOnObject("masterhelm004");

 else if (nCount==3)
  CreateItemOnObject("strongshield005");

 else if (nCount==4)
  CreateItemOnObject("toughbelt004");

 else if (nCount==5)
  CreateItemOnObject("commandring004");

 else
  CreateItemOnObject("masterhelm005");

 SetLocalInt(oArea,"ITEMCOUNT",nCount);
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
