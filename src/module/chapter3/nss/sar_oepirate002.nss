#include "x2_inc_cutscenep"
#include "x0_i0_henchman"

int CUTN=1; //1

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"CUTDONE");
 object oToth=GetObjectByTag("minotaur502");
 object oSir=GetObjectByTag("valksailor004");
 object oSar=GetObjectByTag("valksailor005");
 location lCutA=GetLocation(GetObjectByTag("wp_piratecut001"));
 location lCutB=GetLocation(GetObjectByTag("wp_piratecut002"));
 location lCutC=GetLocation(GetObjectByTag("wp_piratecut003"));
 location lCutD=GetLocation(GetObjectByTag("wp_piratecut004"));
 location lCutE=GetLocation(GetObjectByTag("wp_piratecut005"));
 location lCutF=GetLocation(GetObjectByTag("wp_piratecut006"));
 int nXP=GetJournalQuestExperience("j_pirate");
 //location lDump=GetLocation(GetObjectByTag("wp_pirate003"));

 if (!GetIsPC(oPC))
  return;

 if (nDone < 1)
  {
   //Cutscene Setup
   SendMessageToPC(oPC,"You have penetrated into the pirate's base.");
   GiveXPToCreature(oPC,nXP/4);
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oToth,ClearAllActions());
   AssignCommand(oSir,ClearAllActions());
   AssignCommand(oSar,ClearAllActions());
   FireHenchman(oPC,oSir);
   AssignCommand(oSir,SetIsDestroyable(TRUE));
   FireHenchman(oPC,oSar);
   AssignCommand(oSar,SetIsDestroyable(TRUE));
   SetModuleXPScale(9);
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetActiveCutsceneForObject(oToth,CUTN);
   CutSetActiveCutsceneForObject(oSir,CUTN);
   CutSetActiveCutsceneForObject(oSar,CUTN);
   CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,FALSE);
   CutStoreCameraFacing(0.0,oPC);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,270.0,4.0,80.0,CAMERA_TRANSITION_TYPE_MEDIUM); //270.0,5.0,70.0

   //Cutscene
   CutJumpToLocation(0.5,oPC,lCutA);
   CutJumpToLocation(0.0,oSir,lCutB);
   CutJumpToLocation(0.0,oSar,lCutC);
   CutSpeakString(2.5,oToth,"So, you followed me?");
   CutSpeakString(3.0,oToth,"Foolish. It is far easier to find your way into a minotaur's lair than to find your way out, as you will soon learn.");
   CutActionMoveToLocation(4.0,oSir,lCutF,TRUE);
   CutSpeakString(5.0,oSir,"Boast while you can, monster. You will soon fall before our blades.");
   CutSpeakString(5.0,oToth,"Now! Spring the trap.");
   CutApplyEffectAtLocation(1.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutA);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutB);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutC);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutD);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutE);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutF);
   CutApplyEffectToObject(0.0,DURATION_TYPE_INSTANT,VFX_FNF_SCREEN_SHAKE,oPC);
   CutSpeakString(0.0,oPC,"Heavy stones fall from the ceiling, and the floor gives way beneath you as some sort of trap is triggered. You start to fall.");
   CutPlaySound(0.0,oPC,"as_na_rockcavlg1");
   CutPlayVoiceChat(0.0,oPC,VOICE_CHAT_PAIN1);
   CutPlayVoiceChat(0.0,oSar,VOICE_CHAT_PAIN3);
   CutApplyEffectAtLocation(1.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutA);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutB);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutC);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutD);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutE);
   CutApplyEffectAtLocation(0.0,oPC,DURATION_TYPE_INSTANT,VFX_COM_CHUNK_STONE_MEDIUM,lCutF);

   //End
   CutDisableCutscene(CUTN,2.0,0.0,RESTORE_TYPE_NONE);
   DelayCommand(24.01,ExecuteScript("s_cutscene001",OBJECT_SELF));
   SetLocalInt(OBJECT_SELF,"CUTDONE",1);
  }
}
