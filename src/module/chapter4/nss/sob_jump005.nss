#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 object oDest=GetObjectByTag(sTag);
 location lDest=GetLocation(oDest);
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR,oDest);

 FullJump(oPC,lDest);

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_trapabyss") < 1)
  {
   AddJournalQuestEntry("j_trapabyss",1,oPC);
   DelayCommand(2.5,FloatingTextStringOnCreature("Going back through this door does not take you to the same place you came from!",oPC));
  }

 if (!GetIsOpen(oDoor))
  AssignCommand(oDoor,ActionOpenDoor(oDoor));
}
