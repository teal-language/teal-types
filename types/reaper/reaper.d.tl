-- Teal declarations for the REAPER ReaScript API. Source: extremraym + Ultraschall docs.
-- Overloads are repeated record fields. gfx.* API is declared below the reaper record.
-- Type inventory: integer/number/boolean/string - primitives; KbdSectionInfo - integer;
-- `cpointer` shared by 14 handles; the rest are opaque `record userdata end` aliases.

local type reaper_array = record
	userdata: userdata
	clear: function(value?: number, offset?: integer, size?: integer)
	convolve: function(src?: reaper_array, srcoffs?: integer, size?: integer, destoffs?: integer)
	copy: function(src?: reaper_array, srcoffs?: integer, size?: integer, destoffs?: integer)
	copy: function(src?: {number}, srcoffs?: integer, size?: integer, destoffs?: integer)
	fft: function(size: integer, permute?: boolean, offset?: integer)
	fft_real: function(size: integer, permute?: boolean, offset?: integer)
	get_alloc: function(): integer
	ifft: function(size: integer, permute?: boolean, offset?: integer)
	ifft_real: function(size: integer, permute?: boolean, offset?: integer)
	multiply: function(src?: reaper_array, srcoffs?: integer, size?: integer, destoffs?: integer)
	resize: function(size: integer)
	table: function(offset?: integer, size?: integer): {number}
	metamethod __index: function(self, integer): number
	metamethod __len: function(self): integer
end

-- `HWND`, `identifier` and the eleven ReaImGui handles are raw C pointers.
-- They share one opaque record for interchangeability.
-- e.g. ImGui_Resource can be an image or font for ImGui_Attach/ImGui_Detach.
local type cpointer = record userdata end

