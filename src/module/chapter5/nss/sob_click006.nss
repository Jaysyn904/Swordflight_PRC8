void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Zarala with you before proceeding further.");

 else if (GetAssociateType(oGar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Garad with you before proceeding further.");

 else if (nTalk < 1)
  ActionStartConversation(oPC);

 else
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
