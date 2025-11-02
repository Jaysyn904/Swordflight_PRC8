void main()
{
 object oPC=GetLastUsedBy();
 object oChair=OBJECT_SELF;
 object oZar=GetObjectByTag("zarala001");
 object oSchnel=GetObjectByTag("schnella001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsObjectValid(GetSittingCreature(oChair)) && GetIsPC(oPC))
  {
   AssignCommand(oPC,ActionSit(oChair));

   if (nDone==FALSE)
    {
     SpeakString("The couch proves to be quite comfortable, more so than any other furniture you have found in the Underdark.");
     GiveXPToCreature(oPC,5);
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

     if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
      {
       DelayCommand(1.5,AssignCommand(oZar,SpeakString("Lounging around like that is not something one expects to do in an Underdark cave.")));
      }

     if (GetAssociateType(oSchnel)==ASSOCIATE_TYPE_HENCHMAN)
      {
       DelayCommand(1.5,AssignCommand(oSchnel,SpeakString("I am not sure this is a very productive use of our time.")));
      }
    }

   else
    {
     SpeakString("You take a few moments to relax on this comfortable couch.");
    }
  }
}
