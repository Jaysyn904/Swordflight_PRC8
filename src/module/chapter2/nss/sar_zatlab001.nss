#include "x2_inc_cutscenep"

int CUTN=1; //8 SetLocalInt(oObject, "nCutsceneNumber", nCutNum);

void MakeItem(string sItem, object oRecipient)
 {
  CreateItemOnObject(sItem,oRecipient);
 }

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oYnal=GetObjectByTag("ynal102");
 object oDoor=GetObjectByTag("dr_zatlab001");
 object oMoveA=GetObjectByTag("wp_zatlab102");
 object oMoveB=GetObjectByTag("wp_zatlab103");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetActiveCutsceneForObject(oYnal,CUTN);
 CutSetCutsceneMode(0.0,oPC,TRUE,FALSE);
 CutStoreCameraFacing(0.0,oPC);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,0.0,7.0,72.0,CAMERA_TRANSITION_TYPE_FAST);  //0.0,8.0,89.0

 //Cutscene
 CutSetFacingPoint(3.0,oYnal,"wp_zatlab101");
 CutPlayAnimation(1.0,oYnal,ANIMATION_FIREFORGET_READ,0.0);
 CutSpeakString(0.0,oYnal,"Take this scroll of dispel magic. You need to cast it on the door just as I cast a breach spell.");
 CutActionMoveToObject(5.0,oPC,oMoveA,FALSE);
 CutActionMoveToObject(0.0,oYnal,oMoveB,FALSE);
 CutSpeakString(3.0,oYnal,"3, 2, 1...Cast!");
 CutActionCastFakeSpellAtObject(0.5,SPELL_DISPEL_MAGIC,oPC,oDoor);
 CutActionCastFakeSpellAtObject(0.0,SPELL_LESSER_SPELL_BREACH,oYnal,oDoor);
 CutSpeakString(5.0,oYnal,"The wards should be down now. You can go through whenever you're ready.");
 CutSpeakString(5.0,oYnal,"Oh, I almost forgot. Make sure you check out the barrel by the door, I filled it with some wands and scrolls that might assist you in exploring the place.");

 //End
 CutDisableCutscene(CUTN,4.0,0.0,RESTORE_TYPE_NONE);

 DelayCommand(26.5,AddJournalQuestEntry("j_zatlab",2,oPC));
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