global record reaper
	type reaper_array = reaper_array
	type AudioAccessor = record userdata end
	type AudioWriter = record userdata end
	type BR_Envelope = record userdata end
	type CF_Preview = record userdata end
	type DataSource = record userdata end
	type FxChain = record userdata end
	type HWND = cpointer
	type IReaperControlSurface = record userdata end
	type ImGui_Bitmap = cpointer
	type ImGui_Context = cpointer
	type ImGui_DrawList = cpointer
	type ImGui_DrawListSplitter = cpointer
	type ImGui_Font = cpointer
	type ImGui_Function = cpointer
	type ImGui_ImageSet = cpointer
	type ImGui_Image_t = cpointer
	type ImGui_ListClipper = cpointer
	type ImGui_Resource = cpointer
	type ImGui_TextFilter = cpointer
	type ImGui_Viewport = cpointer
	type KbdSectionInfo = integer
	type LICE_IBitmap = record userdata end
	type MRP_Array = record userdata end
	type MRP_Window = record userdata end
	type MediaItem = record userdata end
	type MediaItem_Take = record userdata end
	type MediaTrack = record userdata end
	type PCM_source = record userdata end
	type PackageEntry = record userdata end
	type ProjectMarker = record userdata end
	type ReaProject = record userdata end
	type RprMidiNote = record userdata end
	type RprMidiTake = record userdata end
	type TrackEnvelope = record userdata end
	type WDL_FastString = record userdata end
	type identifier = cpointer
	type joystick_device = record userdata end

	AddMediaItemToTrack: function(tr: MediaTrack): MediaItem
	AddProjectMarker: function(proj: ReaProject | integer, isrgn: boolean, pos: number, rgnend: number, name: string, wantidx: integer): integer
	AddProjectMarker2: function(proj: ReaProject | integer, isrgn: boolean, pos: number, rgnend: number, name: string, wantidx: integer, color: integer): integer
	AddRegionOrMarker: function(proj: ReaProject | integer, isrgn: boolean, pos: number, rgnend: number, name: string, wantidx: integer, color: integer): ProjectMarker
	AddRemoveReaScript: function(add: boolean, sectionID: integer, scriptfn: string, commit: boolean): integer
	AddTakeToMediaItem: function(item: MediaItem): MediaItem_Take
	AddTempoTimeSigMarker: function(proj: ReaProject | integer, timepos: number, bpm: number, timesig_num: integer, timesig_denom: integer, lineartempochange: boolean): boolean
	adjustZoom: function(amt: number, forceset: integer, doupd: boolean, centermode: integer)
	AnyTrackSolo: function(proj: ReaProject | integer): boolean
	APIExists: function(function_name: string): boolean
	APITest: function()
	ApplyNudge: function(project: ReaProject | integer, nudgeflag: integer, nudgewhat: integer, nudgeunits: integer, value: number, reverse: boolean, copies: integer): boolean
	ArmCommand: function(cmd: integer, sectionname: string)
	Audio_Init: function()
	Audio_IsPreBuffer: function(): integer
	Audio_IsRunning: function(): integer
	Audio_Quit: function()
	AudioAccessorStateChanged: function(accessor: AudioAccessor): boolean
	AudioAccessorUpdate: function(accessor: AudioAccessor)
	AudioAccessorValidateState: function(accessor: AudioAccessor): boolean
	BypassFxAllTracks: function(bypass: integer)
	CalcMediaSrcLoudness: function(mediasource: PCM_source): integer
	CalculateNormalization: function(source: PCM_source, normalizeTo: integer, normalizeTarget: number, normalizeStart: number, normalizeEnd: number): number
	ClearAllRecArmed: function()
	ClearConsole: function()
	ClearPeakCache: function()
	ColorFromNative: function(col: integer): (integer, integer, integer)
	ColorToNative: function(r: integer, g: integer, b: integer): integer
	CountActionShortcuts: function(section: KbdSectionInfo, cmdID: integer): integer
	CountAutomationItems: function(env: TrackEnvelope): integer
	CountEnvelopePoints: function(envelope: TrackEnvelope): integer
	CountEnvelopePointsEx: function(envelope: TrackEnvelope, autoitem_idx: integer): integer
	CountMediaItems: function(proj: ReaProject | integer): integer
	CountProjectMarkers: function(proj: ReaProject | integer): (integer, integer, integer)
	CountSelectedMediaItems: function(proj: ReaProject | integer): integer
	CountSelectedTracks: function(proj: ReaProject | integer): integer
	CountSelectedTracks2: function(proj: ReaProject | integer, wantmaster: boolean): integer
	CountTakeEnvelopes: function(take: MediaItem_Take): integer
	CountTakes: function(item: MediaItem): integer
	CountTCPFXParms: function(project: ReaProject | integer, track: MediaTrack): integer
	CountTempoTimeSigMarkers: function(proj: ReaProject | integer): integer
	CountTrackEnvelopes: function(track: MediaTrack): integer
	CountTrackMediaItems: function(track: MediaTrack): integer
	CountTracks: function(proj: ReaProject | integer): integer
	CreateNewMIDIItemInProj: function(track: MediaTrack, starttime: number, endtime: number, qnIn?: boolean): MediaItem
	CreateTakeAudioAccessor: function(take: MediaItem_Take): AudioAccessor
	CreateTrackAudioAccessor: function(track: MediaTrack): AudioAccessor
	CreateTrackSend: function(tr: MediaTrack, desttrIn: MediaTrack): integer
	CrossfadeEditor_OnCommand: function(command: integer)
	CrossfadeEditor_Show: function(show: boolean)
	CSurf_FlushUndo: function(force: boolean)
	CSurf_GetTouchState: function(trackid: MediaTrack, isPan: integer): boolean
	CSurf_GoEnd: function()
	CSurf_GoStart: function()
	CSurf_NumTracks: function(mcpView: boolean): integer
	CSurf_OnArrow: function(whichdir: integer, wantzoom: boolean)
	CSurf_OnFwd: function(seekplay: integer)
	CSurf_OnFXChange: function(trackid: MediaTrack, en: integer): boolean
	CSurf_OnInputMonitorChange: function(trackid: MediaTrack, monitor: integer): integer
	CSurf_OnInputMonitorChangeEx: function(trackid: MediaTrack, monitor: integer, allowgang: boolean): integer
	CSurf_OnMuteChange: function(trackid: MediaTrack, mute: integer): boolean
	CSurf_OnMuteChangeEx: function(trackid: MediaTrack, mute: integer, allowgang: boolean): boolean
	CSurf_OnPanChange: function(trackid: MediaTrack, pan: number, relative: boolean): number
	CSurf_OnPanChangeEx: function(trackid: MediaTrack, pan: number, relative: boolean, allowGang: boolean): number
	CSurf_OnPause: function()
	CSurf_OnPlay: function()
	CSurf_OnPlayRateChange: function(playrate: number)
	CSurf_OnRecArmChange: function(trackid: MediaTrack, recarm: integer): boolean
	CSurf_OnRecArmChangeEx: function(trackid: MediaTrack, recarm: integer, allowgang: boolean): boolean
	CSurf_OnRecord: function()
	CSurf_OnRecvPanChange: function(trackid: MediaTrack, recv_index: integer, pan: number, relative: boolean): number
	CSurf_OnRecvVolumeChange: function(trackid: MediaTrack, recv_index: integer, volume: number, relative: boolean): number
	CSurf_OnRew: function(seekplay: integer)
	CSurf_OnRewFwd: function(seekplay: integer, dir: integer)
	CSurf_OnScroll: function(xdir: integer, ydir: integer)
	CSurf_OnSelectedChange: function(trackid: MediaTrack, selected: integer): boolean
	CSurf_OnSendPanChange: function(trackid: MediaTrack, send_index: integer, pan: number, relative: boolean): number
	CSurf_OnSendVolumeChange: function(trackid: MediaTrack, send_index: integer, volume: number, relative: boolean): number
	CSurf_OnSoloChange: function(trackid: MediaTrack, solo: integer): boolean
	CSurf_OnSoloChangeEx: function(trackid: MediaTrack, solo: integer, allowgang: boolean): boolean
	CSurf_OnStop: function()
	CSurf_OnTempoChange: function(bpm: number)
	CSurf_OnTrackSelection: function(trackid: MediaTrack)
	CSurf_OnVolumeChange: function(trackid: MediaTrack, volume: number, relative: boolean): number
	CSurf_OnVolumeChangeEx: function(trackid: MediaTrack, volume: number, relative: boolean, allowGang: boolean): number
	CSurf_OnWidthChange: function(trackid: MediaTrack, width: number, relative: boolean): number
	CSurf_OnWidthChangeEx: function(trackid: MediaTrack, width: number, relative: boolean, allowGang: boolean): number
	CSurf_OnZoom: function(xdir: integer, ydir: integer)
	CSurf_ResetAllCachedVolPanStates: function()
	CSurf_ScrubAmt: function(amt: number)
	CSurf_SetAutoMode: function(mode: integer, ignoresurf: IReaperControlSurface)
	CSurf_SetPlayState: function(play: boolean, pause: boolean, rec: boolean, ignoresurf: IReaperControlSurface)
	CSurf_SetRepeatState: function(rep: boolean, ignoresurf: IReaperControlSurface)
	CSurf_SetSurfaceMute: function(trackid: MediaTrack, mute: boolean, ignoresurf: IReaperControlSurface)
	CSurf_SetSurfacePan: function(trackid: MediaTrack, pan: number, ignoresurf: IReaperControlSurface)
	CSurf_SetSurfaceRecArm: function(trackid: MediaTrack, recarm: boolean, ignoresurf: IReaperControlSurface)
	CSurf_SetSurfaceSelected: function(trackid: MediaTrack, selected: boolean, ignoresurf: IReaperControlSurface)
	CSurf_SetSurfaceSolo: function(trackid: MediaTrack, solo: boolean, ignoresurf: IReaperControlSurface)
	CSurf_SetSurfaceVolume: function(trackid: MediaTrack, volume: number, ignoresurf: IReaperControlSurface)
	CSurf_SetTrackListChange: function()
	CSurf_TrackFromID: function(idx: integer, mcpView: boolean): MediaTrack
	CSurf_TrackToID: function(track: MediaTrack, mcpView: boolean): integer
	DB2SLIDER: function(x: number): number
	DeleteActionShortcut: function(section: KbdSectionInfo, cmdID: integer, shortcutidx: integer): boolean
	DeleteEnvelopePointEx: function(envelope: TrackEnvelope, autoitem_idx: integer, ptidx: integer): boolean
	DeleteEnvelopePointRange: function(envelope: TrackEnvelope, time_start: number, time_end: number): boolean
	DeleteEnvelopePointRangeEx: function(envelope: TrackEnvelope, autoitem_idx: integer, time_start: number, time_end: number): boolean
	DeleteExtState: function(section: string, key: string, persist: boolean)
	DeleteProjectMarker: function(proj: ReaProject | integer, markrgnindexnumber: integer, isrgn: boolean): boolean
	DeleteProjectMarkerByIndex: function(proj: ReaProject | integer, markrgnidx: integer): boolean
	DeleteTakeMarker: function(take: MediaItem_Take, idx: integer): boolean
	DeleteTakeStretchMarkers: function(take: MediaItem_Take, idx: integer, countIn?: integer): integer
	DeleteTempoTimeSigMarker: function(project: ReaProject | integer, markerindex: integer): boolean
	DeleteTrack: function(tr: MediaTrack)
	DeleteTrackMediaItem: function(tr: MediaTrack, it: MediaItem): boolean
	DestroyAudioAccessor: function(accessor: AudioAccessor)
	DoActionShortcutDialog: function(hwnd: HWND, section: KbdSectionInfo, cmdID: integer, shortcutidx: integer): boolean
	Dock_UpdateDockID: function(ident_str: string, whichDock: integer)
	DockGetPosition: function(whichDock: integer): integer
	DockIsChildOfDock: function(hwnd: HWND): (integer, boolean)
	DockWindowActivate: function(hwnd: HWND)
	DockWindowAdd: function(hwnd: HWND, name: string, pos: integer, allowShow: boolean)
	DockWindowAddEx: function(hwnd: HWND, name: string, identstr: string, allowShow: boolean)
	DockWindowRefresh: function()
	DockWindowRefreshForHWND: function(hwnd: HWND)
	DockWindowRemove: function(hwnd: HWND)
	EditTempoTimeSigMarker: function(project: ReaProject | integer, markerindex: integer): boolean
	EnsureNotCompletelyOffscreen: function(r_left: integer, r_top: integer, r_right: integer, r_bot: integer): (integer, integer, integer, integer)
	EnumerateFiles: function(path: string, fileindex: integer): string
	EnumerateSubdirectories: function(path: string, subdirindex: integer): string
	EnumInstalledFX: function(index: integer): (boolean, string, string)
	EnumPitchShiftModes: function(mode: integer): (boolean, string)
	EnumPitchShiftSubModes: function(mode: integer, submode: integer): string
	EnumProjectMarkers: function(idx: integer): (integer, boolean, number, number, string, integer)
	EnumProjectMarkers2: function(proj: ReaProject | integer, idx: integer): (integer, boolean, number, number, string, integer)
	EnumProjectMarkers3: function(proj: ReaProject | integer, idx: integer): (integer, boolean, number, number, string, integer, integer)
	EnumProjects: function(idx: integer): (ReaProject, string)
	EnumProjExtState: function(proj: ReaProject | integer, extname: string, idx: integer): (boolean, string, string)
	EnumRegionRenderMatrix: function(proj: ReaProject | integer, regionindex: integer, rendertrack: integer): MediaTrack
	EnumThemeColors: function(idx: integer): (string, integer, string)
	EnumTrackMIDIProgramNames: function(track: integer, programNumber: integer, programName: string): (boolean, string)
	EnumTrackMIDIProgramNamesEx: function(proj: ReaProject | integer, track: MediaTrack, programNumber: integer, programName: string): (boolean, string)
	Envelope_Evaluate: function(envelope: TrackEnvelope, time: number, samplerate: number, samplesRequested: integer): (integer, number, number, number, number)
	Envelope_FormatValue: function(env: TrackEnvelope, value: number): string
	Envelope_GetParentTake: function(env: TrackEnvelope): (MediaItem_Take, integer, integer)
	Envelope_GetParentTrack: function(env: TrackEnvelope): (MediaTrack, integer, integer)
	Envelope_SortPoints: function(envelope: TrackEnvelope): boolean
	Envelope_SortPointsEx: function(envelope: TrackEnvelope, autoitem_idx: integer): boolean
	ExecProcess: function(cmdline: string, timeoutmsec: integer): string
	file_exists: function(path: string): boolean
	FindTempoTimeSigMarker: function(project: ReaProject | integer, time: number): integer
	format_timestr: function(tpos: number, buf: string): string
	format_timestr_len: function(tpos: number, buf: string, offset: number, modeoverride: integer): string
	format_timestr_pos: function(tpos: number, buf: string, modeoverride: integer): string
	genGuid: function(gGUID: string): string
	get_config_var_string: function(name: string): (boolean, string)
	get_ini_file: function(): string
	GetActionShortcutDesc: function(section: KbdSectionInfo, cmdID: integer, shortcutidx: integer): (boolean, string)
	GetActiveTake: function(item: MediaItem): MediaItem_Take
	GetAllProjectPlayStates: function(ignoreProject: ReaProject | integer): integer
	GetAppVersion: function(): string
	GetArmedCommand: function(): (integer, string)
	GetAudioAccessorEndTime: function(accessor: AudioAccessor): number
	GetAudioAccessorHash: function(accessor: AudioAccessor, hashNeed128: string): string
	GetAudioAccessorSamples: function(accessor: AudioAccessor, samplerate: integer, numchannels: integer, starttime_sec: number, numsamplesperchannel: integer, samplebuffer: reaper_array): integer
	GetAudioAccessorStartTime: function(accessor: AudioAccessor): number
	GetAudioDeviceInfo: function(attribute: string): (boolean, string)
	GetConfigWantsDock: function(ident_str: string): integer
	GetCurrentProjectInLoadSave: function(): ReaProject
	GetCursorContext: function(): integer
	GetCursorContext2: function(want_last_valid: boolean): integer
	GetCursorPosition: function(): number
	GetCursorPositionEx: function(proj: ReaProject | integer): number
	GetDisplayedMediaItemColor: function(item: MediaItem): integer
	GetDisplayedMediaItemColor2: function(item: MediaItem, take: MediaItem_Take): integer
	GetEnvelopeInfo_Value: function(env: TrackEnvelope, parmname: string): number
	GetEnvelopeName: function(env: TrackEnvelope): (boolean, string)
	GetEnvelopePoint: function(envelope: TrackEnvelope, ptidx: integer): (boolean, number, number, integer, number, boolean)
	GetEnvelopePointByTime: function(envelope: TrackEnvelope, time: number): integer
	GetEnvelopePointByTimeEx: function(envelope: TrackEnvelope, autoitem_idx: integer, time: number): integer
	GetEnvelopePointEx: function(envelope: TrackEnvelope, autoitem_idx: integer, ptidx: integer): (boolean, number, number, integer, number, boolean)
	GetEnvelopeScalingMode: function(env: TrackEnvelope): integer
	GetEnvelopeStateChunk: function(env: TrackEnvelope, str: string, isundo: boolean): (boolean, string)
	GetEnvelopeUIState: function(env: TrackEnvelope): integer
	GetExePath: function(): string
	GetExtState: function(section: string, key: string): string
	GetFocusedFX: function(): (integer, integer, integer, integer)
	GetFocusedFX2: function(): (integer, integer, integer, integer)
	GetFreeDiskSpaceForRecordPath: function(proj: ReaProject | integer, pathidx: integer): integer
	GetFXEnvelope: function(track: MediaTrack, fxindex: integer, parameterindex: integer, create: boolean): TrackEnvelope
	GetGlobalAutomationOverride: function(): integer
	GetHZoomLevel: function(): number
	GetInputActivityLevel: function(input_id: integer): number
	GetInputChannelName: function(channelIndex: integer): string
	GetInputOutputLatency: function(): (integer, integer)
	GetItemEditingTime2: function(): (number, PCM_source, integer)
	GetItemFromPoint: function(screen_x: integer, screen_y: integer, allow_locked: boolean): (MediaItem, MediaItem_Take)
	GetItemProjectContext: function(item: MediaItem): ReaProject
	GetItemStateChunk: function(item: MediaItem, str: string, isundo: boolean): (boolean, string)
	GetLastColorThemeFile: function(): string
	GetLastMarkerAndCurRegion: function(proj: ReaProject | integer, time: number): (integer, integer)
	GetLastTouchedFX: function(): (boolean, integer, integer, integer)
	GetLastTouchedTrack: function(): MediaTrack
	GetMainHwnd: function(): HWND
	GetMasterMuteSoloFlags: function(): integer
	GetMasterTrack: function(proj: ReaProject | integer): MediaTrack
	GetMasterTrackVisibility: function(): integer
	GetMaxMidiInputs: function(): integer
	GetMaxMidiOutputs: function(): integer
	GetMediaFileMetadata: function(mediaSource: PCM_source, identifier: string): (integer, string)
	GetMediaItem: function(proj: ReaProject | integer, itemidx: integer): MediaItem
	GetMediaItem_Track: function(item: MediaItem): MediaTrack
	GetMediaItemInfo_Value: function(item: MediaItem, parmname: string): number
	GetMediaItemNumTakes: function(item: MediaItem): integer
	GetMediaItemTake: function(item: MediaItem, tk: integer): MediaItem_Take
	GetMediaItemTake_Item: function(take: MediaItem_Take): MediaItem
	GetMediaItemTake_Peaks: function(take: MediaItem_Take, peakrate: number, starttime: number, numchannels: integer, numsamplesperchannel: integer, want_extra_type: integer, buf: reaper_array): integer
	GetMediaItemTake_Source: function(take: MediaItem_Take): PCM_source
	GetMediaItemTake_Track: function(take: MediaItem_Take): MediaTrack
	GetMediaItemTakeByGUID: function(project: ReaProject | integer, guidGUID: string): MediaItem_Take
	GetMediaItemTakeInfo_Value: function(take: MediaItem_Take, parmname: string): number
	GetMediaItemTrack: function(item: MediaItem): MediaTrack
	GetMediaSourceFileName: function(source: PCM_source): string
	GetMediaSourceLength: function(source: PCM_source): (number, boolean)
	GetMediaSourceNumChannels: function(source: PCM_source): integer
	GetMediaSourceParent: function(src: PCM_source): PCM_source
	GetMediaSourceSampleRate: function(source: PCM_source): integer
	GetMediaSourceType: function(source: PCM_source): string
	GetMediaTrackInfo_Value: function(tr: MediaTrack, parmname: string): number
	GetMIDIInputName: function(dev: integer, nameout: string): (boolean, string)
	GetMIDIInputNameNoAlias: function(dev: integer, nameout: string): (boolean, string)
	GetMIDIOutputName: function(dev: integer, nameout: string): (boolean, string)
	GetMIDIOutputNameNoAlias: function(dev: integer, nameout: string): (boolean, string)
	GetMixerScroll: function(): MediaTrack
	GetMouseModifier: function(context: string, modifier_flag: integer): string
	GetMousePosition: function(): (integer, integer)
	GetNumAudioInputs: function(): integer
	GetNumAudioOutputs: function(): integer
	GetNumMIDIInputs: function(): integer
	GetNumMIDIOutputs: function(): integer
	GetNumRegionsOrMarkers: function(proj: ReaProject | integer): integer
	GetNumTakeMarkers: function(take: MediaItem_Take): integer
	GetNumTracks: function(): integer
	GetOS: function(): string
	GetOutputChannelName: function(channelIndex: integer): string
	GetOutputLatency: function(): number
	GetParentTrack: function(track: MediaTrack): MediaTrack
	GetPeakFileName: function(fn: string): string
	GetPeakFileNameEx: function(fn: string, buf: string, forWrite: boolean): string
	GetPeakFileNameEx2: function(fn: string, buf: string, forWrite: boolean, peaksfileextension: string): string
	GetPlayPosition: function(): number
	GetPlayPosition2: function(): number
	GetPlayPosition2Ex: function(proj: ReaProject | integer): number
	GetPlayPositionEx: function(proj: ReaProject | integer): number
	GetPlayState: function(): integer
	GetPlayStateEx: function(proj: ReaProject | integer): integer
	GetProjectLength: function(proj: ReaProject | integer): number
	GetProjectName: function(proj: ReaProject | integer): string
	GetProjectPath: function(): string
	GetProjectPathEx: function(proj: ReaProject | integer): string
	GetProjectStateChangeCount: function(proj: ReaProject | integer): integer
	GetProjectTimeOffset: function(proj: ReaProject | integer, rndframe: boolean): number
	GetProjectTimeSignature: function(): (number, number)
	GetProjectTimeSignature2: function(proj: ReaProject | integer): (number, number)
	GetProjExtState: function(proj: ReaProject | integer, extname: string, key: string): (integer, string)
	GetRegionOrMarker: function(proj: ReaProject | integer, index: integer, guidStr: string): ProjectMarker
	GetRegionOrMarkerInfo_Value: function(proj: ReaProject | integer, regionOrMarker: ProjectMarker, parameterName: string): number
	GetResourcePath: function(): string
	GetSelectedEnvelope: function(proj: ReaProject | integer): TrackEnvelope
	GetSelectedMediaItem: function(proj: ReaProject | integer, selitem: integer): MediaItem
	GetSelectedTrack: function(proj: ReaProject | integer, seltrackidx: integer): MediaTrack
	GetSelectedTrack2: function(proj: ReaProject | integer, seltrackidx: integer, wantmaster: boolean): MediaTrack
	GetSelectedTrackEnvelope: function(proj: ReaProject | integer): TrackEnvelope
	GetSet_ArrangeView2: function(proj: ReaProject | integer, isSet: boolean, screen_x_start: integer, screen_x_end: integer, start_time?: number, end_time?: number): (number, number)
	GetSet_LoopTimeRange: function(isSet: boolean, isLoop: boolean, start: number, arg4: number, allowautoseek: boolean): (number, number)
	GetSet_LoopTimeRange2: function(proj: ReaProject | integer, isSet: boolean, isLoop: boolean, start: number, arg5: number, allowautoseek: boolean): (number, number)
	GetSetAutomationItemInfo: function(env: TrackEnvelope, autoitem_idx: integer, desc: string, value: number, is_set: boolean): number
	GetSetAutomationItemInfo_String: function(env: TrackEnvelope, autoitem_idx: integer, desc: string, valuestrNeedBig: string, is_set: boolean): (boolean, string)
	GetSetEnvelopeInfo_String: function(env: TrackEnvelope, parmname: string, stringNeedBig: string, setNewValue: boolean): (boolean, string)
	GetSetEnvelopeState: function(env: TrackEnvelope, str: string): (boolean, string)
	GetSetEnvelopeState2: function(env: TrackEnvelope, str: string, isundo: boolean): (boolean, string)
	GetSetItemState: function(item: MediaItem, str: string): (boolean, string)
	GetSetItemState2: function(item: MediaItem, str: string, isundo: boolean): (boolean, string)
	GetSetMediaItemInfo_String: function(item: MediaItem, parmname: string, stringNeedBig: string, setNewValue: boolean): (boolean, string)
	GetSetMediaItemTakeInfo_String: function(tk: MediaItem_Take, parmname: string, stringNeedBig: string, setNewValue: boolean): (boolean, string)
	GetSetMediaTrackInfo_String: function(tr: MediaTrack, parmname: string, stringNeedBig: string, setNewValue: boolean): (boolean, string)
	GetSetProjectAuthor: function(proj: ReaProject | integer, set: boolean, author: string): string
	GetSetProjectGrid: function(project: ReaProject | integer, set: boolean, division?: number, swingmode?: integer, swingamt?: number): (integer, number, integer, number)
	GetSetProjectInfo: function(project: ReaProject | integer, desc: string, value: number, is_set: boolean): number
	GetSetProjectInfo_String: function(project: ReaProject | integer, desc: string, valuestrNeedBig: string, is_set: boolean): (boolean, string)
	GetSetProjectNotes: function(proj: ReaProject | integer, set: boolean, notes: string): string
	GetSetRegionOrMarkerInfo_String: function(proj: ReaProject | integer, regionOrMarker: ProjectMarker, parameterName: string, stringNeedBig: string, setNewValue: boolean): (boolean, string)
	GetSetRepeat: function(val: integer): integer
	GetSetRepeatEx: function(proj: ReaProject | integer, val: integer): integer
	GetSetTempoTimeSigMarkerBasis: function(project: ReaProject | integer, point_index: integer, beatbase: number, is_set: boolean): number
	GetSetTempoTimeSigMarkerFlag: function(project: ReaProject | integer, point_index: integer, flag: integer, is_set: boolean): integer
	GetSetTrackGroupMembership: function(tr: MediaTrack, groupname: string, setmask: integer, setvalue: integer): integer
	GetSetTrackGroupMembershipEx: function(tr: MediaTrack, groupname: string, offset: integer, setmask: integer, setvalue: integer): integer
	GetSetTrackGroupMembershipHigh: function(tr: MediaTrack, groupname: string, setmask: integer, setvalue: integer): integer
	GetSetTrackSendInfo_String: function(tr: MediaTrack, category: integer, sendidx: integer, parmname: string, stringNeedBig: string, setNewValue: boolean): (boolean, string)
	GetSetTrackState: function(track: MediaTrack, str: string): (boolean, string)
	GetSetTrackState2: function(track: MediaTrack, str: string, isundo: boolean): (boolean, string)
	GetSubProjectFromSource: function(src: PCM_source): ReaProject
	GetTake: function(item: MediaItem, takeidx: integer): MediaItem_Take
	GetTakeEnvelope: function(take: MediaItem_Take, envidx: integer): TrackEnvelope
	GetTakeEnvelopeByName: function(take: MediaItem_Take, envname: string): TrackEnvelope
	GetTakeMarker: function(take: MediaItem_Take, idx: integer): (number, string, integer)
	GetTakeName: function(take: MediaItem_Take): string
	GetTakeNumStretchMarkers: function(take: MediaItem_Take): integer
	GetTakeStretchMarker: function(take: MediaItem_Take, idx: integer): (integer, number, number)
	GetTakeStretchMarkerSlope: function(take: MediaItem_Take, idx: integer): number
	GetTCPFXParm: function(project: ReaProject | integer, track: MediaTrack, index: integer): (boolean, integer, integer)
	GetTempoMatchPlayRate: function(source: PCM_source, srcscale: number, position: number, mult: number): (boolean, number, number)
	GetTempoTimeSigMarker: function(proj: ReaProject | integer, ptidx: integer): (boolean, number, integer, number, number, integer, integer, boolean)
	GetThemeColor: function(ini_key: string, flags: integer): integer
	GetThingFromPoint: function(screen_x: integer, screen_y: integer): (MediaTrack, string)
	GetToggleCommandState: function(command_id: integer): integer
	GetToggleCommandStateEx: function(section_id: integer, command_id: integer): integer
	GetTooltipWindow: function(): HWND
	GetTouchedOrFocusedFX: function(mode: integer): (boolean, integer, integer, integer, integer, integer)
	GetTrack: function(proj: ReaProject | integer, trackidx: integer): MediaTrack
	GetTrackAutomationMode: function(tr: MediaTrack): integer
	GetTrackColor: function(track: MediaTrack): integer
	GetTrackDepth: function(track: MediaTrack): integer
	GetTrackEnvelope: function(track: MediaTrack, envidx: integer): TrackEnvelope
	GetTrackEnvelopeByChunkName: function(tr: MediaTrack, cfgchunkname_or_guid: string): TrackEnvelope
	GetTrackEnvelopeByName: function(track: MediaTrack, envname: string): TrackEnvelope
	GetTrackFromPoint: function(screen_x: integer, screen_y: integer): (MediaTrack, integer)
	GetTrackGUID: function(tr: MediaTrack): string
	GetTrackMediaItem: function(tr: MediaTrack, itemidx: integer): MediaItem
	GetTrackMIDILyrics: function(track: MediaTrack, flag: integer): (boolean, string)
	GetTrackMIDINoteName: function(track: integer, pitch: integer, chan: integer): string
	GetTrackMIDINoteNameEx: function(proj: ReaProject | integer, track: MediaTrack, pitch: integer, chan: integer): string
	GetTrackMIDINoteRange: function(proj: ReaProject | integer, track: MediaTrack): (integer, integer)
	GetTrackName: function(track: MediaTrack): (boolean, string)
	GetTrackNumMediaItems: function(tr: MediaTrack): integer
	GetTrackNumSends: function(tr: MediaTrack, category: integer): integer
	GetTrackReceiveName: function(track: MediaTrack, recv_index: integer): (boolean, string)
	GetTrackReceiveUIMute: function(track: MediaTrack, recv_index: integer): (boolean, boolean)
	GetTrackReceiveUIVolPan: function(track: MediaTrack, recv_index: integer): (boolean, number, number)
	GetTrackSendInfo_Value: function(tr: MediaTrack, category: integer, sendidx: integer, parmname: string): number
	GetTrackSendName: function(track: MediaTrack, send_index: integer): (boolean, string)
	GetTrackSendUIMute: function(track: MediaTrack, send_index: integer): (boolean, boolean)
	GetTrackSendUIVolPan: function(track: MediaTrack, send_index: integer): (boolean, number, number)
	GetTrackState: function(track: MediaTrack): (string, integer)
	GetTrackStateChunk: function(track: MediaTrack, str: string, isundo: boolean): (boolean, string)
	GetTrackUIMute: function(track: MediaTrack): (boolean, boolean)
	GetTrackUIPan: function(track: MediaTrack): (boolean, number, number, integer)
	GetTrackUIVolPan: function(track: MediaTrack): (boolean, number, number)
	GetUnderrunTime: function(): (integer, integer, integer)
	GetUserFileName: function(mode: integer, caption: string, initial_file_or_path: string, extension_list: string): (boolean, string)
	GetUserFileNameForRead: function(filenameNeed4096: string, title: string, defext: string): (boolean, string)
	GetUserInputs: function(title: string, num_inputs: integer, captions_csv: string, retvals_csv: string): (boolean, string)
	GoToMarker: function(proj: ReaProject | integer, marker_index: integer, use_timeline_order: boolean)
	GoToRegion: function(proj: ReaProject | integer, region_index: integer, use_timeline_order: boolean)
	GR_SelectColor: function(hwnd: HWND): (integer, integer)
	GSC_mainwnd: function(t: integer): integer
	guidToString: function(gGUID: string, destNeed64: string): string
	HasExtState: function(section: string, key: string): boolean
	HasTrackMIDIPrograms: function(track: integer): string
	HasTrackMIDIProgramsEx: function(proj: ReaProject | integer, track: MediaTrack): string
	Help_Set: function(helpstring: string, is_temporary_help: boolean)
	image_resolve_fn: function(arg1: string, out: string): string
	InsertAutomationItem: function(env: TrackEnvelope, pool_id: integer, position: number, length: number): integer
	InsertEnvelopePoint: function(envelope: TrackEnvelope, time: number, value: number, shape: integer, tension: number, selected: boolean, noSortIn?: boolean): boolean
	InsertEnvelopePointEx: function(envelope: TrackEnvelope, autoitem_idx: integer, time: number, value: number, shape: integer, tension: number, selected: boolean, noSortIn?: boolean): boolean
	InsertMedia: function(file: string, mode: integer): integer
	InsertMediaSection: function(file: string, mode: integer, startpct: number, endpct: number, pitchshift: number): integer
	InsertTrackAtIndex: function(idx: integer, wantDefaults: boolean)
	InsertTrackInProject: function(proj: ReaProject | integer, idx: integer, flags: integer)
	IsDarkMode: function(): boolean
	IsMediaExtension: function(ext: string, wantOthers: boolean): boolean
	IsMediaItemSelected: function(item: MediaItem): boolean
	IsProjectDirty: function(proj: ReaProject | integer): integer
	IsTrackSelected: function(track: MediaTrack): boolean
	IsTrackVisible: function(track: MediaTrack, mixer: boolean): boolean
	joystick_create: function(guidGUID: string): joystick_device
	joystick_destroy: function(device: joystick_device)
	joystick_enum: function(index: integer): (string, string)
	joystick_getaxis: function(dev: joystick_device, axis: integer): number
	joystick_getbuttonmask: function(dev: joystick_device): integer
	joystick_getinfo: function(dev: joystick_device): (integer, integer, integer)
	joystick_getpov: function(dev: joystick_device, pov: integer): number
	joystick_update: function(dev: joystick_device): boolean
	kbd_enumerateActions: function(section: KbdSectionInfo, idx: integer): (integer, string)
	kbd_getTextFromCmd: function(cmd: integer, section: KbdSectionInfo): string
	LICE_ClipLine: function(pX1: integer, pY1: integer, pX2: integer, pY2: integer, xLo: integer, yLo: integer, xHi: integer, yHi: integer): (boolean, integer, integer, integer, integer)
	LocalizeString: function(src_string: string, section: string, flags: integer): string
	Loop_OnArrow: function(project: ReaProject | integer, direction: integer): boolean
	Main_OnCommand: function(command: integer, flag: integer)
	Main_OnCommandEx: function(command: integer, flag: integer, proj: ReaProject | integer)
	Main_openProject: function(name: string)
	Main_SaveProject: function(proj: ReaProject | integer, forceSaveAsIn: boolean)
	Main_SaveProjectEx: function(proj: ReaProject | integer, filename: string, options: integer)
	Main_UpdateLoopInfo: function(ignoremask: integer)
	MarkProjectDirty: function(proj: ReaProject | integer)
	MarkTrackItemsDirty: function(track: MediaTrack, item: MediaItem)
	Master_GetPlayRate: function(project: ReaProject | integer): number
	Master_GetPlayRateAtTime: function(time_s: number, proj: ReaProject | integer): number
	Master_GetTempo: function(): number
	Master_NormalizePlayRate: function(playrate: number, isnormalized: boolean): number
	Master_NormalizeTempo: function(bpm: number, isnormalized: boolean): number
	MB: function(msg: string, title: string, arg3: integer): integer
	MediaExplorerGetLastPlayedFileInfo: function(): (boolean, string, integer, number, number, number, number, number, number, string)
	MediaItemDescendsFromTrack: function(item: MediaItem, track: MediaTrack): integer
	Menu_GetHash: function(menuname: string, flag: integer): (boolean, string)
	MIDI_CountEvts: function(take: MediaItem_Take): (integer, integer, integer, integer)
	MIDI_DeleteCC: function(take: MediaItem_Take, ccidx: integer): boolean
	MIDI_DeleteEvt: function(take: MediaItem_Take, evtidx: integer): boolean
	MIDI_DeleteNote: function(take: MediaItem_Take, noteidx: integer): boolean
	MIDI_DeleteTextSysexEvt: function(take: MediaItem_Take, textsyxevtidx: integer): boolean
	MIDI_DisableSort: function(take: MediaItem_Take)
	MIDI_EnumSelCC: function(take: MediaItem_Take, ccidx: integer): integer
	MIDI_EnumSelEvts: function(take: MediaItem_Take, evtidx: integer): integer
	MIDI_EnumSelNotes: function(take: MediaItem_Take, noteidx: integer): integer
	MIDI_EnumSelTextSysexEvts: function(take: MediaItem_Take, textsyxidx: integer): integer
	MIDI_GetAllEvts: function(take: MediaItem_Take): (boolean, string)
	MIDI_GetCC: function(take: MediaItem_Take, ccidx: integer): (boolean, boolean, boolean, number, integer, integer, integer, integer)
	MIDI_GetCCShape: function(take: MediaItem_Take, ccidx: integer): (boolean, integer, number)
	MIDI_GetEvt: function(take: MediaItem_Take, evtidx: integer): (boolean, boolean, boolean, number, string)
	MIDI_GetGrid: function(take: MediaItem_Take): (number, number, number)
	MIDI_GetHash: function(take: MediaItem_Take, notesonly: boolean): (boolean, string)
	MIDI_GetNote: function(take: MediaItem_Take, noteidx: integer): (boolean, boolean, boolean, number, number, integer, integer, integer)
	MIDI_GetPPQPos_EndOfMeasure: function(take: MediaItem_Take, ppqpos: number): number
	MIDI_GetPPQPos_StartOfMeasure: function(take: MediaItem_Take, ppqpos: number): number
	MIDI_GetPPQPosFromProjQN: function(take: MediaItem_Take, projqn: number): number
	MIDI_GetPPQPosFromProjTime: function(take: MediaItem_Take, projtime: number): number
	MIDI_GetProjQNFromPPQPos: function(take: MediaItem_Take, ppqpos: number): number
	MIDI_GetProjTimeFromPPQPos: function(take: MediaItem_Take, ppqpos: number): number
	MIDI_GetRecentInputEvent: function(idx: integer): (integer, string, integer, integer, number, integer)
	MIDI_GetScale: function(take: MediaItem_Take): (boolean, integer, integer, string)
	MIDI_GetTextSysexEvt: function(take: MediaItem_Take, textsyxevtidx: integer, selected?: boolean, muted?: boolean, ppqpos?: number, arg6?: integer, msg?: string): (boolean, boolean, boolean, number, integer, string)
	MIDI_GetTrackHash: function(track: MediaTrack, notesonly: boolean): (boolean, string)
	midi_init: function(force_reinit_input: integer, force_reinit_output: integer)
	MIDI_InsertCC: function(take: MediaItem_Take, selected: boolean, muted: boolean, ppqpos: number, chanmsg: integer, chan: integer, msg2: integer, msg3: integer): boolean
	MIDI_InsertEvt: function(take: MediaItem_Take, selected: boolean, muted: boolean, ppqpos: number, bytestr: string): boolean
	MIDI_InsertNote: function(take: MediaItem_Take, selected: boolean, muted: boolean, startppqpos: number, endppqpos: number, chan: integer, pitch: integer, vel: integer, noSortIn?: boolean): boolean
	MIDI_InsertTextSysexEvt: function(take: MediaItem_Take, selected: boolean, muted: boolean, ppqpos: number, arg5: integer, bytestr: string): boolean
	MIDI_RefreshEditors: function(tk: MediaItem_Take)
	midi_reinit: function()
	MIDI_SelectAll: function(take: MediaItem_Take, select: boolean)
	MIDI_SetAllEvts: function(take: MediaItem_Take, buf: string): boolean
	MIDI_SetCC: function(take: MediaItem_Take, ccidx: integer, selectedIn?: boolean, mutedIn?: boolean, ppqposIn?: number, chanmsgIn?: integer, chanIn?: integer, msg2In?: integer, msg3In?: integer, noSortIn?: boolean): boolean
	MIDI_SetCCShape: function(take: MediaItem_Take, ccidx: integer, shape: integer, beztension: number, noSortIn?: boolean): boolean
	MIDI_SetEvt: function(take: MediaItem_Take, evtidx: integer, selectedIn?: boolean, mutedIn?: boolean, ppqposIn?: number, msg?: string, noSortIn?: boolean): boolean
	MIDI_SetItemExtents: function(item: MediaItem, startQN: number, endQN: number): boolean
	MIDI_SetNote: function(take: MediaItem_Take, noteidx: integer, selectedIn?: boolean, mutedIn?: boolean, startppqposIn?: number, endppqposIn?: number, chanIn?: integer, pitchIn?: integer, velIn?: integer, noSortIn?: boolean): boolean
	MIDI_SetTextSysexEvt: function(take: MediaItem_Take, textsyxevtidx: integer, selectedIn?: boolean, mutedIn?: boolean, ppqposIn?: number, typeIn?: integer, msg?: string, noSortIn?: boolean): boolean
	MIDI_Sort: function(take: MediaItem_Take)
	MIDIEditor_EnumTakes: function(midieditor: HWND, takeindex: integer, editable_only: boolean): MediaItem_Take
	MIDIEditor_GetActive: function(): HWND
	MIDIEditor_GetMode: function(midieditor: HWND): integer
	MIDIEditor_GetSetting_int: function(midieditor: HWND, setting_desc: string): integer
	MIDIEditor_GetSetting_str: function(midieditor: HWND, setting_desc: string): (boolean, string)
	MIDIEditor_GetTake: function(midieditor: HWND): MediaItem_Take
	MIDIEditor_LastFocused_OnCommand: function(command_id: integer, islistviewcommand: boolean): boolean
	MIDIEditor_OnCommand: function(midieditor: HWND, command_id: integer): boolean
	MIDIEditor_SetSetting_int: function(midieditor: HWND, setting_desc: string, setting: integer): boolean
	MIDIEditorFlagsForTrack: function(track: MediaTrack, pitchwheelrange: integer, flags: integer, is_set: boolean): (integer, integer)
	mkpanstr: function(strNeed64: string, pan: number): string
	mkvolpanstr: function(strNeed64: string, vol: number, pan: number): string
	mkvolstr: function(strNeed64: string, vol: number): string
	MoveEditCursor: function(adjamt: number, dosel: boolean)
	MoveMediaItemToTrack: function(item: MediaItem, desttr: MediaTrack): boolean
	MuteAllTracks: function(mute: boolean)
	my_getViewport: function(r_left: integer, r_top: integer, r_right: integer, r_bot: integer, sr_left: integer, sr_top: integer, sr_right: integer, sr_bot: integer, wantWorkArea: boolean)
	NamedCommandLookup: function(command_name: string): integer
	OnPauseButton: function()
	OnPauseButtonEx: function(proj: ReaProject | integer)
	OnPlayButton: function()
	OnPlayButtonEx: function(proj: ReaProject | integer)
	OnStopButton: function()
	OnStopButtonEx: function(proj: ReaProject | integer)
	OpenColorThemeFile: function(fn: string): boolean
	OpenMediaExplorer: function(mediafn: string, play: boolean): HWND
	OscLocalMessageToHost: function(message: string, valueIn?: number)
	parse_timestr: function(buf: string): number
	parse_timestr_len: function(buf: string, offset: number, modeoverride: integer): number
	parse_timestr_pos: function(buf: string, modeoverride: integer): number
	parsepanstr: function(str: string): number
	PCM_Sink_Enum: function(idx: integer): (integer, string)
	PCM_Sink_GetExtension: function(data: string): string
	PCM_Sink_ShowConfig: function(cfg: string, hwndParent: HWND): HWND
	PCM_Source_BuildPeaks: function(src: PCM_source, mode: integer): integer
	PCM_Source_CreateFromFile: function(filename: string): PCM_source
	PCM_Source_CreateFromFileEx: function(filename: string, forcenoMidiImp: boolean): PCM_source
	PCM_Source_CreateFromType: function(sourcetype: string): PCM_source
	PCM_Source_Destroy: function(src: PCM_source)
	PCM_Source_GetPeaks: function(src: PCM_source, peakrate: number, starttime: number, numchannels: integer, numsamplesperchannel: integer, want_extra_type: integer, buf: reaper_array): integer
	PCM_Source_GetSectionInfo: function(src: PCM_source): (boolean, number, number, boolean)
	PluginWantsAlwaysRunFx: function(amt: integer)
	PreventUIRefresh: function(prevent_count: integer)
	PromptForAction: function(session_mode: integer, init_id: integer, section_id: integer): integer
	ReaScriptError: function(errmsg: string)
	RecursiveCreateDirectory: function(path: string, ignored: integer): integer
	reduce_open_files: function(flags: integer): integer
	RefreshToolbar: function(command_id: integer)
	RefreshToolbar2: function(section_id: integer, command_id: integer)
	relative_fn: function(arg1: string, out: string): string
	RemoveTrackSend: function(tr: MediaTrack, category: integer, sendidx: integer): boolean
	RenderFileSection: function(source_filename: string, target_filename: string, start_percent: number, end_percent: number, playrate: number): boolean
	ReorderSelectedTracks: function(beforeTrackIdx: integer, makePrevFolder: integer): boolean
	Resample_EnumModes: function(mode: integer): string
	resolve_fn: function(arg1: string, out: string): string
	resolve_fn2: function(arg1: string, out: string, checkSubDir?: string): string
	ResolveWildcards: function(project: ReaProject | integer, timePosition: number, wildcards: string, resolvedString: string): string
	ReverseNamedCommandLookup: function(command_id: integer): string
	ScaleFromEnvelopeMode: function(scaling_mode: integer, val: number): number
	ScaleToEnvelopeMode: function(scaling_mode: integer, val: number): number
	SectionFromUniqueID: function(uniqueID: integer): KbdSectionInfo
	SelectAllMediaItems: function(proj: ReaProject | integer, selected: boolean)
	SelectProjectInstance: function(proj: ReaProject | integer)
	SendMIDIMessageToHardware: function(output: integer, msg: string)
	set_config_var_string: function(name: string, value: string, persist: integer): integer
	SetActiveTake: function(take: MediaItem_Take)
	SetAutomationMode: function(mode: integer, onlySel: boolean)
	SetCurrentBPM: function(proj: ReaProject | integer, bpm: number, wantUndo: boolean)
	SetCursorContext: function(mode: integer, envIn: TrackEnvelope)
	SetEditCurPos: function(time: number, moveview: boolean, seekplay: boolean)
	SetEditCurPos2: function(proj: ReaProject | integer, time: number, moveview: boolean, seekplay: boolean)
	SetEnvelopePoint: function(envelope: TrackEnvelope, ptidx: integer, timeIn?: number, valueIn?: number, shapeIn?: integer, tensionIn?: number, selectedIn?: boolean, noSortIn?: boolean): boolean
	SetEnvelopePointEx: function(envelope: TrackEnvelope, autoitem_idx: integer, ptidx: integer, timeIn?: number, valueIn?: number, shapeIn?: integer, tensionIn?: number, selectedIn?: boolean, noSortIn?: boolean): boolean
	SetEnvelopeStateChunk: function(env: TrackEnvelope, str: string, isundo: boolean): boolean
	SetExtState: function(section: string, key: string, value: string, persist: boolean)
	SetGlobalAutomationOverride: function(mode: integer)
	SetItemStateChunk: function(item: MediaItem, str: string, isundo: boolean): boolean
	SetMasterTrackVisibility: function(flag: integer): integer
	SetMediaItemInfo_Value: function(item: MediaItem, parmname: string, newvalue: number): boolean
	SetMediaItemLength: function(item: MediaItem, length: number, refreshUI: boolean): boolean
	SetMediaItemPosition: function(item: MediaItem, position: number, refreshUI: boolean): boolean
	SetMediaItemSelected: function(item: MediaItem, selected: boolean)
	SetMediaItemTake_Source: function(take: MediaItem_Take, source: PCM_source): boolean
	SetMediaItemTakeInfo_Value: function(take: MediaItem_Take, parmname: string, newvalue: number): boolean
	SetMediaTrackInfo_Value: function(tr: MediaTrack, parmname: string, newvalue: number): boolean
	SetMIDIEditorGrid: function(project: ReaProject | integer, division: number)
	SetMixerScroll: function(leftmosttrack: MediaTrack): MediaTrack
	SetMouseModifier: function(context: string, modifier_flag: integer, action: string)
	SetOnlyTrackSelected: function(track: MediaTrack)
	SetProjectGrid: function(project: ReaProject | integer, division: number)
	SetProjectMarker: function(markrgnindexnumber: integer, isrgn: boolean, pos: number, rgnend: number, name: string): boolean
	SetProjectMarker2: function(proj: ReaProject | integer, markrgnindexnumber: integer, isrgn: boolean, pos: number, rgnend: number, name: string): boolean
	SetProjectMarker3: function(proj: ReaProject | integer, markrgnindexnumber: integer, isrgn: boolean, pos: number, rgnend: number, name: string, color: integer): boolean
	SetProjectMarker4: function(proj: ReaProject | integer, markrgnindexnumber: integer, isrgn: boolean, pos: number, rgnend: number, name: string, color: integer, flags: integer): boolean
	SetProjectMarkerByIndex: function(proj: ReaProject | integer, markrgnidx: integer, isrgn: boolean, pos: number, rgnend: number, IDnumber: integer, name: string, color: integer): boolean
	SetProjectMarkerByIndex2: function(proj: ReaProject | integer, markrgnidx: integer, isrgn: boolean, pos: number, rgnend: number, IDnumber: integer, name: string, color: integer, flags: integer): boolean
	SetProjExtState: function(proj: ReaProject | integer, extname: string, key: string, value: string): integer
	SetRegionOrMarkerInfo_Value: function(proj: ReaProject | integer, regionOrMarker: ProjectMarker, parameterName: string, setNewValue: number): number
	SetRegionRenderMatrix: function(proj: ReaProject | integer, regionindex: integer, track: MediaTrack, flag: integer)
	SetTakeMarker: function(take: MediaItem_Take, idx: integer, nameIn: string, srcposIn?: number, colorIn?: integer): integer
	SetTakeStretchMarker: function(take: MediaItem_Take, idx: integer, pos: number, srcposIn?: number): integer
	SetTakeStretchMarkerSlope: function(take: MediaItem_Take, idx: integer, slope: number): boolean
	SetTempoTimeSigMarker: function(proj: ReaProject | integer, ptidx: integer, timepos: number, measurepos: integer, beatpos: number, bpm: number, timesig_num: integer, timesig_denom: integer, lineartempo: boolean): boolean
	SetThemeColor: function(ini_key: string, color: integer, flags: integer): integer
	SetToggleCommandState: function(section_id: integer, command_id: integer, state: integer): boolean
	SetTrackAutomationMode: function(tr: MediaTrack, mode: integer)
	SetTrackColor: function(track: MediaTrack, color: integer)
	SetTrackMIDILyrics: function(track: MediaTrack, flag: integer, str: string): boolean
	SetTrackMIDINoteName: function(track: integer, pitch: integer, chan: integer, name: string): boolean
	SetTrackMIDINoteNameEx: function(proj: ReaProject | integer, track: MediaTrack, pitch: integer, chan: integer, name: string): boolean
	SetTrackSelected: function(track: MediaTrack, selected: boolean)
	SetTrackSendInfo_Value: function(tr: MediaTrack, category: integer, sendidx: integer, parmname: string, newvalue: number): boolean
	SetTrackSendUIPan: function(track: MediaTrack, send_idx: integer, pan: number, isend: integer): boolean
	SetTrackSendUIVol: function(track: MediaTrack, send_idx: integer, vol: number, isend: integer): boolean
	SetTrackStateChunk: function(track: MediaTrack, str: string, isundo: boolean): boolean
	SetTrackUIInputMonitor: function(track: MediaTrack, monitor: integer, igngroupflags: integer): integer
	SetTrackUIMute: function(track: MediaTrack, mute: integer, igngroupflags: integer): integer
	SetTrackUIPan: function(track: MediaTrack, pan: number, relative: boolean, done: boolean, igngroupflags: integer): number
	SetTrackUIPolarity: function(track: MediaTrack, polarity: integer, igngroupflags: integer): integer
	SetTrackUIRecArm: function(track: MediaTrack, recarm: integer, igngroupflags: integer): integer
	SetTrackUISolo: function(track: MediaTrack, solo: integer, igngroupflags: integer): integer
	SetTrackUIVolume: function(track: MediaTrack, volume: number, relative: boolean, done: boolean, igngroupflags: integer): number
	SetTrackUIWidth: function(track: MediaTrack, width: number, relative: boolean, done: boolean, igngroupflags: integer): number
	ShowActionList: function(section: KbdSectionInfo, callerWnd: HWND)
	ShowConsoleMsg: function(msg: string)
	ShowMessageBox: function(msg: string, title: string, arg3: integer): integer
	ShowPopupMenu: function(name: string, x: integer, y: integer, hwndParent: HWND, ctx: identifier, ctx2: integer, ctx3: integer)
	SLIDER2DB: function(y: number): number
	SnapToGrid: function(project: ReaProject | integer, time_pos: number): number
	SoloAllTracks: function(solo: integer)
	Splash_GetWnd: function(): HWND
	SplitMediaItem: function(item: MediaItem, position: number): MediaItem
	stringToGuid: function(str: string, gGUID: string): string
	StuffMIDIMessage: function(mode: integer, msg1: integer, msg2: integer, msg3: integer)
	TakeFX_AddByName: function(take: MediaItem_Take, fxname: string, instantiate: integer): integer
	TakeFX_CopyToTake: function(src_take: MediaItem_Take, src_fx: integer, dest_take: MediaItem_Take, dest_fx: integer, is_move: boolean)
	TakeFX_CopyToTrack: function(src_take: MediaItem_Take, src_fx: integer, dest_track: MediaTrack, dest_fx: integer, is_move: boolean)
	TakeFX_Delete: function(take: MediaItem_Take, fx: integer): boolean
	TakeFX_EndParamEdit: function(take: MediaItem_Take, fx: integer, param: integer): boolean
	TakeFX_FormatParamValue: function(take: MediaItem_Take, fx: integer, param: integer, val: number): (boolean, string)
	TakeFX_FormatParamValueNormalized: function(take: MediaItem_Take, fx: integer, param: integer, value: number): (boolean, string)
	TakeFX_GetChainVisible: function(take: MediaItem_Take): integer
	TakeFX_GetCount: function(take: MediaItem_Take): integer
	TakeFX_GetEnabled: function(take: MediaItem_Take, fx: integer): boolean
	TakeFX_GetEnvelope: function(take: MediaItem_Take, fxindex: integer, parameterindex: integer, create: boolean): TrackEnvelope
	TakeFX_GetFloatingWindow: function(take: MediaItem_Take, index: integer): HWND
	TakeFX_GetFormattedParamValue: function(take: MediaItem_Take, fx: integer, param: integer): (boolean, string)
	TakeFX_GetFXGUID: function(take: MediaItem_Take, fx: integer): string
	TakeFX_GetFXName: function(take: MediaItem_Take, fx: integer): (boolean, string)
	TakeFX_GetIOSize: function(take: MediaItem_Take, fx: integer): (integer, integer, integer)
	TakeFX_GetNamedConfigParm: function(take: MediaItem_Take, fx: integer, parmname: string): (boolean, string)
	TakeFX_GetNumParams: function(take: MediaItem_Take, fx: integer): integer
	TakeFX_GetOffline: function(take: MediaItem_Take, fx: integer): boolean
	TakeFX_GetOpen: function(take: MediaItem_Take, fx: integer): boolean
	TakeFX_GetParam: function(take: MediaItem_Take, fx: integer, param: integer): (number, number, number)
	TakeFX_GetParameterStepSizes: function(take: MediaItem_Take, fx: integer, param: integer): (boolean, number, number, number, boolean)
	TakeFX_GetParamEx: function(take: MediaItem_Take, fx: integer, param: integer): (number, number, number, number)
	TakeFX_GetParamFromIdent: function(take: MediaItem_Take, fx: integer, ident_str: string): integer
	TakeFX_GetParamIdent: function(take: MediaItem_Take, fx: integer, param: integer): (boolean, string)
	TakeFX_GetParamName: function(take: MediaItem_Take, fx: integer, param: integer): (boolean, string)
	TakeFX_GetParamNormalized: function(take: MediaItem_Take, fx: integer, param: integer): number
	TakeFX_GetParamSectionName: function(take: MediaItem_Take, fx: integer, param: integer): string
	TakeFX_GetPinMappings: function(take: MediaItem_Take, fx: integer, isoutput: integer, pin: integer): (integer, integer)
	TakeFX_GetPreset: function(take: MediaItem_Take, fx: integer): (boolean, string)
	TakeFX_GetPresetIndex: function(take: MediaItem_Take, fx: integer): (integer, integer)
	TakeFX_GetUserPresetFilename: function(take: MediaItem_Take, fx: integer): string
	TakeFX_NavigatePresets: function(take: MediaItem_Take, fx: integer, presetmove: integer): boolean
	TakeFX_SetEnabled: function(take: MediaItem_Take, fx: integer, enabled: boolean)
	TakeFX_SetNamedConfigParm: function(take: MediaItem_Take, fx: integer, parmname: string, value: string): boolean
	TakeFX_SetOffline: function(take: MediaItem_Take, fx: integer, offline: boolean)
	TakeFX_SetOpen: function(take: MediaItem_Take, fx: integer, open: boolean)
	TakeFX_SetParam: function(take: MediaItem_Take, fx: integer, param: integer, val: number): boolean
	TakeFX_SetParamNormalized: function(take: MediaItem_Take, fx: integer, param: integer, value: number): boolean
	TakeFX_SetPinMappings: function(take: MediaItem_Take, fx: integer, isoutput: integer, pin: integer, low32bits: integer, hi32bits: integer): boolean
	TakeFX_SetPreset: function(take: MediaItem_Take, fx: integer, presetname: string): boolean
	TakeFX_SetPresetByIndex: function(take: MediaItem_Take, fx: integer, idx: integer): boolean
	TakeFX_Show: function(take: MediaItem_Take, index: integer, showFlag: integer)
	TakeIsMIDI: function(take: MediaItem_Take): boolean
	ThemeLayout_GetLayout: function(section: string, idx: integer): (boolean, string)
	ThemeLayout_GetParameter: function(wp: integer): (string, string, integer, integer, integer, integer)
	ThemeLayout_RefreshAll: function()
	ThemeLayout_SetLayout: function(section: string, layout: string): boolean
	ThemeLayout_SetParameter: function(wp: integer, value: integer, persist: boolean): boolean
	time_precise: function(): number
	TimeMap2_beatsToTime: function(proj: ReaProject | integer, tpos: number, measuresIn?: integer): number
	TimeMap2_GetDividedBpmAtTime: function(proj: ReaProject | integer, time: number): number
	TimeMap2_GetNextChangeTime: function(proj: ReaProject | integer, time: number): number
	TimeMap2_QNToTime: function(proj: ReaProject | integer, qn: number): number
	TimeMap2_timeToBeats: function(proj: ReaProject | integer, tpos: number): (number, integer, integer, number, integer)
	TimeMap2_timeToQN: function(proj: ReaProject | integer, tpos: number): number
	TimeMap_curFrameRate: function(proj: ReaProject | integer): (number, boolean)
	TimeMap_GetDividedBpmAtTime: function(time: number): number
	TimeMap_GetMeasureInfo: function(proj: ReaProject | integer, measure: integer): (number, number, number, integer, integer, number)
	TimeMap_GetMetronomePattern: function(proj: ReaProject | integer, time: number, pattern: string): (integer, string)
	TimeMap_GetTimeSigAtTime: function(proj: ReaProject | integer, time: number): (integer, integer, number)
	TimeMap_QNToMeasures: function(proj: ReaProject | integer, qn: number): (integer, number, number)
	TimeMap_QNToTime: function(qn: number): number
	TimeMap_QNToTime_abs: function(proj: ReaProject | integer, qn: number): number
	TimeMap_timeToQN: function(tpos: number): number
	TimeMap_timeToQN_abs: function(proj: ReaProject | integer, tpos: number): number
	ToggleTrackSendUIMute: function(track: MediaTrack, send_idx: integer): boolean
	Track_GetPeakHoldDB: function(track: MediaTrack, channel: integer, clear: boolean): number
	Track_GetPeakInfo: function(track: MediaTrack, channel: integer): number
	TrackCtl_SetToolTip: function(fmt: string, xpos: integer, ypos: integer, topmost: boolean)
	TrackFX_AddByName: function(track: MediaTrack, fxname: string, recFX: boolean, instantiate: integer): integer
	TrackFX_CopyToTake: function(src_track: MediaTrack, src_fx: integer, dest_take: MediaItem_Take, dest_fx: integer, is_move: boolean)
	TrackFX_CopyToTrack: function(src_track: MediaTrack, src_fx: integer, dest_track: MediaTrack, dest_fx: integer, is_move: boolean)
	TrackFX_Delete: function(track: MediaTrack, fx: integer): boolean
	TrackFX_EndParamEdit: function(track: MediaTrack, fx: integer, param: integer): boolean
	TrackFX_FormatParamValue: function(track: MediaTrack, fx: integer, param: integer, val: number): (boolean, string)
	TrackFX_FormatParamValueNormalized: function(track: MediaTrack, fx: integer, param: integer, value: number): (boolean, string)
	TrackFX_GetByName: function(track: MediaTrack, fxname: string, instantiate: boolean): integer
	TrackFX_GetChainVisible: function(track: MediaTrack): integer
	TrackFX_GetCount: function(track: MediaTrack): integer
	TrackFX_GetEnabled: function(track: MediaTrack, fx: integer): boolean
	TrackFX_GetEQ: function(track: MediaTrack, instantiate: boolean): integer
	TrackFX_GetEQBandEnabled: function(track: MediaTrack, fxidx: integer, bandtype: integer, bandidx: integer): boolean
	TrackFX_GetEQParam: function(track: MediaTrack, fxidx: integer, paramidx: integer): (boolean, integer, integer, integer, number)
	TrackFX_GetFloatingWindow: function(track: MediaTrack, index: integer): HWND
	TrackFX_GetFormattedParamValue: function(track: MediaTrack, fx: integer, param: integer): (boolean, string)
	TrackFX_GetFXGUID: function(track: MediaTrack, fx: integer): string
	TrackFX_GetFXName: function(track: MediaTrack, fx: integer, buf: string): (boolean, string)
	TrackFX_GetInstrument: function(track: MediaTrack): integer
	TrackFX_GetIOSize: function(track: MediaTrack, fx: integer): (integer, integer, integer)
	TrackFX_GetNamedConfigParm: function(track: MediaTrack, fx: integer, parmname: string): (boolean, string)
	TrackFX_GetNumParams: function(track: MediaTrack, fx: integer): integer
	TrackFX_GetOffline: function(track: MediaTrack, fx: integer): boolean
	TrackFX_GetOpen: function(track: MediaTrack, fx: integer): boolean
	TrackFX_GetParam: function(track: MediaTrack, fx: integer, param: integer): (number, number, number)
	TrackFX_GetParameterStepSizes: function(track: MediaTrack, fx: integer, param: integer): (boolean, number, number, number, boolean)
	TrackFX_GetParamEx: function(track: MediaTrack, fx: integer, param: integer): (number, number, number, number)
	TrackFX_GetParamFromIdent: function(track: MediaTrack, fx: integer, ident_str: string): integer
	TrackFX_GetParamIdent: function(track: MediaTrack, fx: integer, param: integer): (boolean, string)
	TrackFX_GetParamName: function(track: MediaTrack, fx: integer, param: integer, buf: string): (boolean, string)
	TrackFX_GetParamNormalized: function(track: MediaTrack, fx: integer, param: integer): number
	TrackFX_GetParamSectionName: function(track: MediaTrack, fx: integer, param: integer): string
	TrackFX_GetPinMappings: function(tr: MediaTrack, fx: integer, isoutput: integer, pin: integer): (integer, integer)
	TrackFX_GetPreset: function(track: MediaTrack, fx: integer): (boolean, string)
	TrackFX_GetPresetIndex: function(track: MediaTrack, fx: integer): (integer, integer)
	TrackFX_GetRecChainVisible: function(track: MediaTrack): integer
	TrackFX_GetRecCount: function(track: MediaTrack): integer
	TrackFX_GetUserPresetFilename: function(track: MediaTrack, fx: integer): string
	TrackFX_NavigatePresets: function(track: MediaTrack, fx: integer, presetmove: integer): boolean
	TrackFX_SetEnabled: function(track: MediaTrack, fx: integer, enabled: boolean)
	TrackFX_SetEQBandEnabled: function(track: MediaTrack, fxidx: integer, bandtype: integer, bandidx: integer, enable: boolean): boolean
	TrackFX_SetEQParam: function(track: MediaTrack, fxidx: integer, bandtype: integer, bandidx: integer, paramtype: integer, val: number, isnorm: boolean): boolean
	TrackFX_SetNamedConfigParm: function(track: MediaTrack, fx: integer, parmname: string, value: string): boolean
	TrackFX_SetOffline: function(track: MediaTrack, fx: integer, offline: boolean)
	TrackFX_SetOpen: function(track: MediaTrack, fx: integer, open: boolean)
	TrackFX_SetParam: function(track: MediaTrack, fx: integer, param: integer, val: number): boolean
	TrackFX_SetParamNormalized: function(track: MediaTrack, fx: integer, param: integer, value: number): boolean
	TrackFX_SetPinMappings: function(tr: MediaTrack, fx: integer, isoutput: integer, pin: integer, low32bits: integer, hi32bits: integer): boolean
	TrackFX_SetPreset: function(track: MediaTrack, fx: integer, presetname: string): boolean
	TrackFX_SetPresetByIndex: function(track: MediaTrack, fx: integer, idx: integer): boolean
	TrackFX_Show: function(track: MediaTrack, index: integer, showFlag: integer)
	TrackList_AdjustWindows: function(isMinor: boolean)
	TrackList_UpdateAllExternalSurfaces: function()
	Undo_BeginBlock: function()
	Undo_BeginBlock2: function(proj: ReaProject | integer)
	Undo_CanRedo2: function(proj: ReaProject | integer): string
	Undo_CanUndo2: function(proj: ReaProject | integer): string
	Undo_DoRedo2: function(proj: ReaProject | integer): integer
	Undo_DoUndo2: function(proj: ReaProject | integer): integer
	Undo_EndBlock: function(descchange: string, extraflags: integer)
	Undo_EndBlock2: function(proj: ReaProject | integer, descchange: string, extraflags: integer)
	Undo_GetCurEntry: function(proj: ReaProject | integer): integer
	Undo_GetEntryDesc: function(proj: ReaProject | integer, index: integer): string
	Undo_GetEntryTime: function(proj: ReaProject | integer, index: integer): number
	Undo_GetNumEntries: function(proj: ReaProject | integer): integer
	Undo_IsEntryAltTree: function(proj: ReaProject | integer, index: integer): integer
	Undo_OnStateChange: function(descchange: string)
	Undo_OnStateChange2: function(proj: ReaProject | integer, descchange: string)
	Undo_OnStateChange_Item: function(proj: ReaProject | integer, name: string, item: MediaItem)
	Undo_OnStateChangeEx: function(descchange: string, whichStates: integer, trackparm: integer)
	Undo_OnStateChangeEx2: function(proj: ReaProject | integer, descchange: string, whichStates: integer, trackparm: integer)
	Undo_SetCurPos: function(proj: ReaProject | integer, index: integer, loadAltTree: integer)
	UpdateArrange: function()
	UpdateItemInProject: function(item: MediaItem)
	UpdateItemLanes: function(proj: ReaProject | integer): boolean
	UpdateTimeline: function()
	ValidatePtr: function(pointer: identifier, ctypename: string): boolean
	ValidatePtr2: function(proj: ReaProject | integer, pointer: identifier, ctypename: string): boolean
	ViewPrefs: function(page: integer, pageByName: string)
	BR_EnvAlloc: function(envelope: TrackEnvelope, takeEnvelopesUseProjectTime: boolean): BR_Envelope
	BR_EnvCountPoints: function(envelope: BR_Envelope): integer
	BR_EnvDeletePoint: function(envelope: BR_Envelope, id: integer): boolean
	BR_EnvFind: function(envelope: BR_Envelope, position: number, delta: number): integer
	BR_EnvFindNext: function(envelope: BR_Envelope, position: number): integer
	BR_EnvFindPrevious: function(envelope: BR_Envelope, position: number): integer
	BR_EnvFree: function(envelope: BR_Envelope, commit: boolean): boolean
	BR_EnvGetParentTake: function(envelope: BR_Envelope): MediaItem_Take
	BR_EnvGetParentTrack: function(envelope: BR_Envelope): MediaTrack
	BR_EnvGetPoint: function(envelope: BR_Envelope, id: integer): (boolean, number, number, integer, boolean, number)
	BR_EnvGetProperties: function(envelope: BR_Envelope): (boolean, boolean, boolean, boolean, integer, integer, number, number, number, integer, boolean, integer)
	BR_EnvSetPoint: function(envelope: BR_Envelope, id: integer, position: number, value: number, shape: integer, selected: boolean, bezier: number): boolean
	BR_EnvSetProperties: function(envelope: BR_Envelope, active: boolean, visible: boolean, armed: boolean, inLane: boolean, laneHeight: integer, defaultShape: integer, faderScaling: boolean, automationItemsOptionsIn?: integer)
	BR_EnvSortPoints: function(envelope: BR_Envelope)
	BR_EnvValueAtPos: function(envelope: BR_Envelope, position: number): number
	BR_GetArrangeView: function(proj: ReaProject | integer): (number, number)
	BR_GetClosestGridDivision: function(position: number): number
	BR_GetCurrentTheme: function(): (string, string)
	BR_GetMediaItemByGUID: function(proj: ReaProject | integer, guidStringIn: string): MediaItem
	BR_GetMediaItemGUID: function(item: MediaItem): string
	BR_GetMediaItemImageResource: function(item: MediaItem): (boolean, string, integer)
	BR_GetMediaItemTakeGUID: function(take: MediaItem_Take): string
	BR_GetMediaSourceProperties: function(take: MediaItem_Take): (boolean, boolean, number, number, number, boolean)
	BR_GetMediaTrackByGUID: function(proj: ReaProject | integer, guidStringIn: string): MediaTrack
	BR_GetMediaTrackFreezeCount: function(track: MediaTrack): integer
	BR_GetMediaTrackGUID: function(track: MediaTrack): string
	BR_GetMediaTrackLayouts: function(track: MediaTrack): (string, string)
	BR_GetMediaTrackSendInfo_Envelope: function(track: MediaTrack, category: integer, sendidx: integer, envelopeType: integer): TrackEnvelope
	BR_GetMediaTrackSendInfo_Track: function(track: MediaTrack, category: integer, sendidx: integer, trackType: integer): MediaTrack
	BR_GetMidiSourceLenPPQ: function(take: MediaItem_Take): number
	BR_GetMidiTakePoolGUID: function(take: MediaItem_Take): (boolean, string)
	BR_GetMidiTakeTempoInfo: function(take: MediaItem_Take): (boolean, boolean, number, integer, integer)
	BR_GetMouseCursorContext: function(): (string, string, string)
	BR_GetMouseCursorContext_Envelope: function(): (TrackEnvelope, boolean)
	BR_GetMouseCursorContext_EnvelopeEx: function(): (TrackEnvelope, boolean, integer, integer)
	BR_GetMouseCursorContext_Item: function(): MediaItem
	BR_GetMouseCursorContext_MIDI: function(): (identifier, boolean, integer, integer, integer, integer)
	BR_GetMouseCursorContext_Position: function(): number
	BR_GetMouseCursorContext_StretchMarker: function(): integer
	BR_GetMouseCursorContext_Take: function(): MediaItem_Take
	BR_GetMouseCursorContext_Track: function(): MediaTrack
	BR_GetNextGridDivision: function(position: number): number
	BR_GetPrevGridDivision: function(position: number): number
	BR_GetSetTrackSendInfo: function(track: MediaTrack, category: integer, sendidx: integer, parmname: string, setNewValue: boolean, newValue: number): number
	BR_GetTakeFXCount: function(take: MediaItem_Take): integer
	BR_IsMidiOpenInInlineEditor: function(take: MediaItem_Take): boolean
	BR_IsTakeMidi: function(take: MediaItem_Take): (boolean, boolean)
	BR_ItemAtMouseCursor: function(): (MediaItem, number)
	BR_MIDI_CCLaneRemove: function(midiEditor: identifier, laneId: integer): boolean
	BR_MIDI_CCLaneReplace: function(midiEditor: identifier, laneId: integer, newCC: integer): boolean
	BR_PositionAtMouseCursor: function(checkRuler: boolean): number
	BR_SetArrangeView: function(proj: ReaProject | integer, startTime: number, endTime: number)
	BR_SetItemEdges: function(item: MediaItem, startTime: number, endTime: number): boolean
	BR_SetMediaItemImageResource: function(item: MediaItem, imageIn: string, imageFlags: integer)
	BR_SetMediaSourceProperties: function(take: MediaItem_Take, section: boolean, start: number, length: number, fade: number, reverse: boolean): boolean
	BR_SetMediaTrackLayouts: function(track: MediaTrack, mcpLayoutNameIn: string, tcpLayoutNameIn: string): boolean
	BR_SetMidiTakeTempoInfo: function(take: MediaItem_Take, ignoreProjTempo: boolean, bpm: number, num: integer, den: integer): boolean
	BR_SetTakeSourceFromFile: function(take: MediaItem_Take, filenameIn: string, inProjectData: boolean): boolean
	BR_SetTakeSourceFromFile2: function(take: MediaItem_Take, filenameIn: string, inProjectData: boolean, keepSourceProperties: boolean): boolean
	BR_TakeAtMouseCursor: function(): (MediaItem_Take, number)
	BR_TrackAtMouseCursor: function(): (MediaTrack, integer, number)
	BR_TrackFX_GetFXModuleName: function(track: MediaTrack, fx: integer): (boolean, string)
	BR_Win32_CB_FindString: function(comboBoxHwnd: identifier, startId: integer, string: string): integer
	BR_Win32_CB_FindStringExact: function(comboBoxHwnd: identifier, startId: integer, string: string): integer
	BR_Win32_ClientToScreen: function(hwnd: identifier, xIn: integer, yIn: integer): (integer, integer)
	BR_Win32_FindWindowEx: function(hwndParent: string, hwndChildAfter: string, className: string, windowName: string, searchClass: boolean, searchName: boolean): identifier
	BR_Win32_GET_X_LPARAM: function(lParam: integer): integer
	BR_Win32_GET_Y_LPARAM: function(lParam: integer): integer
	BR_Win32_GetConstant: function(constantName: string): integer
	BR_Win32_GetCursorPos: function(): (boolean, integer, integer)
	BR_Win32_GetFocus: function(): identifier
	BR_Win32_GetForegroundWindow: function(): identifier
	BR_Win32_GetMainHwnd: function(): identifier
	BR_Win32_GetMixerHwnd: function(): (identifier, boolean)
	BR_Win32_GetMonitorRectFromRect: function(workingAreaOnly: boolean, leftIn: integer, topIn: integer, rightIn: integer, bottomIn: integer): (integer, integer, integer, integer)
	BR_Win32_GetParent: function(hwnd: identifier): identifier
	BR_Win32_GetPrivateProfileString: function(sectionName: string, keyName: string, defaultString: string, filePath: string): (integer, string)
	BR_Win32_GetWindow: function(hwnd: identifier, cmd: integer): identifier
	BR_Win32_GetWindowLong: function(hwnd: identifier, index: integer): integer
	BR_Win32_GetWindowRect: function(hwnd: identifier): (boolean, integer, integer, integer, integer)
	BR_Win32_GetWindowText: function(hwnd: identifier): (integer, string)
	BR_Win32_HIBYTE: function(value: integer): integer
	BR_Win32_HIWORD: function(value: integer): integer
	BR_Win32_HwndToString: function(hwnd: identifier): string
	BR_Win32_IsWindow: function(hwnd: identifier): boolean
	BR_Win32_IsWindowVisible: function(hwnd: identifier): boolean
	BR_Win32_LOBYTE: function(value: integer): integer
	BR_Win32_LOWORD: function(value: integer): integer
	BR_Win32_MAKELONG: function(low: integer, high: integer): integer
	BR_Win32_MAKELPARAM: function(low: integer, high: integer): integer
	BR_Win32_MAKELRESULT: function(low: integer, high: integer): integer
	BR_Win32_MAKEWORD: function(low: integer, high: integer): integer
	BR_Win32_MAKEWPARAM: function(low: integer, high: integer): integer
	BR_Win32_MIDIEditor_GetActive: function(): identifier
	BR_Win32_ScreenToClient: function(hwnd: identifier, xIn: integer, yIn: integer): (integer, integer)
	BR_Win32_SendMessage: function(hwnd: identifier, msg: integer, wParam: integer, lParam: integer): integer
	BR_Win32_SetFocus: function(hwnd: identifier): identifier
	BR_Win32_SetForegroundWindow: function(hwnd: identifier): integer
	BR_Win32_SetWindowLong: function(hwnd: identifier, index: integer, newLong: integer): integer
	BR_Win32_SetWindowPos: function(hwnd: identifier, hwndInsertAfter: string, x: integer, y: integer, width: integer, height: integer, flags: integer): boolean
	BR_Win32_ShellExecute: function(operation: string, file: string, parameters: string, directory: string, showFlags: integer): integer
	BR_Win32_ShowWindow: function(hwnd: identifier, cmdShow: integer): boolean
	BR_Win32_StringToHwnd: function(string: string): identifier
	BR_Win32_WindowFromPoint: function(x: integer, y: integer): identifier
	BR_Win32_WritePrivateProfileString: function(sectionName: string, keyName: string, value: string, filePath: string): boolean
	Blink_GetAudioBufferTimingInfo: function(): (integer, number, number)
	Blink_GetBeatAtTime: function(time: number, quantum: number): number
	Blink_GetClockNow: function(): number
	Blink_GetEnabled: function(): boolean
	Blink_GetMaster: function(): boolean
	Blink_GetNumPeers: function(): integer
	Blink_GetPhaseAtTime: function(time: number, quantum: number): number
	Blink_GetPlaying: function(): boolean
	Blink_GetPuppet: function(): boolean
	Blink_GetQuantum: function(): number
	Blink_GetStartStopSyncEnabled: function(): boolean
	Blink_GetTempo: function(): number
	Blink_GetTimeAtBeat: function(beat: number, quantum: number): number
	Blink_GetTimeForPlaying: function(): number
	Blink_GetTimelineOffset: function(): number
	Blink_GetVersion: function(): number
	Blink_SetBeatAtStartPlayingTimeRequest: function(beat: number, quantum: number)
	Blink_SetBeatAtTimeForce: function(bpm: number, time: number, quantum: number)
	Blink_SetBeatAtTimeRequest: function(bpm: number, time: number, quantum: number)
	Blink_SetCaptureTransportCommands: function(enable: boolean)
	Blink_SetEnabled: function(enable: boolean)
	Blink_SetLaunchOffset: function(offset: number)
	Blink_SetMaster: function(enable: boolean)
	Blink_SetPlaying: function(playing: boolean, time: number)
	Blink_SetPlayingAndBeatAtTimeRequest: function(playing: boolean, time: number, beat: number, quantum: number)
	Blink_SetPuppet: function(enable: boolean, localTempoPushEnabledIn?: boolean)
	Blink_SetQuantum: function(quantum: number)
	Blink_SetStartStopSyncEnabled: function(enable: boolean)
	Blink_SetTempo: function(bpm: number)
	Blink_SetTempoAtTime: function(bpm: number, time: number)
	Blink_StartStop: function()
	CF_CreatePreview: function(source: PCM_source): CF_Preview
	CF_EnumMediaSourceCues: function(src: PCM_source, index: integer): (integer, number, number, boolean, string, boolean)
	CF_EnumSelectedFX: function(hwnd: FxChain, index: integer): integer
	CF_EnumerateActions: function(section: integer, index: integer): (integer, string)
	CF_ExportMediaSource: function(src: PCM_source, fn: string): boolean
	CF_GetClipboard: function(): string
	CF_GetClipboardBig: function(output: WDL_FastString): string
	CF_GetCommandText: function(section: integer, command: integer): string
	CF_GetCustomColor: function(index: integer): integer
	CF_GetFocusedFXChain: function(): FxChain
	CF_GetMediaSourceBitDepth: function(src: PCM_source): integer
	CF_GetMediaSourceBitRate: function(src: PCM_source): number
	CF_GetMediaSourceMetadata: function(src: PCM_source, name: string, out: string): (boolean, string)
	CF_GetMediaSourceOnline: function(src: PCM_source): boolean
	CF_GetMediaSourceRPP: function(src: PCM_source): (boolean, string)
	CF_GetSWSVersion: function(): string
	CF_GetTakeFXChain: function(take: MediaItem_Take): FxChain
	CF_GetTrackFXChain: function(track: MediaTrack): FxChain
	CF_GetTrackFXChainEx: function(project: ReaProject | integer, track: MediaTrack, wantInputChain: boolean): FxChain
	CF_LocateInExplorer: function(file: string): boolean
	CF_NormalizeUTF8: function(input: string, mode: integer): string
	CF_PCM_Source_SetSectionInfo: function(section: PCM_source, source: PCM_source, offset: number, length: number, reverse: boolean, fadeIn?: number): boolean
	CF_Preview_GetOutputTrack: function(preview: CF_Preview): MediaTrack
	CF_Preview_GetPeak: function(preview: CF_Preview, channel: integer): (boolean, number)
	CF_Preview_GetValue: function(preview: CF_Preview, name: string): (boolean, number)
	CF_Preview_Play: function(preview: CF_Preview): boolean
	CF_Preview_SetOutputTrack: function(preview: CF_Preview, project: ReaProject | integer, track: MediaTrack): boolean
	CF_Preview_SetValue: function(preview: CF_Preview, name: string, newValue: number): boolean
	CF_Preview_Stop: function(preview: CF_Preview): boolean
	CF_Preview_StopAll: function()
	CF_SelectTakeFX: function(take: MediaItem_Take, index: integer): boolean
	CF_SelectTrackFX: function(track: MediaTrack, index: integer): boolean
	CF_SendActionShortcut: function(hwnd: identifier, section: integer, key: integer, modifiersIn?: integer): boolean
	CF_SetClipboard: function(str: string)
	CF_SetCustomColor: function(index: integer, color: integer)
	CF_SetMediaSourceOnline: function(src: PCM_source, set: boolean)
	CF_SetTcpScroll: function(track: MediaTrack, extraPixels: integer)
	CF_ShellExecute: function(file: string): boolean
	DataSource_Close: function(source: DataSource): boolean
	DataSource_CloseAll: function(): integer
	DataSource_GetCell: function(source: DataSource, sheet_name: string, row: integer, column: integer): (boolean, string)
	DataSource_GetInfo: function(source: DataSource): (boolean, string)
	DataSource_GetRows: function(source: DataSource, sheet_name: string, start_row: integer, row_count: integer): (boolean, string)
	DataSource_GetSheetConfig: function(source: DataSource, sheet_name: string): (boolean, string)
	DataSource_GetVersion: function(): (boolean, string)
	DataSource_ListSheets: function(file_path: string): (boolean, string)
	DataSource_Open: function(file_path: string): (DataSource, string)
	DataSource_OpenDocs: function(): (boolean, string)
	DataSource_Parse: function(file_path: string, options_json?: string): (boolean, string)
	FNG_AddMidiNote: function(midiTake: RprMidiTake): RprMidiNote
	FNG_AllocMidiTake: function(take: MediaItem_Take): RprMidiTake
	FNG_CountMidiNotes: function(midiTake: RprMidiTake): integer
	FNG_FreeMidiTake: function(midiTake: RprMidiTake)
	FNG_GetMidiNote: function(midiTake: RprMidiTake, index: integer): RprMidiNote
	FNG_GetMidiNoteIntProperty: function(midiNote: RprMidiNote, property: string): integer
	FNG_SetMidiNoteIntProperty: function(midiNote: RprMidiNote, property: string, value: integer)
	Fab_Clear: function(idStringIn?: string): boolean
	Fab_Do: function(command: integer, val: integer): boolean
	Fab_Dump: function()
	Fab_Get: function(command: integer): (boolean, integer, integer)
	Fab_Map: function(fxId: string, command: integer, paramId: string, control: integer, bandsIn?: integer, stepIn?: number, accelIn?: number, minvalIn?: number, maxvalIn?: number): boolean
	GU_Config_Read: function(fileName: string, category: string, key: string): (boolean, string)
	GU_Config_Write: function(fileName: string, category: string, key: string, value: string): boolean
	GU_Filesystem_CountMediaFiles: function(path: string, flags: integer): (integer, number)
	GU_Filesystem_EnumerateMediaFiles: function(path: string, flags: integer): string
	GU_Filesystem_FindFileInPath: function(path: string, fileName: string): string
	GU_Filesystem_PathExists: function(path: string): boolean
	GU_GUtilitiesAPI_GetVersion: function(): string
	GU_PCM_Source_GetSampleValue: function(source: PCM_source, time: number): number
	GU_PCM_Source_HasRegion: function(source: PCM_source): boolean
	GU_PCM_Source_IsMono: function(source: PCM_source): boolean
	GU_PCM_Source_TimeToPeak: function(source: PCM_source, bufferSize: integer, threshold: number): number
	GU_PCM_Source_TimeToPeakR: function(source: PCM_source, bufferSize: integer, threshold: number): number
	GU_PCM_Source_TimeToRMS: function(source: PCM_source, bufferSize: integer, threshold: number): number
	GU_PCM_Source_TimeToRMSR: function(source: PCM_source, bufferSize: integer, threshold: number): number
	GU_WildcardParseTake: function(take: MediaItem_Take, input: string): string
	ImGui_AcceptDragDropPayload: function(ctx: ImGui_Context, arg2: string, flagsIn?: integer): (boolean, string)
	ImGui_AcceptDragDropPayloadFiles: function(ctx: ImGui_Context, flagsIn?: integer): (boolean, integer)
	ImGui_AcceptDragDropPayloadRGB: function(ctx: ImGui_Context, flagsIn?: integer): (boolean, integer)
	ImGui_AcceptDragDropPayloadRGBA: function(ctx: ImGui_Context, flagsIn?: integer): (boolean, integer)
	ImGui_AlignTextToFramePadding: function(ctx: ImGui_Context)
	ImGui_ArrowButton: function(ctx: ImGui_Context, str_id: string, dir: integer): boolean
	ImGui_Attach: function(ctx: ImGui_Context, obj: ImGui_Resource)
	ImGui_Begin: function(ctx: ImGui_Context, name: string, p_open?: boolean, flagsIn?: integer): (boolean, boolean)
	ImGui_BeginChild: function(ctx: ImGui_Context, str_id: string, size_wIn?: number, size_hIn?: number, child_flagsIn?: integer, window_flagsIn?: integer): boolean
	ImGui_BeginCombo: function(ctx: ImGui_Context, label: string, preview_value: string, flagsIn?: integer): boolean
	ImGui_BeginDisabled: function(ctx: ImGui_Context, disabledIn?: boolean)
	ImGui_BeginDragDropSource: function(ctx: ImGui_Context, flagsIn?: integer): boolean
	ImGui_BeginDragDropTarget: function(ctx: ImGui_Context): boolean
	ImGui_BeginGroup: function(ctx: ImGui_Context)
	ImGui_BeginItemTooltip: function(ctx: ImGui_Context): boolean
	ImGui_BeginListBox: function(ctx: ImGui_Context, label: string, size_wIn?: number, size_hIn?: number): boolean
	ImGui_BeginMenu: function(ctx: ImGui_Context, label: string, enabledIn?: boolean): boolean
	ImGui_BeginMenuBar: function(ctx: ImGui_Context): boolean
	ImGui_BeginPopup: function(ctx: ImGui_Context, str_id: string, flagsIn?: integer): boolean
	ImGui_BeginPopupContextItem: function(ctx: ImGui_Context, str_idIn?: string, popup_flagsIn?: integer): boolean
	ImGui_BeginPopupContextWindow: function(ctx: ImGui_Context, str_idIn?: string, popup_flagsIn?: integer): boolean
	ImGui_BeginPopupModal: function(ctx: ImGui_Context, name: string, p_open?: boolean, flagsIn?: integer): (boolean, boolean)
	ImGui_BeginTabBar: function(ctx: ImGui_Context, str_id: string, flagsIn?: integer): boolean
	ImGui_BeginTabItem: function(ctx: ImGui_Context, label: string, p_open?: boolean, flagsIn?: integer): (boolean, boolean)
	ImGui_BeginTable: function(ctx: ImGui_Context, str_id: string, columns: integer, flagsIn?: integer, outer_size_wIn?: number, outer_size_hIn?: number, inner_widthIn?: number): boolean
	ImGui_BeginTooltip: function(ctx: ImGui_Context): boolean
	ImGui_Bullet: function(ctx: ImGui_Context)
	ImGui_BulletText: function(ctx: ImGui_Context, text: string)
	ImGui_Button: function(ctx: ImGui_Context, label: string, size_wIn?: number, size_hIn?: number): boolean
	ImGui_ButtonFlags_EnableNav: function(): integer
	ImGui_ButtonFlags_MouseButtonLeft: function(): integer
	ImGui_ButtonFlags_MouseButtonMiddle: function(): integer
	ImGui_ButtonFlags_MouseButtonRight: function(): integer
	ImGui_ButtonFlags_None: function(): integer
	ImGui_CalcItemWidth: function(ctx: ImGui_Context): number
	ImGui_CalcTextSize: function(ctx: ImGui_Context, text: string, hide_text_after_double_hashIn?: boolean, wrap_widthIn?: number): (number, number)
	ImGui_Checkbox: function(ctx: ImGui_Context, label: string, v: boolean): (boolean, boolean)
	ImGui_CheckboxFlags: function(ctx: ImGui_Context, label: string, flags: integer, flags_value: integer): (boolean, integer)
	ImGui_ChildFlags_AlwaysAutoResize: function(): integer
	ImGui_ChildFlags_AlwaysUseWindowPadding: function(): integer
	ImGui_ChildFlags_AutoResizeX: function(): integer
	ImGui_ChildFlags_AutoResizeY: function(): integer
	ImGui_ChildFlags_Borders: function(): integer
	ImGui_ChildFlags_FrameStyle: function(): integer
	ImGui_ChildFlags_NavFlattened: function(): integer
	ImGui_ChildFlags_None: function(): integer
	ImGui_ChildFlags_ResizeX: function(): integer
	ImGui_ChildFlags_ResizeY: function(): integer
	ImGui_CloseCurrentPopup: function(ctx: ImGui_Context)
	ImGui_Col_Border: function(): integer
	ImGui_Col_BorderShadow: function(): integer
	ImGui_Col_Button: function(): integer
	ImGui_Col_ButtonActive: function(): integer
	ImGui_Col_ButtonHovered: function(): integer
	ImGui_Col_CheckMark: function(): integer
	ImGui_Col_ChildBg: function(): integer
	ImGui_Col_DockingEmptyBg: function(): integer
	ImGui_Col_DockingPreview: function(): integer
	ImGui_Col_DragDropTarget: function(): integer
	ImGui_Col_FrameBg: function(): integer
	ImGui_Col_FrameBgActive: function(): integer
	ImGui_Col_FrameBgHovered: function(): integer
	ImGui_Col_Header: function(): integer
	ImGui_Col_HeaderActive: function(): integer
	ImGui_Col_HeaderHovered: function(): integer
	ImGui_Col_InputTextCursor: function(): integer
	ImGui_Col_MenuBarBg: function(): integer
	ImGui_Col_ModalWindowDimBg: function(): integer
	ImGui_Col_NavCursor: function(): integer
	ImGui_Col_NavWindowingDimBg: function(): integer
	ImGui_Col_NavWindowingHighlight: function(): integer
	ImGui_Col_PlotHistogram: function(): integer
	ImGui_Col_PlotHistogramHovered: function(): integer
	ImGui_Col_PlotLines: function(): integer
	ImGui_Col_PlotLinesHovered: function(): integer
	ImGui_Col_PopupBg: function(): integer
	ImGui_Col_ResizeGrip: function(): integer
	ImGui_Col_ResizeGripActive: function(): integer
	ImGui_Col_ResizeGripHovered: function(): integer
	ImGui_Col_ScrollbarBg: function(): integer
	ImGui_Col_ScrollbarGrab: function(): integer
	ImGui_Col_ScrollbarGrabActive: function(): integer
	ImGui_Col_ScrollbarGrabHovered: function(): integer
	ImGui_Col_Separator: function(): integer
	ImGui_Col_SeparatorActive: function(): integer
	ImGui_Col_SeparatorHovered: function(): integer
	ImGui_Col_SliderGrab: function(): integer
	ImGui_Col_SliderGrabActive: function(): integer
	ImGui_Col_Tab: function(): integer
	ImGui_Col_TabDimmed: function(): integer
	ImGui_Col_TabDimmedSelected: function(): integer
	ImGui_Col_TabDimmedSelectedOverline: function(): integer
	ImGui_Col_TabHovered: function(): integer
	ImGui_Col_TabSelected: function(): integer
	ImGui_Col_TabSelectedOverline: function(): integer
	ImGui_Col_TableBorderLight: function(): integer
	ImGui_Col_TableBorderStrong: function(): integer
	ImGui_Col_TableHeaderBg: function(): integer
	ImGui_Col_TableRowBg: function(): integer
	ImGui_Col_TableRowBgAlt: function(): integer
	ImGui_Col_Text: function(): integer
	ImGui_Col_TextDisabled: function(): integer
	ImGui_Col_TextLink: function(): integer
	ImGui_Col_TextSelectedBg: function(): integer
	ImGui_Col_TitleBg: function(): integer
	ImGui_Col_TitleBgActive: function(): integer
	ImGui_Col_TitleBgCollapsed: function(): integer
	ImGui_Col_TreeLines: function(): integer
	ImGui_Col_WindowBg: function(): integer
	ImGui_CollapsingHeader: function(ctx: ImGui_Context, label: string, p_visible?: boolean, flagsIn?: integer): (boolean, boolean)
	ImGui_ColorButton: function(ctx: ImGui_Context, desc_id: string, col_rgba: integer, flagsIn?: integer, size_wIn?: number, size_hIn?: number): boolean
	ImGui_ColorConvertDouble4ToU32: function(r: number, g: number, b: number, a: number): integer
	ImGui_ColorConvertHSVtoRGB: function(h: number, s: number, v: number): (number, number, number)
	ImGui_ColorConvertNative: function(rgb: integer): integer
	ImGui_ColorConvertRGBtoHSV: function(r: number, g: number, b: number): (number, number, number)
	ImGui_ColorConvertU32ToDouble4: function(rgba: integer): (number, number, number, number)
	ImGui_ColorEdit3: function(ctx: ImGui_Context, label: string, col_rgb: integer, flagsIn?: integer): (boolean, integer)
	ImGui_ColorEdit4: function(ctx: ImGui_Context, label: string, col_rgba: integer, flagsIn?: integer): (boolean, integer)
	ImGui_ColorEditFlags_AlphaBar: function(): integer
	ImGui_ColorEditFlags_AlphaNoBg: function(): integer
	ImGui_ColorEditFlags_AlphaOpaque: function(): integer
	ImGui_ColorEditFlags_AlphaPreviewHalf: function(): integer
	ImGui_ColorEditFlags_DisplayHSV: function(): integer
	ImGui_ColorEditFlags_DisplayHex: function(): integer
	ImGui_ColorEditFlags_DisplayRGB: function(): integer
	ImGui_ColorEditFlags_Float: function(): integer
	ImGui_ColorEditFlags_InputHSV: function(): integer
	ImGui_ColorEditFlags_InputRGB: function(): integer
	ImGui_ColorEditFlags_NoAlpha: function(): integer
	ImGui_ColorEditFlags_NoBorder: function(): integer
	ImGui_ColorEditFlags_NoDragDrop: function(): integer
	ImGui_ColorEditFlags_NoInputs: function(): integer
	ImGui_ColorEditFlags_NoLabel: function(): integer
	ImGui_ColorEditFlags_NoOptions: function(): integer
	ImGui_ColorEditFlags_NoPicker: function(): integer
	ImGui_ColorEditFlags_NoSidePreview: function(): integer
	ImGui_ColorEditFlags_NoSmallPreview: function(): integer
	ImGui_ColorEditFlags_NoTooltip: function(): integer
	ImGui_ColorEditFlags_None: function(): integer
	ImGui_ColorEditFlags_PickerHueBar: function(): integer
	ImGui_ColorEditFlags_PickerHueWheel: function(): integer
	ImGui_ColorEditFlags_Uint8: function(): integer
	ImGui_ColorPicker3: function(ctx: ImGui_Context, label: string, col_rgb: integer, flagsIn?: integer): (boolean, integer)
	ImGui_ColorPicker4: function(ctx: ImGui_Context, label: string, col_rgba: integer, flagsIn?: integer, ref_colIn?: integer): (boolean, integer)
	ImGui_Combo: function(ctx: ImGui_Context, label: string, current_item: integer, items: string, popup_max_height_in_itemsIn?: integer): (boolean, integer)
	ImGui_ComboFlags_HeightLarge: function(): integer
	ImGui_ComboFlags_HeightLargest: function(): integer
	ImGui_ComboFlags_HeightRegular: function(): integer
	ImGui_ComboFlags_HeightSmall: function(): integer
	ImGui_ComboFlags_NoArrowButton: function(): integer
	ImGui_ComboFlags_NoPreview: function(): integer
	ImGui_ComboFlags_None: function(): integer
	ImGui_ComboFlags_PopupAlignLeft: function(): integer
	ImGui_ComboFlags_WidthFitPreview: function(): integer
	ImGui_Cond_Always: function(): integer
	ImGui_Cond_Appearing: function(): integer
	ImGui_Cond_FirstUseEver: function(): integer
	ImGui_Cond_Once: function(): integer
	ImGui_ConfigFlags_DockingEnable: function(): integer
	ImGui_ConfigFlags_NavEnableKeyboard: function(): integer
	ImGui_ConfigFlags_NoKeyboard: function(): integer
	ImGui_ConfigFlags_NoMouse: function(): integer
	ImGui_ConfigFlags_NoMouseCursorChange: function(): integer
	ImGui_ConfigFlags_NoSavedSettings: function(): integer
	ImGui_ConfigFlags_None: function(): integer
	ImGui_ConfigVar_DebugBeginReturnValueLoop: function(): integer
	ImGui_ConfigVar_DebugBeginReturnValueOnce: function(): integer
	ImGui_ConfigVar_DebugHighlightIdConflicts: function(): integer
	ImGui_ConfigVar_DockingNoSplit: function(): integer
	ImGui_ConfigVar_DockingTransparentPayload: function(): integer
	ImGui_ConfigVar_DockingWithShift: function(): integer
	ImGui_ConfigVar_DragClickToInputText: function(): integer
	ImGui_ConfigVar_Flags: function(): integer
	ImGui_ConfigVar_HoverDelayNormal: function(): integer
	ImGui_ConfigVar_HoverDelayShort: function(): integer
	ImGui_ConfigVar_HoverFlagsForTooltipMouse: function(): integer
	ImGui_ConfigVar_HoverFlagsForTooltipNav: function(): integer
	ImGui_ConfigVar_HoverStationaryDelay: function(): integer
	ImGui_ConfigVar_InputTextCursorBlink: function(): integer
	ImGui_ConfigVar_InputTextEnterKeepActive: function(): integer
	ImGui_ConfigVar_InputTrickleEventQueue: function(): integer
	ImGui_ConfigVar_KeyRepeatDelay: function(): integer
	ImGui_ConfigVar_KeyRepeatRate: function(): integer
	ImGui_ConfigVar_MacOSXBehaviors: function(): integer
	ImGui_ConfigVar_MouseDoubleClickMaxDist: function(): integer
	ImGui_ConfigVar_MouseDoubleClickTime: function(): integer
	ImGui_ConfigVar_MouseDragThreshold: function(): integer
	ImGui_ConfigVar_NavCaptureKeyboard: function(): integer
	ImGui_ConfigVar_NavCursorVisibleAlways: function(): integer
	ImGui_ConfigVar_NavCursorVisibleAuto: function(): integer
	ImGui_ConfigVar_NavEscapeClearFocusItem: function(): integer
	ImGui_ConfigVar_NavEscapeClearFocusWindow: function(): integer
	ImGui_ConfigVar_NavMoveSetMousePos: function(): integer
	ImGui_ConfigVar_ScrollbarScrollByPage: function(): integer
	ImGui_ConfigVar_ViewportsNoDecoration: function(): integer
	ImGui_ConfigVar_WindowsMoveFromTitleBarOnly: function(): integer
	ImGui_ConfigVar_WindowsResizeFromEdges: function(): integer
	ImGui_CreateContext: function(label: string, config_flagsIn?: integer): ImGui_Context
	ImGui_CreateDrawListSplitter: function(draw_list: ImGui_DrawList): ImGui_DrawListSplitter
	ImGui_CreateFont: function(family: string, flagsIn?: integer): ImGui_Font
	ImGui_CreateFontFromFile: function(file: string, indexIn?: integer, flagsIn?: integer): ImGui_Font
	ImGui_CreateFontFromMem: function(data: string, indexIn?: integer, flagsIn?: integer): ImGui_Font
	ImGui_CreateFunctionFromEEL: function(code: string): ImGui_Function
	ImGui_CreateImage: function(file: string, flagsIn?: integer): ImGui_Image_t
	ImGui_CreateImageFromLICE: function(bitmap: LICE_IBitmap, flagsIn?: integer): ImGui_Image_t
	ImGui_CreateImageFromMem: function(data: string, flagsIn?: integer): ImGui_Image_t
	ImGui_CreateImageFromSize: function(width: integer, height: integer, flagsIn?: integer): ImGui_Image_t
	ImGui_CreateImageSet: function(): ImGui_ImageSet
	ImGui_CreateListClipper: function(ctx: ImGui_Context): ImGui_ListClipper
	ImGui_CreateTextFilter: function(default_filterIn?: string): ImGui_TextFilter
	ImGui_DebugFlashStyleColor: function(ctx: ImGui_Context, idx: integer)
	ImGui_DebugLog: function(ctx: ImGui_Context, text: string)
	ImGui_DebugStartItemPicker: function(ctx: ImGui_Context)
	ImGui_DebugTextEncoding: function(ctx: ImGui_Context, text: string)
	ImGui_Detach: function(ctx: ImGui_Context, obj: ImGui_Resource)
	ImGui_Dir_Down: function(): integer
	ImGui_Dir_Left: function(): integer
	ImGui_Dir_None: function(): integer
	ImGui_Dir_Right: function(): integer
	ImGui_Dir_Up: function(): integer
	ImGui_DragDouble: function(ctx: ImGui_Context, label: string, v: number, v_speedIn?: number, v_minIn?: number, v_maxIn?: number, formatIn?: string, flagsIn?: integer): (boolean, number)
	ImGui_DragDouble2: function(ctx: ImGui_Context, label: string, v1: number, v2: number, v_speedIn?: number, v_minIn?: number, v_maxIn?: number, formatIn?: string, flagsIn?: integer): (boolean, number, number)
	ImGui_DragDouble3: function(ctx: ImGui_Context, label: string, v1: number, v2: number, v3: number, v_speedIn?: number, v_minIn?: number, v_maxIn?: number, formatIn?: string, flagsIn?: integer): (boolean, number, number, number)
	ImGui_DragDouble4: function(ctx: ImGui_Context, label: string, v1: number, v2: number, v3: number, v4: number, v_speedIn?: number, v_minIn?: number, v_maxIn?: number, formatIn?: string, flagsIn?: integer): (boolean, number, number, number, number)
	ImGui_DragDoubleN: function(ctx: ImGui_Context, label: string, values: reaper_array, speedIn?: number, minIn?: number, maxIn?: number, formatIn?: string, flagsIn?: integer): boolean
	ImGui_DragDropFlags_AcceptBeforeDelivery: function(): integer
	ImGui_DragDropFlags_AcceptNoDrawDefaultRect: function(): integer
	ImGui_DragDropFlags_AcceptNoPreviewTooltip: function(): integer
	ImGui_DragDropFlags_AcceptPeekOnly: function(): integer
	ImGui_DragDropFlags_None: function(): integer
	ImGui_DragDropFlags_PayloadAutoExpire: function(): integer
	ImGui_DragDropFlags_SourceAllowNullID: function(): integer
	ImGui_DragDropFlags_SourceExtern: function(): integer
	ImGui_DragDropFlags_SourceNoDisableHover: function(): integer
	ImGui_DragDropFlags_SourceNoHoldToOpenOthers: function(): integer
	ImGui_DragDropFlags_SourceNoPreviewTooltip: function(): integer
	ImGui_DragFloatRange2: function(ctx: ImGui_Context, label: string, v_current_min: number, v_current_max: number, v_speedIn?: number, v_minIn?: number, v_maxIn?: number, formatIn?: string, format_maxIn?: string, flagsIn?: integer): (boolean, number, number)
	ImGui_DragInt: function(ctx: ImGui_Context, label: string, v: integer, v_speedIn?: number, v_minIn?: integer, v_maxIn?: integer, formatIn?: string, flagsIn?: integer): (boolean, integer)
	ImGui_DragInt2: function(ctx: ImGui_Context, label: string, v1: integer, v2: integer, v_speedIn?: number, v_minIn?: integer, v_maxIn?: integer, formatIn?: string, flagsIn?: integer): (boolean, integer, integer)
	ImGui_DragInt3: function(ctx: ImGui_Context, label: string, v1: integer, v2: integer, v3: integer, v_speedIn?: number, v_minIn?: integer, v_maxIn?: integer, formatIn?: string, flagsIn?: integer): (boolean, integer, integer, integer)
	ImGui_DragInt4: function(ctx: ImGui_Context, label: string, v1: integer, v2: integer, v3: integer, v4: integer, v_speedIn?: number, v_minIn?: integer, v_maxIn?: integer, formatIn?: string, flagsIn?: integer): (boolean, integer, integer, integer, integer)
	ImGui_DragIntRange2: function(ctx: ImGui_Context, label: string, v_current_min: integer, v_current_max: integer, v_speedIn?: number, v_minIn?: integer, v_maxIn?: integer, formatIn?: string, format_maxIn?: string, flagsIn?: integer): (boolean, integer, integer)
	ImGui_DrawFlags_Closed: function(): integer
	ImGui_DrawFlags_None: function(): integer
	ImGui_DrawFlags_RoundCornersAll: function(): integer
	ImGui_DrawFlags_RoundCornersBottom: function(): integer
	ImGui_DrawFlags_RoundCornersBottomLeft: function(): integer
	ImGui_DrawFlags_RoundCornersBottomRight: function(): integer
	ImGui_DrawFlags_RoundCornersLeft: function(): integer
	ImGui_DrawFlags_RoundCornersNone: function(): integer
	ImGui_DrawFlags_RoundCornersRight: function(): integer
	ImGui_DrawFlags_RoundCornersTop: function(): integer
	ImGui_DrawFlags_RoundCornersTopLeft: function(): integer
	ImGui_DrawFlags_RoundCornersTopRight: function(): integer
	ImGui_DrawListSplitter_Clear: function(splitter: ImGui_DrawListSplitter)
	ImGui_DrawListSplitter_Merge: function(splitter: ImGui_DrawListSplitter)
	ImGui_DrawListSplitter_SetCurrentChannel: function(splitter: ImGui_DrawListSplitter, channel_idx: integer)
	ImGui_DrawListSplitter_Split: function(splitter: ImGui_DrawListSplitter, count: integer)
	ImGui_DrawList_AddBezierCubic: function(draw_list: ImGui_DrawList, p1_x: number, p1_y: number, p2_x: number, p2_y: number, p3_x: number, p3_y: number, p4_x: number, p4_y: number, col_rgba: integer, thickness: number, num_segmentsIn?: integer)
	ImGui_DrawList_AddBezierQuadratic: function(draw_list: ImGui_DrawList, p1_x: number, p1_y: number, p2_x: number, p2_y: number, p3_x: number, p3_y: number, col_rgba: integer, thickness: number, num_segmentsIn?: integer)
	ImGui_DrawList_AddCircle: function(draw_list: ImGui_DrawList, center_x: number, center_y: number, radius: number, col_rgba: integer, num_segmentsIn?: integer, thicknessIn?: number)
	ImGui_DrawList_AddCircleFilled: function(draw_list: ImGui_DrawList, center_x: number, center_y: number, radius: number, col_rgba: integer, num_segmentsIn?: integer)
	ImGui_DrawList_AddConcavePolyFilled: function(draw_list: ImGui_DrawList, points: reaper_array, col_rgba: integer)
	ImGui_DrawList_AddConvexPolyFilled: function(draw_list: ImGui_DrawList, points: reaper_array, col_rgba: integer)
	ImGui_DrawList_AddEllipse: function(draw_list: ImGui_DrawList, center_x: number, center_y: number, radius_x: number, radius_y: number, col_rgba: integer, rotIn?: number, num_segmentsIn?: integer, thicknessIn?: number)
	ImGui_DrawList_AddEllipseFilled: function(draw_list: ImGui_DrawList, center_x: number, center_y: number, radius_x: number, radius_y: number, col_rgba: integer, rotIn?: number, num_segmentsIn?: integer)
	ImGui_DrawList_AddImage: function(draw_list: ImGui_DrawList, image: ImGui_Image_t, p_min_x: number, p_min_y: number, p_max_x: number, p_max_y: number, uv_min_xIn?: number, uv_min_yIn?: number, uv_max_xIn?: number, uv_max_yIn?: number, col_rgbaIn?: integer)
	ImGui_DrawList_AddImageQuad: function(draw_list: ImGui_DrawList, image: ImGui_Image_t, p1_x: number, p1_y: number, p2_x: number, p2_y: number, p3_x: number, p3_y: number, p4_x: number, p4_y: number, uv1_xIn?: number, uv1_yIn?: number, uv2_xIn?: number, uv2_yIn?: number, uv3_xIn?: number, uv3_yIn?: number, uv4_xIn?: number, uv4_yIn?: number, col_rgbaIn?: integer)
	ImGui_DrawList_AddImageRounded: function(draw_list: ImGui_DrawList, image: ImGui_Image_t, p_min_x: number, p_min_y: number, p_max_x: number, p_max_y: number, uv_min_x: number, uv_min_y: number, uv_max_x: number, uv_max_y: number, col_rgba: integer, rounding: number, flagsIn?: integer)
	ImGui_DrawList_AddLine: function(draw_list: ImGui_DrawList, p1_x: number, p1_y: number, p2_x: number, p2_y: number, col_rgba: integer, thicknessIn?: number)
	ImGui_DrawList_AddNgon: function(draw_list: ImGui_DrawList, center_x: number, center_y: number, radius: number, col_rgba: integer, num_segments: integer, thicknessIn?: number)
	ImGui_DrawList_AddNgonFilled: function(draw_list: ImGui_DrawList, center_x: number, center_y: number, radius: number, col_rgba: integer, num_segments: integer)
	ImGui_DrawList_AddPolyline: function(draw_list: ImGui_DrawList, points: reaper_array, col_rgba: integer, flags: integer, thickness: number)
	ImGui_DrawList_AddQuad: function(draw_list: ImGui_DrawList, p1_x: number, p1_y: number, p2_x: number, p2_y: number, p3_x: number, p3_y: number, p4_x: number, p4_y: number, col_rgba: integer, thicknessIn?: number)
	ImGui_DrawList_AddQuadFilled: function(draw_list: ImGui_DrawList, p1_x: number, p1_y: number, p2_x: number, p2_y: number, p3_x: number, p3_y: number, p4_x: number, p4_y: number, col_rgba: integer)
	ImGui_DrawList_AddRect: function(draw_list: ImGui_DrawList, p_min_x: number, p_min_y: number, p_max_x: number, p_max_y: number, col_rgba: integer, roundingIn?: number, flagsIn?: integer, thicknessIn?: number)
	ImGui_DrawList_AddRectFilled: function(draw_list: ImGui_DrawList, p_min_x: number, p_min_y: number, p_max_x: number, p_max_y: number, col_rgba: integer, roundingIn?: number, flagsIn?: integer)
	ImGui_DrawList_AddRectFilledMultiColor: function(draw_list: ImGui_DrawList, p_min_x: number, p_min_y: number, p_max_x: number, p_max_y: number, col_upr_left: integer, col_upr_right: integer, col_bot_right: integer, col_bot_left: integer)
	ImGui_DrawList_AddText: function(draw_list: ImGui_DrawList, x: number, y: number, col_rgba: integer, text: string)
	ImGui_DrawList_AddTextEx: function(draw_list: ImGui_DrawList, font: ImGui_Font, font_size: number, pos_x: number, pos_y: number, col_rgba: integer, text: string, wrap_widthIn?: number, cpu_fine_clip_rect_min_xIn?: number, cpu_fine_clip_rect_min_yIn?: number, cpu_fine_clip_rect_max_xIn?: number, cpu_fine_clip_rect_max_yIn?: number)
	ImGui_DrawList_AddTriangle: function(draw_list: ImGui_DrawList, p1_x: number, p1_y: number, p2_x: number, p2_y: number, p3_x: number, p3_y: number, col_rgba: integer, thicknessIn?: number)
	ImGui_DrawList_AddTriangleFilled: function(draw_list: ImGui_DrawList, p1_x: number, p1_y: number, p2_x: number, p2_y: number, p3_x: number, p3_y: number, col_rgba: integer)
	ImGui_DrawList_PathArcTo: function(draw_list: ImGui_DrawList, center_x: number, center_y: number, radius: number, a_min: number, a_max: number, num_segmentsIn?: integer)
	ImGui_DrawList_PathArcToFast: function(draw_list: ImGui_DrawList, center_x: number, center_y: number, radius: number, a_min_of_12: integer, a_max_of_12: integer)
	ImGui_DrawList_PathBezierCubicCurveTo: function(draw_list: ImGui_DrawList, p2_x: number, p2_y: number, p3_x: number, p3_y: number, p4_x: number, p4_y: number, num_segmentsIn?: integer)
	ImGui_DrawList_PathBezierQuadraticCurveTo: function(draw_list: ImGui_DrawList, p2_x: number, p2_y: number, p3_x: number, p3_y: number, num_segmentsIn?: integer)
	ImGui_DrawList_PathClear: function(draw_list: ImGui_DrawList)
	ImGui_DrawList_PathEllipticalArcTo: function(draw_list: ImGui_DrawList, center_x: number, center_y: number, radius_x: number, radius_y: number, rot: number, a_min: number, a_max: number, num_segmentsIn?: integer)
	ImGui_DrawList_PathFillConcave: function(draw_list: ImGui_DrawList, col_rgba: integer)
	ImGui_DrawList_PathFillConvex: function(draw_list: ImGui_DrawList, col_rgba: integer)
	ImGui_DrawList_PathLineTo: function(draw_list: ImGui_DrawList, pos_x: number, pos_y: number)
	ImGui_DrawList_PathRect: function(draw_list: ImGui_DrawList, rect_min_x: number, rect_min_y: number, rect_max_x: number, rect_max_y: number, roundingIn?: number, flagsIn?: integer)
	ImGui_DrawList_PathStroke: function(draw_list: ImGui_DrawList, col_rgba: integer, flagsIn?: integer, thicknessIn?: number)
	ImGui_DrawList_PopClipRect: function(draw_list: ImGui_DrawList)
	ImGui_DrawList_PushClipRect: function(draw_list: ImGui_DrawList, clip_rect_min_x: number, clip_rect_min_y: number, clip_rect_max_x: number, clip_rect_max_y: number, intersect_with_current_clip_rectIn?: boolean)
	ImGui_DrawList_PushClipRectFullScreen: function(draw_list: ImGui_DrawList)
	ImGui_Dummy: function(ctx: ImGui_Context, size_w: number, size_h: number)
	ImGui_End: function(ctx: ImGui_Context)
	ImGui_EndChild: function(ctx: ImGui_Context)
	ImGui_EndCombo: function(ctx: ImGui_Context)
	ImGui_EndDisabled: function(ctx: ImGui_Context)
	ImGui_EndDragDropSource: function(ctx: ImGui_Context)
	ImGui_EndDragDropTarget: function(ctx: ImGui_Context)
	ImGui_EndGroup: function(ctx: ImGui_Context)
	ImGui_EndListBox: function(ctx: ImGui_Context)
	ImGui_EndMenu: function(ctx: ImGui_Context)
	ImGui_EndMenuBar: function(ctx: ImGui_Context)
	ImGui_EndPopup: function(ctx: ImGui_Context)
	ImGui_EndTabBar: function(ctx: ImGui_Context)
	ImGui_EndTabItem: function(ctx: ImGui_Context)
	ImGui_EndTable: function(ctx: ImGui_Context)
	ImGui_EndTooltip: function(ctx: ImGui_Context)
	ImGui_FocusedFlags_AnyWindow: function(): integer
	ImGui_FocusedFlags_ChildWindows: function(): integer
	ImGui_FocusedFlags_DockHierarchy: function(): integer
	ImGui_FocusedFlags_NoPopupHierarchy: function(): integer
	ImGui_FocusedFlags_None: function(): integer
	ImGui_FocusedFlags_RootAndChildWindows: function(): integer
	ImGui_FocusedFlags_RootWindow: function(): integer
	ImGui_FontFlags_Bold: function(): integer
	ImGui_FontFlags_Italic: function(): integer
	ImGui_FontFlags_None: function(): integer
	ImGui_Function_Execute: function(func: ImGui_Function)
	ImGui_Function_GetValue: function(func: ImGui_Function, name: string): number
	ImGui_Function_GetValue_Array: function(func: ImGui_Function, name: string, values: reaper_array)
	ImGui_Function_GetValue_String: function(func: ImGui_Function, name: string): string
	ImGui_Function_SetValue: function(func: ImGui_Function, name: string, value: number)
	ImGui_Function_SetValue_Array: function(func: ImGui_Function, name: string, values: reaper_array)
	ImGui_Function_SetValue_String: function(func: ImGui_Function, name: string, value: string)
	ImGui_GetBackgroundDrawList: function(ctx: ImGui_Context): ImGui_DrawList
	ImGui_GetBuiltinPath: function(): string
	ImGui_GetClipboardText: function(ctx: ImGui_Context): string
	ImGui_GetColor: function(ctx: ImGui_Context, idx: integer, alpha_mulIn?: number): integer
	ImGui_GetColorEx: function(ctx: ImGui_Context, col_rgba: integer, alpha_mulIn?: number): integer
	ImGui_GetConfigVar: function(ctx: ImGui_Context, var_idx: integer): number
	ImGui_GetContentRegionAvail: function(ctx: ImGui_Context): (number, number)
	ImGui_GetCursorPos: function(ctx: ImGui_Context): (number, number)
	ImGui_GetCursorPosX: function(ctx: ImGui_Context): number
	ImGui_GetCursorPosY: function(ctx: ImGui_Context): number
	ImGui_GetCursorScreenPos: function(ctx: ImGui_Context): (number, number)
	ImGui_GetCursorStartPos: function(ctx: ImGui_Context): (number, number)
	ImGui_GetDeltaTime: function(ctx: ImGui_Context): number
	ImGui_GetDragDropPayload: function(ctx: ImGui_Context): (boolean, string, string, boolean, boolean)
	ImGui_GetDragDropPayloadFile: function(ctx: ImGui_Context, index: integer): (boolean, string)
	ImGui_GetFont: function(ctx: ImGui_Context): ImGui_Font
	ImGui_GetFontSize: function(ctx: ImGui_Context): number
	ImGui_GetForegroundDrawList: function(ctx: ImGui_Context): ImGui_DrawList
	ImGui_GetFrameCount: function(ctx: ImGui_Context): integer
	ImGui_GetFrameHeight: function(ctx: ImGui_Context): number
	ImGui_GetFrameHeightWithSpacing: function(ctx: ImGui_Context): number
	ImGui_GetFramerate: function(ctx: ImGui_Context): number
	ImGui_GetInputQueueCharacter: function(ctx: ImGui_Context, idx: integer): (boolean, integer)
	ImGui_GetItemRectMax: function(ctx: ImGui_Context): (number, number)
	ImGui_GetItemRectMin: function(ctx: ImGui_Context): (number, number)
	ImGui_GetItemRectSize: function(ctx: ImGui_Context): (number, number)
	ImGui_GetKeyDownDuration: function(ctx: ImGui_Context, key: integer): number
	ImGui_GetKeyMods: function(ctx: ImGui_Context): integer
	ImGui_GetKeyPressedAmount: function(ctx: ImGui_Context, key: integer, repeat_delay: number, rate: number): integer
	ImGui_GetMainViewport: function(ctx: ImGui_Context): ImGui_Viewport
	ImGui_GetMouseClickedCount: function(ctx: ImGui_Context, button: integer): integer
	ImGui_GetMouseClickedPos: function(ctx: ImGui_Context, button: integer): (number, number)
	ImGui_GetMouseCursor: function(ctx: ImGui_Context): integer
	ImGui_GetMouseDelta: function(ctx: ImGui_Context): (number, number)
	ImGui_GetMouseDownDuration: function(ctx: ImGui_Context, button: integer): number
	ImGui_GetMouseDragDelta: function(ctx: ImGui_Context, buttonIn?: integer, lock_thresholdIn?: number): (number, number)
	ImGui_GetMousePos: function(ctx: ImGui_Context): (number, number)
	ImGui_GetMousePosOnOpeningCurrentPopup: function(ctx: ImGui_Context): (number, number)
	ImGui_GetMouseWheel: function(ctx: ImGui_Context): (number, number)
	ImGui_GetScrollMaxX: function(ctx: ImGui_Context): number
	ImGui_GetScrollMaxY: function(ctx: ImGui_Context): number
	ImGui_GetScrollX: function(ctx: ImGui_Context): number
	ImGui_GetScrollY: function(ctx: ImGui_Context): number
	ImGui_GetStyleColor: function(ctx: ImGui_Context, idx: integer): integer
	ImGui_GetStyleVar: function(ctx: ImGui_Context, var_idx: integer): (number, number)
	ImGui_GetTextLineHeight: function(ctx: ImGui_Context): number
	ImGui_GetTextLineHeightWithSpacing: function(ctx: ImGui_Context): number
	ImGui_GetTime: function(ctx: ImGui_Context): number
	ImGui_GetTreeNodeToLabelSpacing: function(ctx: ImGui_Context): number
	ImGui_GetVersion: function(): (string, integer, string)
	ImGui_GetWindowDockID: function(ctx: ImGui_Context): integer
	ImGui_GetWindowDpiScale: function(ctx: ImGui_Context): number
	ImGui_GetWindowDrawList: function(ctx: ImGui_Context): ImGui_DrawList
	ImGui_GetWindowHeight: function(ctx: ImGui_Context): number
	ImGui_GetWindowPos: function(ctx: ImGui_Context): (number, number)
	ImGui_GetWindowSize: function(ctx: ImGui_Context): (number, number)
	ImGui_GetWindowViewport: function(ctx: ImGui_Context): ImGui_Viewport
	ImGui_GetWindowWidth: function(ctx: ImGui_Context): number
	ImGui_HoveredFlags_AllowWhenBlockedByActiveItem: function(): integer
	ImGui_HoveredFlags_AllowWhenBlockedByPopup: function(): integer
	ImGui_HoveredFlags_AllowWhenDisabled: function(): integer
	ImGui_HoveredFlags_AllowWhenOverlapped: function(): integer
	ImGui_HoveredFlags_AllowWhenOverlappedByItem: function(): integer
	ImGui_HoveredFlags_AllowWhenOverlappedByWindow: function(): integer
	ImGui_HoveredFlags_AnyWindow: function(): integer
	ImGui_HoveredFlags_ChildWindows: function(): integer
	ImGui_HoveredFlags_DelayNone: function(): integer
	ImGui_HoveredFlags_DelayNormal: function(): integer
	ImGui_HoveredFlags_DelayShort: function(): integer
	ImGui_HoveredFlags_DockHierarchy: function(): integer
	ImGui_HoveredFlags_ForTooltip: function(): integer
	ImGui_HoveredFlags_NoNavOverride: function(): integer
	ImGui_HoveredFlags_NoPopupHierarchy: function(): integer
	ImGui_HoveredFlags_NoSharedDelay: function(): integer
	ImGui_HoveredFlags_None: function(): integer
	ImGui_HoveredFlags_RectOnly: function(): integer
	ImGui_HoveredFlags_RootAndChildWindows: function(): integer
	ImGui_HoveredFlags_RootWindow: function(): integer
	ImGui_HoveredFlags_Stationary: function(): integer
	ImGui_Image: function(ctx: ImGui_Context, image: ImGui_Image_t, image_size_w: number, image_size_h: number, uv0_xIn?: number, uv0_yIn?: number, uv1_xIn?: number, uv1_yIn?: number)
	ImGui_ImageButton: function(ctx: ImGui_Context, str_id: string, image: ImGui_Image_t, image_size_w: number, image_size_h: number, uv0_xIn?: number, uv0_yIn?: number, uv1_xIn?: number, uv1_yIn?: number, bg_col_rgbaIn?: integer, tint_col_rgbaIn?: integer): boolean
	ImGui_ImageFlags_NoErrors: function(): integer
	ImGui_ImageFlags_None: function(): integer
	ImGui_ImageSet_Add: function(set: ImGui_ImageSet, scale: number, image: ImGui_Image_t)
	ImGui_ImageWithBg: function(ctx: ImGui_Context, image: ImGui_Image_t, image_size_w: number, image_size_h: number, uv0_xIn?: number, uv0_yIn?: number, uv1_xIn?: number, uv1_yIn?: number, bg_col_rgbaIn?: integer, tint_col_rgbaIn?: integer)
	ImGui_Image_GetPixels_Array: function(image: ImGui_Bitmap, x: integer, y: integer, w: integer, h: integer, pixels: reaper_array, offsetIn?: integer, pitchIn?: integer)
	ImGui_Image_GetSize: function(image: ImGui_Image_t): (number, number)
	ImGui_Image_SetPixels_Array: function(image: ImGui_Bitmap, x: integer, y: integer, w: integer, h: integer, pixels: reaper_array, offsetIn?: integer, pitchIn?: integer)
	ImGui_Indent: function(ctx: ImGui_Context, indent_wIn?: number)
	ImGui_InputDouble: function(ctx: ImGui_Context, label: string, v: number, stepIn?: number, step_fastIn?: number, formatIn?: string, flagsIn?: integer): (boolean, number)
	ImGui_InputDouble2: function(ctx: ImGui_Context, label: string, v1: number, v2: number, formatIn?: string, flagsIn?: integer): (boolean, number, number)
	ImGui_InputDouble3: function(ctx: ImGui_Context, label: string, v1: number, v2: number, v3: number, formatIn?: string, flagsIn?: integer): (boolean, number, number, number)
	ImGui_InputDouble4: function(ctx: ImGui_Context, label: string, v1: number, v2: number, v3: number, v4: number, formatIn?: string, flagsIn?: integer): (boolean, number, number, number, number)
	ImGui_InputDoubleN: function(ctx: ImGui_Context, label: string, values: reaper_array, stepIn?: number, step_fastIn?: number, formatIn?: string, flagsIn?: integer): boolean
	ImGui_InputFlags_None: function(): integer
	ImGui_InputFlags_Repeat: function(): integer
	ImGui_InputFlags_RouteActive: function(): integer
	ImGui_InputFlags_RouteAlways: function(): integer
	ImGui_InputFlags_RouteFocused: function(): integer
	ImGui_InputFlags_RouteFromRootWindow: function(): integer
	ImGui_InputFlags_RouteGlobal: function(): integer
	ImGui_InputFlags_RouteOverActive: function(): integer
	ImGui_InputFlags_RouteOverFocused: function(): integer
	ImGui_InputFlags_RouteUnlessBgFocused: function(): integer
	ImGui_InputFlags_Tooltip: function(): integer
	ImGui_InputInt: function(ctx: ImGui_Context, label: string, v: integer, stepIn?: integer, step_fastIn?: integer, flagsIn?: integer): (boolean, integer)
	ImGui_InputInt2: function(ctx: ImGui_Context, label: string, v1: integer, v2: integer, flagsIn?: integer): (boolean, integer, integer)
	ImGui_InputInt3: function(ctx: ImGui_Context, label: string, v1: integer, v2: integer, v3: integer, flagsIn?: integer): (boolean, integer, integer, integer)
	ImGui_InputInt4: function(ctx: ImGui_Context, label: string, v1: integer, v2: integer, v3: integer, v4: integer, flagsIn?: integer): (boolean, integer, integer, integer, integer)
	ImGui_InputText: function(ctx: ImGui_Context, label: string, buf: string, flagsIn?: integer, callbackIn?: ImGui_Function): (boolean, string)
	ImGui_InputTextFlags_AllowTabInput: function(): integer
	ImGui_InputTextFlags_AlwaysOverwrite: function(): integer
	ImGui_InputTextFlags_AutoSelectAll: function(): integer
	ImGui_InputTextFlags_CallbackAlways: function(): integer
	ImGui_InputTextFlags_CallbackCharFilter: function(): integer
	ImGui_InputTextFlags_CallbackCompletion: function(): integer
	ImGui_InputTextFlags_CallbackEdit: function(): integer
	ImGui_InputTextFlags_CallbackHistory: function(): integer
	ImGui_InputTextFlags_CharsDecimal: function(): integer
	ImGui_InputTextFlags_CharsHexadecimal: function(): integer
	ImGui_InputTextFlags_CharsNoBlank: function(): integer
	ImGui_InputTextFlags_CharsScientific: function(): integer
	ImGui_InputTextFlags_CharsUppercase: function(): integer
	ImGui_InputTextFlags_CtrlEnterForNewLine: function(): integer
	ImGui_InputTextFlags_DisplayEmptyRefVal: function(): integer
	ImGui_InputTextFlags_ElideLeft: function(): integer
	ImGui_InputTextFlags_EnterReturnsTrue: function(): integer
	ImGui_InputTextFlags_EscapeClearsAll: function(): integer
	ImGui_InputTextFlags_NoHorizontalScroll: function(): integer
	ImGui_InputTextFlags_NoUndoRedo: function(): integer
	ImGui_InputTextFlags_None: function(): integer
	ImGui_InputTextFlags_ParseEmptyRefVal: function(): integer
	ImGui_InputTextFlags_Password: function(): integer
	ImGui_InputTextFlags_ReadOnly: function(): integer
	ImGui_InputTextMultiline: function(ctx: ImGui_Context, label: string, buf: string, size_wIn?: number, size_hIn?: number, flagsIn?: integer, callbackIn?: ImGui_Function): (boolean, string)
	ImGui_InputTextWithHint: function(ctx: ImGui_Context, label: string, hint: string, buf: string, flagsIn?: integer, callbackIn?: ImGui_Function): (boolean, string)
	ImGui_InvisibleButton: function(ctx: ImGui_Context, str_id: string, size_w: number, size_h: number, flagsIn?: integer): boolean
	ImGui_IsAnyItemActive: function(ctx: ImGui_Context): boolean
	ImGui_IsAnyItemFocused: function(ctx: ImGui_Context): boolean
	ImGui_IsAnyItemHovered: function(ctx: ImGui_Context): boolean
	ImGui_IsAnyMouseDown: function(ctx: ImGui_Context): boolean
	ImGui_IsItemActivated: function(ctx: ImGui_Context): boolean
	ImGui_IsItemActive: function(ctx: ImGui_Context): boolean
	ImGui_IsItemClicked: function(ctx: ImGui_Context, mouse_buttonIn?: integer): boolean
	ImGui_IsItemDeactivated: function(ctx: ImGui_Context): boolean
	ImGui_IsItemDeactivatedAfterEdit: function(ctx: ImGui_Context): boolean
	ImGui_IsItemEdited: function(ctx: ImGui_Context): boolean
	ImGui_IsItemFocused: function(ctx: ImGui_Context): boolean
	ImGui_IsItemHovered: function(ctx: ImGui_Context, flagsIn?: integer): boolean
	ImGui_IsItemToggledOpen: function(ctx: ImGui_Context): boolean
	ImGui_IsItemVisible: function(ctx: ImGui_Context): boolean
	ImGui_IsKeyChordPressed: function(ctx: ImGui_Context, key_chord: integer): boolean
	ImGui_IsKeyDown: function(ctx: ImGui_Context, key: integer): boolean
	ImGui_IsKeyPressed: function(ctx: ImGui_Context, key: integer, repeatIn?: boolean): boolean
	ImGui_IsKeyReleased: function(ctx: ImGui_Context, key: integer): boolean
	ImGui_IsMouseClicked: function(ctx: ImGui_Context, button: integer, repeatIn?: boolean): boolean
	ImGui_IsMouseDoubleClicked: function(ctx: ImGui_Context, button: integer): boolean
	ImGui_IsMouseDown: function(ctx: ImGui_Context, button: integer): boolean
	ImGui_IsMouseDragging: function(ctx: ImGui_Context, button: integer, lock_thresholdIn?: number): boolean
	ImGui_IsMouseHoveringRect: function(ctx: ImGui_Context, r_min_x: number, r_min_y: number, r_max_x: number, r_max_y: number, clipIn?: boolean): boolean
	ImGui_IsMousePosValid: function(ctx: ImGui_Context, mouse_pos_xIn?: number, mouse_pos_yIn?: number): boolean
	ImGui_IsMouseReleased: function(ctx: ImGui_Context, button: integer): boolean
	ImGui_IsMouseReleasedWithDelay: function(ctx: ImGui_Context, button: integer, delay: number): boolean
	ImGui_IsPopupOpen: function(ctx: ImGui_Context, str_id: string, flagsIn?: integer): boolean
	ImGui_IsRectVisible: function(ctx: ImGui_Context, size_w: number, size_h: number): boolean
	ImGui_IsRectVisibleEx: function(ctx: ImGui_Context, rect_min_x: number, rect_min_y: number, rect_max_x: number, rect_max_y: number): boolean
	ImGui_IsWindowAppearing: function(ctx: ImGui_Context): boolean
	ImGui_IsWindowDocked: function(ctx: ImGui_Context): boolean
	ImGui_IsWindowFocused: function(ctx: ImGui_Context, flagsIn?: integer): boolean
	ImGui_IsWindowHovered: function(ctx: ImGui_Context, flagsIn?: integer): boolean
	ImGui_ItemFlags_AllowDuplicateId: function(): integer
	ImGui_ItemFlags_AutoClosePopups: function(): integer
	ImGui_ItemFlags_ButtonRepeat: function(): integer
	ImGui_ItemFlags_NoNav: function(): integer
	ImGui_ItemFlags_NoNavDefaultFocus: function(): integer
	ImGui_ItemFlags_NoTabStop: function(): integer
	ImGui_ItemFlags_None: function(): integer
	ImGui_Key_0: function(): integer
	ImGui_Key_1: function(): integer
	ImGui_Key_2: function(): integer
	ImGui_Key_3: function(): integer
	ImGui_Key_4: function(): integer
	ImGui_Key_5: function(): integer
	ImGui_Key_6: function(): integer
	ImGui_Key_7: function(): integer
	ImGui_Key_8: function(): integer
	ImGui_Key_9: function(): integer
	ImGui_Key_A: function(): integer
	ImGui_Key_Apostrophe: function(): integer
	ImGui_Key_AppBack: function(): integer
	ImGui_Key_AppForward: function(): integer
	ImGui_Key_B: function(): integer
	ImGui_Key_Backslash: function(): integer
	ImGui_Key_Backspace: function(): integer
	ImGui_Key_C: function(): integer
	ImGui_Key_CapsLock: function(): integer
	ImGui_Key_Comma: function(): integer
	ImGui_Key_D: function(): integer
	ImGui_Key_Delete: function(): integer
	ImGui_Key_DownArrow: function(): integer
	ImGui_Key_E: function(): integer
	ImGui_Key_End: function(): integer
	ImGui_Key_Enter: function(): integer
	ImGui_Key_Equal: function(): integer
	ImGui_Key_Escape: function(): integer
	ImGui_Key_F: function(): integer
	ImGui_Key_F1: function(): integer
	ImGui_Key_F10: function(): integer
	ImGui_Key_F11: function(): integer
	ImGui_Key_F12: function(): integer
	ImGui_Key_F13: function(): integer
	ImGui_Key_F14: function(): integer
	ImGui_Key_F15: function(): integer
	ImGui_Key_F16: function(): integer
	ImGui_Key_F17: function(): integer
	ImGui_Key_F18: function(): integer
	ImGui_Key_F19: function(): integer
	ImGui_Key_F2: function(): integer
	ImGui_Key_F20: function(): integer
	ImGui_Key_F21: function(): integer
	ImGui_Key_F22: function(): integer
	ImGui_Key_F23: function(): integer
	ImGui_Key_F24: function(): integer
	ImGui_Key_F3: function(): integer
	ImGui_Key_F4: function(): integer
	ImGui_Key_F5: function(): integer
	ImGui_Key_F6: function(): integer
	ImGui_Key_F7: function(): integer
	ImGui_Key_F8: function(): integer
	ImGui_Key_F9: function(): integer
	ImGui_Key_G: function(): integer
	ImGui_Key_GraveAccent: function(): integer
	ImGui_Key_H: function(): integer
	ImGui_Key_Home: function(): integer
	ImGui_Key_I: function(): integer
	ImGui_Key_Insert: function(): integer
	ImGui_Key_J: function(): integer
	ImGui_Key_K: function(): integer
	ImGui_Key_Keypad0: function(): integer
	ImGui_Key_Keypad1: function(): integer
	ImGui_Key_Keypad2: function(): integer
	ImGui_Key_Keypad3: function(): integer
	ImGui_Key_Keypad4: function(): integer
	ImGui_Key_Keypad5: function(): integer
	ImGui_Key_Keypad6: function(): integer
	ImGui_Key_Keypad7: function(): integer
	ImGui_Key_Keypad8: function(): integer
	ImGui_Key_Keypad9: function(): integer
	ImGui_Key_KeypadAdd: function(): integer
	ImGui_Key_KeypadDecimal: function(): integer
	ImGui_Key_KeypadDivide: function(): integer
	ImGui_Key_KeypadEnter: function(): integer
	ImGui_Key_KeypadEqual: function(): integer
	ImGui_Key_KeypadMultiply: function(): integer
	ImGui_Key_KeypadSubtract: function(): integer
	ImGui_Key_L: function(): integer
	ImGui_Key_LeftAlt: function(): integer
	ImGui_Key_LeftArrow: function(): integer
	ImGui_Key_LeftBracket: function(): integer
	ImGui_Key_LeftCtrl: function(): integer
	ImGui_Key_LeftShift: function(): integer
	ImGui_Key_LeftSuper: function(): integer
	ImGui_Key_M: function(): integer
	ImGui_Key_Menu: function(): integer
	ImGui_Key_Minus: function(): integer
	ImGui_Key_MouseLeft: function(): integer
	ImGui_Key_MouseMiddle: function(): integer
	ImGui_Key_MouseRight: function(): integer
	ImGui_Key_MouseWheelX: function(): integer
	ImGui_Key_MouseWheelY: function(): integer
	ImGui_Key_MouseX1: function(): integer
	ImGui_Key_MouseX2: function(): integer
	ImGui_Key_N: function(): integer
	ImGui_Key_NumLock: function(): integer
	ImGui_Key_O: function(): integer
	ImGui_Key_Oem102: function(): integer
	ImGui_Key_P: function(): integer
	ImGui_Key_PageDown: function(): integer
	ImGui_Key_PageUp: function(): integer
	ImGui_Key_Pause: function(): integer
	ImGui_Key_Period: function(): integer
	ImGui_Key_PrintScreen: function(): integer
	ImGui_Key_Q: function(): integer
	ImGui_Key_R: function(): integer
	ImGui_Key_RightAlt: function(): integer
	ImGui_Key_RightArrow: function(): integer
	ImGui_Key_RightBracket: function(): integer
	ImGui_Key_RightCtrl: function(): integer
	ImGui_Key_RightShift: function(): integer
	ImGui_Key_RightSuper: function(): integer
	ImGui_Key_S: function(): integer
	ImGui_Key_ScrollLock: function(): integer
	ImGui_Key_Semicolon: function(): integer
	ImGui_Key_Slash: function(): integer
	ImGui_Key_Space: function(): integer
	ImGui_Key_T: function(): integer
	ImGui_Key_Tab: function(): integer
	ImGui_Key_U: function(): integer
	ImGui_Key_UpArrow: function(): integer
	ImGui_Key_V: function(): integer
	ImGui_Key_W: function(): integer
	ImGui_Key_X: function(): integer
	ImGui_Key_Y: function(): integer
	ImGui_Key_Z: function(): integer
	ImGui_LabelText: function(ctx: ImGui_Context, label: string, text: string)
	ImGui_ListBox: function(ctx: ImGui_Context, label: string, current_item: integer, items: string, height_in_itemsIn?: integer): (boolean, integer)
	ImGui_ListClipper_Begin: function(clipper: ImGui_ListClipper, items_count: integer, items_heightIn?: number)
	ImGui_ListClipper_End: function(clipper: ImGui_ListClipper)
	ImGui_ListClipper_GetDisplayRange: function(clipper: ImGui_ListClipper): (integer, integer)
	ImGui_ListClipper_IncludeItemByIndex: function(clipper: ImGui_ListClipper, item_index: integer)
	ImGui_ListClipper_IncludeItemsByIndex: function(clipper: ImGui_ListClipper, item_begin: integer, item_end: integer)
	ImGui_ListClipper_SeekCursorForItem: function(clipper: ImGui_ListClipper, items_count: integer)
	ImGui_ListClipper_Step: function(clipper: ImGui_ListClipper): boolean
	ImGui_LogFinish: function(ctx: ImGui_Context)
	ImGui_LogText: function(ctx: ImGui_Context, text: string)
	ImGui_LogToClipboard: function(ctx: ImGui_Context, auto_open_depthIn?: integer)
	ImGui_LogToFile: function(ctx: ImGui_Context, auto_open_depthIn?: integer, filenameIn?: string)
	ImGui_LogToTTY: function(ctx: ImGui_Context, auto_open_depthIn?: integer)
	ImGui_MenuItem: function(ctx: ImGui_Context, label: string, shortcutIn?: string, p_selected?: boolean, enabledIn?: boolean): (boolean, boolean)
	ImGui_Mod_Alt: function(): integer
	ImGui_Mod_Ctrl: function(): integer
	ImGui_Mod_None: function(): integer
	ImGui_Mod_Shift: function(): integer
	ImGui_Mod_Super: function(): integer
	ImGui_MouseButton_Left: function(): integer
	ImGui_MouseButton_Middle: function(): integer
	ImGui_MouseButton_Right: function(): integer
	ImGui_MouseCursor_Arrow: function(): integer
	ImGui_MouseCursor_Hand: function(): integer
	ImGui_MouseCursor_None: function(): integer
	ImGui_MouseCursor_NotAllowed: function(): integer
	ImGui_MouseCursor_Progress: function(): integer
	ImGui_MouseCursor_ResizeAll: function(): integer
	ImGui_MouseCursor_ResizeEW: function(): integer
	ImGui_MouseCursor_ResizeNESW: function(): integer
	ImGui_MouseCursor_ResizeNS: function(): integer
	ImGui_MouseCursor_ResizeNWSE: function(): integer
	ImGui_MouseCursor_TextInput: function(): integer
	ImGui_MouseCursor_Wait: function(): integer
	ImGui_NewLine: function(ctx: ImGui_Context)
	ImGui_NumericLimits_Double: function(): (number, number)
	ImGui_NumericLimits_Float: function(): (number, number)
	ImGui_NumericLimits_Int: function(): (integer, integer)
	ImGui_OpenPopup: function(ctx: ImGui_Context, str_id: string, popup_flagsIn?: integer)
	ImGui_OpenPopupOnItemClick: function(ctx: ImGui_Context, str_idIn?: string, popup_flagsIn?: integer)
	ImGui_PlotHistogram: function(ctx: ImGui_Context, label: string, values: reaper_array, values_offsetIn?: integer, overlay_textIn?: string, scale_minIn?: number, scale_maxIn?: number, graph_size_wIn?: number, graph_size_hIn?: number)
	ImGui_PlotLines: function(ctx: ImGui_Context, label: string, values: reaper_array, values_offsetIn?: integer, overlay_textIn?: string, scale_minIn?: number, scale_maxIn?: number, graph_size_wIn?: number, graph_size_hIn?: number)
	ImGui_PointConvertNative: function(ctx: ImGui_Context, x: number, y: number, to_nativeIn?: boolean): (number, number)
	ImGui_PopClipRect: function(ctx: ImGui_Context)
	ImGui_PopFont: function(ctx: ImGui_Context)
	ImGui_PopID: function(ctx: ImGui_Context)
	ImGui_PopItemFlag: function(ctx: ImGui_Context)
	ImGui_PopItemWidth: function(ctx: ImGui_Context)
	ImGui_PopStyleColor: function(ctx: ImGui_Context, countIn?: integer)
	ImGui_PopStyleVar: function(ctx: ImGui_Context, countIn?: integer)
	ImGui_PopTextWrapPos: function(ctx: ImGui_Context)
	ImGui_PopupFlags_AnyPopup: function(): integer
	ImGui_PopupFlags_AnyPopupId: function(): integer
	ImGui_PopupFlags_AnyPopupLevel: function(): integer
	ImGui_PopupFlags_MouseButtonLeft: function(): integer
	ImGui_PopupFlags_MouseButtonMiddle: function(): integer
	ImGui_PopupFlags_MouseButtonRight: function(): integer
	ImGui_PopupFlags_NoOpenOverExistingPopup: function(): integer
	ImGui_PopupFlags_NoOpenOverItems: function(): integer
	ImGui_PopupFlags_NoReopen: function(): integer
	ImGui_PopupFlags_None: function(): integer
	ImGui_ProgressBar: function(ctx: ImGui_Context, fraction: number, size_arg_wIn?: number, size_arg_hIn?: number, overlayIn?: string)
	ImGui_PushClipRect: function(ctx: ImGui_Context, clip_rect_min_x: number, clip_rect_min_y: number, clip_rect_max_x: number, clip_rect_max_y: number, intersect_with_current_clip_rect: boolean)
	ImGui_PushFont: function(ctx: ImGui_Context, font: ImGui_Font, font_size_base_unscaled: number)
	ImGui_PushID: function(ctx: ImGui_Context, str_id: string)
	ImGui_PushItemFlag: function(ctx: ImGui_Context, option: integer, enabled: boolean)
	ImGui_PushItemWidth: function(ctx: ImGui_Context, item_width: number)
	ImGui_PushStyleColor: function(ctx: ImGui_Context, idx: integer, col_rgba: integer)
	ImGui_PushStyleVar: function(ctx: ImGui_Context, idx: integer, val1: number, val2In?: number)
	ImGui_PushStyleVarX: function(ctx: ImGui_Context, idx: integer, val_x: number)
	ImGui_PushStyleVarY: function(ctx: ImGui_Context, idx: integer, val_y: number)
	ImGui_PushTextWrapPos: function(ctx: ImGui_Context, wrap_local_pos_xIn?: number)
	ImGui_RadioButton: function(ctx: ImGui_Context, label: string, active: boolean): boolean
	ImGui_RadioButtonEx: function(ctx: ImGui_Context, label: string, v: integer, v_button: integer): (boolean, integer)
	ImGui_ResetMouseDragDelta: function(ctx: ImGui_Context, buttonIn?: integer)
	ImGui_SameLine: function(ctx: ImGui_Context, offset_from_start_xIn?: number, spacingIn?: number)
	ImGui_Selectable: function(ctx: ImGui_Context, label: string, p_selected?: boolean, flagsIn?: integer, size_wIn?: number, size_hIn?: number): (boolean, boolean)
	ImGui_SelectableFlags_AllowDoubleClick: function(): integer
	ImGui_SelectableFlags_AllowOverlap: function(): integer
	ImGui_SelectableFlags_Disabled: function(): integer
	ImGui_SelectableFlags_Highlight: function(): integer
	ImGui_SelectableFlags_NoAutoClosePopups: function(): integer
	ImGui_SelectableFlags_None: function(): integer
	ImGui_SelectableFlags_SpanAllColumns: function(): integer
	ImGui_Separator: function(ctx: ImGui_Context)
	ImGui_SeparatorText: function(ctx: ImGui_Context, label: string)
	ImGui_SetClipboardText: function(ctx: ImGui_Context, text: string)
	ImGui_SetColorEditOptions: function(ctx: ImGui_Context, flags: integer)
	ImGui_SetConfigVar: function(ctx: ImGui_Context, var_idx: integer, value: number)
	ImGui_SetCursorPos: function(ctx: ImGui_Context, local_pos_x: number, local_pos_y: number)
	ImGui_SetCursorPosX: function(ctx: ImGui_Context, local_x: number)
	ImGui_SetCursorPosY: function(ctx: ImGui_Context, local_y: number)
	ImGui_SetCursorScreenPos: function(ctx: ImGui_Context, pos_x: number, pos_y: number)
	ImGui_SetDragDropPayload: function(ctx: ImGui_Context, arg2: string, data: string, condIn?: integer): boolean
	ImGui_SetItemDefaultFocus: function(ctx: ImGui_Context)
	ImGui_SetItemTooltip: function(ctx: ImGui_Context, text: string)
	ImGui_SetKeyboardFocusHere: function(ctx: ImGui_Context, offsetIn?: integer)
	ImGui_SetMouseCursor: function(ctx: ImGui_Context, cursor_type: integer)
	ImGui_SetNavCursorVisible: function(ctx: ImGui_Context, visible: boolean)
	ImGui_SetNextFrameWantCaptureKeyboard: function(ctx: ImGui_Context, want_capture_keyboard: boolean)
	ImGui_SetNextItemAllowOverlap: function(ctx: ImGui_Context)
	ImGui_SetNextItemOpen: function(ctx: ImGui_Context, is_open: boolean, condIn?: integer)
	ImGui_SetNextItemShortcut: function(ctx: ImGui_Context, key_chord: integer, flagsIn?: integer)
	ImGui_SetNextItemWidth: function(ctx: ImGui_Context, item_width: number)
	ImGui_SetNextWindowBgAlpha: function(ctx: ImGui_Context, alpha: number)
	ImGui_SetNextWindowCollapsed: function(ctx: ImGui_Context, collapsed: boolean, condIn?: integer)
	ImGui_SetNextWindowContentSize: function(ctx: ImGui_Context, size_w: number, size_h: number)
	ImGui_SetNextWindowDockID: function(ctx: ImGui_Context, dock_id: integer, condIn?: integer)
	ImGui_SetNextWindowFocus: function(ctx: ImGui_Context)
	ImGui_SetNextWindowPos: function(ctx: ImGui_Context, pos_x: number, pos_y: number, condIn?: integer, pivot_xIn?: number, pivot_yIn?: number)
	ImGui_SetNextWindowScroll: function(ctx: ImGui_Context, scroll_x: number, scroll_y: number)
	ImGui_SetNextWindowSize: function(ctx: ImGui_Context, size_w: number, size_h: number, condIn?: integer)
	ImGui_SetNextWindowSizeConstraints: function(ctx: ImGui_Context, size_min_w: number, size_min_h: number, size_max_w: number, size_max_h: number, custom_callbackIn: ImGui_Function)
	ImGui_SetScrollFromPosX: function(ctx: ImGui_Context, local_x: number, center_x_ratioIn?: number)
	ImGui_SetScrollFromPosY: function(ctx: ImGui_Context, local_y: number, center_y_ratioIn?: number)
	ImGui_SetScrollHereX: function(ctx: ImGui_Context, center_x_ratioIn?: number)
	ImGui_SetScrollHereY: function(ctx: ImGui_Context, center_y_ratioIn?: number)
	ImGui_SetScrollX: function(ctx: ImGui_Context, scroll_x: number)
	ImGui_SetScrollY: function(ctx: ImGui_Context, scroll_y: number)
	ImGui_SetTabItemClosed: function(ctx: ImGui_Context, tab_or_docked_window_label: string)
	ImGui_SetTooltip: function(ctx: ImGui_Context, text: string)
	ImGui_SetWindowCollapsed: function(ctx: ImGui_Context, collapsed: boolean, condIn?: integer)
	ImGui_SetWindowCollapsedEx: function(ctx: ImGui_Context, name: string, collapsed: boolean, condIn?: integer)
	ImGui_SetWindowFocus: function(ctx: ImGui_Context)
	ImGui_SetWindowFocusEx: function(ctx: ImGui_Context, name: string)
	ImGui_SetWindowPos: function(ctx: ImGui_Context, pos_x: number, pos_y: number, condIn?: integer)
	ImGui_SetWindowPosEx: function(ctx: ImGui_Context, name: string, pos_x: number, pos_y: number, condIn?: integer)
	ImGui_SetWindowSize: function(ctx: ImGui_Context, size_w: number, size_h: number, condIn?: integer)
	ImGui_SetWindowSizeEx: function(ctx: ImGui_Context, name: string, size_w: number, size_h: number, condIn?: integer)
	ImGui_Shortcut: function(ctx: ImGui_Context, key_chord: integer, flagsIn?: integer): boolean
	ImGui_ShowAboutWindow: function(ctx: ImGui_Context, p_open?: boolean): boolean
	ImGui_ShowDebugLogWindow: function(ctx: ImGui_Context, p_open?: boolean): boolean
	ImGui_ShowIDStackToolWindow: function(ctx: ImGui_Context, p_open?: boolean): boolean
	ImGui_ShowMetricsWindow: function(ctx: ImGui_Context, p_open?: boolean): boolean
	ImGui_SliderAngle: function(ctx: ImGui_Context, label: string, v_rad: number, v_degrees_minIn?: number, v_degrees_maxIn?: number, formatIn?: string, flagsIn?: integer): (boolean, number)
	ImGui_SliderDouble: function(ctx: ImGui_Context, label: string, v: number, v_min: number, v_max: number, formatIn?: string, flagsIn?: integer): (boolean, number)
	ImGui_SliderDouble2: function(ctx: ImGui_Context, label: string, v1: number, v2: number, v_min: number, v_max: number, formatIn?: string, flagsIn?: integer): (boolean, number, number)
	ImGui_SliderDouble3: function(ctx: ImGui_Context, label: string, v1: number, v2: number, v3: number, v_min: number, v_max: number, formatIn?: string, flagsIn?: integer): (boolean, number, number, number)
	ImGui_SliderDouble4: function(ctx: ImGui_Context, label: string, v1: number, v2: number, v3: number, v4: number, v_min: number, v_max: number, formatIn?: string, flagsIn?: integer): (boolean, number, number, number, number)
	ImGui_SliderDoubleN: function(ctx: ImGui_Context, label: string, values: reaper_array, v_min: number, v_max: number, formatIn?: string, flagsIn?: integer): boolean
	ImGui_SliderFlags_AlwaysClamp: function(): integer
	ImGui_SliderFlags_ClampOnInput: function(): integer
	ImGui_SliderFlags_ClampZeroRange: function(): integer
	ImGui_SliderFlags_Logarithmic: function(): integer
	ImGui_SliderFlags_NoInput: function(): integer
	ImGui_SliderFlags_NoRoundToFormat: function(): integer
	ImGui_SliderFlags_NoSpeedTweaks: function(): integer
	ImGui_SliderFlags_None: function(): integer
	ImGui_SliderFlags_WrapAround: function(): integer
	ImGui_SliderInt: function(ctx: ImGui_Context, label: string, v: integer, v_min: integer, v_max: integer, formatIn?: string, flagsIn?: integer): (boolean, integer)
	ImGui_SliderInt2: function(ctx: ImGui_Context, label: string, v1: integer, v2: integer, v_min: integer, v_max: integer, formatIn?: string, flagsIn?: integer): (boolean, integer, integer)
	ImGui_SliderInt3: function(ctx: ImGui_Context, label: string, v1: integer, v2: integer, v3: integer, v_min: integer, v_max: integer, formatIn?: string, flagsIn?: integer): (boolean, integer, integer, integer)
	ImGui_SliderInt4: function(ctx: ImGui_Context, label: string, v1: integer, v2: integer, v3: integer, v4: integer, v_min: integer, v_max: integer, formatIn?: string, flagsIn?: integer): (boolean, integer, integer, integer, integer)
	ImGui_SmallButton: function(ctx: ImGui_Context, label: string): boolean
	ImGui_SortDirection_Ascending: function(): integer
	ImGui_SortDirection_Descending: function(): integer
	ImGui_SortDirection_None: function(): integer
	ImGui_Spacing: function(ctx: ImGui_Context)
	ImGui_StyleVar_Alpha: function(): integer
	ImGui_StyleVar_ButtonTextAlign: function(): integer
	ImGui_StyleVar_CellPadding: function(): integer
	ImGui_StyleVar_ChildBorderSize: function(): integer
	ImGui_StyleVar_ChildRounding: function(): integer
	ImGui_StyleVar_DisabledAlpha: function(): integer
	ImGui_StyleVar_FrameBorderSize: function(): integer
	ImGui_StyleVar_FramePadding: function(): integer
	ImGui_StyleVar_FrameRounding: function(): integer
	ImGui_StyleVar_GrabMinSize: function(): integer
	ImGui_StyleVar_GrabRounding: function(): integer
	ImGui_StyleVar_ImageBorderSize: function(): integer
	ImGui_StyleVar_IndentSpacing: function(): integer
	ImGui_StyleVar_ItemInnerSpacing: function(): integer
	ImGui_StyleVar_ItemSpacing: function(): integer
	ImGui_StyleVar_PopupBorderSize: function(): integer
	ImGui_StyleVar_PopupRounding: function(): integer
	ImGui_StyleVar_ScrollbarRounding: function(): integer
	ImGui_StyleVar_ScrollbarSize: function(): integer
	ImGui_StyleVar_SelectableTextAlign: function(): integer
	ImGui_StyleVar_SeparatorTextAlign: function(): integer
	ImGui_StyleVar_SeparatorTextBorderSize: function(): integer
	ImGui_StyleVar_SeparatorTextPadding: function(): integer
	ImGui_StyleVar_TabBarBorderSize: function(): integer
	ImGui_StyleVar_TabBarOverlineSize: function(): integer
	ImGui_StyleVar_TabBorderSize: function(): integer
	ImGui_StyleVar_TabRounding: function(): integer
	ImGui_StyleVar_TableAngledHeadersAngle: function(): integer
	ImGui_StyleVar_TableAngledHeadersTextAlign: function(): integer
	ImGui_StyleVar_TreeLinesRounding: function(): integer
	ImGui_StyleVar_TreeLinesSize: function(): integer
	ImGui_StyleVar_WindowBorderSize: function(): integer
	ImGui_StyleVar_WindowMinSize: function(): integer
	ImGui_StyleVar_WindowPadding: function(): integer
	ImGui_StyleVar_WindowRounding: function(): integer
	ImGui_StyleVar_WindowTitleAlign: function(): integer
	ImGui_TabBarFlags_AutoSelectNewTabs: function(): integer
	ImGui_TabBarFlags_DrawSelectedOverline: function(): integer
	ImGui_TabBarFlags_FittingPolicyResizeDown: function(): integer
	ImGui_TabBarFlags_FittingPolicyScroll: function(): integer
	ImGui_TabBarFlags_NoCloseWithMiddleMouseButton: function(): integer
	ImGui_TabBarFlags_NoTabListScrollingButtons: function(): integer
	ImGui_TabBarFlags_NoTooltip: function(): integer
	ImGui_TabBarFlags_None: function(): integer
	ImGui_TabBarFlags_Reorderable: function(): integer
	ImGui_TabBarFlags_TabListPopupButton: function(): integer
	ImGui_TabItemButton: function(ctx: ImGui_Context, label: string, flagsIn?: integer): boolean
	ImGui_TabItemFlags_Leading: function(): integer
	ImGui_TabItemFlags_NoAssumedClosure: function(): integer
	ImGui_TabItemFlags_NoCloseWithMiddleMouseButton: function(): integer
	ImGui_TabItemFlags_NoPushId: function(): integer
	ImGui_TabItemFlags_NoReorder: function(): integer
	ImGui_TabItemFlags_NoTooltip: function(): integer
	ImGui_TabItemFlags_None: function(): integer
	ImGui_TabItemFlags_SetSelected: function(): integer
	ImGui_TabItemFlags_Trailing: function(): integer
	ImGui_TabItemFlags_UnsavedDocument: function(): integer
	ImGui_TableAngledHeadersRow: function(ctx: ImGui_Context)
	ImGui_TableBgTarget_CellBg: function(): integer
	ImGui_TableBgTarget_None: function(): integer
	ImGui_TableBgTarget_RowBg0: function(): integer
	ImGui_TableBgTarget_RowBg1: function(): integer
	ImGui_TableColumnFlags_AngledHeader: function(): integer
	ImGui_TableColumnFlags_DefaultHide: function(): integer
	ImGui_TableColumnFlags_DefaultSort: function(): integer
	ImGui_TableColumnFlags_Disabled: function(): integer
	ImGui_TableColumnFlags_IndentDisable: function(): integer
	ImGui_TableColumnFlags_IndentEnable: function(): integer
	ImGui_TableColumnFlags_IsEnabled: function(): integer
	ImGui_TableColumnFlags_IsHovered: function(): integer
	ImGui_TableColumnFlags_IsSorted: function(): integer
	ImGui_TableColumnFlags_IsVisible: function(): integer
	ImGui_TableColumnFlags_NoClip: function(): integer
	ImGui_TableColumnFlags_NoHeaderLabel: function(): integer
	ImGui_TableColumnFlags_NoHeaderWidth: function(): integer
	ImGui_TableColumnFlags_NoHide: function(): integer
	ImGui_TableColumnFlags_NoReorder: function(): integer
	ImGui_TableColumnFlags_NoResize: function(): integer
	ImGui_TableColumnFlags_NoSort: function(): integer
	ImGui_TableColumnFlags_NoSortAscending: function(): integer
	ImGui_TableColumnFlags_NoSortDescending: function(): integer
	ImGui_TableColumnFlags_None: function(): integer
	ImGui_TableColumnFlags_PreferSortAscending: function(): integer
	ImGui_TableColumnFlags_PreferSortDescending: function(): integer
	ImGui_TableColumnFlags_WidthFixed: function(): integer
	ImGui_TableColumnFlags_WidthStretch: function(): integer
	ImGui_TableFlags_Borders: function(): integer
	ImGui_TableFlags_BordersH: function(): integer
	ImGui_TableFlags_BordersInner: function(): integer
	ImGui_TableFlags_BordersInnerH: function(): integer
	ImGui_TableFlags_BordersInnerV: function(): integer
	ImGui_TableFlags_BordersOuter: function(): integer
	ImGui_TableFlags_BordersOuterH: function(): integer
	ImGui_TableFlags_BordersOuterV: function(): integer
	ImGui_TableFlags_BordersV: function(): integer
	ImGui_TableFlags_ContextMenuInBody: function(): integer
	ImGui_TableFlags_Hideable: function(): integer
	ImGui_TableFlags_HighlightHoveredColumn: function(): integer
	ImGui_TableFlags_NoClip: function(): integer
	ImGui_TableFlags_NoHostExtendX: function(): integer
	ImGui_TableFlags_NoHostExtendY: function(): integer
	ImGui_TableFlags_NoKeepColumnsVisible: function(): integer
	ImGui_TableFlags_NoPadInnerX: function(): integer
	ImGui_TableFlags_NoPadOuterX: function(): integer
	ImGui_TableFlags_NoSavedSettings: function(): integer
	ImGui_TableFlags_None: function(): integer
	ImGui_TableFlags_PadOuterX: function(): integer
	ImGui_TableFlags_PreciseWidths: function(): integer
	ImGui_TableFlags_Reorderable: function(): integer
	ImGui_TableFlags_Resizable: function(): integer
	ImGui_TableFlags_RowBg: function(): integer
	ImGui_TableFlags_ScrollX: function(): integer
	ImGui_TableFlags_ScrollY: function(): integer
	ImGui_TableFlags_SizingFixedFit: function(): integer
	ImGui_TableFlags_SizingFixedSame: function(): integer
	ImGui_TableFlags_SizingStretchProp: function(): integer
	ImGui_TableFlags_SizingStretchSame: function(): integer
	ImGui_TableFlags_SortMulti: function(): integer
	ImGui_TableFlags_SortTristate: function(): integer
	ImGui_TableFlags_Sortable: function(): integer
	ImGui_TableGetColumnCount: function(ctx: ImGui_Context): integer
	ImGui_TableGetColumnFlags: function(ctx: ImGui_Context, column_nIn?: integer): integer
	ImGui_TableGetColumnIndex: function(ctx: ImGui_Context): integer
	ImGui_TableGetColumnName: function(ctx: ImGui_Context, column_nIn?: integer): string
	ImGui_TableGetColumnSortSpecs: function(ctx: ImGui_Context, id: integer): (boolean, integer, integer, integer)
	ImGui_TableGetHoveredColumn: function(ctx: ImGui_Context): integer
	ImGui_TableGetRowIndex: function(ctx: ImGui_Context): integer
	ImGui_TableHeader: function(ctx: ImGui_Context, label: string)
	ImGui_TableHeadersRow: function(ctx: ImGui_Context)
	ImGui_TableNeedSort: function(ctx: ImGui_Context): (boolean, boolean)
	ImGui_TableNextColumn: function(ctx: ImGui_Context): boolean
	ImGui_TableNextRow: function(ctx: ImGui_Context, row_flagsIn?: integer, min_row_heightIn?: number)
	ImGui_TableRowFlags_Headers: function(): integer
	ImGui_TableRowFlags_None: function(): integer
	ImGui_TableSetBgColor: function(ctx: ImGui_Context, target: integer, color_rgba: integer, column_nIn?: integer)
	ImGui_TableSetColumnEnabled: function(ctx: ImGui_Context, column_n: integer, v: boolean)
	ImGui_TableSetColumnIndex: function(ctx: ImGui_Context, column_n: integer): boolean
	ImGui_TableSetupColumn: function(ctx: ImGui_Context, label: string, flagsIn?: integer, init_width_or_weightIn?: number, user_idIn?: integer)
	ImGui_TableSetupScrollFreeze: function(ctx: ImGui_Context, cols: integer, rows: integer)
	ImGui_Text: function(ctx: ImGui_Context, text: string)
	ImGui_TextColored: function(ctx: ImGui_Context, col_rgba: integer, text: string)
	ImGui_TextDisabled: function(ctx: ImGui_Context, text: string)
	ImGui_TextFilter_Clear: function(filter: ImGui_TextFilter)
	ImGui_TextFilter_Draw: function(filter: ImGui_TextFilter, ctx: ImGui_Context, labelIn?: string, widthIn?: number): boolean
	ImGui_TextFilter_Get: function(filter: ImGui_TextFilter): string
	ImGui_TextFilter_IsActive: function(filter: ImGui_TextFilter): boolean
	ImGui_TextFilter_PassFilter: function(filter: ImGui_TextFilter, text: string): boolean
	ImGui_TextFilter_Set: function(filter: ImGui_TextFilter, filter_text: string)
	ImGui_TextLink: function(ctx: ImGui_Context, label: string): boolean
	ImGui_TextLinkOpenURL: function(ctx: ImGui_Context, label: string, urlIn?: string): boolean
	ImGui_TextWrapped: function(ctx: ImGui_Context, text: string)
	ImGui_TreeNode: function(ctx: ImGui_Context, label: string, flagsIn?: integer): boolean
	ImGui_TreeNodeEx: function(ctx: ImGui_Context, str_id: string, label: string, flagsIn?: integer): boolean
	ImGui_TreeNodeFlags_AllowOverlap: function(): integer
	ImGui_TreeNodeFlags_Bullet: function(): integer
	ImGui_TreeNodeFlags_CollapsingHeader: function(): integer
	ImGui_TreeNodeFlags_DefaultOpen: function(): integer
	ImGui_TreeNodeFlags_DrawLinesFull: function(): integer
	ImGui_TreeNodeFlags_DrawLinesNone: function(): integer
	ImGui_TreeNodeFlags_DrawLinesToNodes: function(): integer
	ImGui_TreeNodeFlags_FramePadding: function(): integer
	ImGui_TreeNodeFlags_Framed: function(): integer
	ImGui_TreeNodeFlags_LabelSpanAllColumns: function(): integer
	ImGui_TreeNodeFlags_Leaf: function(): integer
	ImGui_TreeNodeFlags_NavLeftJumpsToParent: function(): integer
	ImGui_TreeNodeFlags_NoAutoOpenOnLog: function(): integer
	ImGui_TreeNodeFlags_NoTreePushOnOpen: function(): integer
	ImGui_TreeNodeFlags_None: function(): integer
	ImGui_TreeNodeFlags_OpenOnArrow: function(): integer
	ImGui_TreeNodeFlags_OpenOnDoubleClick: function(): integer
	ImGui_TreeNodeFlags_Selected: function(): integer
	ImGui_TreeNodeFlags_SpanAllColumns: function(): integer
	ImGui_TreeNodeFlags_SpanAvailWidth: function(): integer
	ImGui_TreeNodeFlags_SpanFullWidth: function(): integer
	ImGui_TreeNodeFlags_SpanLabelWidth: function(): integer
	ImGui_TreePop: function(ctx: ImGui_Context)
	ImGui_TreePush: function(ctx: ImGui_Context, str_id: string)
	ImGui_Unindent: function(ctx: ImGui_Context, indent_wIn?: number)
	ImGui_VSliderDouble: function(ctx: ImGui_Context, label: string, size_w: number, size_h: number, v: number, v_min: number, v_max: number, formatIn?: string, flagsIn?: integer): (boolean, number)
	ImGui_VSliderInt: function(ctx: ImGui_Context, label: string, size_w: number, size_h: number, v: integer, v_min: integer, v_max: integer, formatIn?: string, flagsIn?: integer): (boolean, integer)
	ImGui_ValidatePtr: function(pointer: identifier, arg2: string): boolean
	ImGui_Viewport_GetCenter: function(viewport: ImGui_Viewport): (number, number)
	ImGui_Viewport_GetPos: function(viewport: ImGui_Viewport): (number, number)
	ImGui_Viewport_GetSize: function(viewport: ImGui_Viewport): (number, number)
	ImGui_Viewport_GetWorkCenter: function(viewport: ImGui_Viewport): (number, number)
	ImGui_Viewport_GetWorkPos: function(viewport: ImGui_Viewport): (number, number)
	ImGui_Viewport_GetWorkSize: function(viewport: ImGui_Viewport): (number, number)
	ImGui_WindowFlags_AlwaysAutoResize: function(): integer
	ImGui_WindowFlags_AlwaysHorizontalScrollbar: function(): integer
	ImGui_WindowFlags_AlwaysVerticalScrollbar: function(): integer
	ImGui_WindowFlags_HorizontalScrollbar: function(): integer
	ImGui_WindowFlags_MenuBar: function(): integer
	ImGui_WindowFlags_NoBackground: function(): integer
	ImGui_WindowFlags_NoCollapse: function(): integer
	ImGui_WindowFlags_NoDecoration: function(): integer
	ImGui_WindowFlags_NoDocking: function(): integer
	ImGui_WindowFlags_NoFocusOnAppearing: function(): integer
	ImGui_WindowFlags_NoInputs: function(): integer
	ImGui_WindowFlags_NoMouseInputs: function(): integer
	ImGui_WindowFlags_NoMove: function(): integer
	ImGui_WindowFlags_NoNav: function(): integer
	ImGui_WindowFlags_NoNavFocus: function(): integer
	ImGui_WindowFlags_NoNavInputs: function(): integer
	ImGui_WindowFlags_NoResize: function(): integer
	ImGui_WindowFlags_NoSavedSettings: function(): integer
	ImGui_WindowFlags_NoScrollWithMouse: function(): integer
	ImGui_WindowFlags_NoScrollbar: function(): integer
	ImGui_WindowFlags_NoTitleBar: function(): integer
	ImGui_WindowFlags_None: function(): integer
	ImGui_WindowFlags_TopMost: function(): integer
	ImGui_WindowFlags_UnsavedDocument: function(): integer
	ImGui__getapi: function(version: string, symbol_name: string): identifier
	ImGui__geterr: function(): string
	ImGui__init: function(buf: string): string
	ImGui__setshim: function(version: string, symbol_name: string)
	ImGui__shim: function()
	JB_GetSWSExtraProjectNotes: function(project: ReaProject | integer): string
	JB_SetSWSExtraProjectNotes: function(project: ReaProject | integer, str: string)
	JS_Actions_CountShortcuts: function(section: integer, cmdID: integer): integer
	JS_Actions_DeleteShortcut: function(section: integer, cmdID: integer, shortcutidx: integer): boolean
	JS_Actions_DoShortcutDialog: function(section: integer, cmdID: integer, shortcutidx: integer): boolean
	JS_Actions_GetShortcutDesc: function(section: integer, cmdID: integer, shortcutidx: integer): (boolean, string)
	JS_Byte: function(pointer: identifier, offset: integer): integer
	JS_Composite: function(windowHWND: identifier, dstx: integer, dsty: integer, dstw: integer, dsth: integer, sysBitmap: identifier, srcx: integer, srcy: integer, srcw: integer, srch: integer, autoUpdate?: boolean): integer
	JS_Composite_Delay: function(windowHWND: identifier, minTime: number, maxTime: number, numBitmapsWhenMax: integer): (integer, number, number, integer)
	JS_Composite_ListBitmaps: function(windowHWND: identifier): (integer, string)
	JS_Composite_Unlink: function(windowHWND: identifier, bitmap: identifier, autoUpdate?: boolean)
	JS_Dialog_BrowseForFolder: function(caption: string, initialFolder: string): (integer, string)
	JS_Dialog_BrowseForOpenFiles: function(windowTitle: string, initialFolder: string, initialFile: string, extensionList: string, allowMultiple: boolean): (integer, string)
	JS_Dialog_BrowseForSaveFile: function(windowTitle: string, initialFolder: string, initialFile: string, extensionList: string): (integer, string)
	JS_Double: function(pointer: identifier, offset: integer): number
	JS_File_Stat: function(filePath: string): (integer, number, string, string, string, integer, integer, integer, integer, integer, integer, integer)
	JS_GDI_Blit: function(destHDC: identifier, dstx: integer, dsty: integer, sourceHDC: identifier, srcx: integer, srxy: integer, width: integer, height: integer, mode?: string)
	JS_GDI_CreateFillBrush: function(color: integer): identifier
	JS_GDI_CreateFont: function(height: integer, weight: integer, angle: integer, italic: boolean, underline: boolean, strike: boolean, fontName: string): identifier
	JS_GDI_CreatePen: function(width: integer, color: integer): identifier
	JS_GDI_DeleteObject: function(GDIObject: identifier)
	JS_GDI_DrawText: function(deviceHDC: identifier, text: string, len: integer, left: integer, top: integer, right: integer, bottom: integer, align: string): integer
	JS_GDI_FillEllipse: function(deviceHDC: identifier, left: integer, top: integer, right: integer, bottom: integer)
	JS_GDI_FillPolygon: function(deviceHDC: identifier, packedX: string, packedY: string, numPoints: integer)
	JS_GDI_FillRect: function(deviceHDC: identifier, left: integer, top: integer, right: integer, bottom: integer)
	JS_GDI_FillRoundRect: function(deviceHDC: identifier, left: integer, top: integer, right: integer, bottom: integer, xrnd: integer, yrnd: integer)
	JS_GDI_GetClientDC: function(windowHWND: identifier): identifier
	JS_GDI_GetScreenDC: function(): identifier
	JS_GDI_GetSysColor: function(GUIElement: string): integer
	JS_GDI_GetTextColor: function(deviceHDC: identifier): integer
	JS_GDI_GetWindowDC: function(windowHWND: identifier): identifier
	JS_GDI_Line: function(deviceHDC: identifier, x1: integer, y1: integer, x2: integer, y2: integer)
	JS_GDI_Polyline: function(deviceHDC: identifier, packedX: string, packedY: string, numPoints: integer)
	JS_GDI_ReleaseDC: function(deviceHDC: identifier, windowHWND: identifier): integer
	JS_GDI_SelectObject: function(deviceHDC: identifier, GDIObject: identifier): identifier
	JS_GDI_SetPixel: function(deviceHDC: identifier, x: integer, y: integer, color: integer)
	JS_GDI_SetTextBkColor: function(deviceHDC: identifier, color: integer)
	JS_GDI_SetTextBkMode: function(deviceHDC: identifier, mode: integer)
	JS_GDI_SetTextColor: function(deviceHDC: identifier, color: integer)
	JS_GDI_StretchBlit: function(destHDC: identifier, dstx: integer, dsty: integer, dstw: integer, dsth: integer, sourceHDC: identifier, srcx: integer, srxy: integer, srcw: integer, srch: integer, mode?: string)
	JS_Header_GetItemCount: function(headerHWND: identifier): integer
	JS_Int: function(pointer: identifier, offset: integer): integer
	JS_LICE_AlterBitmapHSV: function(bitmap: identifier, hue: number, saturation: number, value: number)
	JS_LICE_AlterRectHSV: function(bitmap: identifier, x: integer, y: integer, w: integer, h: integer, hue: number, saturation: number, value: number)
	JS_LICE_Arc: function(bitmap: identifier, cx: number, cy: number, r: number, minAngle: number, maxAngle: number, color: integer, alpha: number, mode: string, antialias: boolean)
	JS_LICE_ArrayAllBitmaps: function(reaperarray: identifier): integer
	JS_LICE_Bezier: function(bitmap: identifier, xstart: number, ystart: number, xctl1: number, yctl1: number, xctl2: number, yctl2: number, xend: number, yend: number, tol: number, color: integer, alpha: number, mode: string, antialias: boolean)
	JS_LICE_Blit: function(destBitmap: identifier, dstx: integer, dsty: integer, sourceBitmap: identifier, srcx: integer, srcy: integer, width: integer, height: integer, alpha: number, mode: string)
	JS_LICE_Circle: function(bitmap: identifier, cx: number, cy: number, r: number, color: integer, alpha: number, mode: string, antialias: boolean)
	JS_LICE_Clear: function(bitmap: identifier, color: integer)
	JS_LICE_CreateBitmap: function(isSysBitmap: boolean, width: integer, height: integer): identifier
	JS_LICE_CreateFont: function(): identifier
	JS_LICE_DestroyBitmap: function(bitmap: identifier)
	JS_LICE_DestroyFont: function(LICEFont: identifier)
	JS_LICE_DrawChar: function(bitmap: identifier, x: integer, y: integer, c: integer, color: integer, alpha: number, mode: integer)
	JS_LICE_DrawText: function(bitmap: identifier, LICEFont: identifier, text: string, textLen: integer, x1: integer, y1: integer, x2: integer, y2: integer): integer
	JS_LICE_FillCircle: function(bitmap: identifier, cx: number, cy: number, r: number, color: integer, alpha: number, mode: string, antialias: boolean)
	JS_LICE_FillPolygon: function(bitmap: identifier, packedX: string, packedY: string, numPoints: integer, color: integer, alpha: number, mode: string)
	JS_LICE_FillRect: function(bitmap: identifier, x: integer, y: integer, w: integer, h: integer, color: integer, alpha: number, mode: string)
	JS_LICE_FillTriangle: function(bitmap: identifier, x1: integer, y1: integer, x2: integer, y2: integer, x3: integer, y3: integer, color: integer, alpha: number, mode: string)
	JS_LICE_GetDC: function(bitmap: identifier): identifier
	JS_LICE_GetHeight: function(bitmap: identifier): integer
	JS_LICE_GetPixel: function(bitmap: identifier, x: integer, y: integer): number
	JS_LICE_GetWidth: function(bitmap: identifier): integer
	JS_LICE_GradRect: function(bitmap: identifier, dstx: integer, dsty: integer, dstw: integer, dsth: integer, ir: number, ig: number, ib: number, ia: number, drdx: number, dgdx: number, dbdx: number, dadx: number, drdy: number, dgdy: number, dbdy: number, dady: number, mode: string)
	JS_LICE_IsFlipped: function(bitmap: identifier): boolean
	JS_LICE_Line: function(bitmap: identifier, x1: number, y1: number, x2: number, y2: number, color: integer, alpha: number, mode: string, antialias: boolean)
	JS_LICE_ListAllBitmaps: function(): (integer, string)
	JS_LICE_LoadJPG: function(filename: string): identifier
	JS_LICE_LoadJPGFromMemory: function(buffer: string, bufsize: integer): identifier
	JS_LICE_LoadPNG: function(filename: string): identifier
	JS_LICE_LoadPNGFromMemory: function(buffer: string, bufsize: integer): identifier
	JS_LICE_MeasureText: function(text: string): (integer, integer)
	JS_LICE_ProcessRect: function(bitmap: identifier, x: integer, y: integer, w: integer, h: integer, mode: string, operand: number): boolean
	JS_LICE_PutPixel: function(bitmap: identifier, x: integer, y: integer, color: number, alpha: number, mode: string)
	JS_LICE_Resize: function(bitmap: identifier, width: integer, height: integer)
	JS_LICE_RotatedBlit: function(destBitmap: identifier, dstx: integer, dsty: integer, dstw: integer, dsth: integer, sourceBitmap: identifier, srcx: number, srcy: number, srcw: number, srch: number, angle: number, rotxcent: number, rotycent: number, cliptosourcerect: boolean, alpha: number, mode: string)
	JS_LICE_RoundRect: function(bitmap: identifier, x: number, y: number, w: number, h: number, cornerradius: integer, color: integer, alpha: number, mode: string, antialias: boolean)
	JS_LICE_ScaledBlit: function(destBitmap: identifier, dstx: integer, dsty: integer, dstw: integer, dsth: integer, srcBitmap: identifier, srcx: number, srcy: number, srcw: number, srch: number, alpha: number, mode: string)
	JS_LICE_SetAlphaFromColorMask: function(bitmap: identifier, colorRGB: integer)
	JS_LICE_SetFontBkColor: function(LICEFont: identifier, color: integer)
	JS_LICE_SetFontColor: function(LICEFont: identifier, color: integer)
	JS_LICE_SetFontFXColor: function(LICEFont: identifier, color: integer)
	JS_LICE_SetFontFromGDI: function(LICEFont: identifier, GDIFont: identifier, moreFormats: string)
	JS_LICE_WriteJPG: function(filename: string, bitmap: identifier, quality: integer, forceBaseline?: boolean): boolean
	JS_LICE_WritePNG: function(filename: string, bitmap: identifier, wantAlpha: boolean): boolean
	JS_ListView_EnsureVisible: function(listviewHWND: identifier, index: integer, partialOK: boolean)
	JS_ListView_EnumSelItems: function(listviewHWND: identifier, index: integer): integer
	JS_ListView_GetFocusedItem: function(listviewHWND: identifier): (integer, string)
	JS_ListView_GetHeader: function(listviewHWND: identifier): identifier
	JS_ListView_GetItem: function(listviewHWND: identifier, index: integer, subItem: integer): (string, integer)
	JS_ListView_GetItemCount: function(listviewHWND: identifier): integer
	JS_ListView_GetItemRect: function(listviewHWND: identifier, index: integer): (boolean, integer, integer, integer, integer)
	JS_ListView_GetItemState: function(listviewHWND: identifier, index: integer): integer
	JS_ListView_GetItemText: function(listviewHWND: identifier, index: integer, subItem: integer): string
	JS_ListView_GetSelectedCount: function(listviewHWND: identifier): integer
	JS_ListView_GetTopIndex: function(listviewHWND: identifier): integer
	JS_ListView_HitTest: function(listviewHWND: identifier, clientX: integer, clientY: integer): (integer, integer, integer)
	JS_ListView_ListAllSelItems: function(listviewHWND: identifier): (integer, string)
	JS_ListView_SetItemState: function(listviewHWND: identifier, index: integer, state: integer, mask: integer)
	JS_ListView_SetItemText: function(listviewHWND: identifier, index: integer, subItem: integer, text: string)
	JS_Localize: function(USEnglish: string, LangPackSection: string): string
	JS_MIDIEditor_ArrayAll: function(reaperarray: identifier): integer
	JS_MIDIEditor_ListAll: function(): (integer, string)
	JS_Mem_Alloc: function(sizeBytes: integer): identifier
	JS_Mem_Free: function(mallocPointer: identifier): boolean
	JS_Mem_FromString: function(mallocPointer: identifier, offset: integer, packedString: string, stringLength: integer): boolean
	JS_Mouse_GetCursor: function(): identifier
	JS_Mouse_GetState: function(flags: integer): integer
	JS_Mouse_LoadCursor: function(cursorNumber: integer): identifier
	JS_Mouse_LoadCursorFromFile: function(pathAndFileName: string, forceNewLoad?: boolean): identifier
	JS_Mouse_SetCursor: function(cursorHandle: identifier)
	JS_Mouse_SetPosition: function(x: integer, y: integer): boolean
	JS_ReaScriptAPI_Version: function(): number
	JS_String: function(pointer: identifier, offset: integer, lengthChars: integer): (boolean, string)
	JS_VKeys_GetDown: function(cutoffTime: number): string
	JS_VKeys_GetState: function(cutoffTime: number): string
	JS_VKeys_GetUp: function(cutoffTime: number): string
	JS_VKeys_Intercept: function(keyCode: integer, intercept: integer): integer
	JS_WindowMessage_Intercept: function(windowHWND: identifier, message: string, passThrough: boolean): integer
	JS_WindowMessage_InterceptList: function(windowHWND: identifier, messages: string): integer
	JS_WindowMessage_ListIntercepts: function(windowHWND: identifier): (boolean, string)
	JS_WindowMessage_PassThrough: function(windowHWND: identifier, message: string, passThrough: boolean): integer
	JS_WindowMessage_Peek: function(windowHWND: identifier, message: string): (boolean, boolean, number, integer, integer, integer, integer)
	JS_WindowMessage_Post: function(windowHWND: identifier, message: string, wParam: number, wParamHighWord: integer, lParam: number, lParamHighWord: integer): boolean
	JS_WindowMessage_Release: function(windowHWND: identifier, messages: string): integer
	JS_WindowMessage_ReleaseAll: function()
	JS_WindowMessage_ReleaseWindow: function(windowHWND: identifier)
	JS_WindowMessage_Send: function(windowHWND: identifier, message: string, wParam: number, wParamHighWord: integer, lParam: number, lParamHighWord: integer): integer
	JS_Window_AddressFromHandle: function(handle: identifier): number
	JS_Window_ArrayAllChild: function(parentHWND: identifier, reaperarray: identifier): integer
	JS_Window_ArrayAllTop: function(reaperarray: identifier): integer
	JS_Window_ArrayFind: function(title: string, exact: boolean, reaperarray: identifier): integer
	JS_Window_AttachResizeGrip: function(windowHWND: identifier)
	JS_Window_AttachTopmostPin: function(windowHWND: identifier)
	JS_Window_ClientToScreen: function(windowHWND: identifier, x: integer, y: integer): (integer, integer)
	JS_Window_Create: function(title: string, className: string, x: integer, y: integer, w: integer, h: integer, style?: string, ownerHWND: identifier): (identifier, string)
	JS_Window_Destroy: function(windowHWND: identifier)
	JS_Window_Enable: function(windowHWND: identifier, enable: boolean)
	JS_Window_EnableMetal: function(windowHWND: identifier): integer
	JS_Window_Find: function(title: string, exact: boolean): identifier
	JS_Window_FindChild: function(parentHWND: identifier, title: string, exact: boolean): identifier
	JS_Window_FindChildByID: function(parentHWND: identifier, ID: integer): identifier
	JS_Window_FindEx: function(parentHWND: identifier, childHWND: identifier, className: string, title: string): identifier
	JS_Window_FindTop: function(title: string, exact: boolean): identifier
	JS_Window_FromPoint: function(x: integer, y: integer): identifier
	JS_Window_GetClassName: function(windowHWND: identifier): string
	JS_Window_GetClientRect: function(windowHWND: identifier): (boolean, integer, integer, integer, integer)
	JS_Window_GetClientSize: function(windowHWND: identifier): (boolean, integer, integer)
	JS_Window_GetFocus: function(): identifier
	JS_Window_GetForeground: function(): identifier
	JS_Window_GetLong: function(windowHWND: identifier, info: string): number
	JS_Window_GetLongPtr: function(windowHWND: identifier, info: string): identifier
	JS_Window_GetParent: function(windowHWND: identifier): identifier
	JS_Window_GetRect: function(windowHWND: identifier): (boolean, integer, integer, integer, integer)
	JS_Window_GetRelated: function(windowHWND: identifier, relation: string): identifier
	JS_Window_GetScrollInfo: function(windowHWND: identifier, scrollbar: string): (boolean, integer, integer, integer, integer, integer)
	JS_Window_GetTitle: function(windowHWND: identifier): string
	JS_Window_GetViewportFromRect: function(x1: integer, y1: integer, x2: integer, y2: integer, wantWork: boolean): (integer, integer, integer, integer)
	JS_Window_HandleFromAddress: function(address: number): identifier
	JS_Window_InvalidateRect: function(windowHWND: identifier, left: integer, top: integer, right: integer, bottom: integer, eraseBackground: boolean): boolean
	JS_Window_IsChild: function(parentHWND: identifier, childHWND: identifier): boolean
	JS_Window_IsVisible: function(windowHWND: identifier): boolean
	JS_Window_IsWindow: function(windowHWND: identifier): boolean
	JS_Window_ListAllChild: function(parentHWND: identifier): (integer, string)
	JS_Window_ListAllTop: function(): (integer, string)
	JS_Window_ListFind: function(title: string, exact: boolean): (integer, string)
	JS_Window_MonitorFromRect: function(x1: integer, y1: integer, x2: integer, y2: integer, wantWork: boolean): (integer, integer, integer, integer)
	JS_Window_Move: function(windowHWND: identifier, left: integer, top: integer)
	JS_Window_OnCommand: function(windowHWND: identifier, commandID: integer): boolean
	JS_Window_Resize: function(windowHWND: identifier, width: integer, height: integer)
	JS_Window_ScreenToClient: function(windowHWND: identifier, x: integer, y: integer): (integer, integer)
	JS_Window_SetFocus: function(windowHWND: identifier)
	JS_Window_SetForeground: function(windowHWND: identifier)
	JS_Window_SetLong: function(windowHWND: identifier, info: string, value: number): number
	JS_Window_SetOpacity: function(windowHWND: identifier, mode: string, value: number): boolean
	JS_Window_SetParent: function(childHWND: identifier, parentHWND: identifier): identifier
	JS_Window_SetPosition: function(windowHWND: identifier, left: integer, top: integer, width: integer, height: integer, ZOrder?: string, flags?: string): (boolean, string, string)
	JS_Window_SetScrollPos: function(windowHWND: identifier, scrollbar: string, position: integer): boolean
	JS_Window_SetStyle: function(windowHWND: identifier, style: string): (boolean, string)
	JS_Window_SetTitle: function(windowHWND: identifier, title: string): boolean
	JS_Window_SetZOrder: function(windowHWND: identifier, ZOrder: string, insertAfterHWND: identifier): boolean
	JS_Window_Show: function(windowHWND: identifier, state: string)
	JS_Window_Update: function(windowHWND: identifier)
	JS_Zip_Close: function(zipFile: string, zipHandle: identifier): integer
	JS_Zip_CountEntries: function(zipHandle: identifier): integer
	JS_Zip_DeleteEntries: function(zipHandle: identifier, entryNames: string, entryNamesStrLen: integer): integer
	JS_Zip_Entry_Close: function(zipHandle: identifier): integer
	JS_Zip_Entry_CompressFile: function(zipHandle: identifier, inputFile: string): integer
	JS_Zip_Entry_CompressMemory: function(zipHandle: identifier, buf: string, buf_size: integer): integer
	JS_Zip_Entry_ExtractToFile: function(zipHandle: identifier, outputFile: string): integer
	JS_Zip_Entry_ExtractToMemory: function(zipHandle: identifier): (integer, string)
	JS_Zip_Entry_Info: function(zipHandle: identifier): (integer, string, integer, integer, number, number)
	JS_Zip_Entry_OpenByIndex: function(zipHandle: identifier, index: integer): integer
	JS_Zip_Entry_OpenByName: function(zipHandle: identifier, entryName: string): integer
	JS_Zip_ErrorString: function(errorNum: integer): string
	JS_Zip_Extract: function(zipFile: string, outputFolder: string): integer
	JS_Zip_ListAllEntries: function(zipHandle: identifier): (integer, string)
	JS_Zip_Open: function(zipFile: string, mode: string, compressionLevel: integer): (identifier, integer)
	Llm_Do: function()
	Llm_GetPaths: function(includeFx: boolean, startIn: MediaTrack, endIn: MediaTrack): string
	Llm_GetSafed: function(): string
	Llm_GetVersion: function(): (integer, integer, integer, integer, string)
	Llm_SetClearSafe: function(clear_manually_safed_fx: boolean)
	Llm_SetKeepPdc: function(enable: boolean)
	Llm_SetMonitoringFX: function(enable: boolean)
	Llm_SetParameterChange: function(fx_name: string, parameter_index: integer, val1: number, val2: number)
	Llm_SetPdcLimit: function(pdc_factor: number)
	Llm_SetSafed: function(fx_name: string, isSet: boolean): string
	MCULive_GetButtonValue: function(device: integer, button: integer): integer
	MCULive_GetDevice: function(device: integer, arg2: integer): integer
	MCULive_GetEncoderValue: function(device: integer, encIdx: integer, param: integer): number
	MCULive_GetFaderValue: function(device: integer, faderIdx: integer, param: integer): number
	MCULive_GetMIDIMessage: function(device: integer, msgIdx: integer): (integer, integer, integer, integer, integer, string)
	MCULive_Map: function(device: integer, button: integer, command_id: integer, isRemap: boolean): integer
	MCULive_Reset: function(device: integer): integer
	MCULive_SendMIDIMessage: function(device: integer, status: integer, data1: integer, data2: integer, msgIn?: string): integer
	MCULive_SetButtonPassthrough: function(device: integer, button: integer, isSet: boolean): integer
	MCULive_SetButtonPressOnly: function(device: integer, button: integer, isSet: boolean): integer
	MCULive_SetButtonValue: function(device: integer, button: integer, value: integer): integer
	MCULive_SetDefault: function(device: integer, isSet: boolean)
	MCULive_SetDisplay: function(device: integer, pos: integer, message: string, pad: integer)
	MCULive_SetEncoderValue: function(device: integer, encIdx: integer, val: number, arg4: integer): integer
	MCULive_SetFaderValue: function(device: integer, faderIdx: integer, val: number, arg4: integer): integer
	MCULive_SetMeterValue: function(device: integer, meterIdx: integer, val: number, arg4: integer): integer
	MCULive_SetOption: function(option: integer, value: integer)
	MRP_CalculateEnvelopeHash: function(env: TrackEnvelope): integer
	MRP_CastDoubleToInt: function(n1: number, n2: number): integer
	MRP_CreateArray: function(size: integer): MRP_Array
	MRP_CreateWindow: function(title: string): MRP_Window
	MRP_DestroyArray: function(array: MRP_Array)
	MRP_DestroyWindow: function(window: MRP_Window)
	MRP_DoNothing: function()
	MRP_DoublePointer: function(n1: number, n2: number): number
	MRP_DoublePointerAsInt: function(n1: number, n2: number): integer
	MRP_GenerateSine: function(array: MRP_Array, samplerate: number, frequency: number)
	MRP_GetArrayValue: function(array: MRP_Array, index: integer): number
	MRP_GetControlFloatNumber: function(window: MRP_Window, controlname: string, which: integer): number
	MRP_GetControlIntNumber: function(window: MRP_Window, controlname: string, which: integer): integer
	MRP_GetWindowDirty: function(window: MRP_Window, whichdirty: integer): boolean
	MRP_GetWindowPosSizeValue: function(window: MRP_Window, which: integer): integer
	MRP_IntPointer: function(n1: integer, n2: integer): integer
	MRP_MultiplyArrays: function(array1: MRP_Array, array2: MRP_Array, array3: MRP_Array)
	MRP_MultiplyArraysMT: function(array1: MRP_Array, array2: MRP_Array, array3: MRP_Array)
	MRP_ReturnMediaItem: function(): MediaItem
	MRP_SendCommandString: function(window: MRP_Window, controlname: string, commandtext: string)
	MRP_SetArrayValue: function(array: MRP_Array, index: integer, value: number)
	MRP_SetControlBounds: function(window: MRP_Window, name: string, x: number, y: number, w: number, h: number)
	MRP_SetControlFloatNumber: function(window: MRP_Window, controlname: string, which: integer, value: number)
	MRP_SetControlIntNumber: function(window: MRP_Window, controlname: string, which: integer, value: integer)
	MRP_SetControlString: function(window: MRP_Window, controlname: string, which: integer, text: string)
	MRP_SetWindowDirty: function(window: MRP_Window, which: integer, state: boolean)
	MRP_WindowAddControl: function(window: MRP_Window, controltypename: string, objectname: string)
	MRP_WindowClearDirtyControls: function(window: MRP_Window)
	MRP_WindowIsClosed: function(window: MRP_Window): boolean
	MRP_WindowIsDirtyControl: function(window: MRP_Window, controlname: string): boolean
	MRP_WindowSetTitle: function(window: MRP_Window, title: string)
	MRP_WriteArrayToFile: function(array: MRP_Array, filename: string, samplerate: number)
	NF_AnalyzeMediaItemPeakAndRMS: function(item: MediaItem, windowSize: number, reaper_array_peaks: identifier, reaper_array_peakpositions: identifier, reaper_array_RMSs: identifier, reaper_array_RMSpositions: identifier): boolean
	NF_AnalyzeTakeLoudness: function(take: MediaItem_Take, analyzeTruePeak: boolean): (boolean, number, number, number, number, number, number)
	NF_AnalyzeTakeLoudness2: function(take: MediaItem_Take, analyzeTruePeak: boolean): (boolean, number, number, number, number, number, number, number, number)
	NF_AnalyzeTakeLoudness_IntegratedOnly: function(take: MediaItem_Take): (boolean, number)
	NF_Base64_Decode: function(base64Str: string): (boolean, string)
	NF_Base64_Encode: function(str: string, usePadding: boolean): string
	NF_ClearGlobalStartupAction: function(): boolean
	NF_ClearProjectStartupAction: function(): boolean
	NF_ClearProjectTrackSelectionAction: function(): boolean
	NF_DeleteTakeFromItem: function(item: MediaItem, takeIdx: integer): boolean
	NF_GetGlobalStartupAction: function(): (boolean, string, string)
	NF_GetMediaItemAverageRMS: function(item: MediaItem): number
	NF_GetMediaItemMaxPeak: function(item: MediaItem): number
	NF_GetMediaItemMaxPeakAndMaxPeakPos: function(item: MediaItem): (number, number)
	NF_GetMediaItemPeakRMS_NonWindowed: function(item: MediaItem): number
	NF_GetMediaItemPeakRMS_Windowed: function(item: MediaItem): number
	NF_GetProjectStartupAction: function(): (boolean, string, string)
	NF_GetProjectTrackSelectionAction: function(): (boolean, string, string)
	NF_GetSWSMarkerRegionSub: function(markerRegionIdx: integer): string
	NF_GetSWSTrackNotes: function(track: MediaTrack): string
	NF_GetSWS_RMSoptions: function(): (number, number)
	NF_GetThemeDefaultTCPHeights: function(): (integer, integer, integer, integer)
	NF_ReadAudioFileBitrate: function(fn: string): integer
	NF_ScrollHorizontallyByPercentage: function(amount: integer)
	NF_SetGlobalStartupAction: function(str: string): boolean
	NF_SetProjectStartupAction: function(str: string): boolean
	NF_SetProjectTrackSelectionAction: function(str: string): boolean
	NF_SetSWSMarkerRegionSub: function(markerRegionSub: string, markerRegionIdx: integer): boolean
	NF_SetSWSTrackNotes: function(track: MediaTrack, str: string)
	NF_SetSWS_RMSoptions: function(targetLevel: number, windowSize: number): boolean
	NF_TakeFX_GetFXModuleName: function(item: MediaItem, fx: integer): (boolean, string)
	NF_UpdateSWSMarkerRegionSubWindow: function()
	NF_Win32_GetSystemMetrics: function(nIndex: integer): integer
	ReaGBA_Create: function(dataDirectory: string): integer
	ReaGBA_Destroy: function(sessionId: integer): boolean
	ReaGBA_GetLastError: function(): string
	ReaGBA_Poll: function(sessionId: integer): string
	ReaGBA_ReadFrame: function(sessionId: integer, force: boolean): string
	ReaGBA_Request: function(sessionId: integer, json: string): boolean
	ReaGBA_SetInput: function(sessionId: integer, mask: integer, fastForward: boolean, active: boolean): boolean
	ReaPack_AboutInstalledPackage: function(entry: PackageEntry): boolean
	ReaPack_AboutRepository: function(repoName: string): boolean
	ReaPack_AddSetRepository: function(name: string, url: string, enable: boolean, autoInstall: integer): (boolean, string)
	ReaPack_BrowsePackages: function(filter: string)
	ReaPack_CompareVersions: function(ver1: string, ver2: string): (integer, string)
	ReaPack_EnumOwnedFiles: function(entry: PackageEntry, index: integer): (boolean, string, integer, integer)
	ReaPack_FreeEntry: function(entry: PackageEntry): boolean
	ReaPack_GetEntryInfo: function(entry: PackageEntry): (boolean, string, string, string, string, integer, string, string, integer, integer)
	ReaPack_GetOwner: function(fn: string): (PackageEntry, string)
	ReaPack_GetRepositoryInfo: function(name: string): (boolean, string, boolean, integer)
	ReaPack_ProcessQueue: function(refreshUI: boolean)
	ReaWeb_Close: function(windowId: integer): boolean
	ReaWeb_DevTools: function(windowId: integer): boolean
	ReaWeb_Focus: function(windowId: integer): boolean
	ReaWeb_GetDiagnostics: function(windowId: integer): string
	ReaWeb_GetLastError: function(): string
	ReaWeb_IsDocked: function(windowId: integer): boolean
	ReaWeb_IsOpen: function(windowId: integer): boolean
	ReaWeb_IsReady: function(windowId: integer): boolean
	ReaWeb_Open: function(path: string, instanceKeyIn?: string, idIn?: string, multipleIn?: boolean): integer
	ReaWeb_OpenDev: function(url: string): integer
	ReaWeb_OpenEx: function(path: string, optionsJson: string): integer
	ReaWeb_Receive: function(windowId: integer): string
	ReaWeb_Send: function(windowId: integer, message: string): boolean
	ReaWeb_SetDocked: function(windowId: integer, docked: boolean): boolean
	ReaWeb_Show: function(windowId: integer): boolean
	RegionTemplates_HttpCancel: function(job: number): number
	RegionTemplates_HttpError: function(job: number): string
	RegionTemplates_HttpPoll: function(job: number): number
	RegionTemplates_HttpRelease: function(job: number): number
	RegionTemplates_HttpStart: function(url: string, target: string): (number, string, string)
	RegionTemplates_HttpVersion: function(): string
	RegionTemplates_HttpWait: function(job: number): number
	SM_BuildWaveformCache: function(path_utf8: string, pixel_cnt: integer, start_time: number, end_time: number, max_channels: integer, flags: integer): (string, string)
	SM_Builder_GetInfo: function(): integer
	SM_Builder_GetStatusString: function(arg1: integer): string
	SM_Builder_RunSlice: function(max_duration_ms: integer): integer
	SM_Builder_Start: function(root_path: string, db_output_path: string): integer
	SM_Builder_StartIncremental: function(db_path: string): integer
	SM_Builder_Stop: function()
	SM_CoverIndex_GetStatusJSON: function(handle: identifier): string
	SM_CoverIndex_RunSlice: function(handle: identifier, max_duration_ms: integer): integer
	SM_CoverIndex_Start: function(db_path: string, cache_root: string, global_index_path: string): identifier
	SM_CoverIndex_Stop: function(handle: identifier)
	SM_Cover_Ensure: function(audio_path: string, cache_root: string, scope: string): string
	SM_Cover_ValidateImage: function(image_path: string): integer
	SM_DB_AnalyzeMediaPoll: function(handle: identifier): string
	SM_DB_AnalyzeMediaRelease: function(handle: identifier): integer
	SM_DB_AnalyzeMediaStart: function(db_path_utf8: string, paths_utf8: string): identifier
	SM_DB_AppendRawRecords: function(db_path_utf8: string, records_utf8: string): integer
	SM_DB_Filter: function(handle: identifier, query: string, fields_csv: string, path_filter: string, ucs_cat: string, ucs_sub: string): (identifier, string, string, string, string, string)
	SM_DB_FindIndexByPath: function(handle: identifier, path: string): integer
	SM_DB_GetCount: function(handle: identifier): integer
	SM_DB_GetNextBatchRaw: function(handle: identifier, batch_size: integer): string
	SM_DB_GetRootsRaw: function(handle: identifier): string
	SM_DB_GetRowRaw: function(handle: identifier, index: integer): string
	SM_DB_GetRowRawByPath: function(handle: identifier, path: string): string
	SM_DB_ListSubdirsRaw: function(handle: identifier, dir: string): string
	SM_DB_Load: function(db_path_utf8: string): (identifier, string)
	SM_DB_ReadRootsRaw: function(db_path_utf8: string): string
	SM_DB_Release: function(handle: identifier)
	SM_DB_RemovePaths: function(db_path_utf8: string, paths_utf8: string): integer
	SM_DB_Sort: function(handle: identifier, col_name: string, ascending: integer): string
	SM_DB_UpdateCustomTagsPoll: function(handle: identifier): string
	SM_DB_UpdateCustomTagsRelease: function(handle: identifier): integer
	SM_DB_UpdateCustomTagsStart: function(db_path_utf8: string, updates_payload: string): identifier
	SM_DropMediaFiles: function(paths_utf8: string): (integer, string)
	SM_GetPeaksCSV: function(path_utf8: string, pixel_cnt: integer, start_time: number, end_time: number, max_channels: integer, step: integer): (string, string)
	SM_GetTableWaveformCachePath: function(path_utf8: string, pixel_cnt: integer, start_time: number, end_time: number, max_channels: integer): (string, string)
	SM_GetVersion: function(): string
	SM_GetWaveformCachePath: function(path_utf8: string, pixel_cnt: integer, start_time: number, end_time: number, max_channels: integer): (string, string)
	SM_ListDirBegin: function(root: string, recursive: integer, exts_csv: string): (identifier, string, string)
	SM_ListDirCountBegin: function(root: string, recursive: integer, exts_csv: string): (identifier, string, string)
	SM_ListDirCountEnd: function(handle: identifier): number
	SM_ListDirCountNext: function(handle: identifier, budget_ms: integer): number
	SM_ListDirEnd: function(handle: identifier)
	SM_ListDirNextJSON: function(handle: identifier, max_items: integer): string
	SM_ProbeMediaBegin: function(root: string, recursive: integer, exts_csv: string, max_channels: integer): (identifier, string, string)
	SM_ProbeMediaEnd: function(handle: identifier)
	SM_ProbeMediaNextJSON: function(handle: identifier, max_items: integer, budget_ms: integer): string
	SM_ProbeMediaNextJSONEx: function(handle: identifier, max_items: integer, budget_ms: integer): string
	SM_SIM_BuildIndex: function(db_path: string, model_name: string): integer
	SM_SIM_Builder_GetStatusJSON: function(handle: identifier): string
	SM_SIM_Builder_RunSlice: function(handle: identifier): integer
	SM_SIM_Builder_Start: function(db_path: string, model_name: string): identifier
	SM_SIM_Builder_StartWithPython: function(db_path: string, model_name: string, python_path: string, worker_path: string): identifier
	SM_SIM_Builder_Stop: function(handle: identifier)
	SM_SIM_GetResultJSON: function(handle: identifier, offset: integer, count: integer): string
	SM_SIM_LoadIndex: function(db_path: string): integer
	SM_SIM_QueryByPath: function(db_path: string, audio_path: string, top_k: integer): identifier
	SM_SIM_QueryByPathFromIndex: function(target_db_path: string, source_db_path: string, audio_path: string, top_k: integer): identifier
	SM_SIM_Release: function(handle: identifier)
	SM_SIM_Setup_GetStatusJSON: function(handle: identifier): string
	SM_SIM_Setup_RunSlice: function(handle: identifier): integer
	SM_SIM_Setup_Start: function(base_python_path: string, runtime_dir: string, setup_worker_path: string): identifier
	SM_SIM_Setup_StartWithProfile: function(base_python_path: string, runtime_dir: string, setup_worker_path: string, accelerator: string): identifier
	SM_SIM_Setup_Stop: function(handle: identifier)
	SM_SetCacheBaseDir: function(dir_utf8: string): string
	SM_Spectrum_GetBand: function(band: integer): number
	SM_Spectrum_GetBandCount: function(): integer
	SM_Spectrum_SetBandCount: function(count: integer): integer
	SM_Spectrum_SetEnabled: function(enabled: boolean)
	SM_WFC_Begin: function(path_utf8: string, pixel_cnt: integer, start_time: number, end_time: number, max_channels: integer): (string, string)
	SM_WFC_BeginTable: function(path_utf8: string, pixel_cnt: integer, start_time: number, end_time: number, max_channels: integer): (string, string)
	SM_WFC_BeginToFile: function(path_utf8: string, out_path_utf8: string, pixel_cnt: integer, start_time: number, end_time: number, max_channels: integer): (string, string, string)
	SM_WFC_Cancel: function(key8: string): (integer, string)
	SM_WFC_GetPartial: function(key8: string, from_row: integer): (string, string)
	SM_WFC_GetPathIfReady: function(key8: string): (string, string)
	SM_WFC_Pump: function(key8: string, max_iters: integer, max_ms: number): (integer, string)
	SNM_AddReceive: function(src: MediaTrack, dest: MediaTrack, arg3: integer): boolean
	SNM_AddTCPFXParm: function(tr: MediaTrack, fxId: integer, prmId: integer): boolean
	SNM_CreateFastString: function(str: string): WDL_FastString
	SNM_DeleteFastString: function(str: WDL_FastString)
	SNM_GetDoubleConfigVar: function(varname: string, errvalue: number): number
	SNM_GetDoubleConfigVarEx: function(proj: ReaProject | integer, varname: string, errvalue: number): number
	SNM_GetFastString: function(str: WDL_FastString): string
	SNM_GetFastStringLength: function(str: WDL_FastString): integer
	SNM_GetIntConfigVar: function(varname: string, errvalue: integer): integer
	SNM_GetIntConfigVarEx: function(proj: ReaProject | integer, varname: string, errvalue: integer): integer
	SNM_GetLongConfigVar: function(varname: string): (boolean, integer, integer)
	SNM_GetLongConfigVarEx: function(proj: ReaProject | integer, varname: string): (boolean, integer, integer)
	SNM_GetMediaItemTakeByGUID: function(project: ReaProject | integer, guid: string): MediaItem_Take
	SNM_GetProjectMarkerName: function(proj: ReaProject | integer, num: integer, isrgn: boolean, name: WDL_FastString): boolean
	SNM_GetSetObjectState: function(obj: identifier, state: WDL_FastString, setnewvalue: boolean, wantminimalstate: boolean): boolean
	SNM_GetSetSourceState: function(item: MediaItem, takeidx: integer, state: WDL_FastString, setnewvalue: boolean): boolean
	SNM_GetSetSourceState2: function(take: MediaItem_Take, state: WDL_FastString, setnewvalue: boolean): boolean
	SNM_GetSourceType: function(take: MediaItem_Take, arg2: WDL_FastString): boolean
	SNM_MoveOrRemoveTrackFX: function(tr: MediaTrack, fxId: integer, what: integer): boolean
	SNM_ReadMediaFileTag: function(fn: string, tag: string): (boolean, string)
	SNM_RemoveReceive: function(tr: MediaTrack, rcvidx: integer): boolean
	SNM_RemoveReceivesFrom: function(tr: MediaTrack, srctr: MediaTrack): boolean
	SNM_SelectResourceBookmark: function(name: string): integer
	SNM_SetDoubleConfigVar: function(varname: string, newvalue: number): boolean
	SNM_SetDoubleConfigVarEx: function(proj: ReaProject | integer, varname: string, newvalue: number): boolean
	SNM_SetFastString: function(str: WDL_FastString, newstr: string): WDL_FastString
	SNM_SetIntConfigVar: function(varname: string, newvalue: integer): boolean
	SNM_SetIntConfigVarEx: function(proj: ReaProject | integer, varname: string, newvalue: integer): boolean
	SNM_SetLongConfigVar: function(varname: string, newHighValue: integer, newLowValue: integer): boolean
	SNM_SetLongConfigVarEx: function(proj: ReaProject | integer, varname: string, newHighValue: integer, newLowValue: integer): boolean
	SNM_SetProjectMarker: function(proj: ReaProject | integer, num: integer, isrgn: boolean, pos: number, rgnend: number, name: string, color: integer): boolean
	SNM_SetStringConfigVar: function(varname: string, newvalue: string): boolean
	SNM_TagMediaFile: function(fn: string, tag: string, tagval: string): boolean
	SNM_TieResourceSlotActions: function(bookmarkId: integer)
	SN_FocusMIDIEditor: function()
	SmoothPlayhead_ApplyPreset: function(name: string): boolean
	SmoothPlayhead_ClearAppliedPreset: function()
	SmoothPlayhead_CountPresets: function(): integer
	SmoothPlayhead_GetPresetName: function(index: integer): (boolean, string)
	SmoothPlayhead_PresetExists: function(name: string): boolean
	TK_StartFileDrag: function(file_path: string): boolean
	ULT_GetMediaItemNote: function(item: MediaItem): string
	ULT_SetMediaItemNote: function(item: MediaItem, note: string)
	WEBVIEW_Call: function(method: string, paramsJson: string): string
	WEBVIEW_GetCapabilities: function(): string
	WEBVIEW_Navigate: function(url: string, opts: string)
	WEBVIEW_ProviderRun: function(providerId: string, actionId: string, paramsJson: string): string
	WEBVIEW_TaskCancel: function(taskId: string): boolean
	WEBVIEW_TaskPoll: function(taskId: string): string
	WEBVIEW_TaskStart: function(flowJson: string): string
	WEBVIEW_TaskWait: function(taskId: string, timeoutMs: integer): string
	Xen_AudioWriter_Create: function(filename: string, numchans: integer, samplerate: integer): AudioWriter
	Xen_AudioWriter_Destroy: function(writer: AudioWriter)
	Xen_AudioWriter_Write: function(writer: AudioWriter, numframes: integer, data: identifier, offset: integer): integer
	Xen_GetMediaSourceSamples: function(src: PCM_source, destbuf: identifier, destbufoffset: integer, numframes: integer, numchans: integer, samplerate: number, sourceposition: number): integer
	Xen_StartSourcePreview: function(source: PCM_source, gain: number, loop: boolean, outputchanindexIn?: integer): integer
	Xen_StopSourcePreview: function(preview_id: integer): integer
	rcw_BeginFrame: function(compositor: identifier)
	rcw_ClearBitmap: function(bitmap: identifier, x: number, y: number, width: number, height: number)
	rcw_Composite: function(compositor: identifier, x: number, y: number, width: number, height: number, bitmap: identifier, srcX: number, srcY: number, srcW: number, srcH: number): boolean
	rcw_CreateBitmap: function(width: number, height: number): identifier
	rcw_CreateCompositingOverlayForHWND: function(parentHWND: identifier, title: string): identifier
	rcw_DestroyBitmap: function(bitmap: identifier): boolean
	rcw_DestroyCompositingOverlay: function(compositor: identifier): boolean
	rcw_DrawCircleWithAlpha: function(bitmap: identifier, x: number, y: number, radius: number, color: integer, alpha: number)
	rcw_DrawCurveWithAlpha: function(bitmap: identifier, x1: number, y1: number, x2: number, y2: number, shape: integer, beztension: number, segmentPx: number, clipX: number, clipY: number, clipW: number, clipH: number, color: integer, alpha: number, thickness: number)
	rcw_DrawDashedLineWithAlpha: function(bitmap: identifier, x1: number, y1: number, x2: number, y2: number, color: integer, alpha: number, thickness: number, dashLen: number, gapLen: number)
	rcw_DrawLineWithAlpha: function(bitmap: identifier, x1: number, y1: number, x2: number, y2: number, color: integer, alpha: number, thickness: number)
	rcw_DrawRectWithAlpha: function(bitmap: identifier, x: number, y: number, width: number, height: number, color: integer, alpha: number, filled: boolean)
	rcw_EndFrame: function(compositor: identifier)
	rcw_FillCircleWithAlpha: function(bitmap: identifier, x: number, y: number, radius: number, color: integer, alpha: number)
	rcw_FillTriangleWithAlpha: function(bitmap: identifier, x1: number, y1: number, x2: number, y2: number, x3: number, y3: number, color: integer, alpha: number)
	rcw_GetBitmapHeight: function(bitmap: identifier): number
	rcw_GetBitmapWidth: function(bitmap: identifier): number
	rcw_GetVersion: function(): string
	rcw_SetPixelWithAlpha: function(bitmap: identifier, x: number, y: number, color: integer, alpha: number)
	rcw_ShowMenu: function(menuStr: string, x: integer, y: integer): integer
	rcw_VKeys_ClearState: function()
	rcw_VKeys_GetDown: function(cutoffTime: number): string
	rcw_VKeys_GetState: function(cutoffTime: number): string
	rcw_VKeys_GetUp: function(cutoffTime: number): string
	rcw_VKeys_Intercept: function(keyCode: integer, intercept: integer): integer
	atexit: function(arg1: function())
	defer: function(arg1: function())
	get_action_context: function(): (boolean, string, integer, integer, integer, integer, integer, string)
	gmem_attach: function(sharedMemoryName: string): string
	gmem_read: function(index: integer): number
	gmem_write: function(index: integer, value: number)
	new_array: function(size?: integer): reaper_array
	new_array: function(values: reaper_array, size?: integer): reaper_array
	new_array: function(values: {number}, size?: integer): reaper_array
	runloop: function(arg1: function())
	set_action_options: function(flag: integer)
