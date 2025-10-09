void main()
{
 object oPC=GetClickingObject();
 object oDom=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);

 if (!GetIsPC(oPC))
  return;

 /*string sDom=GetStringLeft(GetTag(oDom),5);
 if (GetIsObjectValid(oDom) && sDom=="shark")
  {
   FloatingTextStringOnCreature("You cannot take a shark out of the water. You must release this dominated creature before leaving.",oPC);
  } else*/

 if(GetIsObjectValid(oDom))
  {
   FloatingTextStringOnCreature("Taking the creature you have dominated into populated city areas could cause trouble. The creature must be released or killed before you leave.",oPC);
  }

 else if (GetIsPC(oPC))
  {
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
