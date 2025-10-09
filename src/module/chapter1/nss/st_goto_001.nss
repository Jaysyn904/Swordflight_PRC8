void main()
{
 object oPC=GetClickingObject();

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_guard") < 4)
  {
   FloatingTextStringOnCreature("You should speak to Kadath before departing.",oPC);
  }

 else
  {
   AssignCommand(oPC,JumpToLocation(GetLocation(GetObjectByTag("banditpoint001"))));

   if (GetLocalInt(GetModule(),"ZARALA") < 1 && GetLocalInt(GetModule(),"ZARPLOT") < 4)
    {
     SetEncounterActive(TRUE,GetNearestObjectByTag("firebtlenc102",OBJECT_SELF,1));
     //SetEncounterActive(TRUE,GetNearestObjectByTag("firebtlenc002",OBJECT_SELF,2));
    }
  }
}
