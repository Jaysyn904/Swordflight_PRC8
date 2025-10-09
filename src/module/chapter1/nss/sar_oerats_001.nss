void main()
{
 object oEnter=GetEnteringObject();
 object odest1=GetWaypointByTag("WPDRAT01");
 object odest2=GetWaypointByTag("WPDRAT02");
 object oWagu=GetObjectByTag("wagu01");
 object oPoint=GetObjectByTag("wagupt001");
 location lWagu=GetLocation(oPoint);
 int nRat=GetLocalInt(GetModule(),"RATPLOT");
 int nRnd=d2();

 if (GetIsPC(oEnter) && nRat < 1)
  {
   switch (nRnd)
    {
     case 1:
     CreateObject(OBJECT_TYPE_CREATURE,"drat001",GetLocation(odest1));
     break;

     case 2:
     CreateObject(OBJECT_TYPE_CREATURE,"drat001",GetLocation(odest2));
     break;
    }

   SetLocalInt(GetModule(),"RATPLOT",1);
  }

 //Debugging-occasionally Wagu does not seem to be spawned properly
 //This should make sure he eventually appears
 else if (GetIsPC(oEnter) && nRat > 1 && nRat < 4)
  {
   //Hopefully make sure we don't somehow make two of him
   if (GetIsObjectValid(oWagu))
    {
     AssignCommand(oWagu,JumpToLocation(lWagu));
    }

   else
    {
     CreateObject(OBJECT_TYPE_CREATURE,"wagu01",lWagu);
    }
  }
}
