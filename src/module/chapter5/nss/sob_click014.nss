void main()
{
 object oPC=GetClickingObject();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");
 object oChel=GetObjectByTag("chelys001");
 object oKorz=GetObjectByTag("korzob001");
 object oBfoot=GetObjectByTag("broadfoot002");
 int nHench=GetLocalInt(GetModule(),"HENCHMAN3");

 if (GetIsInCombat(oPC))
  SpeakString("You need to resolve combat here before departing.");

 else if (fQuest < 2.6)
  SpeakString("There are some people you should talk to before moving on.");

 else if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when you depart.");

 else if (GetAssociateType(oGar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Garad with you before proceeding further.");

 else if (nHench==1 && GetAssociateType(oChel) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Chelys with you before proceeding further.");

 else if (nHench==2 && GetAssociateType(oKorz) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Korzob with you before proceeding further.");

 else if (nHench==3 && GetAssociateType(oBfoot) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Brena with you before proceeding further.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
