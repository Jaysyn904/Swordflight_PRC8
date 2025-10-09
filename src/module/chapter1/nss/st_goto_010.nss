void main()
{
 object oPC=GetClickingObject();
 object oPin=GetObjectByTag("carpoint004");

 AssignCommand(oPC,JumpToLocation(GetLocation(GetObjectByTag("carpoint004"))));

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE") == FALSE)
  {
   SetMapPinEnabled(oPin,1);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
