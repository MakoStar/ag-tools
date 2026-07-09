--- BLOCK #0 1-60, warpins: 1 ---
slot0 = class("StoryMgr", import("game.extend.BaseView"))
slot1 = 1
slot2 = {}
slot0.Ctor = function (slot0)
	--- BLOCK #0 1-11, warpins: 1 ---
	slot0.BEFORE = 1
	slot0.WIN = 2
	slot0.LOSE = 3
	slot0.uiShow_ = true
	slot0.cameraChanged_ = false

	return 
	--- END OF BLOCK #0 ---



end
slot0.InitPlayer = function (slot0, slot1)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot2 = if not slot0.timer_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 4-12, warpins: 1 ---
	slot0.timer_ = FuncTimerManager.inst:CreateFuncFrameTimer(function ()
		--- BLOCK #0 1-4, warpins: 1 ---
		--- END OF BLOCK #0 ---

		slot0 = if slot0.player_ then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 5-11, warpins: 1 ---
		slot0.player_:Update(Time.deltaTime)

		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 12-12, warpins: 2 ---
		return 
		--- END OF BLOCK #2 ---



	end, -1, true)
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 13-27, warpins: 2 ---
	slot0.stage_ = GameObject.New()
	slot0.player_ = StoryPlayer.New(slot0.stage_)
	slot0.uiShow_ = true
	slot0.cameraChanged_ = false

	return 
	--- END OF BLOCK #2 ---



end
slot0.RemovePlayer = function (slot0)
	--- BLOCK #0 1-8, warpins: 1 ---
	manager.video:HidePlayer()
	--- END OF BLOCK #0 ---

	slot1 = if slot0.player_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 9-23, warpins: 1 ---
	slot0.ShowMainUI(slot0)
	manager.notify:CallUpdateFunc(WIN_STORY_END)
	slot0.player_:Dispose()

	slot0.player_ = nil

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 24-24, warpins: 2 ---
	return 
	--- END OF BLOCK #2 ---



end
slot0.StartStory = function (slot0, slot1)
	--- BLOCK #0 1-6, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if StoryCfg[slot1].trigger[4] == 1 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 7-27, warpins: 1 ---
	gameContext:Go("/blank")
	manager.audio:Pause("music", true)
	manager.video:Play(slot2.videoPath, function (slot0)
		--- BLOCK #0 1-9, warpins: 1 ---
		slot2 = nil

		--- END OF BLOCK #0 ---

		slot3 = if PlayerData:GetStoryList()

		[slot0] then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 10-11, warpins: 1 ---
		slot2 = 0
		--- END OF BLOCK #1 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #3


		--- BLOCK #2 12-12, warpins: 1 ---
		slot2 = 1

		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 13-40, warpins: 2 ---
		SDKTools.SendMessageToSDK("story_oper", {
			oper = slot0,
			is_first = slot2,
			story_id = string.format(slot0)
		})
		gameContext:Back()
		PlayerAction.ChangeStoryList(slot0)
		manager.audio:Pause("music", false)

		return 
		--- END OF BLOCK #3 ---



	end)

	return 

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 28-49, warpins: 2 ---
	slot0.InitPlayer(slot0)
	slot0.SetStagePos(slot0)

	slot4, slot5 = slot0.SetCameraParam(slot0)

	slot0.HideMainUI(slot0)

	slot0.player_.onStoryFinished_ = function (slot0)
		--- BLOCK #0 1-37, warpins: 1 ---
		slot0:SendStoryToSdk(slot0.SendStoryToSdk, slot0)
		slot0:ShowMainUI()
		manager.notify:CallUpdateFunc(WIN_STORY_END)
		slot0:ResetCameraParam(slot0, )

		Input.multiTouchEnabled = true

		slot0.player_:Dispose()

		slot0.player_ = nil

		--- END OF BLOCK #0 ---

		slot1 = if slot4.videoPath then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #3
		end


		--- BLOCK #1 38-41, warpins: 1 ---
		--- END OF BLOCK #1 ---

		if slot4.videoPath ~= "" then
		JUMP TO BLOCK #2
		else
		JUMP TO BLOCK #3
		end


		--- BLOCK #2 42-62, warpins: 1 ---
		gameContext:Go("/blank")
		manager.audio:PauseAll(true)
		manager.video:Play(slot4.videoPath, function ()
			--- BLOCK #0 1-15, warpins: 1 ---
			gameContext:Back()
			PlayerAction.ChangeStoryList(PlayerAction.ChangeStoryList)
			manager.audio:PauseAll(false)

			return 
			--- END OF BLOCK #0 ---



		end)

		return 
		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 63-63, warpins: 3 ---
		return 
		--- END OF BLOCK #3 ---



	end

	slot0.player_:Play(slot1)

	return 
	--- END OF BLOCK #2 ---



