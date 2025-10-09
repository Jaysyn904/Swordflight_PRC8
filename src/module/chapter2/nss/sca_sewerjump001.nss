#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_sewerjump201");
 int nDone=GetLocalInt(OBJECT_SELF,"PCTALK");

 FullJump(oPC,GetLocation(oJump));
 DelayCommand(0.5,FloatingTextStringOnCreature("You have reached the other side!",oPC));

 if (nDone==FALSE)
  {
   DelayCommand(0.5,PlayVoiceChat(VOICE_CHAT_CHEER,oPC));
   GiveXPToCreature(oPC,80);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
