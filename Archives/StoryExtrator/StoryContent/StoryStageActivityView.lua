--- BLOCK #0 1-44, warpins: 1 ---
slot0 = class("StoryStageActivityView", ReduxView)
slot0.UIName = function (slot0)
	--- BLOCK #0 1-2, warpins: 1 ---
	return "UI/BranchlineUI/HellaSelectStageUI"
	--- END OF BLOCK #0 ---



end
slot0.UIParent = function (slot0)
	--- BLOCK #0 1-5, warpins: 1 ---
	return manager.ui.uiMain.transform
	--- END OF BLOCK #0 ---



end
slot0.Init = function (slot0)
	--- BLOCK #0 1-51, warpins: 1 ---
	slot0.BindCfgUI(slot0)
	slot0.AddListeners(slot0)

	slot0.switchController_ = ControllerUtil.GetController(slot0.goSwitch_.transform, "name")
	slot0.btnLockController_ = ControllerUtil.GetController(slot0.btnSwitch_.transform, "name")
	slot0.storyChapterView_ = {}
	slot0.stageItemList_ = {}
	slot0.scrollMoveView_ = ScrollMoveView.New(slot0, slot0.goScrollView_)
	slot0.scrollContenLineView_ = ScrollContentLineView.New(slot0.goLineItem_, slot0.goItemParent_, slot0.FindCom(slot0, typeof(RectTransform), nil, slot0.goStageItem_.transform).rect.width, 30, 4)

	return 
	--- END OF BLOCK #0 ---



