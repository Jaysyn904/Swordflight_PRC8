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

   if (GetTag(oArea)=="startscene001")
     {
      if (GetGender(oPC)==GENDER_FEMALE)
       {
        lJump=GetLocation(GetObjectByTag("pt_start003"));
       }

      else
       {
        lJump=GetLocation(GetObjectByTag("pt_start001"));
       }

      CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
      AddJournalQuestEntry("j_story",2,oPC);
      AssignCommand(oPC,JumpToLocation(lJump));
     }

    else if (GetTag(oArea)=="kalestate001")
     {
      lJump=GetLocation(GetObjectByTag("wp_kaltrap002"));
      AssignCommand(oPC,JumpToLocation(lJump));
      CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     }

    else if (GetTag(oArea)=="sewer001")
     {
      object oDoorA=GetNearestObjectByTag("dr_sewerdoor109",oPC);
      object oDoorB=GetNearestObjectByTag("dr_sewerdoor110",oPC);
      object oRatA=GetObjectByTag("specwererat101");
      object oSwrMove=GetObjectByTag("wp_sewertrap102");

      AssignCommand(oRatA,JumpToObject(oSwrMove));
      AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
      AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
      SetLocked(oDoorA,TRUE);
      SetLocked(oDoorB,TRUE);
      AddJournalQuestEntry("j_sewertrap",1,oPC);
      SetLocalInt(oArea,"RATTRAP",2);
      CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     }

   else if (GetTag(oArea)=="sewer002")
    {
     object oSaborat=GetObjectByTag("specwererat002");
     object oRatB=GetObjectByTag("wererat201");
     object oRatC=GetObjectByTag("wererat202");
     object oRatD=GetObjectByTag("wererat203");

     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     SetIsTemporaryEnemy(oPC,oSaborat);
     SetIsTemporaryEnemy(oPC,oRatB);
     SetIsTemporaryEnemy(oPC,oRatC);
     SetIsTemporaryEnemy(oPC,oRatD);
     AddJournalQuestEntry("j_machine",3,oPC);
    }

   else if (GetTag(oArea)=="sewer004")
    {
     object oAranea=GetObjectByTag("aranea101");
     object oOrcA=GetObjectByTag("orc101");
     object oOrcB=GetObjectByTag("orc102");
     object oSBoss=GetObjectByTag("sahuagin006");
     object oSgnA=GetObjectByTag("sahuagin402");
     object oSgnB=GetObjectByTag("sahuagin403");
     object oShark=GetObjectByTag("shark401");

     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NORMAL);
     SetLocalInt(oArea,"CUTDONE",TRUE);
     SetIsTemporaryEnemy(oSBoss,oAranea);
     SetIsTemporaryEnemy(oSgnA,oAranea);
     SetIsTemporaryEnemy(oSgnB,oAranea);
     SetIsTemporaryEnemy(oShark,oAranea);
     SetIsTemporaryEnemy(oOrcA,oSBoss);
     SetIsTemporaryEnemy(oOrcB,oSBoss);
     SetIsTemporaryEnemy(oPC,oAranea);
     SetIsTemporaryEnemy(oPC,oSBoss);
     SetIsTemporaryEnemy(oPC,oSgnA);
     SetIsTemporaryEnemy(oPC,oSgnB);
     SetIsTemporaryEnemy(oPC,oShark);
     SetIsTemporaryEnemy(oPC,oOrcA);
     SetIsTemporaryEnemy(oPC,oOrcB);
    }

   else if (GetTag(oArea)=="xdarkclmprt203")
    {
     object oCultistA=GetObjectByTag("cultist101");
     object oCultistB=GetObjectByTag("cultist102");
     object oCultistC=GetObjectByTag("cultist103");

     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NORMAL);
     SetIsTemporaryEnemy(oPC,oCultistA);
     SetIsTemporaryEnemy(oPC,oCultistB);
     SetIsTemporaryEnemy(oPC,oCultistC);
    }

   else if (GetTag(oArea)=="xdarkclmprt401")
    {
     AddJournalQuestEntry("j_zatlab",2,oPC);
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
    }

   else if (GetTag(oArea)=="krakeninn001")
    {
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NORMAL);
     AddJournalQuestEntry("j_tavernbard",2,oPC);
    }

   else if (GetTag(oArea)=="sewer006")
    {
     object oRatE=GetObjectByTag("specwererat102");
     object oDoorC=GetObjectByTag("dr_sewerdoor601");

     AssignCommand(oDoorC,ActionCloseDoor(oDoorC));
     SetLocked(oDoorC,TRUE);
     SetIsTemporaryEnemy(oPC,oRatE);
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     AddJournalQuestEntry("j_swrtrapB",1,oPC);
    }

   else if (GetTag(oArea)=="xmirforest016")
    {
     object oUlaz=GetObjectByTag("ulaz002");

     DestroyObject(oUlaz);
     SetLocalInt(oArea,"CUTDONE",TRUE);
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
    }

   else if (GetTag(oArea)=="galestate001")
    {
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     lJump=GetLocation(GetObjectByTag("wp_valkdock001"));
     AssignCommand(oPC,JumpToLocation(lJump));
     AddJournalQuestEntry("j_zefsword",6,oPC);
     AddJournalQuestEntry("j_calescape",1,oPC);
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
