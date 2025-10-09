#include "x2_inc_cutscenep"

int CUTN=1; //2

void main()
{
 object oPC=GetEnteringObject();
 object oCutpt=GetObjectByTag("wp_kozquest003");
 object oDryad=GetObjectByTag("dryad001");
 object oTalA=GetObjectByTag("cultist101");
 object oTalB=GetObjectByTag("cultist102");
 object oTalC=GetObjectByTag("cultist103");
 location lCutptA=GetLocation(oCutpt);
 location lCutptB=GetLocation(oDryad);
 int nDone=GetLocalInt(OBJECT_SELF,"CUTDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone > 0)
  return;

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetCutsceneMode(0.0,oPC,TRUE,TRUE);
 CutSetActiveCutsceneForObject(oDryad,CUTN);
 CutSetActiveCutsceneForObject(oTalA,CUTN);
 CutSetActiveCutsceneForObject(oTalB,CUTN);
 CutSetActiveCutsceneForObject(oTalC,CUTN);
 CutSetLocation(0.0,oPC);
 CutStoreCameraFacing(0.0,oPC);
 CutJumpToLocation(0.1,oPC,lCutptA);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,100.0,5.0,85.0,CAMERA_TRANSITION_TYPE_SNAP);

 //Cutscene
 CutPlayAnimation(3.0,oTalA,ANIMATION_LOOPING_TALK_FORCEFUL,4.0);
 CutSpeakString(0.0,oTalA,"You will not stop us from finding what we seek, Dryad. Stand aside or die.");
 CutSpeakString(5.0,oDryad,"I will not tolerate you followers of Talos in my forest, nor any other evil creatures. It is you who will die.");
 CutActionCastFakeSpellAtLocation(4.0,SPELL_FIRE_STORM,oDryad,lCutptB);
 CutApplyEffectAtLocation(1.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_FIRESTORM,lCutptB);
 CutApplyEffectToObject(0.1,DURATION_TYPE_INSTANT,VFX_IMP_FLAME_M,oTalA);
 CutApplyEffectToObject(0.0,DURATION_TYPE_INSTANT,VFX_IMP_FLAME_M,oTalB);
 CutApplyEffectToObject(0.0,DURATION_TYPE_INSTANT,VFX_IMP_FLAME_M,oTalC);
 CutApplyEffectToObject2(1.1,DURATION_TYPE_INSTANT,EffectDeath(),oTalA);
 CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,EffectDeath(),oTalB);
 CutApplyEffectToObject2(0.0,DURATION_TYPE_INSTANT,EffectDeath(),oTalC);

 //Cutscene Finish
 CutDisableCutscene(CUTN,3.0,0.0,RESTORE_TYPE_NORMAL);
 DelayCommand(17.31,ExecuteScript("s_cutscene002",OBJECT_SELF));
 SetLocalInt(OBJECT_SELF,"CUTDONE",1);
}
