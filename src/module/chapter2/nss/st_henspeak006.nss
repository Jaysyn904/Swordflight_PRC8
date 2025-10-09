void main()
{
 object oPC=GetEnteringObject();
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oZag=GetObjectByTag("zagash001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");


 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (GetIsObjectValid(oZag) && !GetIsDead(oZag) && GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oZag,SpeakString("I recognize the magical apparatus and energies in this chamber: they can be used to create a portal. No doubt this is how the aranea expect to escape my vengeance, but I shall follow after them...as soon as you have done the menial work of activating the portal for me."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oTalu) && !GetIsDead(oTalu) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oTalu,SpeakString("I recognize the magical apparatus and energies in this chamber: they can be used to create a portal. The aranea and their allies can effect an escape through it if we do not find a way to follow."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oSnaj) && !GetIsDead(oSnaj) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oSnaj,SpeakString("*Growl* Stuff here be used to make a portal I think. Aranea escape through it if we do not find a way to follow. *Snarl*"));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oKel,SpeakString("I believe a portal could be opened here, a means through which the aranea could escape if we do not find a way to follow."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oChel,SpeakString("Think a portal could be opened here. The aranea no doubt expect to escape through it. Let's find a way to open it and follow them."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oBar) && !GetIsDead(oBar) && GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oBar,SpeakString("I'd guess a portal was meant to be opened here. Look's like we need to find a way to open it so we can follow any escaping aranea and finish this job."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
