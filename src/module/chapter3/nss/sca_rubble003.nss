void ActionCreate(string sCreation, location lLoc)
{
 object oCreation=CreateObject(OBJECT_TYPE_PLACEABLE, sCreation, lLoc);
}


void main()
{
 object oPC=GetPCSpeaker();
 object oRubble=GetNearestObjectByTag("pl_cabinet002");
 //location lRubble=GetLocation(oRubble);
 location lShift=GetLocation(GetNearestObjectByTag("wp_rubbleshift001"));
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=25*nTry;
 int nXP=100-nPenalty;

 GiveXPToCreature(oPC,nXP);
 FloatingTextStringOnCreature("Success! The cabinet has been moved.",oPC);
 SetPlotFlag(oRubble,FALSE);
 DestroyObject(oRubble);
 DelayCommand(0.2,ActionCreate("pl_cabinet001",lShift));
}
