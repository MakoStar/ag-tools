--- BLOCK #0 1-18, warpins: 1 ---
slot0 = class("StoryChapterView", ReduxView)
slot0.Ctor = function (slot0, slot1, slot2)
	--- BLOCK #0 1-15, warpins: 1 ---
	slot0.gameObject_ = slot1
	slot0.transform_ = slot1.transform
	slot0.activityID_ = slot2

	slot0.BindCfgUI(slot0)

	slot0.btnList_ = {}

	--- END OF BLOCK #0 ---

	for slot6, slot7 in pairs(ActivityStoryChapterCfg.get_id_list_by_activity_id[slot2])


	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 16-27, warpins: 1 ---
	slot0.btnList_[slot6] = StoryChapterBtnView.New(slot0[string.format("btnChapter%s_", slot6)], slot7)

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 28-29, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 30-30, warpins: 1 ---
	return 
	--- END OF BLOCK #3 ---



end
slot0.OnEnter = function (slot0, slot1)
	--- BLOCK #0 1-4, warpins: 1 ---
	--- END OF BLOCK #0 ---

	for slot5, slot6 in pairs(slot0.btnList_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 5-8, warpins: 1 ---
	slot6.OnEnter(slot6, slot1)
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 9-10, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 11-15, warpins: 1 ---
	slot0.RefreshUI(slot0, slot1)

	return 
	--- END OF BLOCK #3 ---



end
slot0.OnExit = function (slot0)
	--- BLOCK #0 1-4, warpins: 1 ---
	--- END OF BLOCK #0 ---

	for slot4, slot5 in pairs(slot0.btnList_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 5-7, warpins: 1 ---
	slot5.OnExit(slot5)

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 8-9, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 10-10, warpins: 1 ---
	return 
	--- END OF BLOCK #3 ---



end
slot0.OnUpdate = function (slot0, slot1)
	--- BLOCK #0 1-4, warpins: 1 ---
	--- END OF BLOCK #0 ---

	for slot5, slot6 in pairs(slot0.btnList_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 5-8, warpins: 1 ---
	slot6.OnUpdate(slot6, slot1)
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 9-10, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 11-15, warpins: 1 ---
	slot0.RefreshUI(slot0, slot1)

	return 
	--- END OF BLOCK #3 ---



end
slot0.Dispose = function (slot0)
	--- BLOCK #0 1-9, warpins: 1 ---
	slot0.super.Dispose(slot0)
	--- END OF BLOCK #0 ---

	for slot4, slot5 in pairs(slot0.btnList_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 10-12, warpins: 1 ---
	slot5.Dispose(slot5)

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 13-14, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 15-17, warpins: 1 ---
	slot0.btnList_ = nil

	return 
	--- END OF BLOCK #3 ---



end
slot0.RefreshUI = function (slot0, slot1)
	--- BLOCK #0 1-8, warpins: 1 ---
	slot3 = SetActive
	slot4 = slot0.gameObject_
	--- END OF BLOCK #0 ---

	if ActivityStoryChapterCfg[slot1].activity_id ~= slot0.activityID_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 9-10, warpins: 1 ---
	slot5 = false
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #2 11-11, warpins: 1 ---
	slot5 = true

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 12-13, warpins: 2 ---
	slot3(slot4, slot5)

	return 
	--- END OF BLOCK #3 ---



end

return slot0
--- END OF BLOCK #0 ---



