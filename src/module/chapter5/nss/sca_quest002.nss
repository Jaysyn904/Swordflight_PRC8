#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_gund");
 int nScale=GetModuleXPScale()-1;
 object oMod=GetModule();
 object oHench=GetObjectByTag("gund001");

 SetLocalInt(oHench,"X2_HENCH_STEALTH_MODE",0);
 AssignCommand(oHench,ClearAllActions());
 FireHenchman(oPC,oHench);
 SetPlotFlag(oHench,TRUE);
 SetLocalInt(oHench,"PCTALK",3);

 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");

 AddJournalQuestEntry("j_gund",3,oPC);
 AddJournalQuestEntry("j_candlekeep",6,oPC);
 SendMessageToPC(oPC,"You have learned the location of Gra'azha'ukul's lair, and are now ready for the next stage of your quest.");
 GiveXPToCreature(oPC,nXP/3);
 SetLocalFloat(oMod,"MAINQUEST",2.1);
 //SetLocalInt(oMod,"GUNDQUEST",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
