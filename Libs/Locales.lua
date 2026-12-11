--=================================================================================
-- Filename: Locales.lua
-- Author: Michael Peterson
-- Date: October, 2026
--=================================================================================
local ADDON_NAME, ns = ...

ns.Locales = ns.Locales or {}
ns.Core = ns.Core or {}
local core = ns.Core

-- =====================================================================
--                      LOCALIZATION
-- =====================================================================
local Lib = setmetatable({}, { __index = function(t, k) 
	local v = tostring(k)
	rawset(t, k, v)
	return v
end })
ns.Locales.Lib = Lib
local Lib = ns.Locales.Lib

local _, localizedVersion, expansionName = core:getLibInfo()
local LOCALE = GetLocale()
if LOCALE == "enUS" then
    Lib["VERSION"]          = localizedVersion
    Lib["EXPANSION_NAME"]   = expansionName
    Lib["ADDON_LOADED_MSG"] = string.format( "%s v%s, (%s)", "WoWThreadsLib", Lib["VERSION"],Lib["EXPANSION_NAME"] )
	
    -- Thread Errors                          Thread-specific messages
	Lib["INVALID_TYPE"]				= "Uknown or unexpected data type. "
    Lib["PARAMETER_NIL"]  		    = "Function Parameter nil. "
	Lib["INVALID_OPERATION"]			= "Operation not permitted. "
    Lib["NOT_A_THREAD"]               = "Caller not a thread, but the game client, WoW.exe. "
	Lib["THREAD_HANDLE_NIL"] 		    = "Thread handle was nil. "
	Lib["THREAD_COROUTINE_NIL"]       = "Thread's coroutine is nil. "
	Lib["THREAD_HANDLE_MALFORMED"]	= "Malformed thread handle."
    Lib["THREAD_HANDLE_INVALID"]      = "Thread handle invalid."
    Lib["THREAD_NOT_COMPLETED"]       = "Thread has not yet completed. "
    Lib["THREAD_NOT_FOUND"]           = "Thread handle not found. "
    Lib["THREAD_LIB_NOT_FOUND"]       = "WoW Threads Library not found. "
    Lib["THREAD_STATE_IS_DEAD"]       = "It's dead, Jim. "
    Lib["THREAD_IS_SLEEPING"]         = "Thread sleeping and cannot proceed."
    Lib["THREAD_NOT_SLEEPING"]        = "Thread is sleeping and cannot be signaled. "
    Lib["SLEEP_TABLE_EMPTY"]          = "Sleep table is empty. "
    Lib["THREAD_EXIT_NORMAL"]         = "Thread exited normally. "
    Lib["THREAD_EXIT_ERROR"]          = "Thread exited with error. "
    Lib["THREAD_EXIT_STATUS_UNKNOWN"] = "Thread exit status unknown. "
    -- Signal failures
	Lib["SIGNAL_OUT_OF_RANGE"]	    = "Signal is out of range. "
    Lib["SIGNAL_UKNOWN"]              = "Signal does not match WoWThread's signals."
    Lib["SIGNAL_IS_NIL"]	            = "Signal is nil. "
    Lib["SIGNAL_INVALID_TYPE"]        = "Signal type is invalid. "
    Lib["SIG_NONE_PENDING"]           = "SIG_NONE_PENDING can not be used. "
end
