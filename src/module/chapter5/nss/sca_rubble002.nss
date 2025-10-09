void ActionCreate(string sCreation, location lLoc)
{
 object oCreation=CreateObject(OBJECT_TYPE_PLACEABLE, sCreation, lLoc);
}


void main()
{
 object oPC=GetPCSpeaker();
 object oRubble=GetNearestObjectByTag("pl_boulder101");
 location lRubble=GetLocation(oRubble);
 location lShift=GetLocation(GetNearestObjectByTag("wp_rubbleshift001"));
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=25*nTry;
 int nXP=100-nPenalty;

 GiveXPToCreature(oPC,nXP);
 FloatingTextStringOnCreature("Success! The boulder is shifted.",oPC);
 SetPlotFlag(oRubble,FALSE);
 DestroyObject(oRubble);
 DelayCommand(0.1,ActionCreate("pl_boulder002",lShift));
 DelayCommand(0.3,ActionCreate("pl_fqchest003",lRubble));
}
