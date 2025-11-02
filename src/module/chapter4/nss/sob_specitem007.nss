//Creates special extra loot for magic-users.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (nAlign==ALIGNMENT_EVIL)
  {
   CreateItemOnObject("divstrikewand002");
  }

 else
  {
   CreateItemOnObject("divstrikewand001");
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
