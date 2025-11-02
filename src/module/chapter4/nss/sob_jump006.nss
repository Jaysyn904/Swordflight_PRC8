#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lDest=GetLocation(GetObjectByTag(sTag));
 location lAlt=GetLocation(GetObjectByTag("wp_illusion001"));
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oZar=GetObjectByTag("zarala001");
 int nAsc=GetAssociateType(oZar);
 object oMod=GetModule();
 int nZar=GetLocalInt(oMod,"ZARALA");

 if (!GetIsPC(oPC))
  return;

 if (nZar==TRUE && nAsc != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Zarala with you before proceeding.");

 else if (nDone==FALSE)
  {
   FullJump(oPC,lAlt);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   AddJournalQuestEntry("j_illusion",1,oPC);
  }

 else
  FullJump(oPC,lDest);
}
