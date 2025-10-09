#include "x2_inc_cutscenep"
#include "nw_i0_generic"

int CUTN=1; //6

void main()
{
 object oPC=GetLastUsedBy();
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"CUTDONE");
 location lJump=GetLocation(GetObjectByTag("wp_pccutpt002"));
 object oAranea=GetObjectByTag("aranea101");
 object oOrcA=GetObjectByTag("orc101");
 object oOrcB=GetObjectByTag("orc102");
 object oSBoss=GetObjectByTag("sahuagin006");
 object oSgnA=GetObjectByTag("sahuagin402");
 object oSgnB=GetObjectByTag("sahuagin403");
 object oShark=GetObjectByTag("shark401");

 if (nDone==TRUE)
  return;

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 AssignCommand(oAranea,ClearAllActions());
 AssignCommand(oSBoss,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetActiveCutsceneForObject(oAranea,CUTN);
 CutSetActiveCutsceneForObject(oSBoss,CUTN);
 CutSetCutsceneMode(0.0,oPC,TRUE,TRUE);
 CutStoreCameraFacing(0.0,oPC);
 CutSetLocation(0.0,oPC);
 CutBlackScreen(0.0,oPC);
 CutJumpToLocation(0.0,oPC,lJump);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,90.0,5.0,70.0,CAMERA_TRANSITION_TYPE_FAST);  //x.0,20.0,1.0

 //Cutscene
 CutFadeFromBlack(0.5,oPC,FADE_SPEED_MEDIUM);
 CutSpeakString(3.0,oAranea,"You reject our offer of alliance? Your folly knows no bounds!");
 CutSpeakString(6.0,oSBoss,"What do we care who rules the surface world? It is nothing to us but a source of prey.");
 CutSpeakString(6.0,oAranea,"The humans shall rule all if we do not unite to destroy them.");
 CutSpeakString(6.0,oSBoss,"Humans are not the ones who should be feared. They cannot live underneath the waves, but we can raid above them quite well.");
 CutSpeakString(7.0,oAranea,"That is a most shortsighted view...");
 CutSpeakString(6.0,oSBoss,"Your words no longer amuse me. Perhpas it is time to see if you taste better than you sound.");
 CutSpeakString(6.0,oAranea,"You will not even respect the immunity of ambassadors? Savage!");

 //End
 CutDisableCutscene(CUTN,2.5,0.0,RESTORE_TYPE_NORMAL);

 DelayCommand(42.0,SetIsTemporaryEnemy(oSBoss,oAranea));
 DelayCommand(42.0,SetIsTemporaryEnemy(oSgnA,oAranea));
 DelayCommand(42.0,SetIsTemporaryEnemy(oSgnB,oAranea));
 DelayCommand(42.0,SetIsTemporaryEnemy(oShark,oAranea));
 DelayCommand(42.0,SetIsTemporaryEnemy(oOrcA,oSBoss));
 DelayCommand(42.0,SetIsTemporaryEnemy(oOrcB,oSBoss));
 DelayCommand(42.0,SetIsTemporaryEnemy(oPC,oAranea));
 DelayCommand(42.0,SetIsTemporaryEnemy(oPC,oSBoss));
 DelayCommand(42.0,SetIsTemporaryEnemy(oPC,oSgnA));
 DelayCommand(42.0,SetIsTemporaryEnemy(oPC,oSgnB));
 DelayCommand(42.0,SetIsTemporaryEnemy(oPC,oShark));
 DelayCommand(42.0,SetIsTemporaryEnemy(oPC,oOrcA));
 DelayCommand(42.0,SetIsTemporaryEnemy(oPC,oOrcB));
 DelayCommand(42.0,AssignCommand(oSBoss,DetermineCombatRound()));
 DelayCommand(42.0,AssignCommand(oAranea,DetermineCombatRound()));
 SetLocalInt(GetArea(OBJECT_SELF),"CUTDONE",TRUE);
}
