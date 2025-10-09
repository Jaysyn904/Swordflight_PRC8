#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oJump=GetObjectByTag("wp_fencejump"+sID);
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"FENCEDONE");

 FullJump(oPC,GetLocation(oJump));
 DelayCommand(0.5,FloatingTextStringOnCreature("You have reached the other side.",oPC));

 if (nDone==FALSE)
  {
   DelayCommand(0.5,PlayVoiceChat(VOICE_CHAT_CHEER,oPC));
   GiveXPToCreature(oPC,75);
   SetLocalInt(GetArea(OBJECT_SELF),"FENCEDONE",TRUE);
  }
}
