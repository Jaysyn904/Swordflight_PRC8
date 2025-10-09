void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oSpwnA=GetNearestObjectByTag("wp_swampspwn001",oPC);
 object oSpwnB=GetNearestObjectByTag("wp_swampspwn002",oPC);
 object oSpwnC=GetNearestObjectByTag("wp_swampspwn003",oPC);
 object oSpwnD=GetNearestObjectByTag("wp_swampspwn004",oPC);

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 CreateObject(OBJECT_TYPE_CREATURE,"spider002",GetLocation(oSpwnA));
 CreateObject(OBJECT_TYPE_CREATURE,"spider002",GetLocation(oSpwnB));
 CreateObject(OBJECT_TYPE_CREATURE,"spider002",GetLocation(oSpwnC));
 CreateObject(OBJECT_TYPE_CREATURE,"spider002",GetLocation(oSpwnD));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
