void main()
{
 object oPC=GetLastUsedBy();
 location lStart=GetLocation(GetObjectByTag("wp_start001"));
 /*object oMod=GetModule();
 int nGender=GetGender(oPC);
 location lChestA=GetLocation(GetObjectByTag("pt_start004"));
 location lStartA=GetLocation(GetObjectByTag("pt_start003"));
 location lChestB=GetLocation(GetObjectByTag("pt_start002"));
 location lStartB=GetLocation(GetObjectByTag("pt_start001"));
 object oZar=GetObjectByTag("zarala001");
 int nInfluence=GetLocalInt(oMod,"ZARINFLUENCE");


 if (nGender==GENDER_FEMALE)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_yourchest001",lChestA);
   SetMapPinEnabled(GetObjectByTag("pt_start004"),1);
   AssignCommand(oPC,JumpToLocation(lStartA));
  }

 else
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_yourchest001",lChestB);
   AssignCommand(oPC,JumpToLocation(lStartB));
  }

 AddJournalQuestEntry("j_story",2,oPC);
 AdjustAlignment(oZar,ALIGNMENT_GOOD,nInfluence);*/

 AssignCommand(oPC,JumpToLocation(lStart));
}
