--- BLOCK #0 1-31, warpins: 1 ---
slot0 = singletonClass("StoryStageActivityData")
slot0.Init = function (slot0)
	--- BLOCK #0 1-13, warpins: 1 ---
	slot0.stageList_ = {}
	slot0.historyActivityList_ = {}
	slot0.historyChapterList_ = {}
	slot0.defaultActivityID_ = {}
	slot0.redPointList_ = {}
	slot0.unlockState_ = {}

	return 
	--- END OF BLOCK #0 ---



end
slot0.InitData = function (slot0, slot1)
	--- BLOCK #0 1-4, warpins: 1 ---
	--- END OF BLOCK #0 ---

	for slot5, slot6 in ipairs(slot1.info)


	LOOP BLOCK #1
	GO OUT TO BLOCK #5


	--- BLOCK #1 5-10, warpins: 1 ---
	slot8 = slot0.stageList_
	--- END OF BLOCK #1 ---

	slot9 = if not slot0.stageList_[slot6.chapter_id] then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 11-11, warpins: 1 ---
	slot9 = {}
	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 12-21, warpins: 2 ---
	slot8[slot7] = slot9
	slot0.stageList_[slot7][slot6.stage_id] = {
		id = slot6.stage_id,
		clear_times = slot6.clear_time
	}

	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 22-23, warpins: 2 ---
	--- END OF BLOCK #4 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #5 24-24, warpins: 1 ---
	return 
	--- END OF BLOCK #5 ---



end
slot0.GetStageData = function (slot0, slot1)
	--- BLOCK #0 1-4, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot2 = if not slot0.stageList_[slot1] then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 5-5, warpins: 1 ---
	slot2 = {}

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 6-6, warpins: 2 ---
	return slot2
	--- END OF BLOCK #2 ---



end
slot0.GetHistoryStage = function (slot0, slot1)
	--- BLOCK #0 1-5, warpins: 1 ---
	slot2 = slot0.historyChapterList_

	--- END OF BLOCK #0 ---

	slot3 = if not slot0.historyChapterList_[slot1] then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #1 6-13, warpins: 1 ---
	--- END OF BLOCK #1 ---

	slot3 = if not getData("StoryStageData", "chapterID" .. slot1)

	 then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 14-14, warpins: 1 ---
	slot3 = 1
	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 15-18, warpins: 3 ---
	slot2[slot1] = slot3

	return slot0.historyChapterList_[slot1]
	--- END OF BLOCK #3 ---



end
slot0.SaveHistoryStage = function (slot0, slot1, slot2)
	--- BLOCK #0 1-10, warpins: 1 ---
	slot0.historyChapterList_[slot1] = slot2

	saveData("StoryStageData", "chapterID" .. slot1, slot2)

	return 
	--- END OF BLOCK #0 ---



end
slot0.GetHistoryChapter = function (slot0, slot1)
	--- BLOCK #0 1-5, warpins: 1 ---
	slot2 = slot0.historyActivityList_

	--- END OF BLOCK #0 ---

	slot3 = if not slot0.historyActivityList_[slot1] then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #1 6-13, warpins: 1 ---
	--- END OF BLOCK #1 ---

	slot3 = if not getData("StoryStageData", "activityID" .. slot1)

	 then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 14-17, warpins: 1 ---
	slot3 = ActivityStoryChapterCfg.get_id_list_by_activity_id[slot1][1]
	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 18-21, warpins: 3 ---
	slot2[slot1] = slot3

	return slot0.historyActivityList_[slot1]
	--- END OF BLOCK #3 ---



end
slot0.SaveHistoryChapter = function (slot0, slot1, slot2)
	--- BLOCK #0 1-10, warpins: 1 ---
	slot0.historyActivityList_[slot1] = slot2

	saveData("StoryStageData", "activityID" .. slot1, slot2)

	return 
	--- END OF BLOCK #0 ---



end
slot0.SaveDefaultActivityID = function (slot0, slot1, slot2)
	--- BLOCK #0 1-13, warpins: 1 ---
	slot0.defaultActivityID_[ActivityCfg[slot2].activity_theme] = slot2

	saveData("StoryStageData", "activityID" .. slot3, slot2)

	return 
	--- END OF BLOCK #0 ---



end
slot0.GetDefaultActivityID = function (slot0, slot1)
	--- BLOCK #0 1-4, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot2 = if not slot0.defaultActivityID_[slot1] then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 5-10, warpins: 1 ---
	slot2 = getData("StoryStageData", "activityID" .. slot1)

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 11-11, warpins: 2 ---
	return slot2
	--- END OF BLOCK #2 ---



end
slot0.SetRedPoint = function (slot0, slot1)
	--- BLOCK #0 1-8, warpins: 1 ---
	saveData("StoryStageData", "RedPoint" .. slot1, 0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.GetRedPoint = function (slot0, slot1)
	--- BLOCK #0 1-5, warpins: 1 ---
	slot2 = slot0.redPointList_
	--- END OF BLOCK #0 ---

	slot3 = if not slot0.redPointList_[slot1] then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 6-11, warpins: 1 ---
	slot3 = getData("StoryStageData", "RedPoint" .. slot1)
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 12-15, warpins: 2 ---
	slot2[slot1] = slot3

	return slot0.redPointList_[slot1]
	--- END OF BLOCK #2 ---



end
slot0.SetUnlockState = function (slot0, slot1)
	--- BLOCK #0 1-11, warpins: 1 ---
	slot0.unlockState_[slot1] = true

	saveData("StoryStageData", "unlock" .. slot1, true)

	return 
	--- END OF BLOCK #0 ---



end
slot0.GetUnlockState = function (slot0, slot1)
	--- BLOCK #0 1-4, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot2 = if not slot0.unlockState_[slot1] then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 5-10, warpins: 1 ---
	slot2 = getData("StoryStageData", "unlock" .. slot1)

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 11-11, warpins: 2 ---
	return slot2
	--- END OF BLOCK #2 ---



end

return slot0
--- END OF BLOCK #0 ---



