void main()
{
 object oPC=GetLastUsedBy();
 object oJump=GetObjectByTag("DST_sewergrate01");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sewer1");
 object oDoor=GetObjectByTag("sewerdoor001");

 if (nJournal < 1)
  {
   SpeakOneLinerConversation();
  }

 else if (GetIsInCombat(oPC))
  {
   FloatingTextStringOnCreature("You should resolve any combat before leaving the area.",oPC);
  }

 //alternatively paste "x0_o2_use_tdoor" script here
 //already a modified version of that here

 else if (!GetIsOpen(OBJECT_SELF))
   {
    // play animation of user opening it
    AssignCommand(oPC, ActionPlayAnimation(ANIMATION_LOOPING_GET_LOW));
    DelayCommand(1.0, ActionPlayAnimation(ANIMATION_PLACEABLE_OPEN));
   }

 else
  {
   AssignCommand(oPC,JumpToObject(oJump));
   ActionPlayAnimation(ANIMATION_PLACEABLE_CLOSE);

   if (!GetIsOpen(oDoor))
    {
     AssignCommand(oDoor,ActionOpenDoor(oDoor));
    }
  }
}
