void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_candlekeep");
 object oNote=GetObjectByTag("wp_izado001");

 SetMapPinEnabled(oNote,1);
 SendMessageToPC(oPC,"You have reached Nashkel, met Izado there, dealt with some problems, and learned the next stage of your quest.");
 GiveXPToCreature(oPC,nXP/10);
 SetLocalFloat(GetModule(),"MAINQUEST",1.3);
}
