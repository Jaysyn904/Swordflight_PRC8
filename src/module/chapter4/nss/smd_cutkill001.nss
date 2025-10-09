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
 string sArea=GetTag(oArea);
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

   /*if (GetTag(oArea)=="ar_zektower001")
    {
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     ExecuteScript("s_cutscene001",oArea);
    }

   else if (GetTag(oArea)=="ar_zektower002")
    {
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NONE);
     ExecuteScript("s_cutscene002",oArea);
    }*/

   if (sArea=="ar_dryad001")
    {
     object oTalA=GetObjectByTag("cultist101");
     object oTalB=GetObjectByTag("cultist102");
     object oTalC=GetObjectByTag("cultist103");


     if (GetIsObjectValid(oTalA) && !GetIsDead(oTalA))
      ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oTalA);

     if (GetIsObjectValid(oTalB) && !GetIsDead(oTalB))
      ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oTalB);

     if (GetIsObjectValid(oTalC) && !GetIsDead(oTalC))
      ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oTalC);

     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NORMAL);
     ExecuteScript("s_cutscene002",oArea);
    }

   else if (sArea=="ar_sharpwood009")
    {
     CutDisableCutscene(nCutNum,0.0,0.0,RESTORE_TYPE_NORMAL);
     ExecuteScript("s_cutscene003",oArea);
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
