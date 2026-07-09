--- BLOCK #0 1-24, warpins: 1 ---
slot0 = class("StoryChapterBtnView", ReduxView)
slot0.Ctor = function (slot0, slot1, slot2)
	--- BLOCK #0 1-17, warpins: 1 ---
	slot0.gameObject_ = slot1
	slot0.transform_ = slot1.transform
	slot0.chapterID_ = slot2

	slot0.BindCfgUI(slot0)
	slot0.AddListeners(slot0)

	slot0.controller_ = ControllerUtil.GetController(slot0.transform_, "name")

	return 
	--- END OF BLOCK #0 ---



end
slot0.OnEnter = function (slot0, slot1)
	--- BLOCK #0 1-11, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if table.length(StoryStageActivityData:GetStageData(slot0.chapterID_))

	 > 0 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 12-13, warpins: 1 ---
	slot2 = false
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #2 14-14, warpins: 1 ---
	slot2 = true
	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 15-20, warpins: 2 ---
	slot0.isLock_ = slot2

	slot0.RefreshBtn(slot0, slot1)

	return 
	--- END OF BLOCK #3 ---



end
slot0.OnExit = function (slot0)
	--- BLOCK #0 1-4, warpins: 1 ---
	slot0.StopTimer(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.OnUpdate = function (slot0, slot1)
	--- BLOCK #0 1-5, warpins: 1 ---
	slot0.RefreshBtn(slot0, slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.RefreshBtn = function (slot0, slot1)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot0.chapterID_ == slot1 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 4-14, warpins: 1 ---
	slot0.controller_:SetSelectedState("value_2")
	StoryStageActivityData:SetUnlockState(slot0.chapterID_)
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #7


	--- BLOCK #2 15-17, warpins: 1 ---
	--- END OF BLOCK #2 ---

	slot2 = if slot0.isLock_ then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 18-23, warpins: 1 ---
	slot0.controller_:SetSelectedState("false")
	--- END OF BLOCK #3 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #7


	--- BLOCK #4 24-35, warpins: 1 ---
	slot0.controller_:SetSelectedState("true")
	--- END OF BLOCK #4 ---

	slot2 = if StoryStageActivityData:GetUnlockState(slot0.chapterID_)
	 then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #6
	end


	--- BLOCK #5 36-43, warpins: 1 ---
	slot0.animator_:Play("Ani_unselect", -1, 1)
	--- END OF BLOCK #5 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #7


	--- BLOCK #6 44-46, warpins: 1 ---
	slot0.AddTimer(slot0)

	--- END OF BLOCK #6 ---

	FLOW; TARGET BLOCK #7


	--- BLOCK #7 47-47, warpins: 4 ---
	return 
	--- END OF BLOCK #7 ---



end
slot0.Dispose = function (slot0)
	--- BLOCK #0 1-6, warpins: 1 ---
	slot0.super.Dispose(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.AddListeners = function (slot0)
	--- BLOCK #0 1-8, warpins: 1 ---
	slot0.AddBtnListener(slot0, slot0.button_, nil, function ()
		--- BLOCK #0 1-4, warpins: 1 ---
		--- END OF BLOCK #0 ---

		slot0 = if slot0.isLock_ then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #6
		end


		--- BLOCK #1 5-20, warpins: 1 ---
		--- END OF BLOCK #1 ---

		slot2 = if not table.keyof(ActivityStoryChapterCfg.get_id_list_by_activity_id[ActivityStoryChapterCfg[slot0.chapterID_].activity_id], slot0.chapterID_)

		 then
		JUMP TO BLOCK #2
		else
		JUMP TO BLOCK #3
		end


		--- BLOCK #2 21-21, warpins: 1 ---
		slot2 = 1

		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 22-24, warpins: 2 ---
		--- END OF BLOCK #3 ---

		if slot2 <= 1 then
		JUMP TO BLOCK #4
		else
		JUMP TO BLOCK #5
		end


		--- BLOCK #4 25-25, warpins: 1 ---
		return 

		--- END OF BLOCK #4 ---

		FLOW; TARGET BLOCK #5


		--- BLOCK #5 26-41, warpins: 2 ---
		ShowTips(string.format(GetTips("NOTE_TASK_UNLOCK"), ActivityStoryChapterCfg[slot1[slot2 - 1]].name))

		return 

		--- END OF BLOCK #5 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #7


		--- BLOCK #6 42-66, warpins: 1 ---
		StoryStageActivityData:SaveHistoryChapter(ActivityStoryChapterCfg[slot0.chapterID_].activity_id, slot0.chapterID_)
		slot0:Go("/storyStageActivity", {
			chapterID = slot0.chapterID_,
			theme = ActivityCfg[ActivityStoryChapterCfg[slot0.chapterID_].activity_id].activity_theme
		})

		--- END OF BLOCK #6 ---

		FLOW; TARGET BLOCK #7


		--- BLOCK #7 67-67, warpins: 2 ---
		return 
		--- END OF BLOCK #7 ---



	end)

	return 
	--- END OF BLOCK #0 ---



end
slot0.AddTimer = function (slot0)
	--- BLOCK #0 1-21, warpins: 1 ---
	slot0.StopTimer(slot0)

	slot1 = slot0.animator_:GetCurrentAnimatorStateInfo(0)
	slot0.timer_ = Timer.New(function ()
		--- BLOCK #0 1-5, warpins: 1 ---
		--- END OF BLOCK #0 ---

		if 0.5 < slot0.normalizedTime then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 6-15, warpins: 1 ---
		StoryStageActivityData:SetUnlockState(slot1.chapterID_)
		StoryStageActivityData:StopTimer()

		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 16-16, warpins: 2 ---
		return 
		--- END OF BLOCK #2 ---



	end, 0.033, -1)

	slot0.timer_:Start()

	return 
	--- END OF BLOCK #0 ---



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

return slot0
--- END OF BLOCK #0 ---



