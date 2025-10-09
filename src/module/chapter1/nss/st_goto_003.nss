void main()
{
 object oPC=GetClickingObject();

 AssignCommand(oPC,JumpToLocation(GetLocation(GetObjectByTag("banditpoint003"))));

 if (GetLocalInt(GetModule(),"ZARALA") < 1 && GetLocalInt(GetModule(),"ZARPLOT") < 4)
  {
   SetEncounterActive(TRUE,GetNearestObjectByTag("firebtlenc002",OBJECT_SELF,1));
   //SetEncounterActive(TRUE,GetNearestObjectByTag("firebtlenc002",OBJECT_SELF,2));
  }
}
