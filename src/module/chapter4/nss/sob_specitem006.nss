//Creates special extra loot for bards.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 int nClass=GetLevelByClass(CLASS_TYPE_BARD,oPC);

 if (nDone==TRUE)
  return;

 if (nClass >= 1)
  {
   CreateItemOnObject(sTag);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
