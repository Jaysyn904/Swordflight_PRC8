//Create special loot for Bards
#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nBrd=GetLevelByClass(CLASS_TYPE_BARD,oPC);
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (nBrd > 0)
  {
   CreateItemOnObject(sItem);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
