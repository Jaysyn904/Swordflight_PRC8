void main()
{
 object oPC=GetClickingObject();
 object oJump=GetObjectByTag("DST_sewergrate02");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sewer1");
 object oDoor=GetObjectByTag("sewerdoor002");

 if (nJournal < 1)
  {
   AssignCommand(oPC,SpeakString("This grate covers a passage to the sewers. You can't see any very compelling reason to go there at the moment."));
  }

 else if (GetIsInCombat(oPC))
  {
   FloatingTextStringOnCreature("You should resolve any combat before leaving the area.",oPC);
  }

 else
  {
   AssignCommand(oPC,JumpToObject(oJump));

   if (!GetIsOpen(oDoor))
    {
     AssignCommand(oDoor,ActionOpenDoor(oDoor));
    }
  }
}
