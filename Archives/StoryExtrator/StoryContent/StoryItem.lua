--- BLOCK #0 1-22, warpins: 1 ---
slot0 = class("StoryItem", ReduxView)
slot0.OnCtor = function (slot0, slot1, slot2, slot3)
	--- BLOCK #0 1-12, warpins: 1 ---
	slot0.data_ = slot1
	slot0.gameObject_ = slot2
	slot0.transform_ = slot2.transform
	slot0.info_ = slot3

	slot0.InitUI(slot0)
	slot0.Init(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.InitUI = function (slot0)
	--- BLOCK #0 1-13, warpins: 1 ---
	slot0.BindCfgUI(slot0)

	slot0.name_.text = slot0.info_.name

	slot0.AddBtnListener(slot0, nil, nil, "OnClick")

	return 
	--- END OF BLOCK #0 ---



end
slot0.Init = function (slot0)
	--- BLOCK #0 1-4, warpins: 1 ---
	slot0.RefreshUI(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.RefreshUI = function (slot0)
	--- BLOCK #0 1-9, warpins: 1 ---
	slot0.lv_.text = slot0.info_.id

	slot0.Show(slot0, true)

	return 
	--- END OF BLOCK #0 ---



end
slot0.SetIndex = function (slot0, slot1)
	--- BLOCK #0 1-6, warpins: 1 ---
	slot0.transform_:SetSiblingIndex(slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.Dispose = function (slot0)
	--- BLOCK #0 1-13, warpins: 1 ---
	slot0.RemoveAllListeners(slot0)

	slot0.data_ = nil
	slot0.index_ = nil

	slot0.super.Dispose(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.OnClick = function (slot0)
	--- BLOCK #0 1-8, warpins: 1 ---
	manager.story:StartStory(slot0.info_.id)

	return 
	--- END OF BLOCK #0 ---



end
slot0.Show = function (slot0, slot1)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot0.isShow_ == slot1 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 4-4, warpins: 1 ---
	return 

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 5-10, warpins: 2 ---
	slot0.isShow_ = slot1

	SetActive(slot0.gameObject_, slot1)

	return 
	--- END OF BLOCK #2 ---



end

return slot0
--- END OF BLOCK #0 ---



