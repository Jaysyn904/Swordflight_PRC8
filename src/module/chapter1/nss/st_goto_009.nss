void main()
{
 object oPC=GetClickingObject();

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins") < 3)
  {
   FloatingTextStringOnCreature("The trail heads deeper into the desert, but there is no reason why you should.",oPC);
  }

 else
  {
   AssignCommand(oPC,JumpToLocation(GetLocation(GetObjectByTag("carpoint005"))));
  }
}
