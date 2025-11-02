void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nAsc=GetAssociateType(oPC);
 object oZar=GetObjectByTag("zarala001");
 int nXP=GetJournalQuestExperience("j_portalb");
 int nAlign=GetAlignmentGoodEvil(oZar);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="goldbox001" && nDone==FALSE)
  {
   AddJournalQuestEntry("j_portalb",2,oPC);
   SendMessageToPC(oPC,"You have recovered the golden urn.");
   GiveXPToCreature(oPC,nXP/2);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (!GetIsDead(oZar) && GetDistanceBetween(oPC,oZar) < 20.0 && nAlign==ALIGNMENT_EVIL)
    {
     AssignCommand(oZar,SpeakString("I can sense the magical energies emanating from that urn, but I can't see anyway to use them or open it. Perhaps there's nothing better to be done with it than return it to that gray guy for his reward."));
    }

   else if (!GetIsDead(oZar) && GetDistanceBetween(oPC,oZar) < 20.0)
    {
     AssignCommand(oZar,SpeakString("I can sense the magical energies emanating from that urn, but I don't understand what they could represent, or how it could be opened."));
    }
   }
}
