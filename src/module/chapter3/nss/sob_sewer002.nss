void main()
{
 object oPC=GetLastUsedBy();
 object oExamine=OBJECT_SELF;
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zemquin");
 location lSelf=GetLocation(OBJECT_SELF);
 effect eAOE;
 object oFog;
 int nCount=1;
 int nXP=GetJournalQuestExperience("j_zemquin");

 if (nQuest < 1 || GetLocalInt(OBJECT_SELF,"FIX") > 0)
  AssignCommand(oPC,ActionExamine(oExamine));

 else
  {
   eAOE=GetFirstEffect(oPC);

   while (GetIsEffectValid(eAOE))
    {
     if (GetEffectCreator(eAOE)==OBJECT_SELF)
      {
       RemoveEffect(oPC,eAOE);
      }

     eAOE=GetNextEffect(oPC);
    }

  oFog=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);

   while (nCount < 51)
    {
     if (GetAreaOfEffectCreator(oFog)==OBJECT_SELF)
      {
       DestroyObject(oFog);
       SpeakString("The toxic cloud dissipates as you turn off the machine.");
      }

     nCount=nCount+1;
     oFog=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);
    }

   GiveXPToCreature(oPC,nXP/6);
   SetLocalInt(OBJECT_SELF,"FIX",1);
  }
}
