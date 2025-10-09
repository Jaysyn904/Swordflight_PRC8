void main()
{
 object oPC=GetPCSpeaker();
 int nDrinks=GetLocalInt(OBJECT_SELF,"DRINKS")+1;

 CreateItemOnObject("alcliq001",oPC);
 SetLocalInt(OBJECT_SELF,"DRINKS",nDrinks);
}
