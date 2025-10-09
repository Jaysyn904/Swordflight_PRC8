void main()
{
 object oEnter=GetEnteringObject();
 //object oZar=GetObjectByTag("zarala001");
 object oZar=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oEnter,1);

if (GetIsPC(oEnter) && !GetIsPossessedFamiliar(oEnter)
    && GetLocalInt(OBJECT_SELF,"ONCEDONE")==FALSE
    && GetIsObjectValid(oZar))
  {
   AddJournalQuestEntry("j_ruins",5,oEnter);
   GiveXPToCreature(oEnter,50);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   AssignCommand(oZar,SpeakString("Good. It seems we took the right portal. I hope we can get out of here soon."));
  }
}
