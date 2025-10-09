// This and other scripts used to respawn vampires are mostly copied, with modifications,
// from the various "q3c_" scripts used in HOTU

void CreateGas(location lLoc, location lTarget)
{
 object oGas=CreateObject(OBJECT_TYPE_CREATURE,"vmprgas001",lLoc);
 SetLocalLocation(oGas,"TARGET",lTarget);
 AssignCommand(oGas,ClearAllActions());
 AssignCommand(oGas,ActionForceMoveToLocation(lTarget, TRUE, 5.0));
 DelayCommand(5.5,DestroyObject(oGas));
}

void main()
{
 int nEvent = GetUserDefinedEventNumber();

 if (nEvent == 100) // create gaseous form for the vampires
  {
   location lCreate=GetLocalLocation(OBJECT_SELF,"GAS_LOC");
   location lTarget=GetLocalLocation(OBJECT_SELF,"GAS_TARGET");
   DelayCommand(0.5, CreateGas(lCreate, lTarget));
  }
}
