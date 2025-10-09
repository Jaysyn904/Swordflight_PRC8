#include "x2_inc_cutscenep"

int CUTN=1; //3

void main()
{
 object oPC=GetEnteringObject();
 object oServant=GetObjectByTag("zekarservant101");
 object oDevice=GetNearestObjectByTag("pl_device001",oServant);
 object oMove=GetObjectByTag("wp_kaltrap001");
 object oJump=GetObjectByTag("wp_kaltrap002");
 int nDone=GetLocalInt(OBJECT_SELF,"CUTDONE");
 object oKal=GetObjectByTag("kalomas001");
 object oStaff=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oKal);
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");


 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oServant,ClearAllActions());
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetActiveCutsceneForObject(oServant,CUTN);
   CutSetCutsceneMode(0.0,oPC,TRUE,FALSE);
   CutStoreCameraFacing(0.0,oPC);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,270.0,5.0,70.0,CAMERA_TRANSITION_TYPE_FAST);

   //Cutscene
   CutActionMoveToObject(1.0,oPC,oMove,FALSE);
   CutSpeakString(5.5,oServant,"Oh my! An intruder!");
   CutSpeakString(4.5,oServant,"I must activate the defenses.");
   CutActionMoveToObject(0.5,oServant,oDevice,TRUE);
   CutPlayAnimation(1.0,oServant,ANIMATION_FIREFORGET_STEAL,1.0);
   CutSpeakString(1.0,oPC,"Wait! That's not necessary, I'm just here to...");
   CutApplyEffectToObject(3.0,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_GATE,oPC);

   //End
   CutJumpToObject(3.5,oPC,oJump);
   CutDisableCutscene(CUTN,0.5,0.0,RESTORE_TYPE_NONE);
   DelayCommand(21.0,AddJournalQuestEntry("j_kadzialetter",2,oPC));
   SetLocalInt(OBJECT_SELF,"CUTDONE",TRUE);
  }

 else if (nQuest < 4 && GetIsObjectValid(oKal) && GetTag(oStaff) != "kalstaff001")
  {
   AssignCommand(oKal,ActionEquipItem(GetObjectByTag("kalstaff001"),INVENTORY_SLOT_RIGHTHAND));
  }
}
