void main()
{
 object oSelf=OBJECT_SELF;
 string sTag=GetTag(oSelf);
 int nDone=GetLocalInt(GetArea(oSelf),"DOORDONE");
 object oSpwnA=GetObjectByTag("wp_titandoor001");
 object oSpwnB=GetObjectByTag("wp_titandoor002");

 if (nDone==FALSE)
  {
   if (sTag=="dr_slum017")
    CreateObject(OBJECT_TYPE_CREATURE,"thugx001",GetLocation(oSpwnA));

   if (sTag=="dr_slum019")
    CreateObject(OBJECT_TYPE_CREATURE,"thugx001",GetLocation(oSpwnB));

   SetLocalInt(GetArea(oSelf),"DOORDONE",TRUE);
  }

 ExecuteScript("nw_g0_transition",oSelf);
}
