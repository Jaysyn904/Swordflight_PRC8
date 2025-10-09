#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (nRspwn > 1)
  {
   CreateItemOnObject("orbmagic001");
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
