#include "x2_inc_cutscenep"

int CUTN=1; //10 SetLocalInt(oObject, "nCutsceneNumber", nCutNum);

void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 location lJump=GetLocation(GetObjectByTag("wp_krakcutpt001"));
 object oCmnrA=GetObjectByTag("krakcmnr101");
 object oCmnrB=GetObjectByTag("krakcmnr102");
 object oCmnrC=GetObjectByTag("krakcmnr103");
 int nSkill=GetSkillRank(SKILL_PERFORM,oPC);

 if ((d20()+nSkill) >= 28)
  {
   SetLocalInt(oSelf,"TAVERNBARD",4);

   //Cutscene Setup
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oCmnrA,ClearAllActions());
   AssignCommand(oCmnrB,ClearAllActions());
   AssignCommand(oCmnrC,ClearAllActions());
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetActiveCutsceneForObject(oCmnrA,CUTN);
   CutSetActiveCutsceneForObject(oCmnrB,CUTN);
   CutSetActiveCutsceneForObject(oCmnrC,CUTN);
   CutSetCutsceneMode(0.0,oPC,TRUE,TRUE);
   CutStoreCameraFacing(0.0,oPC);
   CutSetLocation(0.0,oPC);
   CutBlackScreen(0.0,oPC);
   CutJumpToLocation(1.0,oPC,lJump);
   CutSetCamera(1.0,oPC,CAMERA_MODE_TOP_DOWN,90.0,4.0,89.0,CAMERA_TRANSITION_TYPE_FAST);

  //Cutscene
   CutFadeFromBlack(0.5,oPC,FADE_SPEED_MEDIUM);
   CutApplyEffectAtLocation(4.0,oPC,DURATION_TYPE_TEMPORARY,VFX_DUR_BARD_SONG,lJump,2.0);
   CutSpeakString(3.0,oCmnrA,"This new bard is really good!");
   CutSetFacingPoint(3.0,oCmnrB,"krakcmnr101");
   CutSpeakString(0.0,oCmnrB,"Certainly is!");
   CutSpeakString(3.0,oCmnrC,"Not many taverns feature musical talent like this. I should come here more often.");

   //End
   CutDisableCutscene(CUTN,5.5,0.0,RESTORE_TYPE_NORMAL);
  }

 else if ((d20()+nSkill) >= 16)
  {
   SetLocalInt(oSelf,"TAVERNBARD",3);

   //Cutscene Setup
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oCmnrA,ClearAllActions());
   AssignCommand(oCmnrB,ClearAllActions());
   AssignCommand(oCmnrC,ClearAllActions());
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetActiveCutsceneForObject(oCmnrA,CUTN);
   CutSetActiveCutsceneForObject(oCmnrB,CUTN);
   CutSetActiveCutsceneForObject(oCmnrC,CUTN);
   CutSetCutsceneMode(0.0,oPC,TRUE,TRUE);
   CutStoreCameraFacing(0.0,oPC);
   CutSetLocation(0.0,oPC);
   CutBlackScreen(0.0,oPC);
   CutJumpToLocation(1.5,oPC,lJump);
   CutSetCamera(1.5,oPC,CAMERA_MODE_TOP_DOWN,90.0,4.0,89.0,CAMERA_TRANSITION_TYPE_FAST);

  //Cutscene
   CutFadeFromBlack(0.5,oPC,FADE_SPEED_MEDIUM);
   CutApplyEffectAtLocation(4.0,oPC,DURATION_TYPE_TEMPORARY,VFX_DUR_BARD_SONG,lJump,2.0);
   CutSpeakString(3.0,oCmnrA,"The music today is pretty good, don't you think?");
   CutSetFacingPoint(3.0,oCmnrB,"krakcmnr101");
   CutSpeakString(0.0,oCmnrB,"It's okay, but nothing special.");
   CutSpeakString(3.0,oCmnrC,"Not bad, but I've heard better in other taverns.");

   //End
   CutDisableCutscene(CUTN,5.5,0.0,RESTORE_TYPE_NORMAL);
  }

 else
  {
   SetLocalInt(oSelf,"TAVERNBARD",2);

   //Cutscene Setup
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oCmnrA,ClearAllActions());
   AssignCommand(oCmnrB,ClearAllActions());
   AssignCommand(oCmnrC,ClearAllActions());
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetActiveCutsceneForObject(oCmnrA,CUTN);
   CutSetActiveCutsceneForObject(oCmnrB,CUTN);
   CutSetActiveCutsceneForObject(oCmnrC,CUTN);
   CutSetCutsceneMode(0.0,oPC,TRUE,TRUE);
   CutStoreCameraFacing(0.0,oPC);
   CutSetLocation(0.0,oPC);
   CutBlackScreen(0.0,oPC);
   CutJumpToLocation(1.5,oPC,lJump);
   CutSetCamera(1.5,oPC,CAMERA_MODE_TOP_DOWN,90.0,4.0,89.0,CAMERA_TRANSITION_TYPE_FAST);

  //Cutscene
   CutFadeFromBlack(0.5,oPC,FADE_SPEED_MEDIUM);
   CutApplyEffectAtLocation(4.0,oPC,DURATION_TYPE_TEMPORARY,VFX_DUR_BARD_SONG,lJump,2.0);
   CutSpeakString(3.0,oCmnrA,"What kind of performance is this?");
   //CutSetFacingPoint(3.0,oCmnrB,"krakcmnr101");
   CutSpeakString(3.0,oCmnrB,"Is that horrible noise supposed to be music?");
   CutSpeakString(3.0,oCmnrC,"The drinks aren't bad, but I guess if you want entertainment this tavern is not the place to go.");

   //End
   CutDisableCutscene(CUTN,5.5,0.0,RESTORE_TYPE_NORMAL);
   DelayCommand(22.0,AddJournalQuestEntry("j_tavernbard",2,oPC));
  }
}
