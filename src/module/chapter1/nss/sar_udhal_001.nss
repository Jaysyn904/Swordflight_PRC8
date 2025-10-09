void main()
{
object oPC=GetFirstPC();
int nAlign=GetAlignmentGoodEvil(oPC);
object oArea=GetObjectByTag("ShiftingSands003");
int nUser=GetUserDefinedEventNumber();
object oGuard=GetObjectByTag("Bouncer02");
object oHood=GetObjectByTag("hoodmage001");
location lGrd=GetLocation(GetObjectByTag("WP_Bouncer02_01"));
location lHood=GetLocation(GetObjectByTag("hoodspawn001"));
int ndth=GetLocalInt(oArea,"DEATHS");
object odest1=GetWaypointByTag("halquest01");
object odest2=GetWaypointByTag("halquest02");
object odest3=GetWaypointByTag("halquest03");
object odest4=GetWaypointByTag("halquest04");
int nRnd=d4();
effect eSpawn=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

//Generate a guard to stop PC if he kills too many people on the second floor.
if (nUser==100 && ndth == 2)
 {
  AssignCommand(oPC,ClearAllActions(TRUE));
  CreateObject(OBJECT_TYPE_CREATURE,"bouncer02",lGrd);
  AssignCommand(oGuard,ActionMoveToObject(oPC,TRUE));
  AssignCommand(GetObjectByTag("bouncer02"),ActionStartConversation(oPC));
 }

//Place suspects randomly
if (nUser==101)
 {
  switch (nRnd)
  {
  case 1:
   CreateObject(OBJECT_TYPE_CREATURE,"zthief01",GetLocation(odest1));
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest2));
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest3));
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest4));
   break;

  case 2:
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest1));
   CreateObject(OBJECT_TYPE_CREATURE,"zthief01",GetLocation(odest2));
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest3));
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest4));
   break;

  case 3:
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest1));
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest2));
   CreateObject(OBJECT_TYPE_CREATURE,"zthief01",GetLocation(odest3));
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest4));
   break;

  case 4:
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest1));
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest2));
   CreateObject(OBJECT_TYPE_CREATURE,"innguest01",GetLocation(odest3));
   CreateObject(OBJECT_TYPE_CREATURE,"zthief01",GetLocation(odest4));
   break;
  }
 }

//Generate Hooded Mage to either attack or bargain with a PC who recovers the Tome.
if (nUser==102)
 {
  ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpawn,lHood);
  CreateObject(OBJECT_TYPE_CREATURE,"hoodmage001",lHood);
 }
}
