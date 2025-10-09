void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nAsc=GetAssociateType(oPC);
 //object oZar=GetObjectByTag("zarala001");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="fairquest001" && nDone==FALSE)
  {
    SendMessageToPC(oPC,"You have recovered one of Rift Raphen's cards.");
    GiveXPToCreature(oPC,10);
    SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

    /*if (!GetIsDead(oZar) && GetDistanceBetween(oPC,oZar) < 20.0)
     {
      AssignCommand(oZar,SpeakString("I can sense the magical energies emanating from that orb. It's very powerful, but I don't see any indication of how it is meant to be used."));
     }*/
}
