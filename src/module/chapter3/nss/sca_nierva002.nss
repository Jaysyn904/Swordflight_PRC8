#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 object oNoteA=GetObjectByTag("wp_nierva001");
 object oNoteB=GetObjectByTag("wp_nierva002");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dark");
 int nTalk=GetLocalInt(oSelf,"PCTALK");
 object oBed=GetNearestObjectByTag("pl_nierva001");

 if (nQuest==5 && nTalk==2)
  {
   SetPortraitResRef(OBJECT_SELF,"po_nathyrra_");
   SetLocalInt(oBed,"PCTALK",1);
   SetMapPinEnabled(oNoteA,1);
   SetMapPinEnabled(oNoteB,1);
   SetPlotFlag(oSelf,FALSE);
   SetImmortal(oSelf,FALSE);
   HireHench(oPC);
   SetLocalInt(oSelf,"PCTALK",4);
   DelayCommand(1.25,ExecuteScript("sca_henchset001",OBJECT_SELF));
   //DelayCommand(0.75,ForceRest(OBJECT_SELF));
  }
}