end
slot0.OnEnter = function (slot0)
	--- BLOCK #0 1-18, warpins: 1 ---
	manager.windowBar:SwitchBar({
		BACK_BAR,
		HOME_BAR
	})
	slot0.RefreshData(slot0)

	slot1 = slot0.activityIDList_

	--- END OF BLOCK #0 ---

	for slot5, slot6 in ipairs(slot0.activityIDList_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 19-35, warpins: 1 ---
	manager.redPoint:bindUIandKey(slot0[string.format("transformRedPoint%s_", slot5)], ActivityTools.GetRedPointKey(slot6) .. slot6)
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 36-37, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 38-41, warpins: 1 ---
	--- END OF BLOCK #3 ---

	for slot5, slot6 in pairs(slot1)

	LOOP BLOCK #4
	GO OUT TO BLOCK #10


	--- BLOCK #4 42-48, warpins: 1 ---
	--- END OF BLOCK #4 ---

	if 1 < #ActivityStoryChapterCfg.get_id_list_by_activity_id[slot6] then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #9
	end


	--- BLOCK #5 49-56, warpins: 1 ---
	--- END OF BLOCK #5 ---

	slot7 = if slot0[string.format("goChapterPanel%s_", slot5)

	] then
	JUMP TO BLOCK #6
	else
	JUMP TO BLOCK #9
	end


	--- BLOCK #6 57-61, warpins: 1 ---
	slot8 = slot0.storyChapterView_
	--- END OF BLOCK #6 ---

	slot9 = if not slot0.storyChapterView_[slot5] then
	JUMP TO BLOCK #7
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #7 62-66, warpins: 1 ---
	slot9 = StoryChapterView.New(slot7, slot6)
	--- END OF BLOCK #7 ---

	FLOW; TARGET BLOCK #8


	--- BLOCK #8 67-67, warpins: 2 ---
	slot8[slot5] = slot9

	--- END OF BLOCK #8 ---

	FLOW; TARGET BLOCK #9


	--- BLOCK #9 68-69, warpins: 4 ---
	--- END OF BLOCK #9 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #10 70-73, warpins: 1 ---
	--- END OF BLOCK #10 ---

	for slot5, slot6 in pairs(slot0.storyChapterView_)

	LOOP BLOCK #11
	GO OUT TO BLOCK #13


	--- BLOCK #11 74-77, warpins: 1 ---
	slot6.OnEnter(slot6, slot0.selectChapterID_)
	--- END OF BLOCK #11 ---

	FLOW; TARGET BLOCK #12


	--- BLOCK #12 78-79, warpins: 2 ---
	--- END OF BLOCK #12 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #10


	--- BLOCK #13 80-83, warpins: 1 ---
	slot0.RefreshUI(slot0)

	return 
	--- END OF BLOCK #13 ---



end
slot0.OnExit = function (slot0)
	--- BLOCK #0 1-16, warpins: 1 ---
	manager.windowBar:HideBar()
	slot0.StopTimer(slot0)
	slot0.scrollMoveView_:OnExit()
	--- END OF BLOCK #0 ---

	for slot4, slot5 in ipairs(slot0.activityIDList_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 17-33, warpins: 1 ---
	manager.redPoint:unbindUIandKey(slot0[string.format("transformRedPoint%s_", slot4)], ActivityTools.GetRedPointKey(slot5) .. slot5)
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 34-35, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 36-39, warpins: 1 ---
	--- END OF BLOCK #3 ---

	for slot4, slot5 in pairs(slot0.storyChapterView_)

	LOOP BLOCK #4
	GO OUT TO BLOCK #6


	--- BLOCK #4 40-42, warpins: 1 ---
	slot5.OnExit(slot5)

	--- END OF BLOCK #4 ---

	FLOW; TARGET BLOCK #5


	--- BLOCK #5 43-44, warpins: 2 ---
	--- END OF BLOCK #5 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #6 45-45, warpins: 1 ---
	return 
	--- END OF BLOCK #6 ---



end
slot0.OnUpdate = function (slot0)
	--- BLOCK #0 1-10, warpins: 1 ---
	slot0.RefreshData(slot0)
	slot0.RefreshUI(slot0)
	--- END OF BLOCK #0 ---

	for slot4, slot5 in pairs(slot0.storyChapterView_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 11-14, warpins: 1 ---
	slot5.OnUpdate(slot5, slot0.selectChapterID_)

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 15-16, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 17-17, warpins: 1 ---
	return 
	--- END OF BLOCK #3 ---



end
slot0.Dispose = function (slot0)
	--- BLOCK #0 1-9, warpins: 1 ---
	slot0.super.Dispose(slot0)
	--- END OF BLOCK #0 ---

	for slot4, slot5 in pairs(slot0.storyChapterView_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 10-12, warpins: 1 ---
	slot5.Dispose(slot5)
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 13-14, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 15-18, warpins: 1 ---
	--- END OF BLOCK #3 ---

	for slot4, slot5 in pairs(slot0.stageItemList_)

	LOOP BLOCK #4
	GO OUT TO BLOCK #6


	--- BLOCK #4 19-21, warpins: 1 ---
	slot5.Dispose(slot5)

	--- END OF BLOCK #4 ---

	FLOW; TARGET BLOCK #5


	--- BLOCK #5 22-23, warpins: 2 ---
	--- END OF BLOCK #5 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #6 24-38, warpins: 1 ---
	slot0.stageItemList_ = nil

	slot0.scrollContenLineView_:Dispose()

	slot0.scrollContenLineView_ = nil

	slot0.scrollMoveView_:Dispose()

	slot0.scrollMoveView_ = nil

	return 
	--- END OF BLOCK #6 ---



end
slot0.AddListeners = function (slot0)
	--- BLOCK #0 1-8, warpins: 1 ---
	slot0.AddBtnListener(slot0, slot0.btnSwitch_, nil, function ()
		--- BLOCK #0 1-9, warpins: 1 ---
		--- END OF BLOCK #0 ---

		for slot4, slot5 in pairs(slot0.activityIDList_)

		LOOP BLOCK #1
		GO OUT TO BLOCK #11


		--- BLOCK #1 10-12, warpins: 1 ---
		--- END OF BLOCK #1 ---

		if slot0.activity_id ~= slot5 then
		JUMP TO BLOCK #2
		else
		JUMP TO BLOCK #10
		end


		--- BLOCK #2 13-31, warpins: 1 ---
		--- END OF BLOCK #2 ---

		if manager.time:GetServerTime()
		 < ActivityData:GetActivityData(ActivityStoryChapterCfg[ActivityStoryChapterCfg.get_id_list_by_activity_id[slot5][1]].activity_id)
		.startTime then
		JUMP TO BLOCK #3
		else
		JUMP TO BLOCK #4
		end


		--- BLOCK #3 32-47, warpins: 1 ---
		ShowTips(string.format(GetTips("OPEN_TIME"), manager.time:GetLostTimeStr(slot8)))
		--- END OF BLOCK #3 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #9


		--- BLOCK #4 48-54, warpins: 1 ---
		--- END OF BLOCK #4 ---

		if ActivityData:GetActivityIsOpen(slot7.activity_id)
		 == false then
		JUMP TO BLOCK #5
		else
		JUMP TO BLOCK #6
		end


		--- BLOCK #5 55-75, warpins: 1 ---
		ShowTips(string.format(GetTips("OPEN_TIME"), manager.time:GetLostTimeStr(manager.time:GetServerTime() + 1)))

		return 

		--- END OF BLOCK #5 ---

		FLOW; TARGET BLOCK #6


		--- BLOCK #6 76-82, warpins: 2 ---
		--- END OF BLOCK #6 ---

		slot6 = if not StoryStageActivityData:GetHistoryChapter(slot5)

		 then
		JUMP TO BLOCK #7
		else
		JUMP TO BLOCK #8
		end


		--- BLOCK #7 82-82, warpins: 1 ---
		slot6 = slot6

		--- END OF BLOCK #7 ---

		FLOW; TARGET BLOCK #8


		--- BLOCK #8 83-108, warpins: 2 ---
		ActivityStoryAction.UpdateRedPoint(slot7.activity_id, 0)
		StoryStageActivityData:SaveDefaultActivityID(ActivityCfg[slot7.activity_id].activity_theme, slot7.activity_id)
		slot0:Go("/storyStageActivity", {
			chapterID = slot6,
			theme = ActivityCfg[slot7.activity_id].activity_theme
		})

		--- END OF BLOCK #8 ---

		FLOW; TARGET BLOCK #9


		--- BLOCK #9 109-109, warpins: 2 ---
		return 
		--- END OF BLOCK #9 ---

		FLOW; TARGET BLOCK #10


		--- BLOCK #10 110-111, warpins: 3 ---
		--- END OF BLOCK #10 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #0


		--- BLOCK #11 112-112, warpins: 1 ---
		return 
		--- END OF BLOCK #11 ---



	end)

	return 
	--- END OF BLOCK #0 ---



end
slot0.RefreshData = function (slot0)
	--- BLOCK #0 1-14, warpins: 1 ---
	slot0.activityIDList_ = ActivityTools.GetStoryActivityIDList(slot1)

	--- END OF BLOCK #0 ---

	slot2 = if not StoryStageActivityData:GetDefaultActivityID(slot0.params_.theme)

	 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 15-16, warpins: 1 ---
	slot2 = slot0.activityIDList_[1]
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 17-20, warpins: 2 ---
	--- END OF BLOCK #2 ---

	slot3 = if not slot0.params_.chapterID then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 21-25, warpins: 1 ---
	slot3 = StoryStageActivityData:GetHistoryChapter(slot2)
	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 26-41, warpins: 2 ---
	slot0.selectChapterID_ = slot3

	--- END OF BLOCK #4 ---

	slot5 = if not table.keyof(ActivityStoryChapterCfg[slot0.selectChapterID_].stage_list, StoryStageActivityData:GetHistoryStage(slot0.selectChapterID_))

	 then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #6
	end


	--- BLOCK #5 42-42, warpins: 1 ---
	slot5 = 1
	--- END OF BLOCK #5 ---

	FLOW; TARGET BLOCK #6


	--- BLOCK #6 43-53, warpins: 2 ---
	slot0.selectStageIndex_ = slot5
	slot5 = slot3.activity_id
	slot0.stageData_ = StoryStageActivityData:GetStageData(slot0.selectChapterID_)
	slot0.stageList_ = slot3.stage_list

	return 
	--- END OF BLOCK #6 ---



end
slot0.RefreshUI = function (slot0)
	--- BLOCK #0 1-29, warpins: 1 ---
	slot1 = ActivityStoryChapterCfg[slot0.selectChapterID_].activity_id

	slot0.RefreshStageList(slot0)
	slot0.scrollMoveView_:RefreshUI(slot0.GetScrollPos(slot0), slot0.GetScrollWidth(slot0))
	slot0.RefreshSwitchBtn(slot0)
	slot0.AddTimer(slot0)
	slot0.RefreshSelectItem(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.RefreshSwitchBtn = function (slot0)
	--- BLOCK #0 1-8, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if ActivityStoryChapterCfg[slot0.selectChapterID_].activity_id == slot0.activityIDList_[1] then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 9-14, warpins: 1 ---
	slot0.switchController_:SetSelectedState("1")
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #2 15-19, warpins: 1 ---
	slot0.switchController_:SetSelectedState("2")

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 20-26, warpins: 2 ---
	slot2 = ActivityStoryChapterCfg[slot0.selectChapterID_]

	--- END OF BLOCK #3 ---

	for slot6, slot7 in pairs(slot0.activityIDList_)


	LOOP BLOCK #4
	GO OUT TO BLOCK #7


	--- BLOCK #4 27-29, warpins: 1 ---
	--- END OF BLOCK #4 ---

	if slot2.activity_id ~= slot7 then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #6
	end


	--- BLOCK #5 30-49, warpins: 1 ---
	slot8 = ActivityStoryChapterCfg.get_id_list_by_activity_id[slot7][1]
	slot0.textTime_.text = manager.time:STimeDescS(ActivityData:GetActivityData(slot7).startTime, "!%m/%d %H:%M")

	--- END OF BLOCK #5 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #7


	--- BLOCK #6 50-51, warpins: 2 ---
	--- END OF BLOCK #6 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #7 52-52, warpins: 2 ---
	return 
	--- END OF BLOCK #7 ---



end
slot0.AddTimer = function (slot0)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot1 = if slot0.timer_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 4-7, warpins: 1 ---
	slot0.timer_:Stop()

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 8-16, warpins: 2 ---
	slot1 = nil
	slot2 = 0
	slot3 = ActivityStoryChapterCfg[slot0.selectChapterID_]

	--- END OF BLOCK #2 ---

	for slot7, slot8 in pairs(slot0.activityIDList_)


	LOOP BLOCK #3
	GO OUT TO BLOCK #9


	--- BLOCK #3 17-19, warpins: 1 ---
	--- END OF BLOCK #3 ---

	if slot3.activity_id ~= slot8 then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #4 20-37, warpins: 1 ---
	slot1 = slot8
	slot9 = ActivityStoryChapterCfg.get_id_list_by_activity_id[slot8][1]

	--- END OF BLOCK #4 ---

	if manager.time:GetServerTime()
	 < ActivityData:GetActivityData(slot8)
	.startTime then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #6
	end


	--- BLOCK #5 38-43, warpins: 1 ---
	slot0.btnLockController_:SetSelectedState("false")
	--- END OF BLOCK #5 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #9


	--- BLOCK #6 44-49, warpins: 1 ---
	slot0.btnLockController_:SetSelectedState("true")

	return 

	--- END OF BLOCK #6 ---

	FLOW; TARGET BLOCK #7


	--- BLOCK #7 50-50, warpins: 0 ---
	--- END OF BLOCK #7 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #9


	--- BLOCK #8 51-52, warpins: 2 ---
	--- END OF BLOCK #8 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #2


	--- BLOCK #9 53-65, warpins: 3 ---
	slot0.timer_ = Timer.New(function ()
		--- BLOCK #0 1-7, warpins: 1 ---
		--- END OF BLOCK #0 ---

		if ActivityData:GetActivityIsOpen(ActivityData.GetActivityIsOpen)

		 == false then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 8-8, warpins: 1 ---
		return 

		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 9-16, warpins: 2 ---
		--- END OF BLOCK #2 ---

		if manager.time <= manager.time:GetServerTime()
		 then
		JUMP TO BLOCK #3
		else
		JUMP TO BLOCK #4
		end


		--- BLOCK #3 17-26, warpins: 1 ---
		slot2.btnLockController_:SetSelectedState("true")
		slot2:StopTimer()

		--- END OF BLOCK #3 ---

		FLOW; TARGET BLOCK #4


		--- BLOCK #4 27-27, warpins: 2 ---
		return 
		--- END OF BLOCK #4 ---



	end, 1, -1)

	slot0.timer_:Start()

	return 
	--- END OF BLOCK #9 ---

	FLOW; TARGET BLOCK #10


	--- BLOCK #10 66-66, warpins: 2 ---
	--- END OF BLOCK #10 ---



end
slot0.StopTimer = function (slot0)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot1 = if slot0.timer_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 4-9, warpins: 1 ---
	slot0.timer_:Stop()

	slot0.timer_ = nil

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 10-10, warpins: 2 ---
	return 
	--- END OF BLOCK #2 ---



end
slot0.GetScrollWidth = function (slot0)
	--- BLOCK #0 1-6, warpins: 1 ---
	slot1 = slot0.stageList_[1]

	--- END OF BLOCK #0 ---

	for slot5, slot6 in ipairs(slot0.stageList_)


	LOOP BLOCK #1
	GO OUT TO BLOCK #5


	--- BLOCK #1 7-10, warpins: 1 ---
	--- END OF BLOCK #1 ---

	slot7 = if not slot0.stageData_[slot6] then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 11-11, warpins: 1 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #5


	--- BLOCK #3 12-12, warpins: 1 ---
	slot1 = slot6
	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 13-14, warpins: 2 ---
	--- END OF BLOCK #4 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #5 15-18, warpins: 2 ---
	--- END OF BLOCK #5 ---

	slot2 = if BattleActivityStoryStageCfg[slot1] then
	JUMP TO BLOCK #6
	else
	JUMP TO BLOCK #7
	end


	--- BLOCK #6 19-22, warpins: 1 ---
	--- END OF BLOCK #6 ---

	slot3 = if not slot2.position[1] then
	JUMP TO BLOCK #7
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #7 23-23, warpins: 2 ---
	slot3 = 0

	--- END OF BLOCK #7 ---

	FLOW; TARGET BLOCK #8


	--- BLOCK #8 24-24, warpins: 2 ---
	return slot3
	--- END OF BLOCK #8 ---



end
slot0.GetScrollPos = function (slot0)
	--- BLOCK #0 1-10, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot2 = if BattleActivityStoryStageCfg[ActivityStoryChapterCfg[slot0.selectChapterID_].stage_list[slot0.selectStageIndex_]] then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 11-14, warpins: 1 ---
	--- END OF BLOCK #1 ---

	slot3 = if not slot2.position[1] then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 15-15, warpins: 2 ---
	slot3 = 0

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 16-16, warpins: 2 ---
	return slot3
	--- END OF BLOCK #3 ---



end
slot0.RefreshStageList = function (slot0)
	--- BLOCK #0 1-7, warpins: 1 ---
	slot0.lastChapterID_ = slot0.selectChapterID_

	--- END OF BLOCK #0 ---

	for slot4=1, #slot0.stageItemList_, 1
	LOOP BLOCK #1
	GO OUT TO BLOCK #2

	--- BLOCK #1 8-14, warpins: 2 ---
	slot0.stageItemList_[slot4]:Show(false)
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #2 15-26, warpins: 1 ---
	--- END OF BLOCK #2 ---

	for slot5=1, table.length(slot1)

	, 1
	LOOP BLOCK #3
	GO OUT TO BLOCK #6

	--- BLOCK #3 27-30, warpins: 2 ---
	--- END OF BLOCK #3 ---

	slot6 = if not slot0.stageItemList_[slot5] then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #4 31-39, warpins: 1 ---
	slot0.stageItemList_[slot5] = slot0.GetStageItemClass(slot0).New(slot0.goStageItem_, slot0.goItemParent_)

	--- END OF BLOCK #4 ---

	FLOW; TARGET BLOCK #5


	--- BLOCK #5 40-48, warpins: 2 ---
	slot0.stageItemList_[slot5]:SetData(slot0.stageList_[slot5], slot0.selectChapterID_)
	--- END OF BLOCK #5 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #2


	--- BLOCK #6 49-56, warpins: 1 ---
	slot0.scrollContenLineView_:CreateLineItemList(slot0.stageData_, slot0.stageList_, slot0.stageItemList_)

	return 
	--- END OF BLOCK #6 ---



end
slot0.RefreshSelectItem = function (slot0)
	--- BLOCK #0 1-10, warpins: 1 ---
	slot1 = ActivityStoryChapterCfg[slot0.selectChapterID_].stage_list[slot0.selectStageIndex_]

	--- END OF BLOCK #0 ---

	for slot5, slot6 in pairs(slot0.stageItemList_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 11-14, warpins: 1 ---
	slot6.SelectorItem(slot6, slot1)

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 15-16, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 17-17, warpins: 1 ---
	return 
	--- END OF BLOCK #3 ---



end
slot0.IsOpenSectionInfo = function (slot0)
	--- BLOCK #0 1-4, warpins: 1 ---
	return slot0.IsOpenRoute(slot0, "storyStageInfoActivity")
	--- END OF BLOCK #0 ---



end
slot0.GetStageItemClass = function (slot0)
	--- BLOCK #0 1-2, warpins: 1 ---
	return StoryStageItemView
	--- END OF BLOCK #0 ---



end

return slot0
--- END OF BLOCK #0 ---



