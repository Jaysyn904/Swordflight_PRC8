

void main()
{
 object oPC=GetFirstPC();
 int nLevel=GetHitDice(oPC);
 object oArea=GetArea(OBJECT_SELF);
 object oCrateA=GetObjectByTag("pl_kobcrate001");
 object oCrateB=GetObjectByTag("pl_kobcrate002");
 object oCrateC=GetObjectByTag("pl_kobcrate003");
 int nDone=GetLocalInt(oArea,"KOBBURST");

 if (nDone==FALSE)
  {
   SetLocalInt(oArea,"KOBBURST",TRUE);
   SignalEvent(oCrateA,EventUserDefined(102));

   if (nLevel > 8)
    {
     SignalEvent(oCrateB,EventUserDefined(101));
    }

   if (nLevel > 13)
    {
     SignalEvent(oCrateC,EventUserDefined(100));
    }
  }

 if (GetTag(OBJECT_SELF)=="kobold011" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_troll")==1)
  AddJournalQuestEntry("j_troll",5,oPC);

 ExecuteScript("nw_c2_default7", OBJECT_SELF);
}
