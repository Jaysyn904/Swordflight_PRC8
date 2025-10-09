void main()
{
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE");
 int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE");
 string sUpgrade;
 string sAmmo;

 if (nUpgrade > 6)
  sUpgrade=IntToString(6);
 else
  sUpgrade=IntToString(nUpgrade);

 if (nAmmo > 7)
  sAmmo=IntToString(7);
 else
  sAmmo=IntToString(nAmmo);

 SetCustomToken(403,sUpgrade);
 SetCustomToken(404,sAmmo);
}
