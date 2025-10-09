void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oZag=GetObjectByTag("zagash001");

 if (nQuest < 4)
  SpeakString("You should make sure you have done everything necessary here before going elsewhere.");

 else if (GetIsObjectValid(oBar) && !GetIsDead(oBar) && GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oPC,ClearAllActions(TRUE));
   ActionStartConversation(oPC);
  }

 else if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oPC,ClearAllActions(TRUE));
   ActionStartConversation(oPC);
  }

 else if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oPC,ClearAllActions(TRUE));
   ActionStartConversation(oPC);
  }

 else if (GetIsObjectValid(oTalu) && !GetIsDead(oTalu) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oPC,ClearAllActions(TRUE));
   ActionStartConversation(oPC);
  }

 else if (GetIsObjectValid(oSnaj) && !GetIsDead(oSnaj) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oPC,ClearAllActions(TRUE));
   ActionStartConversation(oPC);
  }

 else if (GetIsObjectValid(oZag) && !GetIsDead(oZag) && GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oPC,ClearAllActions(TRUE));
   ActionStartConversation(oPC);
  }

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
