void main()
{
 object oEnter=GetEnteringObject();
 //object oZar=GetObjectByTag("zarala001");
 /*object oZar=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oEnter,1);

 if (GetIsPC(oEnter) && !GetIsPossessedFamiliar(oEnter)
    && GetLocalInt(OBJECT_SELF,"ONCEDONE")==FALSE
    && GetIsObjectValid(oZar))*/

 if (GetTag(oEnter)=="zarala001"  && GetLocalInt(OBJECT_SELF,"ONCEDONE")==FALSE)
  {
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   AssignCommand(oEnter,SpeakString("This looks like it was once a wizard's laboratory. There's probably some interesting stuff here."));
  }
}
