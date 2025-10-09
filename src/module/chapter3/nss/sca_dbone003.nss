void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetObjectByTag("ar_dhalla001");
 object oBoneA=GetItemPossessedBy(oPC,"dwarfbone101");
 object oBoneB=GetItemPossessedBy(oPC,"dwarfbone102");
 object oBoneC=GetItemPossessedBy(oPC,"dwarfbone103");
 object oBoneD=GetItemPossessedBy(oPC,"dwarfbone104");
 object oBoneE=GetItemPossessedBy(oPC,"dwarfbone105");
 object oBoneF=GetItemPossessedBy(oPC,"dwarfbone106");
 object oBoneG=GetItemPossessedBy(oPC,"dwarfbone107");
 object oBoneH=GetItemPossessedBy(oPC,"dwarfbone108");
 object oGhostA=GetObjectByTag("dwarfghost101");
 object oGhostB=GetObjectByTag("dwarfghost102");
 object oGhostC=GetObjectByTag("dwarfghost103");
 object oGhostD=GetObjectByTag("dwarfghost104");
 object oGhostE=GetObjectByTag("dwarfghost105");
 object oGhostF=GetObjectByTag("dwarfghost106");
 object oGhostG=GetObjectByTag("dwarfghost107");
 object oGhostH=GetObjectByTag("dwarfghost108");
 int nCount=GetLocalInt(oArea,"BONECOUNT")+1;
 int nXP=GetJournalQuestExperience("j_dghost");
 object oZar=GetNearestObjectByTag("zarala001");
 int nAsc=GetAssociateType(oZar);

 if (GetIsObjectValid(oBoneA))
  {
   DestroyObject(oBoneA);
   GiveXPToCreature(oPC,nXP/8);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(oArea,"DGHOST101",2);

   if (GetIsObjectValid(oGhostA))
    DestroyObject(oGhostA);

   if (nCount==8)
    {
     AddJournalQuestEntry("j_dghost",2,oPC);
     GiveXPToCreature(oPC,nXP);

     if (!GetIsDead(oZar) && nAsc==ASSOCIATE_TYPE_HENCHMAN)
      AssignCommand(oZar,SpeakString("And so these noble dwarves are finally laid to rest. I think this will make a good song."));
    }

   SetLocalInt(oArea,"BONECOUNT",nCount);
  }

 else if (GetIsObjectValid(oBoneB))
  {
   DestroyObject(oBoneB);
   GiveXPToCreature(oPC,nXP/8);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(oArea,"DGHOST102",2);

   if (GetIsObjectValid(oGhostB))
    DestroyObject(oGhostB);

   if (nCount==8)
    {
     AddJournalQuestEntry("j_dghost",2,oPC);
     GiveXPToCreature(oPC,nXP);

     if (!GetIsDead(oZar) && nAsc==ASSOCIATE_TYPE_HENCHMAN)
      AssignCommand(oZar,SpeakString("And so these noble dwarves are finally laid to rest. I think this will make a good song."));
    }

   SetLocalInt(oArea,"BONECOUNT",nCount);
  }

 else if (GetIsObjectValid(oBoneC))
  {
   DestroyObject(oBoneC);
   GiveXPToCreature(oPC,nXP/8);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(oArea,"DGHOST103",2);

   if (GetIsObjectValid(oGhostC))
    DestroyObject(oGhostC);

   if (nCount==8)
    {
     AddJournalQuestEntry("j_dghost",2,oPC);
     GiveXPToCreature(oPC,nXP);

     if (!GetIsDead(oZar) && nAsc==ASSOCIATE_TYPE_HENCHMAN)
      AssignCommand(oZar,SpeakString("And so these noble dwarves are finally laid to rest. I think this will make a good song."));
    }

   SetLocalInt(oArea,"BONECOUNT",nCount);
  }

 else if (GetIsObjectValid(oBoneD))
  {
   DestroyObject(oBoneD);
   GiveXPToCreature(oPC,nXP/8);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(oArea,"DGHOST104",2);

   if (GetIsObjectValid(oGhostD))
    DestroyObject(oGhostD);

   if (nCount==8)
    {
     AddJournalQuestEntry("j_dghost",2,oPC);
     GiveXPToCreature(oPC,nXP);

     if (!GetIsDead(oZar) && nAsc==ASSOCIATE_TYPE_HENCHMAN)
      AssignCommand(oZar,SpeakString("And so these noble dwarves are finally laid to rest. I think this will make a good song."));
    }

   SetLocalInt(oArea,"BONECOUNT",nCount);
  }

 else if (GetIsObjectValid(oBoneE))
  {
   DestroyObject(oBoneE);
   GiveXPToCreature(oPC,nXP/8);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(oArea,"DGHOST105",2);

   if (GetIsObjectValid(oGhostE))
    DestroyObject(oGhostE);

   if (nCount==8)
    {
     AddJournalQuestEntry("j_dghost",2,oPC);
     GiveXPToCreature(oPC,nXP);

     if (!GetIsDead(oZar) && nAsc==ASSOCIATE_TYPE_HENCHMAN)
      AssignCommand(oZar,SpeakString("And so these noble dwarves are finally laid to rest. I think this will make a good song."));
    }

   SetLocalInt(oArea,"BONECOUNT",nCount);
  }

 else if (GetIsObjectValid(oBoneF))
  {
   DestroyObject(oBoneF);
   GiveXPToCreature(oPC,nXP/8);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(oArea,"DGHOST106",2);

   if (GetIsObjectValid(oGhostF))
    DestroyObject(oGhostF);

   if (nCount==8)
    {
     AddJournalQuestEntry("j_dghost",2,oPC);
     GiveXPToCreature(oPC,nXP);

     if (!GetIsDead(oZar) && nAsc==ASSOCIATE_TYPE_HENCHMAN)
      AssignCommand(oZar,SpeakString("And so these noble dwarves are finally laid to rest. I think this will make a good song."));
    }

   SetLocalInt(oArea,"BONECOUNT",nCount);
  }

 else if (GetIsObjectValid(oBoneG))
  {
   DestroyObject(oBoneG);
   GiveXPToCreature(oPC,nXP/8);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(oArea,"DGHOST107",2);

   if (GetIsObjectValid(oGhostG))
    DestroyObject(oGhostG);

   if (nCount==8)
    {
     AddJournalQuestEntry("j_dghost",2,oPC);
     GiveXPToCreature(oPC,nXP);

     if (!GetIsDead(oZar) && nAsc==ASSOCIATE_TYPE_HENCHMAN)
      AssignCommand(oZar,SpeakString("And so these noble dwarves are finally laid to rest. I think this will make a good song."));
    }

   SetLocalInt(oArea,"BONECOUNT",nCount);
  }

 else if (GetIsObjectValid(oBoneH))
  {
   DestroyObject(oBoneH);
   GiveXPToCreature(oPC,nXP/8);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(oArea,"DGHOST108",2);

   if (GetIsObjectValid(oGhostH))
    DestroyObject(oGhostH);

   if (nCount==8)
    {
     AddJournalQuestEntry("j_dghost",2,oPC);
     GiveXPToCreature(oPC,nXP);

     if (!GetIsDead(oZar) && nAsc==ASSOCIATE_TYPE_HENCHMAN)
      AssignCommand(oZar,SpeakString("And so these noble dwarves are finally laid to rest. I think this will make a good song."));
    }

   SetLocalInt(oArea,"BONECOUNT",nCount);
  }

 else
  {
   ActionPauseConversation();
   SpeakString("You need a set of bones");
  }
}
