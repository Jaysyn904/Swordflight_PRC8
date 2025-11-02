void main()
{
 //object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nCount=GetLocalInt(OBJECT_SELF,"ORBCOUNT");
 effect eVis=EffectVisualEffect(VFX_FNF_STRIKE_HOLY);

 if (nDist==INVENTORY_DISTURB_TYPE_ADDED)
  {
   if (sTag=="xerxorb001")
    {
     DestroyObject(oItem);
     SetLocalInt(OBJECT_SELF,"ORBCOUNT",nCount+1);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
     SpeakString("When Xerxkatun's orb is placed on this pedestal, it disappears in a flash of light. The lights around the pedestal appear to have become a bit brighter, indicating that the orb has perhaps powered it up in some way. You might try adding addtional orbs, if you have them, or operating the nearby lever to see if it now produces any effect.");
    }

   else
    SpeakString("Placing this object on the pedestal has no effect.");
  }
}