end

-- gfx.* is REAPER's video-processor API. Has its own global (the other is reaper).

global record gfx
	r: number
	g: number
	b: number
	a2: number
	a: number
	mode: number
	w: number
	h: number
	x: number
	y: number
	clear: number
	dest: integer
	texth: number
	ext_retina: number
	mouse_x: number
	mouse_y: number
	mouse_wheel: number
	mouse_hwheel: number
	mouse_cap: integer

	arc: function(x: integer, y: integer, r: integer, ang1: number, ang2: number, antialias?: number)
	blit: function(source: integer, scale?: number, rotation?: number, srcx?: number, srcy?: number, srcw?: number, srch?: number, destx?: integer, desty?: integer, destw?: integer, desth?: integer, rotxoffs?: number, rotyoffs?: number): integer
	blitext: function(source: integer, coordinatelist: {number}, rotation: number): number
	blurto: function(x: integer, y: integer)
	circle: function(x: integer, y: integer, r: integer, fill?: number, antialias?: number)
	clienttoscreen: function(x: integer, y: integer): (integer, integer)
	deltablit: function(srcimg: integer, srcs: integer, srct: integer, srcw: integer, srch: integer, destx: number, desty: number, destw: number, desth: number, dsdx: number, dtdx: number, dsdy: number, dtdy: number, dsdxdy: number, dtdxdy: number, usecliprect?: integer): number
	dock: function(v: integer, wx?: integer, wy?: integer, ww?: integer, wh?: integer): (integer, integer, integer, integer, integer)
	drawchar: function(char: integer): integer
	drawnumber: function(n: number, ndigits: integer)
	drawstr: function(str: string, flags?: integer, right?: integer, bottom?: integer)
	getchar: function(character?: integer): (integer, integer)
	getdropfile: function(idx: integer)
	getfont: function(): (integer, string)
	getimgdim: function(handle: integer): (integer, integer)
	getpixel: function(): (number, number, number)
	gradrect: function(x: number, y: number, w: number, h: number, r: number, g: number, b: number, a: number, drdx?: number, dgdx?: number, dbdx?: number, dadx?: number, drdy?: number, dgdy?: number, dbdy?: number, dady?: number)
	init: function(name: string, width?: integer, height?: integer, dockstate?: integer, xpos?: integer, ypos?: integer): number
	line: function(x: integer, y: integer, x2: integer, y2: integer, aa?: number)
	lineto: function(x: integer, y: integer, aa?: number)
	loadimg: function(image: integer, filename: string): integer
	measurechar: function(char: integer): (integer, integer)
	measurestr: function(str: string): (integer, integer)
	muladdrect: function(x: integer, y: integer, w: integer, h: integer, mul_r: number, mul_g: number, mul_b: number, mul_a?: number, add_r?: number, add_g?: number, add_b?: number, add_a?: number): integer
	printf: function(format: string, ...: any): number
	quit: function(): integer
	rect: function(x: integer, y: integer, w: integer, h: integer, filled?: integer): integer
	rectto: function(x: integer, y: integer): integer
	roundrect: function(x: integer, y: integer, w: integer, h: integer, radius: number, antialias?: number): integer
	screentoclient: function(x: integer, y: integer): (integer, integer)
	set: function(r: number, g?: number, b?: number, a2?: number, mode?: integer, dest?: integer): integer
	setcursor: function(resource_id?: integer, custom_cursor_name?: string): number
	setfont: function(idx: integer, fontface?: string, sz?: integer, flags?: integer)
	setimgdim: function(image: integer, w: integer, h: integer): integer
	setpixel: function(r: number, g: number, b: number): integer
	showmenu: function(menu_string: string): integer
	transformblit: function(srcimg: integer, destx: integer, desty: integer, destw: integer, desth: integer, div_w: integer, div_h: integer, table: {number}): number
	transformblit: function(srcimg: integer, destx: integer, desty: integer, destw: integer, desth: integer, div_w: integer, div_h: integer, table: reaper_array): number
	triangle: function(x1: integer, y1: integer, x2: integer, y2: integer, x3: integer, y3: integer, ...: integer)
	update: function()
end

