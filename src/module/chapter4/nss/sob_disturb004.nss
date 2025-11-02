void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nAsc=GetAssociateType(oPC);
 object oZar=GetObjectByTag("zarala001");
 int nXP=GetJournalQuestExperience("j_trapabyss");


 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="abysskey001" && nDone==FALSE)
  {
   AddJournalQuestEntry("j_trapabyss",2,oPC);
   SendMessageToPC(oPC,"You have found an apparently important key.");
   GiveXPToCreature(oPC,nXP/2);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

  if (!GetIsDead(oZar) && GetDistanceBetween(oPC,oZar) < 20.0)
    {
     AssignCommand(oZar,SpeakString("That key has magical properties to bring down wards, as well as being able to open a lock. Let's hope it's what we need to get out of here."));
    }
   }
}
