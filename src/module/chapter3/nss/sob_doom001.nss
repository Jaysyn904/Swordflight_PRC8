void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_dark");
 int nUser=GetUserDefinedEventNumber();
 location lNegA=GetLocation(GetObjectByTag("wp_negcloudx1"));
 location lNegB=GetLocation(GetObjectByTag("wp_negcloudx2"));
 location lNegC=GetLocation(GetObjectByTag("wp_negcloudx3"));
 location lNegD=GetLocation(GetObjectByTag("wp_negcloudx4"));
 effect eNeg=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_EVARDS_BLACK_TENTACLES,"ss_dark005","ss_dark006","****"));
 object oDark;
 int nCount=1;
 location lSelf=GetLocation(OBJECT_SELF);
 object oDoom=GetNearestObjectByTag("doomknight103");

 if (nUser==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eNeg,lNegA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eNeg,lNegB);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eNeg,lNegC);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eNeg,lNegD);
  }

 if (nUser==101)
  {
   SetImmortal(oDoom,FALSE);
   SetLocalInt(OBJECT_SELF,"INACTIVE",TRUE);
   AssignCommand(oDoom,SpeakString("No! You have ruined everything."));
   GiveXPToCreature(oPC,nXP/2);
   AddJournalQuestEntry("j_dark",9,oPC);

   oDark=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);

   while (nCount < 61)
    {
     if (GetAreaOfEffectCreator(oDark)==OBJECT_SELF)
      {
       DestroyObject(oDark);
      }

     nCount=nCount+1;
     oDark=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);
    }
  }
}
