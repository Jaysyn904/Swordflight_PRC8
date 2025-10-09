void main()
{
 object oPC=GetPCSpeaker();
 location lSelf=GetLocation(OBJECT_SELF);
 int nRnd=Random(2);

 switch (nRnd)
  {
   case 0:
   CreateObject(OBJECT_TYPE_CREATURE,"freebat001",lSelf);
   FloatingTextStringOnCreature("As you cut the webbing away, a bat flies free.",oPC);
   GiveXPToCreature(oPC,15);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF,0.5);
   break;

   case 1:
   CreateObject(OBJECT_TYPE_CREATURE,"btlfire004",lSelf);
   FloatingTextStringOnCreature("As you cut the webbing away, a hostile fire beetle bursts out.",oPC);
   GiveXPToCreature(oPC,15);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF,0.5);
   break;
  }
}
