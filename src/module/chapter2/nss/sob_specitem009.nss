#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nDrd=GetLevelByClass(CLASS_TYPE_DRUID,oPC);
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDrd >= 1 && nDone==FALSE)
  {
   CreateItemOnObject(sTag);
   SetLocalInt(OBJECT_SELF,"X0_TREASURE_HAS_BEEN_GENERATED",TRUE);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else
  ExecuteScript("x0_o2_anylow",OBJECT_SELF);
}
