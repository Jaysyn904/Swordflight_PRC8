//Script to run if cutscene canceled
//Based on Bioware's "x2_abort_cutscn" script from HOU campaign

#include "x2_inc_cutscenep"

void main()
{
 object oPC = GetLastPCToCancelCutscene();
 //switch based on which cutscene the player was in.
 int nCutNum = CutGetActiveCutsceneForObject(oPC);
 if(CutGetIsAbortDisabled(nCutNum) == 1) // check whether it is possible to abort this cutscene
    return;
 // generating the name of the cutscene-specific abort acript
 //string sAbortScript = "cutabort" + IntToString(nCutNum);

 object oArea=GetArea(oPC);
 location lJump;

 //if(CutGetIsMainPC(oPC))
  //{
   //CutRestorePCAppearance(nCutNum, oPC);
   SetLocalInt(GetModule(), "X2_DelayType" + IntToString(nCutNum), CUT_DELAY_TYPE_CONSTANT);
   float fDelay1 = CutGetAbortDelay(nCutNum);
   float fDelay2 = CutGetDestroyCopyDelay(nCutNum);
   CutResetActiveObjectsForCutscene(nCutNum); // all objects should stop executing cutscene actions after this line
   //CutDisableCutscene(nCutNum, fDelay1, fDelay2);
   // Notice: do not use any Cut* delayed commands inside the abort script for players as the
   // cutscene is not running anymore, and none of them would execute (except for
   // CutRestore* functions which should still work after the cutscene has been aborted).
   //ExecuteScript(sAbortScript, GetModule());

   if (GetTag(oArea)=="ar_pirateisle002")
    {
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     ExecuteScript("s_cutscene001",oArea);
    }

   else if (GetTag(oArea)=="ar_pirateisle007")
    {
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NORMAL);
     ExecuteScript("s_cutscene002",oArea);
    }

   else if (GetTag(oArea)=="ar_zektower001")
    {
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     ExecuteScript("s_cutscene003",oArea);
    }

   else if (GetTag(oArea)=="ar_sewer001")
    {
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     ExecuteScript("s_cutscene004",oArea);
    }

   else if (GetTag(oArea)=="ar_nrcave001")
    {
     object oObg=GetObjectByTag("obgron002");
     object oKor=GetObjectByTag("korzob002");

     if (GetIsObjectValid(oObg))
       DestroyObject(oObg);

     if (GetIsObjectValid(oKor))
      DestroyObject(oKor);

     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     ExecuteScript("s_cutscene005",oArea);
    }

   else if (GetTag(oArea)=="ar_final001")
    {
     //if (GetLocalInt(oArea,"CUTDONE") < 1)
     AssignCommand(GetObjectByTag("krakach002"),JumpToObject(GetObjectByTag("wp_krak001")));
     DelayCommand(1.5,AssignCommand(GetObjectByTag("krakach002"),ActionStartConversation(oPC)));
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
    }

   else if (GetTag(oArea)=="ar_final002")
    {
     if (!IsInConversation(oPC))
      AssignCommand(oPC,ActionStartConversation(oPC,"c_final001"));

     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
    }

   else
    CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);

  //}
  //else
   //FloatingTextStrRefOnCreature(40519, oPC);
}

/*void main()
{
 object oPC=GetLastPCToCancelCutscene();

 PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"It is vital to the plot that this cutscene play out to the end. You had best restart from a previous save.");
}*/
