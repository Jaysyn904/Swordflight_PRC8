#include "x2_inc_cutscenep"

int CUTN=1; //5

void main()
{
 object oPC=GetPCSpeaker();
 location lJump=GetLocation(GetObjectByTag("wp_pccutpt001"));
 location lSpawnA=GetLocation(GetObjectByTag("wp_ratspawn201"));
 location lSpawnB=GetLocation(GetObjectByTag("wp_ratspawn202"));
 location lSpawnC=GetLocation(GetObjectByTag("wp_ratspawn203"));
 location lSpawnD=GetLocation(GetObjectByTag("wp_ratspawn204"));
 object oSaborat=GetObjectByTag("specwererat002");
 object oRatA=GetObjectByTag("wererat201");
 object oRatB=GetObjectByTag("wererat202");
 object oRatC=GetObjectByTag("wererat203");

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 AssignCommand(oSaborat,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetActiveCutsceneForObject(oSaborat,CUTN);
 CutSetActiveCutsceneForObject(oRatA,CUTN);
 CutSetActiveCutsceneForObject(oRatB,CUTN);
 CutSetActiveCutsceneForObject(oRatC,CUTN);
 CutSetCutsceneMode(0.0,oPC,TRUE,FALSE);
 CutStoreCameraFacing(0.0,oPC);
 //CutSetLocation(0.0,oPC);
 CutBlackScreen(0.0,oPC);
 CutJumpToLocation(0.0,oPC,lJump);
 CutJumpToLocation(0.0,oSaborat,lSpawnD);
 CutJumpToLocation(0.0,oRatA,lSpawnA);
 CutJumpToLocation(0.0,oRatB,lSpawnB);
 CutJumpToLocation(0.0,oRatC,lSpawnC);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,110.0,20.0,1.0,CAMERA_TRANSITION_TYPE_FAST);  //110.0,10.0,89.0

 //Cutscene
 CutFadeFromBlack(0.5,oPC,FADE_SPEED_MEDIUM);
 CutSetFacingPoint(1.0,oPC,"specwererat002");
 CutSpeakString(3.0,oSaborat,"I knew that if we sabotaged this contraption, someone would come to repair it.");
 CutSpeakString(4.0,oRatA,"Yes, the fool has walked into our ambush.");
 CutPlayAnimation(4.0,oPC,ANIMATION_FIREFORGET_TAUNT,0.0);
 CutPlayVoiceChat(0.0,oPC,VOICE_CHAT_TAUNT);
 CutSpeakString(4.0,oRatB,"What are we waiting for? Let's Attack!");
 CutDisableCutscene(CUTN,2.0,0.0,RESTORE_TYPE_NONE);

 DelayCommand(18.0,SetIsTemporaryEnemy(oPC,oSaborat));
 DelayCommand(18.0,SetIsTemporaryEnemy(oPC,oRatA));
 DelayCommand(18.0,SetIsTemporaryEnemy(oPC,oRatB));
 DelayCommand(18.0,SetIsTemporaryEnemy(oPC,oRatC));
 DelayCommand(18.6,GiveXPToCreature(oPC,25));
 DelayCommand(18.6,AddJournalQuestEntry("j_machine",3,oPC));
}
