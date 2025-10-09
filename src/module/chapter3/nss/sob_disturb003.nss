void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nXP=GetJournalQuestExperience("j_mausorb");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oZar=GetObjectByTag("zarala001");

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="mausorb001" && nDone==FALSE)
 {
  AddJournalQuestEntry("j_mausorb",2,oPC);
  GiveXPToCreature(oPC,nXP/2);
  SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  SpeakString("The pedestal breaks apart when you remove the orb!");
  DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),OBJECT_SELF));

  if (!GetIsDead(oZar) && GetDistanceBetween(oPC,oZar) < 20.0)
   {
    AssignCommand(oZar,SpeakString("I can sense the magical energies emanating from that orb. Something about them is rather disturbing. The sooner you bring it to that paladin and get rid of it, the better."));
   }
 }
}
