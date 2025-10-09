#include "x2_inc_cutscenep"

int CUTN=1; //4

void main()
{
 object oPC=GetEnteringObject();
 object oRat=GetObjectByTag("specwererat101");
 object oDoorA=GetNearestObjectByTag("dr_sewerdoor109");
 object oDoorB=GetNearestObjectByTag("dr_sewerdoor110");
 object oLever=GetObjectByTag("sewerlever103");
 object oMoveA=GetObjectByTag("wp_sewertrap101");
 object oMoveB=GetObjectByTag("wp_sewertrap102");
 object oMoveC=GetObjectByTag("wp_sewertrap103");
 object oMoveD=GetObjectByTag("wp_sewertrap104");
 object oMoveE=GetObjectByTag("wp_sewertrap105");
 object oArea=GetArea(oMoveA);
 location lMoveB=GetLocation(oMoveB);
 location lMoveC=GetLocation(oMoveC);
 location lMoveD=GetLocation(oMoveD);
 location lMoveE=GetLocation(oMoveE);
 effect eMorphA=EffectPolymorph(POLYMORPH_TYPE_WERERAT);
 int nTrap=GetLocalInt(oArea,"RATTRAP");

 if (!GetIsPC(oPC))
  return;

 if (nTrap == 1)
  {
   //Cutscene Setup
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oRat,ClearAllActions());
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetActiveCutsceneForObject(oRat,CUTN);
   CutSetActiveCutsceneForObject(oDoorA,CUTN);
   CutSetActiveCutsceneForObject(oDoorB,CUTN);
   CutSetCutsceneMode(0.0,oPC,TRUE,FALSE);
   CutStoreCameraFacing(0.0,oPC);
   CutBlackScreen(0.0,oPC);
   CutJumpToObject(0.0,oPC,oMoveC);
   CutJumpToObject(0.0,oRat,oMoveA);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,180.0,10.0,60.0,CAMERA_TRANSITION_TYPE_MEDIUM);

   //Cutscene
   CutFadeFromBlack(0.5,oPC,FADE_SPEED_MEDIUM);
   CutActionMoveToLocation(1.5,oPC,lMoveD,FALSE);
   CutActionMoveToLocation(5.0,oPC,lMoveE,FALSE);
   CutSetCamera(1.0,oPC,CAMERA_MODE_TOP_DOWN,270.0,5.0,70.0,CAMERA_TRANSITION_TYPE_MEDIUM);
   CutSpeakString(3.0,oPC,"I don't see any wererats. What's going on here?");
   CutSpeakString(3.0,oRat,"Can't see any wererats? Perhaps you need to look more closely.");
   CutApplyEffectToObject(2.0,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_UNDEAD,oRat);
   CutApplyEffectToObject2(0.0,DURATION_TYPE_PERMANENT,eMorphA,oRat);
   CutSpeakString(3.0,oRat,"Fool! You walked right into our trap.");
   CutActionCloseDoor(1.0,oDoorA,oDoorA);
   CutActionCloseDoor(0.0,oDoorB,oDoorB);
   CutActionMoveToLocation(2.0,oRat,lMoveB,TRUE);
   CutPlayVoiceChat(3.0,oPC,VOICE_CHAT_CUSS);
   CutDisableCutscene(CUTN,2.0,0.0,RESTORE_TYPE_NONE);
   DelayCommand(26.5,SetLocked(oDoorA,TRUE));
   DelayCommand(26.5,SetLocked(oDoorB,TRUE));
   DelayCommand(27.5,AddJournalQuestEntry("j_sewertrap",1,oPC));
   DelayCommand(28.0,SetIsTemporaryEnemy(oPC,oRat));
   SetLocalInt(oRat,"NW_LYCANTHROPE",1);
   SetLocalInt(oArea,"RATTRAP",2);
  }
}
