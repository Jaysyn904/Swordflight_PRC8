//Start the caravan cutscene

#include "x2_inc_cutscenep"

int CUTNUM=1; //2

void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oMod=GetModule();
 object oArea=GetArea(OBJECT_SELF);
 object oWeapon=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oZar);
 object oTash=GetNearestObjectByTag("cartash001");
 object oKal=GetNearestObjectByTag("carkal001");
 object oPar=GetNearestObjectByTag("carpar001");
 object oGuard=GetNearestObjectByTag("carguard001");
 object oSaman=OBJECT_SELF;
 object oPointA=GetObjectByTag("cutway001");
 object oPointB=GetObjectByTag("cutway002");
 object oPointC=GetObjectByTag("cutway003");
 object oPointD=GetObjectByTag("cutway004");
 object oPointE=GetObjectByTag("cutway005");
 location lBanditA=GetLocation(GetObjectByTag("banditspawn001"));
 location lBanditB=GetLocation(GetObjectByTag("banditspawn002"));
 object oRspwn=GetObjectByTag("respawn001");

 SetLocalInt(OBJECT_SELF,"PCTALK",4);
 SetLocalInt(oMod,"ZARALA",0);
 SetLocalInt(oMod,"ZARPLOT",2);
 SetPlotFlag(oZar,TRUE);
 RemoveHenchman(oPC,oZar);
 SetCommandable(TRUE,oPC);
 SetLocalLocation(GetModule(),"DEATHPOINT",GetLocation(oPointA));

 AssignCommand(oTash,SetFacing(160.0));

 if (GetTag(oWeapon) != "zarbow001")
  {
   AssignCommand(oZar,ActionEquipItem(GetItemPossessedBy(oZar,"zarbow001"),INVENTORY_SLOT_RIGHTHAND));
  }

 //Cutscene Setup
 //CutDisableAbort(CUTNUM);
 CutSetActiveCutscene(CUTNUM,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTNUM,TRUE);
 CutSetActiveCutsceneForObject(oZar,CUTNUM);
 CutSetActiveCutsceneForObject(oTash,CUTNUM);
 CutSetActiveCutsceneForObject(oKal,CUTNUM);
 CutSetActiveCutsceneForObject(oPar,CUTNUM);
 CutSetActiveCutsceneForObject(oGuard,CUTNUM);
 CutSetActiveCutsceneForObject(oSaman,CUTNUM);
 CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,FALSE);
 CutStoreMusic(0.0,oPC);
 CutStoreCameraFacing(0.0,oPC);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,155.0,20.0,64.0,CAMERA_TRANSITION_TYPE_MEDIUM);

 //Bandits Appear and the other Adventurers go to fight them.
 CutSpeakString(2.0,oGuard,"Captain! Bandits approaching! They're almost upon us.");
 CutSpeakString(4.0,oTash,"How did they get so close without being spotted? Heads will roll for this!");
 CutSpeakString(4.0,oZar,"The bandits' heads, I hope.");
 CutCreateObject(1.0,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditA,0);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditB,0);
 CutCreateObject(0.2,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditA,0);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditB,0);
 CutCreateObject(0.2,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditA,0);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditB,0);
 CutCreateObject(0.2,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditA,0);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditB,0);
 CutSetMusic(1.2,oPC,TRACK_HOTU_BATTLE_LARGE);
 CutSpeakString(1.0,oGuard,"The sounds of battle! They're here! To Arms!");
 CutActionMoveToObject(0.0,oGuard,oPointD,TRUE);
 //CutSpeakString(1.0,oTash,"Time to earn our pay.");
 CutActionMoveToObject(0.0,oTash,oPointC,TRUE);
 //CutSpeakString(0.0,oKal,"They shall fall before my might.");
 CutActionMoveToObject(0.0,oKal,oPointD,TRUE);
 CutSpeakString(0.0,oPar,"Hurrah! Let's show these bandits what they're up against.");
 CutActionMoveToObject(0.0,oPar,oPointC,TRUE);
 CutActionMoveToObject(0.0,oSaman,oPointE,TRUE);

 //PC and Zarala
 CutSpeakString(3.0,oPC,"Come on, Zarala. Let's join the fight.");
 CutActionMoveToObject(0.0,oPC,GetObjectByTag("samanjump001"),TRUE);
 CutActionMoveToObject(0.5,oPC,oPointA,TRUE);
 CutActionMoveToObject(0.0,oZar,oPointB,TRUE);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditA,0);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditB,0);
 CutCreateObject(0.0,oPC,OBJECT_TYPE_CREATURE,"bandit011",lBanditA,0);
 CutSpeakString(4.5,oZar,"I can see the bandits! Let's see how well they like crossbow bolts.");
 CutActionAttack(1.5,oZar,oPC);
 //CutPlayVoiceChat(0.0,oZar,VOICE_CHAT_BATTLECRY3);
 CutPlayAnimation(0.5,oPC,ANIMATION_LOOPING_DEAD_FRONT,25.0);
 CutPlayVoiceChat(0.0,oPC,VOICE_CHAT_PAIN3);
 CutSpeakString(2.0,oPC,"Zarala's badly aimed shot slams into you. You fall to the ground, badly wounded.");
 CutClearAllActions(1.0,oZar,TRUE);
 CutSpeakString(3.0,oZar,"Oops. I guess I need to work on my accuracy.");
 CutSpeakString(3.0,oPC,"As blood flows from your wound, you feel your consciousness fade.");
 CutSetCamera(1.0,oPC,CAMERA_MODE_TOP_DOWN,180.0,5.0,1.0,CAMERA_TRANSITION_TYPE_MEDIUM);
 CutFadeToBlack(5.0,oPC,FADE_SPEED_MEDIUM);
 CutRestoreMusic(5.0,oPC);
 CutRestoreCameraFacing(0.0,oPC);
 CutJumpToObject(0.5,oPC,oRspwn);
 CutFadeFromBlack(4.0,oPC,FADE_SPEED_MEDIUM);
 //CutSetCutsceneMode(0.0,oPC,FALSE,FALSE,FALSE,FALSE);
 CutDisableCutscene(CUTNUM,1.5,0.0,RESTORE_TYPE_NONE);
}
