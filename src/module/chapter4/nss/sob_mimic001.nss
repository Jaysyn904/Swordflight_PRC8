//Causes chest to transform into a mimic when opened
void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc, TRUE);
}

void main()
{
 int nUser=GetUserDefinedEventNumber();
 location lSelf=GetLocation(OBJECT_SELF);

 if (nUser==100)
  {
   DelayCommand(0.1,ActionCreate("mimic001",lSelf));
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF,0.3);
  }
}
