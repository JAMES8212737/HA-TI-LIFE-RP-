

#include <a_samp>

#define NON_SEVE "HAITI LIFE RP"
#define VÈT 0x33CC33FF
#define BLAN 0xFFFFFFFF
#define WOUJ 0xFF3333FF
#define JÒN 0xFFFF00FF

main()
{
    print("================================");
    print("       HAITI LIFE RP");
    print("       BYENVENI NAN AYITI");
    print("================================");
}

public OnGameModeInit()
{
    SetGameModeText("Lavi Ayisyen");
    ShowPlayerMarkers(1);
    ShowNameTags(1);
    SetWorldTime(12);
    SetWeather(10);

    AddPlayerClass(
        0,
        1481.0, -1740.0, 13.5, 90.0,
        0, 0, 0, 0, 0, 0
    );

    print("Vil la chaje ak siksè!");

    return 1;
}

public OnPlayerConnect(playerid)
{
    SendClientMessage(playerid, VÈT,
        "Byenveni nan HAITI LIFE RP!");

    SendClientMessage(playerid, BLAN,
        "Ou antre nan yon vil kote ou ka viv lavi pa ou.");

    SendClientMessage(playerid, JÒN,
        "Ekri /ede pou wè kòmand jwèt yo.");

    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerPos(playerid, 1481.0, -1740.0, 13.5);
    SetPlayerFacingAngle(playerid, 90.0);
    SetPlayerHealth(playerid, 100.0);
    ResetPlayerMoney(playerid);

    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if(strcmp(cmdtext, "/ede", true) == 0)
    {
        SendClientMessage(playerid, VÈT,
            "========== KÒMAND JWÈT ==========");

        SendClientMessage(playerid, BLAN,
            "/ede - Wè lis kòmand yo");

        SendClientMessage(playerid, BLAN,
            "/enfòmasyon - Enfòmasyon sou vil la");

        SendClientMessage(playerid, BLAN,
            "/lajan - Gade lajan ou");

        SendClientMessage(playerid, BLAN,
            "/sante - Gade sante ou");

        return 1;
    }

    if(strcmp(cmdtext, "/enfòmasyon", true) == 0)
    {
        SendClientMessage(playerid, VÈT,
            "HAITI LIFE RP se yon vil ayisyen Roleplay.");

        SendClientMessage(playerid, BLAN,
            "Viv lavi ou, travay, bati biznis ou.");

        return 1;
    }

    if(strcmp(cmdtext, "/lajan", true) == 0)
    {
        new mesaj[80];

        format(mesaj, sizeof(mesaj),
            "Ou genyen $%d nan pòch ou.",
            GetPlayerMoney(playerid));

        SendClientMessage(playerid, VÈT, mesaj);

        return 1;
    }

    if(strcmp(cmdtext, "/sante", true) == 0)
    {
        new Float:sante;
        new mesaj[80];

        GetPlayerHealth(playerid, sante);

        format(mesaj, sizeof(mesaj),
            "Sante ou se %.1f pousan.",
            sante);

        SendClientMessage(playerid, VÈT, mesaj);

        return 1;
    }

    return 0;
}
