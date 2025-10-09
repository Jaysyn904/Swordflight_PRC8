void main()
{
 object oPC=GetPCSpeaker();
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");
 int nLimit=GetLocalInt(GetModule(),"BASERSPWNLIMIT");

 if (nRspwn < nLimit)
  {
   PlayVoiceChat(VOICE_CHAT_DEATH,oPC);
   PopUpDeathGUIPanel(oPC,TRUE,FALSE,0,"Foolishly accepting the Succubus' offer, you soon find yourself drained of all life.");
  }

 else
  {
   PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"Foolishly accepting the Succubus' offer, you soon find yourself drained of all life, dying one time too many.");
  }
}
