#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 object oJump=GetObjectByTag("wp_brkbridge002");
 location lJump=GetLocation(oJump);
 int nDone=GetLocalInt(oArea,"BRIDGEREWARD");

 FullJump(oPC,lJump);
 //AssignCommand(oPC,JumpToLocation(lJump));
 DelayCommand(0.5,FloatingTextStringOnCreature("You have reached the other side!",oPC));

 if (nDone==FALSE)
  {
   DelayCommand(0.5,PlayVoiceChat(VOICE_CHAT_CHEER,oPC));
   GiveXPToCreature(oPC,150);
   SetLocalInt(oArea,"BRIDGEREWARD",TRUE);
  }
}
