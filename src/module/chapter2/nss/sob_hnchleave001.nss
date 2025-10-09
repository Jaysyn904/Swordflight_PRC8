void main()
{
 object oPC=GetClickingObject();
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 int nAscA=GetAssociateType(oKel);
 int nAscB=GetAssociateType(oChel);
 object oDom=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);

 if (!GetIsPC(oPC))
  return;

 if (GetIsObjectValid(oKel) && nAscA==ASSOCIATE_TYPE_HENCHMAN)
  {
   ActionStartConversation(oPC);
  }

 else if (GetIsObjectValid(oChel) && nAscB==ASSOCIATE_TYPE_HENCHMAN)
  {
   ActionStartConversation(oPC);
  }

 else if(GetIsObjectValid(oDom))
  {
   FloatingTextStringOnCreature("Taking the creature you have dominated into populated city areas could cause trouble. The creature must be released or killed before you leave.",oPC);
  }

 else
  {
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
