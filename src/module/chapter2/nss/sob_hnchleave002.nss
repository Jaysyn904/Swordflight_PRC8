void main()
{
 object oPC=GetClickingObject();
 object oBar=GetObjectByTag("barghun001");
 int nAsc=GetAssociateType(oBar);
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_barghun");

 if (!GetIsPC(oPC))
  return;

 if (GetIsObjectValid(oBar) && nAsc==ASSOCIATE_TYPE_HENCHMAN && nJournal < 5)
  {
   ActionStartConversation(oPC,"c_barghun003");
  }

 else
  {
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
