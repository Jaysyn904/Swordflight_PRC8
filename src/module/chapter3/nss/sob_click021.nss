#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lDest=GetLocation(GetObjectByTag(sTag));
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zorak");

 if (nQuest < 3)
  FullJump(oPC,lDest);

 else if (!IsInConversation(OBJECT_SELF))
  ActionStartConversation(oPC);
}
