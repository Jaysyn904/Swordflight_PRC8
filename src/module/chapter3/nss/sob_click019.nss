#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lDest=GetLocation(GetObjectByTag(sTag));
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_pirateB");

 if (nQuest > 8 && !IsInConversation(OBJECT_SELF))
  ActionStartConversation(oPC);

 else
  FullJump(oPC,lDest);
}
