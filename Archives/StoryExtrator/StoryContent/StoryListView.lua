--- BLOCK #0 1-30, warpins: 1 ---
slot0 = class("StoryListView", ReduxView)
slot0.UIName = function (slot0)
	--- BLOCK #0 1-2, warpins: 1 ---
	return "UI/StoryPreviewListUI"
	--- END OF BLOCK #0 ---



end
slot0.UIParent = function (slot0)
	--- BLOCK #0 1-5, warpins: 1 ---
	return manager.ui.uiMain.transform
	--- END OF BLOCK #0 ---



end
slot0.OnCtor = function (slot0)
	--- BLOCK #0 1-1, warpins: 1 ---
	return 
	--- END OF BLOCK #0 ---



end
slot0.InitUI = function (slot0)
	--- BLOCK #0 1-19, warpins: 1 ---
	slot0.list_ = slot0.FindTrs(slot0, "list/Grid")
	slot0.item_ = Asset.Load("UI/StoryPreviewItem")
	slot0.items_ = {}

	--- END OF BLOCK #0 ---

	for slot5, slot6 in ipairs(slot1)


	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 20-33, warpins: 1 ---
	slot0.items_[slot6] = StoryItem.New(slot0, Object.Instantiate(slot0.item_, slot0.list_), StoryCfg[slot6])
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 34-35, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 36-44, warpins: 1 ---
	slot0.input_ = slot0.FindCom(slot0, typeof(InputField), "InputField")

	return 
	--- END OF BLOCK #3 ---



end
slot0.AddUIListener = function (slot0)
	--- BLOCK #0 1-8, warpins: 1 ---
	slot0.input_.onEndEdit:AddListener(function ()
		--- BLOCK #0 1-8, warpins: 1 ---
		--- END OF BLOCK #0 ---

		for slot4, slot5 in pairs(slot0.items_)


		LOOP BLOCK #1
		GO OUT TO BLOCK #6


		--- BLOCK #1 9-18, warpins: 1 ---
		slot7 = slot5
		slot6 = slot5.Show

		--- END OF BLOCK #1 ---

		if string.gmatch(slot4, slot0)()

		 == nil then
		JUMP TO BLOCK #2
		else
		JUMP TO BLOCK #3
		end


		--- BLOCK #2 19-20, warpins: 1 ---
		slot8 = false
		--- END OF BLOCK #2 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #4


		--- BLOCK #3 21-21, warpins: 1 ---
		slot8 = true

		--- END OF BLOCK #3 ---

		FLOW; TARGET BLOCK #4


		--- BLOCK #4 22-22, warpins: 2 ---
		slot6(slot7, slot8)

		--- END OF BLOCK #4 ---

		FLOW; TARGET BLOCK #5


		--- BLOCK #5 23-24, warpins: 2 ---
		--- END OF BLOCK #5 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #0


		--- BLOCK #6 25-25, warpins: 1 ---
		return 
		--- END OF BLOCK #6 ---



	end)

	return 
	--- END OF BLOCK #0 ---



end
slot0.Render = function (slot0)
	--- BLOCK #0 1-1, warpins: 1 ---
	return 
	--- END OF BLOCK #0 ---



end
slot0.RefreshUI = function (slot0)
	--- BLOCK #0 1-1, warpins: 1 ---
	return 
	--- END OF BLOCK #0 ---



end
slot0.MoveList = function (slot0, slot1)
	--- BLOCK #0 1-20, warpins: 1 ---
	slot0.list_.transform.localPosition = Vector3(slot0.list_.transform.localPosition.x, math.floor((slot0.list_.transform.localPosition.y + slot1)/440)*440 + 10, slot0.list_.transform.localPosition.z)

	return 
	--- END OF BLOCK #0 ---



end
slot0.Init = function (slot0)
	--- BLOCK #0 1-7, warpins: 1 ---
	slot0.InitUI(slot0)
	slot0.AddUIListener(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.OnEnter = function (slot0)
	--- BLOCK #0 1-16, warpins: 1 ---
	manager.windowBar:SwitchBar({
		BACK_BAR,
		HOME_BAR,
		NAVI_BAR
	})
	slot0.RefreshUI(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.OnExit = function (slot0)
	--- BLOCK #0 1-6, warpins: 1 ---
	manager.windowBar:HideBar()

	return 
	--- END OF BLOCK #0 ---



end
slot0.Dispose = function (slot0)
	--- BLOCK #0 1-7, warpins: 1 ---
	slot0.RemoveAllListeners(slot0)
	--- END OF BLOCK #0 ---

	for slot4, slot5 in pairs(slot0.items_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #3


	--- BLOCK #1 8-10, warpins: 1 ---
	slot5.Dispose(slot5)
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 11-12, warpins: 2 ---
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 13-18, warpins: 1 ---
	slot0.super.Dispose(slot0)

	return 
	--- END OF BLOCK #3 ---



end

return slot0
--- END OF BLOCK #0 ---



