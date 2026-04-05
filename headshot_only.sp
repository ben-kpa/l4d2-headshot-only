#include <sourcemod>
#include <sdktools>
#include <sdkhooks>

#pragma semicolon 1
#pragma newdecls required

#define PLUGIN_VERSION "1.3.1"

#define HITGROUP_HEAD 1

ConVar g_cvEnabled;
bool g_bEnabled = true;

public Plugin myinfo =
{
    name = "Headshot Only Zombies",
    author = "Custom",
    description = "Common infected can only be killed by headshots. Tanks and special infected take normal damage.",
    version = PLUGIN_VERSION,
    url = ""
};

public void OnPluginStart()
{
    g_cvEnabled = CreateConVar("sm_headshot_only", "1", "Enable headshot-only mode for common infected (1 = On, 0 = Off)", FCVAR_NOTIFY, true, 0.0, true, 1.0);
    g_cvEnabled.AddChangeHook(OnConVarChanged);
    g_bEnabled = g_cvEnabled.BoolValue;

    RegAdminCmd("sm_headshot", Command_Toggle, ADMFLAG_ROOT, "Toggle headshot-only mode");
    RegConsoleCmd("sm_headshot_status", Command_Status, "Check if headshot-only mode is enabled");

    AutoExecConfig(true, "headshot_only");

    PrintToServer("[Headshot Only] Plugin loaded v%s", PLUGIN_VERSION);
}

public void OnMapStart()
{
    if (g_bEnabled)
    {
        CreateTimer(10.0, Timer_Announce);
    }
}

public void OnClientPostAdminCheck(int client)
{
    if (g_bEnabled && !IsFakeClient(client))
    {
        CreateTimer(8.0, Timer_AnnouncePlayer, GetClientUserId(client));
    }
}

public Action Timer_Announce(Handle timer)
{
    if (g_bEnabled)
    {
        PrintToChatAll("\x04[SERVER]\x01 Headshot-only mode is \x03ACTIVE\x01!");
        PrintToChatAll("\x04[SERVER]\x01 Common infected can only be killed by \x03HEADSHOTS\x01.");
    }
    return Plugin_Stop;
}

public Action Timer_AnnouncePlayer(Handle timer, int userid)
{
    int client = GetClientOfUserId(userid);
    if (client > 0 && IsClientInGame(client) && g_bEnabled)
    {
        PrintToChat(client, "\x04[SERVER]\x01 Headshot-only mode is \x03ACTIVE\x01!");
        PrintToChat(client, "\x04[SERVER]\x01 Common infected can only be killed by \x03HEADSHOTS\x01.");
    }
    return Plugin_Stop;
}

public void OnConVarChanged(ConVar convar, const char[] oldValue, const char[] newValue)
{
    g_bEnabled = g_cvEnabled.BoolValue;
    PrintToChatAll("\x04[Headshot Only]\x01 Mode %s", g_bEnabled ? "\x03ENABLED" : "\x05DISABLED");

    if (g_bEnabled)
    {
        PrintToChatAll("\x04[SERVER]\x01 Common infected can only be killed by \x03HEADSHOTS\x01.");
    }
}

public Action Command_Toggle(int client, int args)
{
    g_bEnabled = !g_bEnabled;
    g_cvEnabled.SetBool(g_bEnabled);

    if (client == 0)
        PrintToServer("[Headshot Only] Mode %s", g_bEnabled ? "ENABLED" : "DISABLED");
    else
        PrintToChat(client, "\x04[Headshot Only]\x01 Mode %s", g_bEnabled ? "\x03ENABLED" : "\x05DISABLED");

    return Plugin_Handled;
}

public Action Command_Status(int client, int args)
{
    if (client == 0)
        PrintToServer("[Headshot Only] Mode is currently %s", g_bEnabled ? "ENABLED" : "DISABLED");
    else
        PrintToChat(client, "\x04[Headshot Only]\x01 Mode is currently %s", g_bEnabled ? "\x03ENABLED" : "\x05DISABLED");

    return Plugin_Handled;
}

public void OnEntityCreated(int entity, const char[] classname)
{
    if (StrEqual(classname, "infected", false))
    {
        SDKHook(entity, SDKHook_TraceAttack, OnInfectedTraceAttack);
    }
}

public Action OnInfectedTraceAttack(int victim, int &attacker, int &inflictor, float &damage, int &damagetype, int &ammotype, int hitbox, int hitgroup)
{
    if (!g_bEnabled)
        return Plugin_Continue;

    if (!(damagetype & DMG_BULLET))
        return Plugin_Continue;

    if (attacker < 1 || attacker > MaxClients || !IsClientInGame(attacker))
        return Plugin_Continue;

    if (hitgroup == HITGROUP_HEAD)
    {
        damage *= 10.0;
        return Plugin_Changed;
    }

    return Plugin_Handled;
}
