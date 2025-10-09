void main()
{
 object oPC=GetEnteringObject();
 location lSpwnA=GetLocation(GetObjectByTag("wp_gadspwn001"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_gadspwn002"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_gadspwn003"));
 location lSpwnD=GetLocation(GetObjectByTag("wp_gadspwn004"));
 location lSpwnE=GetLocation(GetObjectByTag("wp_gadspwn005"));
 location lSpwnF=GetLocation(GetObjectByTag("wp_gadspwn006"));
 location lSpwnG=GetLocation(GetObjectByTag("wp_gadspwn007"));
 location lSpwnH=GetLocation(GetObjectByTag("wp_gadspwn008"));
 location lSpwnI=GetLocation(GetObjectByTag("wp_gadspwn009"));
 location lSpwnJ=GetLocation(GetObjectByTag("wp_gadspwn010"));
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC) || nDone==TRUE)
  return;

 CreateObject(OBJECT_TYPE_CREATURE,"nalfeshnee002",lSpwnA,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"nabassu001",lSpwnB,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"hezrou001",lSpwnC,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"vrock001",lSpwnD,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"succubus001",lSpwnE,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"vrock001",lSpwnF,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"vrock001",lSpwnG,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"hezrou001",lSpwnH,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"nabassu001",lSpwnI,TRUE);

 switch (d2())
  {
   case 1:
   CreateObject(OBJECT_TYPE_CREATURE,"hezrou001",lSpwnJ,TRUE);
   break;

   case 2:
   CreateObject(OBJECT_TYPE_CREATURE,"nabassu001",lSpwnJ,TRUE);
   break;
  }

 DelayCommand(2.0,FloatingTextStringOnCreature("You enter to find the store being assailed by a group of demons!",oPC));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
