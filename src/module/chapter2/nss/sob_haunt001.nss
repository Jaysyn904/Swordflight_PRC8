#include "s_library001"

void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lJumpA=GetLocation(GetObjectByTag("wp_haunt101"));
 location lJumpB=GetLocation(GetObjectByTag(sTag));
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oVoice=GetObjectByTag("pl_hauntbox001");

 if (nDone==FALSE)
  {
   AssignCommand(oPC,JumpToLocation(lJumpA));
   DelayCommand(4.5,AssignCommand(oVoice,PlaySound("as_pl_lafspook3")));
   DelayCommand(4.5,FloatingTextStringOnCreature("As you reach the top of the stairs, you hear strange laughter behind you. Turning, you see that the staircase you just came up has inexplicably vanished! Are you trapped here?",oPC));
   AddJournalQuestEntry("j_haunt",2,oPC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else
  {
   FullJump(oPC,lJumpB);
  }
}
