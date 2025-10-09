void main()
{
 object oPC=GetClickingObject();
 object oHran=GetObjectByTag("hrangarak001");
 object oGun=GetObjectByTag("gunkruzelle001");
 int nAscA=GetAssociateType(oHran);
 int nAscB=GetAssociateType(oGun);

 if (!GetIsPC(oPC))
  return;

 if (GetIsObjectValid(oHran) && nAscA==ASSOCIATE_TYPE_HENCHMAN)
  {
   ActionStartConversation(oPC);
  }

 else if (GetIsObjectValid(oGun) && nAscB==ASSOCIATE_TYPE_HENCHMAN)
  {
   ActionStartConversation(oPC);
  }

 else
  {
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
