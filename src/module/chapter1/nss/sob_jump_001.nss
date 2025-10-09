void main()
{
 object oPC=GetClickingObject();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins");
 object oJump=GetObjectByTag("ruindoormark002");
 int nRuin=GetLocalInt(GetModule(),"RUINENTER");

 if (nJournal < 1)
  {
   ActionSpeakString("You should speak to Kadath before entering the ruins.");
  }

 else if (nRuin >= 1 && !IsInConversation(OBJECT_SELF))
  {
   ActionStartConversation(oPC);
  }

 else
  {
   AssignCommand(oPC,JumpToObject(oJump));
  }
}
