void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 effect eVis=EffectVisualEffect(VFX_IMP_DEATH_L);
 object oStake=GetItemPossessedBy(oPC,"woodstake001");
 int nCountA=GetLocalInt(OBJECT_SELF,"DEATHCOUNT");
 int nPenalty=50*nCountA;
 int nXP=250-nPenalty;
 int nCountB=GetLocalInt(oArea,"VCOUNT");
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);

 if (nXP < -100)
  nXP=-100;

 if (!GetIsObjectValid(oStake))
  {
   ActionPauseConversation();
   SpeakString("You seem to have misplaced your stake.");
  }

 else
  {
   SetLocalInt(OBJECT_SELF,"HAS_VAMPIRE",0);
   SetLocalInt(oArea,"VCOUNT",nCountB+1);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
   DestroyObject(oStake);

   if (nXP < 0)
    SetXP(oPC,(GetXP(oPC)-nXP));

   else
    GiveXPToCreature(oPC,nXP);

   if (sID=="101")
    {
     CreateItemOnObject("emarchkey003",oPC);
    }
  }
}
