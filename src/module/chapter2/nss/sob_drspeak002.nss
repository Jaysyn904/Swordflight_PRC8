void main()
{
 object oPC=GetLastUsedBy();
 object oGun=GetObjectByTag("gunkruzelle001");
 int nAsc=GetAssociateType(oGun);

 if (nAsc==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oGun,SpeakString("That's just the cell where they were holding me prisoner. Nothing interesting there."));
  }
}
