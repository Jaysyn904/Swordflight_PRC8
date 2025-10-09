void main()
{
 object oPC=GetFirstPC();
 location lPC=GetLocation(oPC);
 int nLevel=GetHitDice(oPC)/2;
 int nSpawn;

 for (nSpawn=1; nSpawn <= nLevel; nSpawn++)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"eeslime001",lPC);
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
