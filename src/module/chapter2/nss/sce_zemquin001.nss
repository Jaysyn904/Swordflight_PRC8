#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_machine") < 2)
  AddJournalQuestEntry("j_machine",2,oPC);

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 WalkWayPoints();
}
