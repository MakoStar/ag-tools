--- BLOCK #0 1-22, warpins: 1 ---
slot0 = class("StoryKipView", ReduxView)
slot0.OnCtor = function (slot0, slot1)
	--- BLOCK #0 1-7, warpins: 1 ---
	slot0.gameObject_ = slot1
	slot0.transform_ = slot1.transform

	slot0.Init(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.Init = function (slot0)
	--- BLOCK #0 1-7, warpins: 1 ---
	slot0.InitUI(slot0)
	slot0.AddUIListeners(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.InitUI = function (slot0)
	--- BLOCK #0 1-17, warpins: 1 ---
	slot0.BindCfgUI(slot0)

	slot0.textTyper_ = slot0.m_content.transform:GetComponent("TextTypeWrite")
	slot0.skipBtnCon_ = ControllerUtil.GetController(slot0.transform_, "skip")

	return 
	--- END OF BLOCK #0 ---



end
slot0.AddUIListeners = function (slot0)
	--- BLOCK #0 1-20, warpins: 1 ---
	slot0.AddBtnListener(slot0, slot0.m_sureBtn, nil, function ()
		--- BLOCK #0 1-8, warpins: 1 ---
		slot0:Back()
		--- END OF BLOCK #0 ---

		slot0 = if slot0.Back.handler_ then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 9-14, warpins: 1 ---
		slot0.handler_()

		slot0.handler_.handler_ = nil

		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 15-15, warpins: 2 ---
		return 
		--- END OF BLOCK #2 ---



	end)
	slot0.AddBtnListener(slot0, slot0.m_cancelBtn, nil, function ()
		--- BLOCK #0 1-5, warpins: 1 ---
		slot0:Back()

		return 
		--- END OF BLOCK #0 ---



	end)
	slot0.AddBtnListener(slot0, slot0.m_maskBtn, nil, function ()
		--- BLOCK #0 1-7, warpins: 1 ---
		--- END OF BLOCK #0 ---

		slot0 = if slot0.textTyper_:isTypeing()
		 then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 8-13, warpins: 1 ---
		slot0.textTyper_:ShowAllText()
		--- END OF BLOCK #1 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #4


		--- BLOCK #2 14-17, warpins: 1 ---
		--- END OF BLOCK #2 ---

		slot0 = if slot0.handler_ then
		JUMP TO BLOCK #3
		else
		JUMP TO BLOCK #4
		end


		--- BLOCK #3 18-23, warpins: 1 ---
		slot0.handler_()

		slot0.handler_.handler_ = nil

		--- END OF BLOCK #3 ---

		FLOW; TARGET BLOCK #4


		--- BLOCK #4 24-24, warpins: 3 ---
		return 
		--- END OF BLOCK #4 ---



	end)

	return 
	--- END OF BLOCK #0 ---



end
slot0.SetCallback = function (slot0, slot1)
	--- BLOCK #0 1-2, warpins: 1 ---
	slot0.handler_ = slot1

	return 
	--- END OF BLOCK #0 ---



end
slot0.SetContentTitle = function (slot0, slot1, slot2)
	--- BLOCK #0 1-6, warpins: 1 ---
	slot0.content_ = slot2
	slot0.title_ = slot1

	slot0.OnEnter(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.OnEnter = function (slot0)
	--- BLOCK #0 1-11, warpins: 1 ---
	slot0.skipBtnCon_:SetSelectedState(0)

	slot2 = slot0.textTyper_
	slot1 = slot0.textTyper_.StartTyping
	--- END OF BLOCK #0 ---

	slot3 = if not slot0.content_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 12-12, warpins: 1 ---
	slot3 = ""

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 13-18, warpins: 2 ---
	slot1(slot2, slot3, function ()
		--- BLOCK #0 1-7, warpins: 1 ---
		slot0.skipBtnCon_:SetSelectedState(1)

		return 
		--- END OF BLOCK #0 ---



	end)

	slot1 = slot0.m_title
	--- END OF BLOCK #2 ---

	slot2 = if not slot0.title_ then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 19-19, warpins: 1 ---
	slot2 = ""
	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 20-22, warpins: 2 ---
	slot1.text = slot2

	return 
	--- END OF BLOCK #4 ---



end
slot0.Dispose = function (slot0)
	--- BLOCK #0 1-10, warpins: 1 ---
	Object.Destroy(slot0.gameObject_)
	slot0.super.Dispose(slot0)

	return 
	--- END OF BLOCK #0 ---



end

return slot0
--- END OF BLOCK #0 ---



