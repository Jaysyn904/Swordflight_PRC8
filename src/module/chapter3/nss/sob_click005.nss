void main()
{
 object oPC=GetClickingObject();
 object oJalk=GetObjectByTag("jalkesi001");
 int nAsc=GetAssociateType(oJalk);

 if (nAsc == ASSOCIATE_TYPE_HENCHMAN)
  ActionStartConversation(oPC);

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