end
slot0.StartStoryById = function (slot0, slot1, slot2, slot3)
	--- BLOCK #0 1-27, warpins: 1 ---
	slot0.InitPlayer(slot0)
	slot0.SetStagePos(slot0)

	slot4, slot5 = slot0.SetCameraParam(slot0)

	slot0.HideMainUI(slot0)

	slot0.player_.onStoryFinished_ = function (slot0)
		--- BLOCK #0 1-40, warpins: 1 ---
		slot0:SendStoryToSdk(slot0.SendStoryToSdk, slot0)
		slot0:ShowMainUI()
		manager.notify:CallUpdateFunc(WIN_STORY_END)
		slot0:ResetCameraParam(slot0, )

		Input.multiTouchEnabled = true

		slot0.player_:Dispose()

		slot0.player_ = nil

		PlayerAction.ChangeStoryList(PlayerAction.ChangeStoryList)
		slot0()

		return 
		--- END OF BLOCK #0 ---



	end

	slot0.player_:HideSkipBtn(slot3)
	slot0.player_:Play(slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.StartStoryOnEnterChessMap = function (slot0, slot1, slot2)
	--- BLOCK #0 1-22, warpins: 1 ---
	slot0.InitPlayer(slot0)
	slot0.SetStagePos(slot0)

	slot3, slot4 = slot0.SetCameraParam(slot0)

	slot0.HideMainUI(slot0)

	slot0.player_.onStoryFinished_ = function (slot0)
		--- BLOCK #0 1-36, warpins: 1 ---
		slot0:SendStoryToSdk(slot0.SendStoryToSdk, slot0)
		slot2()
		manager.notify:CallUpdateFunc(WIN_STORY_END)
		slot0:ResetCameraParam(WIN_STORY_END, slot0)

		Input.multiTouchEnabled = true

		slot0.player_:Dispose()

		slot0.player_ = nil

		PlayerAction.ChangeStoryList(PlayerAction.ChangeStoryList)

		return 
		--- END OF BLOCK #0 ---



	end

	slot0.player_:Play(slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.StartBattleStory = function (slot0, slot1, slot2, slot3)
	--- BLOCK #0 1-2, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot3 == nil then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 3-3, warpins: 1 ---
	slot3 = true

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 4-9, warpins: 2 ---
	--- END OF BLOCK #2 ---

	if StoryCfg[slot1].trigger[4] == 1 then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 10-31, warpins: 1 ---
	gameContext:Go("/blank")
	manager.audio:Pause("music", true)
	manager.video:Play(slot4.videoPath, function (slot0)
		--- BLOCK #0 1-9, warpins: 1 ---
		slot2 = nil

		--- END OF BLOCK #0 ---

		slot3 = if PlayerData:GetStoryList()

		[slot0] then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 10-11, warpins: 1 ---
		slot2 = 0
		--- END OF BLOCK #1 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #3


		--- BLOCK #2 12-12, warpins: 1 ---
		slot2 = 1

		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 13-42, warpins: 2 ---
		SDKTools.SendMessageToSDK("story_oper", {
			oper = slot0,
			is_first = slot2,
			story_id = string.format(slot0)
		})
		gameContext:Back()
		slot1()
		PlayerAction.ChangeStoryList(slot0)
		manager.audio:Pause("music", false)

		return 
		--- END OF BLOCK #3 ---



	end, true)

	return 

	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 32-33, warpins: 2 ---
	--- END OF BLOCK #4 ---

	slot3 = if slot3 then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #7
	end


	--- BLOCK #5 34-39, warpins: 1 ---
	--- END OF BLOCK #5 ---

	slot6 = if slot0.IsStoryPlayed(slot0, slot1)
	 then
	JUMP TO BLOCK #6
	else
	JUMP TO BLOCK #7
	end


	--- BLOCK #6 40-42, warpins: 1 ---
	slot2()
	--- END OF BLOCK #6 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #8


	--- BLOCK #7 43-100, warpins: 2 ---
	slot0.InitPlayer(slot0)

	manager.ui.mainCamera.transform.forward.y = 0
	manager.ui.mainCamera.transform.localEulerAngles.z = 0
	manager.ui.mainCamera.transform.localEulerAngles.x = 0
	slot0.stage_.transform.position = manager.ui.mainCamera.transform.position - Vector3(0, Vector3(0, 1, -10).y, 0) - manager.ui.mainCamera.transform.forward*Vector3(0, 1, -10).z
	slot0.stage_.transform.localEulerAngles = manager.ui.mainCamera.transform.localEulerAngles
	slot11, slot12 = slot0.SetCameraParam(slot0)

	slot0.HideMainUI(slot0)

	slot0.player_.onStoryFinished_ = function (slot0)
		--- BLOCK #0 1-36, warpins: 1 ---
		slot0:SendStoryToSdk(slot0.SendStoryToSdk, slot0)
		slot0:ShowMainUI()
		manager.notify:CallUpdateFunc(WIN_STORY_END)
		slot0:ResetCameraParam(slot0, )

		Input.multiTouchEnabled = true

		slot0.player_:Dispose()

		slot0.player_ = nil

		slot0()

		return 
		--- END OF BLOCK #0 ---



	end

	slot0.player_:Play(slot1)

	--- END OF BLOCK #7 ---

	FLOW; TARGET BLOCK #8


	--- BLOCK #8 101-102, warpins: 2 ---
	return 
	--- END OF BLOCK #8 ---



end
slot0.CheckBattleStory = function (slot0, slot1, slot2, slot3, slot4)
	--- BLOCK #0 1-2, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot4 == nil then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 3-3, warpins: 1 ---
	slot4 = true
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 4-8, warpins: 2 ---
	slot5, slot6 = nil

	--- END OF BLOCK #2 ---

	for slot10, slot11 in pairs(StoryCfg)


	LOOP BLOCK #3
	GO OUT TO BLOCK #9


	--- BLOCK #3 9-13, warpins: 1 ---
	--- END OF BLOCK #3 ---

	if slot11.trigger[1] == slot0 then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #4 14-16, warpins: 1 ---
	--- END OF BLOCK #4 ---

	if slot12[2] == slot1 then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #5 17-19, warpins: 1 ---
	--- END OF BLOCK #5 ---

	if slot12[3] == slot2 then
	JUMP TO BLOCK #6
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #6 20-24, warpins: 1 ---
	slot5 = slot10
	slot6 = slot11

	--- END OF BLOCK #6 ---

	if slot12[4] == 1 then
	JUMP TO BLOCK #7
	else
	JUMP TO BLOCK #9
	end


	--- BLOCK #7 25-42, warpins: 1 ---
	manager.audio:Stop("music", true)
	manager.video:Play(slot11.videoPath, function (slot0)
		--- BLOCK #0 1-9, warpins: 1 ---
		slot2 = nil

		--- END OF BLOCK #0 ---

		slot3 = if PlayerData:GetStoryList()

		[slot0] then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 10-11, warpins: 1 ---
		slot2 = 0
		--- END OF BLOCK #1 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #3


		--- BLOCK #2 12-12, warpins: 1 ---
		slot2 = 1

		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 13-31, warpins: 2 ---
		SDKTools.SendMessageToSDK("story_oper", {
			oper = slot0,
			is_first = slot2,
			story_id = string.format(slot0)
		})
		slot1()
		PlayerAction.ChangeStoryList(slot0)

		return 
		--- END OF BLOCK #3 ---



	end, false)

	return 

	--- END OF BLOCK #7 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #9


	--- BLOCK #8 43-44, warpins: 4 ---
	--- END OF BLOCK #8 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #2


	--- BLOCK #9 45-46, warpins: 3 ---
	--- END OF BLOCK #9 ---

	slot5 = if slot5 then
	JUMP TO BLOCK #10
	else
	JUMP TO BLOCK #12
	end


	--- BLOCK #10 47-48, warpins: 1 ---
	--- END OF BLOCK #10 ---

	slot4 = if slot4 then
	JUMP TO BLOCK #11
	else
	JUMP TO BLOCK #13
	end


	--- BLOCK #11 49-54, warpins: 1 ---
	--- END OF BLOCK #11 ---

	slot7 = if slot0.IsStoryPlayed(slot0, slot5)
	 then
	JUMP TO BLOCK #12
	else
	JUMP TO BLOCK #13
	end


	--- BLOCK #12 55-57, warpins: 2 ---
	slot3()
	--- END OF BLOCK #12 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #14


	--- BLOCK #13 58-67, warpins: 2 ---
	DestroyLua()
	LuaExchangeHelper.LoadEmpty(LuaHelper.VoidAction(function ()
		--- BLOCK #0 1-38, warpins: 1 ---
		manager.uiInit()
		manager.story:InitPlayer()
		manager.story:SetStagePos()

		slot4, slot1 = manager.story:SetCameraParam()

		manager.story:HideMainUI()

		manager.story.player_.onStoryFinished_ = function (slot0)
			--- BLOCK #0 1-24, warpins: 1 ---
			manager.story:SendStoryToSdk(slot0, slot0)

			manager.story.player_.playNext_ = nil
			manager.story.player_.isPlay_ = false
			Input.multiTouchEnabled = true

			--- END OF BLOCK #0 ---

			slot1 = if Input.videoPath then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #1 25-28, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.videoPath ~= "" then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #2 29-34, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot1 = if manager.story.player_.skipView_ then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 35-46, warpins: 1 ---
			manager.story.player_.skipView_:Dispose()

			manager.story.player_.skipView_ = nil

			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 47-67, warpins: 2 ---
			manager.audio:StopAll()

			manager.story.player_.blackMask_.alpha = 1

			manager.video:Play(slot1.videoPath, function ()
				--- BLOCK #0 1-14, warpins: 1 ---
				manager.story:ResetCameraParam(manager.story.ResetCameraParam, manager.story)
				PlayerAction.ChangeStoryList(manager.story.ResetCameraParam)
				manager.story()

				return 
				--- END OF BLOCK #0 ---



			end)

			return 

			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 68-69, warpins: 3 ---
			--- END OF BLOCK #5 ---

			slot0 = if slot0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 70-91, warpins: 1 ---
			LeanTween.cancel(manager.story.player_.blackMask_.gameObject)
			manager.story:ResetCameraParam(manager.story, )
			PlayerAction.ChangeStoryList(slot0)
			manager.story()

			--- END OF BLOCK #6 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #8


			--- BLOCK #7 92-121, warpins: 1 ---
			manager.story.player_.blackMask_.blocksRaycasts = true

			LeanTween.cancel(manager.story.player_.blackMask_.gameObject)
			LeanTween.alphaCanvas(manager.story.player_.blackMask_, 1, 0.5):setOnComplete(LuaHelper.VoidAction(function ()
				--- BLOCK #0 1-14, warpins: 1 ---
				manager.story:ResetCameraParam(manager.story.ResetCameraParam, manager.story)
				PlayerAction.ChangeStoryList(manager.story.ResetCameraParam)
				manager.story()

				return 
				--- END OF BLOCK #0 ---



			end))

			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 122-122, warpins: 2 ---
			return 
			--- END OF BLOCK #8 ---



		end

		manager.story.player_:Play(slot0)

		--- END OF BLOCK #0 ---

		if whereami ~= "battle" then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #3
		end


		--- BLOCK #1 39-41, warpins: 1 ---
		--- END OF BLOCK #1 ---

		if whereami ~= "battleResult" then
		JUMP TO BLOCK #2
		else
		JUMP TO BLOCK #3
		end


		--- BLOCK #2 42-43, warpins: 1 ---
		whereami = "battle"

		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 44-45, warpins: 3 ---
		return 
		--- END OF BLOCK #3 ---



	end))

	--- END OF BLOCK #13 ---

	FLOW; TARGET BLOCK #14


	--- BLOCK #14 68-69, warpins: 2 ---
	return 
	--- END OF BLOCK #14 ---



end
slot0.CheckBeforeBattleStory = function (slot0, slot1, slot2, slot3)
	--- BLOCK #0 1-3, warpins: 1 ---
	slot4 = slot0.BEFORE
	--- END OF BLOCK #0 ---

	if slot2 == nil then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 4-4, warpins: 1 ---
	slot2 = true
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 5-10, warpins: 2 ---
	slot5 = slot1
	slot6 = nil

	--- END OF BLOCK #2 ---

	for slot10, slot11 in pairs(StoryCfg)


	LOOP BLOCK #3
	GO OUT TO BLOCK #9


	--- BLOCK #3 11-15, warpins: 1 ---
	--- END OF BLOCK #3 ---

	if slot11.trigger[1] == slot0 then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #4 16-18, warpins: 1 ---
	--- END OF BLOCK #4 ---

	if slot12[2] == slot5 then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #5 19-21, warpins: 1 ---
	--- END OF BLOCK #5 ---

	if slot12[3] == slot4 then
	JUMP TO BLOCK #6
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #6 22-25, warpins: 1 ---
	slot6 = slot10

	--- END OF BLOCK #6 ---

	if slot12[4] == 1 then
	JUMP TO BLOCK #7
	else
	JUMP TO BLOCK #9
	end


	--- BLOCK #7 26-42, warpins: 1 ---
	manager.audio:Stop("music", true)
	manager.video:Play(slot11.videoPath, function (slot0)
		--- BLOCK #0 1-9, warpins: 1 ---
		slot2 = nil

		--- END OF BLOCK #0 ---

		slot3 = if PlayerData:GetStoryList()

		[slot0] then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 10-11, warpins: 1 ---
		slot2 = 0
		--- END OF BLOCK #1 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #3


		--- BLOCK #2 12-12, warpins: 1 ---
		slot2 = 1

		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 13-32, warpins: 2 ---
		SDKTools.SendMessageToSDK("story_oper", {
			oper = slot0,
			is_first = slot2,
			story_id = string.format(slot0)
		})
		slot1()
		PlayerAction.ChangeStoryList(slot0, function (slot0, slot1)
			--- BLOCK #0 1-1, warpins: 1 ---
			return 
			--- END OF BLOCK #0 ---



		end)

		return 
		--- END OF BLOCK #3 ---



	end)

	return 

	--- END OF BLOCK #7 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #9


	--- BLOCK #8 43-44, warpins: 4 ---
	--- END OF BLOCK #8 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #2


	--- BLOCK #9 45-46, warpins: 3 ---
	--- END OF BLOCK #9 ---

	slot6 = if slot6 then
	JUMP TO BLOCK #10
	else
	JUMP TO BLOCK #12
	end


	--- BLOCK #10 47-48, warpins: 1 ---
	--- END OF BLOCK #10 ---

	slot2 = if slot2 then
	JUMP TO BLOCK #11
	else
	JUMP TO BLOCK #13
	end


	--- BLOCK #11 49-54, warpins: 1 ---
	--- END OF BLOCK #11 ---

	slot7 = if slot0.IsStoryPlayed(slot0, slot6)
	 then
	JUMP TO BLOCK #12
	else
	JUMP TO BLOCK #13
	end


	--- BLOCK #12 55-57, warpins: 2 ---
	slot3()
	--- END OF BLOCK #12 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #14


	--- BLOCK #13 58-78, warpins: 2 ---
	slot0.InitPlayer(slot0)
	slot0.SetStagePos(slot0)

	slot7, slot8 = slot0.SetCameraParam(slot0)

	slot0.HideMainUI(slot0)

	slot0.player_.onStoryFinished_ = function (slot0)
		--- BLOCK #0 1-30, warpins: 1 ---
		slot0:SendStoryToSdk(slot0.SendStoryToSdk, slot0)

		slot0.player_.playNext_ = nil
		slot0.player_.isPlay_ = false

		slot0:ResetCameraParam(slot0, )

		Input.multiTouchEnabled = true

		slot4()
		PlayerAction.ChangeStoryList(PlayerAction.ChangeStoryList)

		return 
		--- END OF BLOCK #0 ---



	end

	slot0.player_:Play(slot6)

	--- END OF BLOCK #13 ---

	FLOW; TARGET BLOCK #14


	--- BLOCK #14 79-80, warpins: 2 ---
	return 
	--- END OF BLOCK #14 ---



end
slot0.CheckChessBattleStory = function (slot0, slot1, slot2)
	--- BLOCK #0 1-9, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot3 = if WarChessData:GetTemporaryData("battle" .. slot1)
	 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #1 10-15, warpins: 1 ---
	--- END OF BLOCK #1 ---

	slot4 = if not slot0.IsStoryPlayed(slot0, slot3)
	 then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 16-36, warpins: 1 ---
	slot0.InitPlayer(slot0)
	slot0.SetStagePos(slot0)

	slot4, slot5 = slot0.SetCameraParam(slot0)

	slot0.HideMainUI(slot0)

	slot0.player_.onStoryFinished_ = function (slot0)
		--- BLOCK #0 1-30, warpins: 1 ---
		slot0:SendStoryToSdk(slot0.SendStoryToSdk, slot0)
		slot0:ResetCameraParam(slot0, )

		Input.multiTouchEnabled = true
		slot0.player_.playNext_ = nil
		slot0.player_.isPlay_ = false

		slot4()
		PlayerAction.ChangeStoryList(PlayerAction.ChangeStoryList)

		return 
		--- END OF BLOCK #0 ---



	end

	slot0.player_:Play(slot3)

	return 

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 37-38, warpins: 2 ---
	slot2()
	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 39-40, warpins: 2 ---
	--- END OF BLOCK #4 ---



end
slot0.CheckRepeatBattleStory = function (slot0, slot1, slot2, slot3)
	--- BLOCK #0 1-7, warpins: 1 ---
	slot0.CheckBeforeBattleStory(slot0, slot1, false, slot3)

	return 
	--- END OF BLOCK #0 ---



end
slot0.SetChessBG = function (slot0, slot1)
	--- BLOCK #0 1-7, warpins: 1 ---
	WaitRenderFrameUtil.inst.StartScreenShot(function ()
		--- BLOCK #0 1-22, warpins: 1 ---
		slot0 = ScreenSnap.New(Screen.width, Screen.height)

		slot0.Take(slot0)
		slot0()

		--- END OF BLOCK #0 ---

		if slot1.player_.bgs_.ChessBG == nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 23-46, warpins: 1 ---
		slot4 = Object.Instantiate(slot2.paintGo_)
		slot4.GetComponent(slot4, "SpriteRenderer").sprite = slot1
		slot4.name = slot3
		slot4.transform.parent = slot2.stage_.transform
		slot4.transform.localPosition = Vector3.New(0, 100, 0)
		slot2.bgs_[slot3] = slot4
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 47-81, warpins: 2 ---
		slot2.bgs_[slot3].transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
		slot2.bgs_[slot3].transform.localEulerAngles = Vector3(0, 0, 0)

		--- END OF BLOCK #2 ---

		slot7 = if slot2.bgs_[slot3]:GetComponent("SpriteRenderer")
		 then
		JUMP TO BLOCK #3
		else
		JUMP TO BLOCK #8
		end


		--- BLOCK #3 82-84, warpins: 1 ---
		--- END OF BLOCK #3 ---

		slot8 = if slot7.sprite then
		JUMP TO BLOCK #4
		else
		JUMP TO BLOCK #8
		end


		--- BLOCK #4 85-115, warpins: 1 ---
		--- END OF BLOCK #4 ---

		if (slot6.transform.localPosition - slot4.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
		)/slot7.sprite.bounds.size.y < (slot6.transform.localPosition - slot4.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

		*manager.ui.mainCameraCom_.aspect)/slot7.sprite.bounds.size.x then
		JUMP TO BLOCK #5
		else
		JUMP TO BLOCK #6
		end


		--- BLOCK #5 116-117, warpins: 1 ---
		--- END OF BLOCK #5 ---

		slot17 = if not slot15 then
		JUMP TO BLOCK #6
		else
		JUMP TO BLOCK #7
		end


		--- BLOCK #6 118-118, warpins: 2 ---
		slot17 = slot16
		--- END OF BLOCK #6 ---

		FLOW; TARGET BLOCK #7


		--- BLOCK #7 119-126, warpins: 2 ---
		slot6.transform.localScale = Vector3.New(slot17, slot17, 0)

		--- END OF BLOCK #7 ---

		FLOW; TARGET BLOCK #8


		--- BLOCK #8 127-127, warpins: 3 ---
		return 
		--- END OF BLOCK #8 ---



	end)

	return 
	--- END OF BLOCK #0 ---



end
slot0.StartChessStoryLine = function (slot0, slot1, slot2)
	--- BLOCK #0 1-19, warpins: 1 ---
	slot0.HideMainUI(slot0)
	slot0.InitPlayer(slot0)
	slot0.SetStagePos(slot0)

	slot0.player_.onStoryFinished_ = function (slot0)
		--- BLOCK #0 1-24, warpins: 1 ---
		slot0:ShowMainUI()
		manager.notify:CallUpdateFunc(WIN_STORY_END)

		Input.multiTouchEnabled = true

		slot0.player_:Dispose()

		slot0.player_ = nil

		slot0()

		return 
		--- END OF BLOCK #0 ---



	end

	slot0.player_:Play(slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.StartChessStoryWithBackground = function (slot0, slot1, slot2)
	--- BLOCK #0 1-22, warpins: 1 ---
	slot0.InitPlayer(slot0)
	slot0.SetStagePos(slot0)

	slot3, slot4 = slot0.SetCameraParam(slot0)

	slot0.HideMainUI(slot0)

	slot0.player_.onStoryFinished_ = function (slot0)
		--- BLOCK #0 1-40, warpins: 1 ---
		slot0:SendStoryToSdk(slot0.SendStoryToSdk, slot0)
		slot0:ShowMainUI()
		manager.notify:CallUpdateFunc(WIN_STORY_END)
		slot0:ResetCameraParam(slot0, )

		Input.multiTouchEnabled = true

		slot4()
		slot0.player_:Dispose()

		slot0.player_ = nil

		PlayerAction.ChangeStoryList(PlayerAction.ChangeStoryList)

		return 
		--- END OF BLOCK #0 ---



	end

	slot0.player_:Play(slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.SetStagePos = function (slot0)
	--- BLOCK #0 1-17, warpins: 1 ---
	slot0.stage_.transform.position = Vector3(0, -500, 0)
	slot0.stage_.transform.localEulerAngles = Vector3(0, 0, 0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.SetCameraParam = function (slot0, slot1)
	--- BLOCK #0 1-11, warpins: 1 ---
	slot0.cameraChanged_ = true
	slot2 = Vector3(0, 1, -10)
	slot3 = 25
	slot4 = slot0.stage_
	--- END OF BLOCK #0 ---

	slot1 = if not slot1 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 12-12, warpins: 1 ---
	slot1 = 0
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 13-63, warpins: 2 ---
	slot3 = Mathf.Lerp(25, 30, math.abs((manager.ui.mainCameraCom_.pixelWidth/manager.ui.mainCameraCom_.pixelHeight - 2.335766423357664)/-1.0024330900243308))

	manager.ui:SetMainCameraCom("CinemachineBrain", false)

	manager.ui.mainCamera.transform.parent = slot4.transform
	manager.ui.mainCamera.transform.localPosition = slot2

	manager.ui:SetMainCameraRot(Vector3.zero)

	slot6 = manager.ui.mainCameraCom_.fieldOfView
	--- END OF BLOCK #2 ---

	if slot1 == 0 then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 64-68, warpins: 1 ---
	manager.ui.mainCameraCom_.fieldOfView = slot3
	--- END OF BLOCK #3 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #5


	--- BLOCK #4 69-89, warpins: 1 ---
	slot7 = LeanTween.value(slot6, slot3, slot1)

	slot7.setOnUpdate(slot7, LuaHelper.FloatAction(function (slot0)
		--- BLOCK #0 1-5, warpins: 1 ---
		manager.ui.mainCameraCom_.fieldOfView = slot0

		return 
		--- END OF BLOCK #0 ---



	end))
	slot7.setOnComplete(slot7, System.Action(function ()
		--- BLOCK #0 1-15, warpins: 1 ---
		manager.ui.mainCameraCom_.fieldOfView = manager.ui.mainCameraCom_

		manager.ui.mainCameraCom_:setOnUpdate(nil):setOnComplete(nil)

		return 
		--- END OF BLOCK #0 ---



	end))

	--- END OF BLOCK #4 ---

	FLOW; TARGET BLOCK #5


	--- BLOCK #5 90-109, warpins: 2 ---
	slot0.delay_timer_ = Timer.New(function ()
		--- BLOCK #0 1-9, warpins: 1 ---
		--- END OF BLOCK #0 ---

		slot0 = if manager.ui.mainCamera:GetComponent("CameraExtension")

		 then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 10-17, warpins: 1 ---
		slot0.shadowRotationImmediately.shadowRotationImmediately = true
		slot1 = slot0.shadowRotationImmediately.radialBlurScale
		slot0.shadowRotationImmediately.radialBlurScale = 0

		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 18-18, warpins: 2 ---
		return 
		--- END OF BLOCK #2 ---



	end, 0.05, false, true)

	slot0.delay_timer_:Start()

	slot0.shadowRotationImmediately_ = false
	slot0.fov_ = slot6
	slot0.radialBlurScal_ = 0

	return 
	--- END OF BLOCK #5 ---



end
slot0.ResetCameraParam = function (slot0)
	--- BLOCK #0 1-17, warpins: 1 ---
	slot0.cameraChanged_ = false
	slot2 = slot0.shadowRotationImmediately_
	slot3 = slot0.radialBlurScal_

	manager.ui:SetMainCameraCom("CinemachineBrain", true)

	slot4 = manager.ui.mainCameraCom_
	--- END OF BLOCK #0 ---

	slot5 = if not slot0.fov_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 18-18, warpins: 1 ---
	slot5 = 35
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 19-44, warpins: 2 ---
	slot4.fieldOfView = slot5
	manager.ui.mainCamera.transform.parent = nil

	manager.ui:SetMainCameraRot()
	manager.ui:SetMainCameraPos()
	--- END OF BLOCK #2 ---

	slot4 = if manager.ui.mainCamera:GetComponent("CameraExtension")

	 then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 45-46, warpins: 1 ---
	slot4.shadowRotationImmediately = slot2
	slot4.radialBlurScale = slot3

	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 47-49, warpins: 2 ---
	--- END OF BLOCK #4 ---

	slot5 = if slot0.delay_timer_ then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #6
	end


	--- BLOCK #5 50-55, warpins: 1 ---
	slot0.delay_timer_:Stop()

	slot0.delay_timer_ = nil

	--- END OF BLOCK #5 ---

	FLOW; TARGET BLOCK #6


	--- BLOCK #6 56-56, warpins: 2 ---
	return 
	--- END OF BLOCK #6 ---



end
slot0.IsStoryPlayed = function (slot0, slot1)
	--- BLOCK #0 1-8, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot3 = if not PlayerData:GetPlayerInfo()

	.storylist[slot1] then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 9-9, warpins: 1 ---
	slot3 = false

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 10-10, warpins: 2 ---
	return slot3
	--- END OF BLOCK #2 ---



end
slot0.SendStoryToSdk = function (slot0, slot1, slot2)
	--- BLOCK #0 1-2, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot2 = if not slot2 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #1 3-10, warpins: 1 ---
	slot4 = nil

	--- END OF BLOCK #1 ---

	slot5 = if PlayerData:GetStoryList()

	[slot1] then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 11-12, warpins: 1 ---
	slot4 = 0
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #4


	--- BLOCK #3 13-13, warpins: 1 ---
	slot4 = 1

	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 14-23, warpins: 2 ---
	SDKTools.SendMessageToSDK("story_oper", {
		story_id = slot1,
		is_first = slot4,
		oper = StoryOperDefine.NORMAL
	})

	--- END OF BLOCK #4 ---

	FLOW; TARGET BLOCK #5


	--- BLOCK #5 24-24, warpins: 2 ---
	return 
	--- END OF BLOCK #5 ---



end
slot0.HideMainUI = function (slot0)
	--- BLOCK #0 1-6, warpins: 1 ---
	slot0.uiShow_ = false

	--- END OF BLOCK #0 ---

	slot1 = if manager.ui then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #1 7-11, warpins: 1 ---
	--- END OF BLOCK #1 ---

	slot1 = if manager.ui.uiMain then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 12-27, warpins: 1 ---
	manager.ui.uiMain.gameObject:SetActive(false)
	manager.ui.uiPop.gameObject:SetActive(false)

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 28-28, warpins: 3 ---
	return 
	--- END OF BLOCK #3 ---



end
slot0.ShowMainUI = function (slot0)
	--- BLOCK #0 1-6, warpins: 1 ---
	slot0.uiShow_ = true

	--- END OF BLOCK #0 ---

	slot1 = if manager.ui then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #1 7-11, warpins: 1 ---
	--- END OF BLOCK #1 ---

	slot1 = if manager.ui.uiMain then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 12-27, warpins: 1 ---
	manager.ui.uiMain.gameObject:SetActive(true)
	manager.ui.uiPop.gameObject:SetActive(true)

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 28-28, warpins: 3 ---
	return 
	--- END OF BLOCK #3 ---



end
slot0.ResetStoryChoice = function (slot0)
	--- BLOCK #0 1-3, warpins: 1 ---
	slot0 = {}

	return 
	--- END OF BLOCK #0 ---



end
slot0.SetStoryChoice = function (slot0, slot1)
	--- BLOCK #0 1-6, warpins: 1 ---
	table.insert(slot0, slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.GetStoryChoice = function (slot0)
	--- BLOCK #0 1-2, warpins: 1 ---
	return slot0
	--- END OF BLOCK #0 ---



end
slot0.Dispose = function (slot0)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot1 = if not slot0.uiShow_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 4-6, warpins: 1 ---
	slot0.ShowMainUI(slot0)
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 7-9, warpins: 2 ---
	--- END OF BLOCK #2 ---

	slot1 = if slot0.cameraChanged_ then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 10-12, warpins: 1 ---
	slot0.ResetCameraParam(slot0)
	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 13-15, warpins: 2 ---
	--- END OF BLOCK #4 ---

	slot1 = if slot0.player_ then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #6
	end


	--- BLOCK #5 16-21, warpins: 1 ---
	slot0.player_:Dispose()

	slot0.player_ = nil

	--- END OF BLOCK #5 ---

	FLOW; TARGET BLOCK #6


	--- BLOCK #6 22-24, warpins: 2 ---
	--- END OF BLOCK #6 ---

	slot1 = if slot0.timer_ then
	JUMP TO BLOCK #7
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #7 25-32, warpins: 1 ---
	FuncTimerManager.inst:RemoveFuncTimer(slot0.timer_)

	slot0.timer_ = nil

	--- END OF BLOCK #7 ---

	FLOW; TARGET BLOCK #8


	--- BLOCK #8 33-33, warpins: 2 ---
	return 
	--- END OF BLOCK #8 ---



end

return slot0
--- END OF BLOCK #0 ---



