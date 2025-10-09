void main()
{
 object oPC=GetLastUsedBy();
 object oMod=GetModule();
 int nGender=GetGender(oPC);
 location lChestA=GetLocation(GetObjectByTag("pt_start004"));
 location lChestB=GetLocation(GetObjectByTag("pt_start002"));
 location lStart=GetLocation(GetObjectByTag("wp_startcut001"));
 object oZar=GetObjectByTag("zarala001");
 int nInfluence=GetLocalInt(oMod,"ZARINFLUENCE");


 if (nGender==GENDER_FEMALE)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_yourchest001",lChestA);
   SetMapPinEnabled(GetObjectByTag("pt_start004"),1);
  }

 else
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_yourchest001",lChestB);
  }

 AdjustAlignment(oZar,ALIGNMENT_GOOD,nInfluence);
 AssignCommand(oPC,JumpToLocation(lStart));
}
