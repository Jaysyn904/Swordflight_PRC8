//Cutscene resumes after Conversation

#include "x2_inc_cutscenep"

int CUTNUM=1; //4

void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oMal=GetObjectByTag("malathar001");
 object oHam=GetObjectByTag("hamad001");
 object oAdrs=GetObjectByTag("adaras001");
 object oHarry=GetObjectByTag("harhedge001");
 object oRadz=GetObjectByTag("radazal001");
 object oHamptA=GetObjectByTag("hamadpt001");
 object oHamptB=GetObjectByTag("hamadpt002");
 object oHamptC=GetObjectByTag("hamadpt003");
 object oAdrsptA=GetObjectByTag("adaraspt001");
 object oAdrsptB=GetObjectByTag("adaraspt002");
 object oAdrsptC=GetObjectByTag("adaraspt003");
 object oHarptA=GetObjectByTag("harrypt001");
 object oHarptB=GetObjectByTag("harrypt002");
 object oHarptC=GetObjectByTag("harrypt003");
 object oRadzptA=GetObjectByTag("radazalpt001");
 object oRadzptB=GetObjectByTag("radazalpt002");
 object oRadzptC=GetObjectByTag("radazalpt003");

 //CutsceneSetup
 CutSetActiveCutscene(CUTNUM,CUT_DELAY_TYPE_CUMULATIVE);
 //CutDisableAbort(CUTNUM);
 CutSetActiveCutsceneForObject(oPC,CUTNUM,TRUE);
 CutSetActiveCutsceneForObject(oZar,CUTNUM);
 CutSetActiveCutsceneForObject(oMal,CUTNUM);
 CutSetActiveCutsceneForObject(oHam,CUTNUM);
 CutSetActiveCutsceneForObject(oAdrs,CUTNUM);
 CutSetActiveCutsceneForObject(oHarry,CUTNUM);
 CutSetActiveCutsceneForObject(oRadz,CUTNUM);
 CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,FALSE);

 //Cutscene Part Two
 CutJumpToObject(0.0,oHam,oHamptA);
 CutJumpToObject(0.0,oAdrs,oAdrsptA);
 CutJumpToObject(0.0,oHarry,oHarptA);
 CutJumpToObject(0.0,oRadz,oRadzptA);
 CutActionMoveToObject(0.5,oHam,oHamptB,TRUE);
 CutActionMoveToObject(0.1,oAdrs,oAdrsptB,TRUE);
 CutActionMoveToObject(0.1,oHarry,oHarptB,TRUE);
 CutActionMoveToObject(0.1,oRadz,oRadzptB,TRUE);
 CutSetCamera(1.2,oPC,CAMERA_MODE_TOP_DOWN,270.0,15.0,60.0,CAMERA_TRANSITION_TYPE_MEDIUM);
 CutActionMoveToObject(9.5,oHam,oHamptC,TRUE);
 CutActionMoveToObject(0.0,oAdrs,oAdrsptC,TRUE);
 CutActionMoveToObject(0.0,oHarry,oHarptC,TRUE);
 CutBeginConversation(5.5,oHam,oPC,"cl_cutconv02");
 CutRestoreCameraFacing(0.0,oPC);
 CutDisableCutscene(CUTNUM,0.0,0.0,RESTORE_TYPE_NONE);
}
