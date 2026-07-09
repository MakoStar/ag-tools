--- BLOCK #0 1-32, warpins: 1 ---
slot0 = class("StoryStageItemView", ReduxView)
slot0.Ctor = function (slot0, slot1, slot2)
	--- BLOCK #0 1-28, warpins: 1 ---
	slot0.gameObject_ = Object.Instantiate(slot1, slot2.transform)
	slot0.transform_ = slot0.gameObject_.transform

	slot0.BindCfgUI(slot0)
	slot0.AddListeners(slot0)

	slot0.controller_ = ControllerUtil.GetController(slot0.transform_, "name")
	slot0.clearController_ = ControllerUtil.GetController(slot0.transform_, "clear")

	return 
	--- END OF BLOCK #0 ---



end
slot0.SetData = function (slot0, slot1, slot2)
	--- BLOCK #0 1-15, warpins: 1 ---
	slot0.selectChapterID_ = slot2
	slot0.stageID_ = slot1

	slot0.RefreshLockData(slot0, slot1, slot2)
	slot0.RefreshClearData(slot0, slot1)
	slot0.RefreshUI(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.RefreshClearData = function (slot0, slot1, slot2)
	--- BLOCK #0 1-8, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot3 = if StoryStageActivityData:GetStageData(slot2)

	[slot1] then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #1 9-12, warpins: 1 ---
	--- END OF BLOCK #1 ---

	if 0 < slot3.clear_times then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 13-15, warpins: 1 ---
	slot0.isClear_ = true
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #4


	--- BLOCK #3 16-17, warpins: 2 ---
	slot0.isClear_ = false

	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 18-18, warpins: 2 ---
	return 
	--- END OF BLOCK #4 ---



end
slot0.RefreshLockData = function (slot0, slot1, slot2)
	--- BLOCK #0 1-8, warpins: 1 ---
	slot0.isLock_ = false

	--- END OF BLOCK #0 ---

	for slot6, slot7 in pairs(GameSetting.activity_plot_unlock.value)

	LOOP BLOCK #1
	GO OUT TO BLOCK #12


	--- BLOCK #1 9-12, warpins: 1 ---
	--- END OF BLOCK #1 ---

	if slot7[1][1] == slot2 then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #11
	end


	--- BLOCK #2 13-16, warpins: 1 ---
	--- END OF BLOCK #2 ---

	if slot7[1][2] == slot1 then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #11
	end


	--- BLOCK #3 17-20, warpins: 1 ---
	--- END OF BLOCK #3 ---

	for slot11, slot12 in ipairs(slot7[2])

	LOOP BLOCK #4
	GO OUT TO BLOCK #10


	--- BLOCK #4 21-27, warpins: 1 ---
	--- END OF BLOCK #4 ---

	if ChessTools.GetChapterProgress(slot12)

	 >= 100 then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #6
	end


	--- BLOCK #5 28-29, warpins: 1 ---
	slot14 = false
	--- END OF BLOCK #5 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #7


	--- BLOCK #6 30-30, warpins: 1 ---
	slot14 = true
	--- END OF BLOCK #6 ---

	FLOW; TARGET BLOCK #7


	--- BLOCK #7 31-34, warpins: 2 ---
	slot0.isLock_ = slot14
	--- END OF BLOCK #7 ---

	slot14 = if slot0.isLock_ then
	JUMP TO BLOCK #8
	else
	JUMP TO BLOCK #9
	end


	--- BLOCK #8 35-36, warpins: 1 ---
	slot0.preStageID_ = slot12

	return 
	--- END OF BLOCK #8 ---

	FLOW; TARGET BLOCK #9


	--- BLOCK #9 37-38, warpins: 3 ---
	--- END OF BLOCK #9 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #10 39-39, warpins: 1 ---
	return 
	--- END OF BLOCK #10 ---

	FLOW; TARGET BLOCK #11


	--- BLOCK #11 40-41, warpins: 4 ---
	--- END OF BLOCK #11 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #12 42-42, warpins: 1 ---
	return 
	--- END OF BLOCK #12 ---



end
slot0.Dispose = function (slot0)
	--- BLOCK #0 1-10, warpins: 1 ---
	slot0.super.Dispose(slot0)
	Object.Destroy(slot0.gameObject_)

	return 
	--- END OF BLOCK #0 ---



end
slot0.AddListeners = function (slot0)
	--- BLOCK #0 1-8, warpins: 1 ---
	slot0.AddBtnListener(slot0, slot0.button_, nil, function ()
		--- BLOCK #0 1-5, warpins: 1 ---
		slot0:OnClick()

		return 
		--- END OF BLOCK #0 ---



	end)

	return 
	--- END OF BLOCK #0 ---



end
slot0.RefreshUI = function (slot0)
	--- BLOCK #0 1-22, warpins: 1 ---
	slot0.transform_.localPosition = Vector3(BattleActivityStoryStageCfg[slot0.stageID_].position[1], BattleActivityStoryStageCfg[slot0.stageID_].position[2], 0)
	slot0.textName_.text = BattleActivityStoryStageCfg[slot0.stageID_].name

	slot0.RefreshClear(slot0)
	slot0.Show(slot0, true)

	return 
	--- END OF BLOCK #0 ---



end
slot0.Show = function (slot0, slot1)
	--- BLOCK #0 1-5, warpins: 1 ---
	SetActive(slot0.gameObject_, slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.GetLocalPosition = function (slot0)
	--- BLOCK #0 1-3, warpins: 1 ---
	return slot0.transform_.localPosition
	--- END OF BLOCK #0 ---



end
slot0.OnClick = function (slot0)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot1 = if slot0.isLock_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 4-20, warpins: 1 ---
	ShowTips(string.format(GetTips("UNLOCK_CONDITION_ACTIVITY_TIPS"), ActivityCfg[WarchessLevelCfg[slot0.preStageID_].type].name, WarchessLevelCfg[slot0.preStageID_].name_level))
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #2 21-39, warpins: 1 ---
	StoryStageActivityData:SaveHistoryStage(slot0.selectChapterID_, slot0.stageID_)
	slot0.Go(slot0, "storyStageInfoActivity", {
		chapterID = slot0.selectChapterID_,
		section = slot0.stageID_,
		sectionType = BattleConst.STAGE_TYPE_NEW.ACTIVITY_STORY
	})

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 40-40, warpins: 2 ---
	return 
	--- END OF BLOCK #3 ---



end
slot0.SelectorItem = function (slot0, slot1)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot0.stageID_ == slot1 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #1 4-8, warpins: 1 ---
	--- END OF BLOCK #1 ---

	slot2 = if slot0.IsOpenSectionInfo(slot0)
	 then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 9-14, warpins: 1 ---
	slot0.controller_:SetSelectedState("Select")
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #4


	--- BLOCK #3 15-19, warpins: 2 ---
	slot0.controller_:SetSelectedState("normal")

	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 20-20, warpins: 2 ---
	return 
	--- END OF BLOCK #4 ---



end
slot0.RefreshClear = function (slot0)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot1 = if slot0.isClear_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 4-9, warpins: 1 ---
	slot0.clearController_:SetSelectedState("on")
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #2 10-14, warpins: 1 ---
	slot0.clearController_:SetSelectedState("off")

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 15-15, warpins: 2 ---
	return 
	--- END OF BLOCK #3 ---



end
slot0.IsOpenSectionInfo = function (slot0)
	--- BLOCK #0 1-4, warpins: 1 ---
	return slot0.IsOpenRoute(slot0, "storyStageInfoActivity")
	--- END OF BLOCK #0 ---



end

return slot0
--- END OF BLOCK #0 ---



