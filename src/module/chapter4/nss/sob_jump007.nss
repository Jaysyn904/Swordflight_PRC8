#include "s_library001"
#include "x2_inc_cutscenep"

int CUTN=1; //3

void main()
{
 object oPC=GetClickingObject();
 object oDrider=GetNearestObjectByTag("drider007");
 object oMonster=GetNearestObjectByTag("drider008");
 location lJump=GetLocation(GetObjectByTag("wp_dr_udarkd029"));
 location lCutA=GetLocation(GetObjectByTag("wp_lolth010"));
 location lCutB=GetLocation(GetObjectByTag("wp_lolth011"));
 location lCutC=GetLocation(GetObjectByTag("wp_lolth012"));
 location lCutD=GetLocation(GetObjectByTag("pl_lolth002"));
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"CUTDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone > 0)
  {
   FullJump(oPC,lJump);
  }

 else
  {
   //Cutscene Setup
   AssignCommand(oPC,ClearAllActions());
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,FALSE);
   CutSetActiveCutsceneForObject(oDrider,CUTN);
   CutSetActiveCutsceneForObject(oMonster,CUTN);
   CutStoreCameraFacing(0.0,oPC);
   CutBlackScreen(0.0,oPC);
   CutJumpToLocation(0.0,oPC,lCutB);
   CutJumpAssociateToLocation(0.0,oPC,lCutC);
   CutFadeFromBlack(0.5,oPC,FADE_SPEED_MEDIUM);
   CutSetCamera(0.5,oPC,CAMERA_MODE_TOP_DOWN,90.0,5.0,85.0,CAMERA_TRANSITION_TYPE_SNAP);

   //Cutscene
   CutSpeakString(3.0,oDrider,"Both holy symbols are on the altar. Now I can perform the magical ritual that will undo Lolth's curse.");
   CutActionCastFakeSpellAtLocation(6.0,SPELL_IMPLOSION,oDrider,lCutD);
   CutSpeakString(4.0,oDrider,"What is happening? This wasn't how it was supposed to work...");
   CutApplyEffectToObject(4.0,DURATION_TYPE_INSTANT,VFX_IMP_HARM,oDrider);
   CutSpeakString(1.0,oDrider,"Argh!");
   CutApplyEffectToObject(0.0,DURATION_TYPE_INSTANT,VFX_IMP_POLYMORPH,oDrider);
   CutDestroyObject(1.0,oDrider);
   CutJumpToLocation(1.0,oMonster,lCutA);
   CutApplyEffectToObject(0.0,DURATION_TYPE_INSTANT,VFX_IMP_POLYMORPH,oMonster);

   //Cutscene Finish
   CutDisableCutscene(CUTN,3.0,0.0,RESTORE_TYPE_NONE);
   DelayCommand(24.01,ExecuteScript("s_cutscene003",OBJECT_SELF));
   SetLocalInt(OBJECT_SELF,"CUTDONE",1);
  }
}
