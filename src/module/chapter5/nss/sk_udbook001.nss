//Puts randomized, pickpocketable book in inventory
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 int nRndA=Random(34)+1;
 object oBook;
 string sArea=GetTag(GetArea(OBJECT_SELF));

   switch (nRndA)
    {
     case 1:
     oBook=CreateItemOnObject("vehlbook001");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 2:
     oBook=CreateItemOnObject("dracbook001");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 3:
     oBook=CreateItemOnObject("nw_it_book001");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 4:
     oBook=CreateItemOnObject("nw_it_book017");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 5:
     oBook=CreateItemOnObject("nw_it_book025");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 6:
     oBook=CreateItemOnObject("nw_it_book030");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 7:
     oBook=CreateItemOnObject("nw_it_book004");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 8:
     oBook=CreateItemOnObject("nw_it_book011");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 9:
     oBook=CreateItemOnObject("nw_it_book012");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 10:
     oBook=CreateItemOnObject("nw_it_book026");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 11:
     oBook=CreateItemOnObject("nw_it_book028");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 12:
     oBook=CreateItemOnObject("nw_it_book028");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 13:
     oBook=CreateItemOnObject("nw_it_book019");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 14:
     oBook=CreateItemOnObject("nw_it_book005");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 15:
     oBook=CreateItemOnObject("nw_it_book007");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 16:
     oBook=CreateItemOnObject("nw_it_book029");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 17:
     oBook=CreateItemOnObject("nw_it_book015");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 18:
     oBook=CreateItemOnObject("nw_it_book021");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 19:
     oBook=CreateItemOnObject("nw_it_book024");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 20:
     oBook=CreateItemOnObject("nw_it_book002");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 21:
     oBook=CreateItemOnObject("nw_it_book010");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 22:
     oBook=CreateItemOnObject("nw_it_book016");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 23:
     oBook=CreateItemOnObject("nw_it_book023");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 24:
     oBook=CreateItemOnObject("korzbook001");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 25:
     oBook=CreateItemOnObject("booknelanth001");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 26:
     oBook=CreateItemOnObject("kaphis001");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 27:
     oBook=CreateItemOnObject("kaphis002");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 28:
     oBook=CreateItemOnObject("kaphis003");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 29:
     oBook=CreateItemOnObject("kaphis004");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 30:
     oBook=CreateItemOnObject("kaphis005");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 31:
     oBook=CreateItemOnObject("kaphis006");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 32:
     oBook=CreateItemOnObject("cantripbook001");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 33:
     oBook=CreateItemOnObject("cantripbook002");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;

     case 34:
     oBook=CreateItemOnObject("monkbook002");
     SetDroppableFlag(oBook,TRUE);
     SetPickpocketableFlag(oBook,TRUE);
     break;
    }
}
