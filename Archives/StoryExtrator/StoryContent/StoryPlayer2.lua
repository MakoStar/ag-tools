--- BLOCK #0 1-60, warpins: 1 ---
slot0 = class("StoryPlayer2", import("game.extend.BaseView"))
slot0.Ctor = function (slot0, slot1)
	--- BLOCK #0 1-62, warpins: 1 ---
	slot0.isPlay_ = false
	slot0.auto_time = 0
	slot0.time_ = 0
	slot0.frameCnt_ = 0
	slot0.duration_ = 0
	slot0.gameObject_ = nil
	slot0.stage_ = slot1
	slot0.stage_.name = "StoryStage"
	slot0.state_ = ""
	slot0.auto_ = false
	slot0.curStory_ = nil
	slot0.curStoryInstance_ = nil
	slot0.curTalkId_ = nil
	slot0.onSingleLineFinish_ = nil
	slot0.onSingleLineUpdate_ = nil
	slot0.onStoryFinished_ = nil
	slot0.playNext_ = nil
	slot0.bgs_ = {}
	slot0.actors_ = {}
	slot0.spriteActors_ = {}
	slot0.CriAtomExPlaybacks_ = {}
	slot0.timelineDirector = {}
	slot0.marker = ""
	slot0.keyword = {}
	slot0.keyword.nickname = PlayerData:GetPlayerInfo().nick

	slot0.InitUI(slot0)
	slot0.InitUIEvents(slot0)

	return 
	--- END OF BLOCK #0 ---



end
slot0.InitUI = function (slot0)
	--- BLOCK #0 1-38, warpins: 1 ---
	slot0.gameObject_ = Object.Instantiate(Asset.Load("UI/StoryUI"), manager.ui.uiStory.transform)
	slot0.transform_ = slot0.gameObject_.transform

	ComponentBinder.GetInstance():BindCfgUI(slot0, slot0.gameObject_)

	slot0.historyTxt_.text = ""
	slot0.iconController_ = ControllerUtil.GetController(slot0.iconTrs_, "conName")
	slot0.choices_ = {}
	--- END OF BLOCK #0 ---

	for slot4=1, 3, 1
	LOOP BLOCK #1
	GO OUT TO BLOCK #2

	--- BLOCK #1 39-54, warpins: 2 ---
	slot0.choices_[slot4] = {
		isShow = true,
		go = slot0["itemGo" .. slot4 .. "_"],
		txt = slot0["itemText" .. slot4 .. "_"]
	}
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #2 55-69, warpins: 1 ---
	slot0.fswtw_ = slot0.typeWritterGo_:GetComponent("UITypewriterEffect")

	slot0.fswbg_:SetActive(false)

	--- END OF BLOCK #2 ---

	slot1 = if SceneSetting.Current then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 70-78, warpins: 1 ---
	slot0.sceneSettingEffect_ = SceneSetting.Current

	slot0.sceneSettingGo_:SetActive(false)
	--- END OF BLOCK #3 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #5


	--- BLOCK #4 79-83, warpins: 1 ---
	slot0.sceneSettingGo_:SetActive(true)
	--- END OF BLOCK #4 ---

	FLOW; TARGET BLOCK #5


	--- BLOCK #5 84-115, warpins: 2 ---
	slot0.screenFilterGo_:SetActive(false)

	slot0.screenFilterEffect_ = slot0.screenFilterGo_:GetComponent("Volume")
	slot0.typewritter = slot0.text_.gameObject:GetComponent("UITypewriterEffect")
	slot0.dialogCg_.alpha = 0
	slot0.blackMask_.alpha = 0
	slot0.blackMask_.blocksRaycasts = false

	slot0.ShowNextGo(slot0, false)

	return 
	--- END OF BLOCK #5 ---



end
slot0.InitUIEvents = function (slot0)
	--- BLOCK #0 1-48, warpins: 1 ---
	slot0.AddBtnListener(slot0, slot0.allBtn_, nil, function ()
		--- BLOCK #0 1-5, warpins: 1 ---
		slot0:OnClickBtnAll()

		return 
		--- END OF BLOCK #0 ---



	end)
	slot0.AddBtnListener(slot0, slot0.hideBtn_, nil, function ()
		--- BLOCK #0 1-4, warpins: 1 ---
		--- END OF BLOCK #0 ---

		slot0 = if slot0.auto_ then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 5-17, warpins: 1 ---
		slot0.auto_ = false

		SetActive(slot0.autoBtnGo_, true)
		SetActive(slot0.manulBtnGo_, false)

		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 18-21, warpins: 2 ---
		--- END OF BLOCK #2 ---

		if slot0.state_ ~= "waiting" then
		JUMP TO BLOCK #3
		else
		JUMP TO BLOCK #4
		end


		--- BLOCK #3 22-22, warpins: 1 ---
		return 

		--- END OF BLOCK #3 ---

		FLOW; TARGET BLOCK #4


		--- BLOCK #4 23-59, warpins: 2 ---
		slot0.state_ = "hiding"
		slot0.isPlay_ = false

		SetActive(slot0.dialog_, false)
		SetActive(slot0.btns_, false)

		SetActive.fullScreenWordFlag_ = slot0.fswbg_.activeSelf

		SetActive(slot0.fswbg_, false)

		slot1 = nil

		--- END OF BLOCK #4 ---

		slot2 = if PlayerData:GetStoryList()

		[slot0.curStory_.id] then
		JUMP TO BLOCK #5
		else
		JUMP TO BLOCK #6
		end


		--- BLOCK #5 60-61, warpins: 1 ---
		slot1 = 0
		--- END OF BLOCK #5 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #7


		--- BLOCK #6 62-62, warpins: 1 ---
		slot1 = 1

		--- END OF BLOCK #6 ---

		FLOW; TARGET BLOCK #7


		--- BLOCK #7 63-76, warpins: 2 ---
		SDKTools.SendMessageToSDK("story_oper", {
			oper = StoryOperDefine.HIDE,
			is_first = slot1,
			story_id = slot0.curStory_.id
		})

		return 
		--- END OF BLOCK #7 ---



	end)
	slot0.AddBtnListener(slot0, slot0.autoBtn_, nil, function ()
		--- BLOCK #0 1-24, warpins: 1 ---
		slot0.auto_ = true

		SetActive(slot0.autoBtnGo_, false)
		SetActive(slot0.manulBtnGo_, true)

		slot1 = nil

		--- END OF BLOCK #0 ---

		slot2 = if PlayerData:GetStoryList()

		[slot0.curStory_.id] then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 25-26, warpins: 1 ---
		slot1 = 0
		--- END OF BLOCK #1 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #3


		--- BLOCK #2 27-27, warpins: 1 ---
		slot1 = 1

		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 28-44, warpins: 2 ---
		SDKTools.SendMessageToSDK("story_oper", {
			oper = StoryOperDefine.AUTO,
			is_first = slot1,
			story_id = string.format(slot0.curStory_.id)
		})

		return 
		--- END OF BLOCK #3 ---



	end)
	slot0.AddBtnListener(slot0, slot0.manualBtn_, nil, function ()
		--- BLOCK #0 1-14, warpins: 1 ---
		slot0.auto_ = false

		SetActive(slot0.autoBtnGo_, true)
		SetActive(slot0.manulBtnGo_, false)

		return 
		--- END OF BLOCK #0 ---



	end)
	SetActive(slot0.history_, true)
	SetActive(slot0.history_, false)
	slot0.AddBtnListener(slot0, slot0.lastBtn_, nil, function ()
		--- BLOCK #0 1-28, warpins: 1 ---
		slot0.isPlay_ = false

		SetActive(slot0.history_, true)
		SetActive(slot0.btns_, false)

		SetActive.historyRect_.verticalNormalizedPosition = 0
		slot1 = nil

		--- END OF BLOCK #0 ---

		slot2 = if PlayerData:GetStoryList()

		[slot0.curStory_.id] then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 29-30, warpins: 1 ---
		slot1 = 0
		--- END OF BLOCK #1 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #3


		--- BLOCK #2 31-31, warpins: 1 ---
		slot1 = 1

		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 32-48, warpins: 2 ---
		SDKTools.SendMessageToSDK("story_oper", {
			oper = StoryOperDefine.REPLAY,
			is_first = slot1,
			story_id = string.format(slot0.curStory_.id)
		})

		return 
		--- END OF BLOCK #3 ---



	end)
	slot0.AddBtnListener(slot0, slot0.historyBtn_, nil, function ()
		--- BLOCK #0 1-14, warpins: 1 ---
		slot0.isPlay_ = true

		SetActive(slot0.history_, false)
		SetActive(slot0.btns_, true)

		return 
		--- END OF BLOCK #0 ---



	end)
	--- END OF BLOCK #0 ---

	for slot4=1, 3, 1
	LOOP BLOCK #1
	GO OUT TO BLOCK #2

	--- BLOCK #1 49-60, warpins: 2 ---
	slot0.AddBtnListener(slot0, slot0["itemBtn" .. slot4 .. "_"], nil, function ()
		--- BLOCK #0 1-16, warpins: 1 ---
		manager.story:SetStoryChoice(manager.story.SetStoryChoice)
		slot1.playNext_(slot1.playNext_)
		SetActive(slot1.playNext_.choicesGo_, false)

		return 
		--- END OF BLOCK #0 ---



	end)
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #2 61-86, warpins: 1 ---
	slot0.AddBtnListener(slot0, slot0.skipBtn_, nil, function ()
		--- BLOCK #0 1-6, warpins: 1 ---
		slot0, slot1 = slot0:CheckCanSkipToEnd()

		--- END OF BLOCK #0 ---

		slot0 = if slot0 then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 7-11, warpins: 1 ---
		slot0:Skip()
		--- END OF BLOCK #1 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #3


		--- BLOCK #2 12-16, warpins: 1 ---
		slot0:JumpToMarker(slot1)

		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 17-17, warpins: 2 ---
		return 
		--- END OF BLOCK #3 ---



	end)
	slot0.AddBtnListener(slot0, slot0.narrativeSkipBtn_, nil, function ()
		--- BLOCK #0 1-5, warpins: 1 ---
		slot0.onStoryFinished_(true)

		return 
		--- END OF BLOCK #0 ---



	end)
	slot0.AddBtnListener(slot0, slot0.narrativeExitBtn_, nil, function ()
		--- BLOCK #0 1-5, warpins: 1 ---
		slot0.onStoryFinished_(true)

		return 
		--- END OF BLOCK #0 ---



	end)
	slot0.AddBtnListener(slot0, slot0.narrativeContinueBtn_, nil, function ()
		--- BLOCK #0 1-5, warpins: 1 ---
		slot0.onStoryFinished_(true)

		return 
		--- END OF BLOCK #0 ---



	end)

	return 
	--- END OF BLOCK #2 ---



end
slot0.OnClickBtnAll = function (slot0)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot0.state_ == "hiding" then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #1 4-20, warpins: 1 ---
	slot0.state_ = "waiting"
	slot0.isPlay_ = true

	SetActive(slot0.dialog_, true)
	SetActive(slot0.btns_, true)

	slot1 = SetActive
	slot2 = slot0.fswbg_
	--- END OF BLOCK #1 ---

	slot3 = if slot0.fullScreenWordFlag_ then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 21-21, warpins: 1 ---
	slot3 = true

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 22-25, warpins: 2 ---
	slot1(slot2, slot3)
	--- END OF BLOCK #3 ---

	if slot0.fullScreenWordFlag_ == true then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #15
	end


	--- BLOCK #4 26-30, warpins: 1 ---
	SetActive(slot0.dialog_, false)
	--- END OF BLOCK #4 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #15


	--- BLOCK #5 31-33, warpins: 1 ---
	--- END OF BLOCK #5 ---

	if slot0.state_ == "waiting" then
	JUMP TO BLOCK #6
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #6 34-37, warpins: 1 ---
	--- END OF BLOCK #6 ---

	slot1 = if not slot0.choicesGo_.activeSelf then
	JUMP TO BLOCK #7
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #7 38-41, warpins: 1 ---
	slot0.playNext_(1)
	--- END OF BLOCK #7 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #15


	--- BLOCK #8 42-45, warpins: 2 ---
	--- END OF BLOCK #8 ---

	slot1 = if slot0.dialogNext_.activeSelf then
	JUMP TO BLOCK #9
	else
	JUMP TO BLOCK #13
	end


	--- BLOCK #9 46-49, warpins: 1 ---
	--- END OF BLOCK #9 ---

	slot1 = if slot0.typewriterNext_.activeSelf then
	JUMP TO BLOCK #10
	else
	JUMP TO BLOCK #13
	end


	--- BLOCK #10 50-53, warpins: 1 ---
	--- END OF BLOCK #10 ---

	slot1 = if not slot0.choicesGo_.activeSelf then
	JUMP TO BLOCK #11
	else
	JUMP TO BLOCK #13
	end


	--- BLOCK #11 54-60, warpins: 1 ---
	slot0.JumpToEnd(slot0)
	--- END OF BLOCK #11 ---

	slot1 = if not slot0.choicesGo_.activeSelf then
	JUMP TO BLOCK #12
	else
	JUMP TO BLOCK #15
	end


	--- BLOCK #12 61-64, warpins: 1 ---
	slot0.playNext_(1)
	--- END OF BLOCK #12 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #15


	--- BLOCK #13 65-67, warpins: 3 ---
	--- END OF BLOCK #13 ---

	if slot0.state_ == "playing" then
	JUMP TO BLOCK #14
	else
	JUMP TO BLOCK #15
	end


	--- BLOCK #14 68-70, warpins: 1 ---
	slot0.JumpToEnd(slot0)

	--- END OF BLOCK #14 ---

	FLOW; TARGET BLOCK #15


	--- BLOCK #15 71-71, warpins: 7 ---
	return 
	--- END OF BLOCK #15 ---



end
slot0.JumpToEnd = function (slot0)
	--- BLOCK #0 1-9, warpins: 1 ---
	--- END OF BLOCK #0 ---

	for slot5=1, (slot0.duration_ - slot0.time_)/0.033 + 1, 1
	LOOP BLOCK #1
	GO OUT TO BLOCK #2

	--- BLOCK #1 10-14, warpins: 2 ---
	slot0.Update(slot0, 0.033)

	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #2 15-15, warpins: 1 ---
	return 
	--- END OF BLOCK #2 ---



end
slot0.JumpToMarker = function (slot0, slot1)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot0.curTalkId_ < slot1 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #1 4-4, warpins: 1 ---
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 5-11, warpins: 1 ---
	slot0.JumpToEnd(slot0)
	slot0.playNext_(1)
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #3 12-14, warpins: 1 ---
	--- END OF BLOCK #3 ---

	if slot1 == slot0.curTalkId_ then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #4 15-23, warpins: 1 ---
	--- END OF BLOCK #4 ---

	for slot6=1, (slot0.duration_ - slot0.time_)/0.033 + 1, 1
	LOOP BLOCK #5
	GO OUT TO BLOCK #8

	--- BLOCK #5 24-30, warpins: 2 ---
	slot0.Update(slot0, 0.033)

	--- END OF BLOCK #5 ---

	if slot0.marker ~= "" then
	JUMP TO BLOCK #6
	else
	JUMP TO BLOCK #7
	end


	--- BLOCK #6 31-31, warpins: 1 ---
	return 

	--- END OF BLOCK #6 ---

	FLOW; TARGET BLOCK #7


	--- BLOCK #7 32-32, warpins: 2 ---
	--- END OF BLOCK #7 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #4


	--- BLOCK #8 33-36, warpins: 2 ---
	slot0.Skip(slot0)

	return 
	--- END OF BLOCK #8 ---



end
slot0.Skip = function (slot0, slot1)
	--- BLOCK #0 1-2, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot1 = if not slot1 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 3-4, warpins: 1 ---
	slot1 = StoryOperDefine.PASS
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 5-14, warpins: 2 ---
	slot2 = slot0.curStory_.name
	slot0.isPlay_ = false
	slot0.auto_ = false

	--- END OF BLOCK #2 ---

	slot3 = if slot0.curStory_.desc then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #11
	end


	--- BLOCK #3 15-16, warpins: 1 ---
	--- END OF BLOCK #3 ---

	if slot3 ~= "" then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #11
	end


	--- BLOCK #4 17-19, warpins: 1 ---
	--- END OF BLOCK #4 ---

	slot4 = if slot0.skipView_ then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #6
	end


	--- BLOCK #5 20-25, warpins: 1 ---
	slot0.skipView_:Dispose()

	slot0.skipView_ = nil

	--- END OF BLOCK #5 ---

	FLOW; TARGET BLOCK #6


	--- BLOCK #6 26-29, warpins: 2 ---
	--- END OF BLOCK #6 ---

	for slot7, slot8 in pairs(slot0.CriAtomExPlaybacks_)

	LOOP BLOCK #7
	GO OUT TO BLOCK #10


	--- BLOCK #7 30-31, warpins: 1 ---
	--- END OF BLOCK #7 ---

	slot8 = if slot8 then
	JUMP TO BLOCK #8
	else
	JUMP TO BLOCK #9
	end


	--- BLOCK #8 32-34, warpins: 1 ---
	slot8.Stop(slot8)
	--- END OF BLOCK #8 ---

	FLOW; TARGET BLOCK #9


	--- BLOCK #9 35-36, warpins: 3 ---
	--- END OF BLOCK #9 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #6


	--- BLOCK #10 37-73, warpins: 1 ---
	manager.audio:ClearBGMFlag()

	slot0.skipView_ = StoryKipView.New(slot5)

	slot0.skipView_:SetContentTitle(slot2, slot3)
	slot0.skipView_:SetCallback(handler(slot0, function ()
		--- BLOCK #0 1-11, warpins: 1 ---
		slot1 = nil

		--- END OF BLOCK #0 ---

		slot2 = if PlayerData:GetStoryList()

		[slot0.curStory_.id] then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 12-13, warpins: 1 ---
		slot1 = 0
		--- END OF BLOCK #1 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #3


		--- BLOCK #2 14-14, warpins: 1 ---
		slot1 = 1

		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 15-37, warpins: 2 ---
		SDKTools.SendMessageToSDK("story_oper", {
			oper = slot1,
			is_first = slot1,
			story_id = string.format(slot0.curStory_.id)
		})
		--- END OF BLOCK #3 ---

		slot2 = if BirthdayCfg.get_id_list_by_story_id[slot0.curStory_.id] then
		JUMP TO BLOCK #4
		else
		JUMP TO BLOCK #6
		end


		--- BLOCK #4 38-39, warpins: 1 ---
		--- END OF BLOCK #4 ---

		if slot1 == 1 then
		JUMP TO BLOCK #5
		else
		JUMP TO BLOCK #6
		end


		--- BLOCK #5 40-44, warpins: 1 ---
		SDKTools.SendMessageToSDK("birthday_viewed", {
			story_skip = 1
		})
		--- END OF BLOCK #5 ---

		FLOW; TARGET BLOCK #6


		--- BLOCK #6 45-49, warpins: 3 ---
		slot0.onStoryFinished_(true)

		return 
		--- END OF BLOCK #6 ---



	end))

	--- END OF BLOCK #10 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #18


	--- BLOCK #11 74-83, warpins: 2 ---
	slot5 = nil

	--- END OF BLOCK #11 ---

	slot6 = if PlayerData:GetStoryList()

	[slot0.curStory_.id] then
	JUMP TO BLOCK #12
	else
	JUMP TO BLOCK #13
	end


	--- BLOCK #12 84-85, warpins: 1 ---
	slot5 = 0
	--- END OF BLOCK #12 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #14


	--- BLOCK #13 86-86, warpins: 1 ---
	slot5 = 1

	--- END OF BLOCK #13 ---

	FLOW; TARGET BLOCK #14


	--- BLOCK #14 87-106, warpins: 2 ---
	SDKTools.SendMessageToSDK("story_oper", {
		oper = slot1,
		is_first = slot5,
		story_id = string.format(slot0.curStory_.id)
	})
	--- END OF BLOCK #14 ---

	slot6 = if BirthdayCfg.get_id_list_by_story_id[slot0.curStory_.id] then
	JUMP TO BLOCK #15
	else
	JUMP TO BLOCK #17
	end


	--- BLOCK #15 107-108, warpins: 1 ---
	--- END OF BLOCK #15 ---

	if slot5 == 1 then
	JUMP TO BLOCK #16
	else
	JUMP TO BLOCK #17
	end


	--- BLOCK #16 109-113, warpins: 1 ---
	SDKTools.SendMessageToSDK("birthday_viewed", {
		story_skip = 1
	})
	--- END OF BLOCK #16 ---

	FLOW; TARGET BLOCK #17


	--- BLOCK #17 114-116, warpins: 3 ---
	slot0.onStoryFinished_(true)
	--- END OF BLOCK #17 ---

	FLOW; TARGET BLOCK #18


	--- BLOCK #18 117-124, warpins: 2 ---
	slot0.AddBtnListener(slot0, slot0.narrativeExitBtn_, nil, function ()
		--- BLOCK #0 1-5, warpins: 1 ---
		slot0.onStoryFinished_(true)

		return 
		--- END OF BLOCK #0 ---



	end)

	return 
	--- END OF BLOCK #18 ---



end
slot0.SetGaussion = function (slot0, slot1)
	--- BLOCK #0 1-15, warpins: 1 ---
	slot0.SetGaussionBg(slot0, slot1)
	manager.ui:SetUISeparateRender(slot1)
	SetActive(slot0.gaussionBgGo_, slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.ShowNextGo = function (slot0, slot1)
	--- BLOCK #0 1-9, warpins: 1 ---
	SetActive(slot0.dialogNext_, slot1)
	SetActive(slot0.typewriterNext_, slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.Update = function (slot0, slot1)
	--- BLOCK #0 1-3, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot2 = if not slot0.isPlay_ then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 4-4, warpins: 1 ---
	return 

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 5-7, warpins: 2 ---
	--- END OF BLOCK #2 ---

	if slot0.state_ ~= "pause" then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 8-13, warpins: 1 ---
	slot0.time_ = slot0.time_ + slot1
	slot0.frameCnt_ = slot0.frameCnt_ + 1

	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 14-16, warpins: 2 ---
	--- END OF BLOCK #4 ---

	slot2 = if slot0.onSingleLineUpdate_ then
	JUMP TO BLOCK #5
	else
	JUMP TO BLOCK #6
	end


	--- BLOCK #5 17-19, warpins: 1 ---
	slot0.onSingleLineUpdate_(slot1)
	--- END OF BLOCK #5 ---

	FLOW; TARGET BLOCK #6


	--- BLOCK #6 20-23, warpins: 2 ---
	--- END OF BLOCK #6 ---

	if slot0.duration_ < slot0.time_ then
	JUMP TO BLOCK #7
	else
	JUMP TO BLOCK #11
	end


	--- BLOCK #7 24-26, warpins: 1 ---
	--- END OF BLOCK #7 ---

	slot2 = if slot0.onSingleLineFinish_ then
	JUMP TO BLOCK #8
	else
	JUMP TO BLOCK #11
	end


	--- BLOCK #8 27-32, warpins: 1 ---
	slot0.onSingleLineFinish_()

	--- END OF BLOCK #8 ---

	if slot0.duration_ < 2 then
	JUMP TO BLOCK #9
	else
	JUMP TO BLOCK #10
	end


	--- BLOCK #9 33-35, warpins: 1 ---
	slot0.auto_time = slot0.duration_ - 2
	--- END OF BLOCK #9 ---

	FLOW; TARGET BLOCK #10


	--- BLOCK #10 36-38, warpins: 2 ---
	slot0.auto_time = slot0.auto_time + 1

	--- END OF BLOCK #10 ---

	FLOW; TARGET BLOCK #11


	--- BLOCK #11 39-41, warpins: 3 ---
	--- END OF BLOCK #11 ---

	if slot0.state_ == "waiting" then
	JUMP TO BLOCK #12
	else
	JUMP TO BLOCK #18
	end


	--- BLOCK #12 42-44, warpins: 1 ---
	--- END OF BLOCK #12 ---

	slot2 = if slot0.playNext_ then
	JUMP TO BLOCK #13
	else
	JUMP TO BLOCK #18
	end


	--- BLOCK #13 45-47, warpins: 1 ---
	--- END OF BLOCK #13 ---

	slot2 = if slot0.auto_ then
	JUMP TO BLOCK #14
	else
	JUMP TO BLOCK #18
	end


	--- BLOCK #14 48-51, warpins: 1 ---
	--- END OF BLOCK #14 ---

	if slot0.auto_time <= 0 then
	JUMP TO BLOCK #15
	else
	JUMP TO BLOCK #17
	end


	--- BLOCK #15 52-55, warpins: 1 ---
	--- END OF BLOCK #15 ---

	slot2 = if not slot0.choicesGo_.activeSelf then
	JUMP TO BLOCK #16
	else
	JUMP TO BLOCK #17
	end


	--- BLOCK #16 56-61, warpins: 1 ---
	slot0.playNext_(1)

	slot0.auto_time = 0
	--- END OF BLOCK #16 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #18


	--- BLOCK #17 62-64, warpins: 2 ---
	slot0.auto_time = slot0.auto_time - slot1

	--- END OF BLOCK #17 ---

	FLOW; TARGET BLOCK #18


	--- BLOCK #18 65-65, warpins: 5 ---
	return 
	--- END OF BLOCK #18 ---



end
slot0.FormatText = function (slot0, slot1)
	--- BLOCK #0 1-17, warpins: 1 ---
	return slot0.ReplaceSpace(slot0, string.gsub(slot1, "#{(%w+)}#", function (slot0)
		--- BLOCK #0 1-5, warpins: 1 ---
		--- END OF BLOCK #0 ---

		slot1 = if slot0.keyword[slot0] then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 6-7, warpins: 1 ---
		return slot1
		--- END OF BLOCK #1 ---

		UNCONDITIONAL JUMP; TARGET BLOCK #3


		--- BLOCK #2 8-8, warpins: 1 ---
		return slot0
		--- END OF BLOCK #2 ---

		FLOW; TARGET BLOCK #3


		--- BLOCK #3 9-9, warpins: 2 ---
		return 
		--- END OF BLOCK #3 ---



	end))
	--- END OF BLOCK #0 ---



end
slot0.ReplaceSpace = function (slot0, slot1)
	--- BLOCK #0 1-1, warpins: 1 ---
	return slot1
	--- END OF BLOCK #0 ---



end
slot0.RecordName = function (slot0, slot1)
	--- BLOCK #0 1-10, warpins: 1 ---
	slot2 = "<size=32><color=#2ea9f6>【" .. slot1 .. "】</color></size>\n"

	--- END OF BLOCK #0 ---

	if SettingData:GetCurrentLanguage()

	 == "kr" then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 11-14, warpins: 1 ---
	slot2 = "<size=32><color=#2ea9f6>[" .. slot1 .. "]</color></size>\n"

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 15-19, warpins: 2 ---
	slot0.RecordHistory(slot0, slot2)

	return 
	--- END OF BLOCK #2 ---



end
slot0.RecordContent = function (slot0, slot1)
	--- BLOCK #0 1-8, warpins: 1 ---
	slot0.RecordHistory(slot0, slot1 .. "\n\n")

	return 
	--- END OF BLOCK #0 ---



end
slot0.RecordHistory = function (slot0, slot1)
	--- BLOCK #0 1-8, warpins: 1 ---
	slot0.historyTxt_.text = slot2 .. slot1

	return 
	--- END OF BLOCK #0 ---



end
slot0.GetFullAwbName = function (slot0, slot1)
	--- BLOCK #0 1-2, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot1 ~= "" then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 3-10, warpins: 1 ---
	slot1 = string.format("%s.awb", tostring(slot1))

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 11-11, warpins: 2 ---
	return slot1
	--- END OF BLOCK #2 ---



end
slot0.AudioAction = function (slot0, slot1, slot2, slot3, slot4, slot5)
	--- BLOCK #0 1-2, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot1 == "play" then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #7
	end


	--- BLOCK #1 3-4, warpins: 1 ---
	--- END OF BLOCK #1 ---

	if slot2 == "voice" then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 5-18, warpins: 1 ---
	slot0.CriAtomExPlaybacks_[slot4] = manager.audio:PlayVoice(slot3, slot4, slot0.GetFullAwbName(slot0, slot5))
	--- END OF BLOCK #2 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #7


	--- BLOCK #3 19-20, warpins: 1 ---
	--- END OF BLOCK #3 ---

	if slot2 == "music" then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #4 21-34, warpins: 1 ---
	slot0.CriAtomExPlaybacks_[slot4] = manager.audio:PlayBGM(slot3, slot4, slot0.GetFullAwbName(slot0, slot5))
	--- END OF BLOCK #4 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #7


	--- BLOCK #5 35-36, warpins: 1 ---
	--- END OF BLOCK #5 ---

	if slot2 == "effect" then
	JUMP TO BLOCK #6
	else
	JUMP TO BLOCK #7
	end


	--- BLOCK #6 37-49, warpins: 1 ---
	slot0.CriAtomExPlaybacks_[slot4] = manager.audio:PlayEffect(slot3, slot4, slot0.GetFullAwbName(slot0, slot5))

	--- END OF BLOCK #6 ---

	FLOW; TARGET BLOCK #7


	--- BLOCK #7 50-53, warpins: 5 ---
	--- END OF BLOCK #7 ---

	slot6 = if slot0.CriAtomExPlaybacks_[slot4] then
	JUMP TO BLOCK #8
	else
	JUMP TO BLOCK #16
	end


	--- BLOCK #8 54-55, warpins: 1 ---
	--- END OF BLOCK #8 ---

	if slot1 == "pause" then
	JUMP TO BLOCK #9
	else
	JUMP TO BLOCK #10
	end


	--- BLOCK #9 56-59, warpins: 1 ---
	slot6.Pause(slot6)
	--- END OF BLOCK #9 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #16


	--- BLOCK #10 60-61, warpins: 1 ---
	--- END OF BLOCK #10 ---

	if slot1 == "resume" then
	JUMP TO BLOCK #11
	else
	JUMP TO BLOCK #12
	end


	--- BLOCK #11 62-68, warpins: 1 ---
	slot6.Resume(slot6, CriAtomEx.ResumeMode.AllPlayback)
	--- END OF BLOCK #11 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #16


	--- BLOCK #12 69-70, warpins: 1 ---
	--- END OF BLOCK #12 ---

	if slot1 == "stop" then
	JUMP TO BLOCK #13
	else
	JUMP TO BLOCK #14
	end


	--- BLOCK #13 71-74, warpins: 1 ---
	slot6.Stop(slot6)
	--- END OF BLOCK #13 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #16


	--- BLOCK #14 75-76, warpins: 1 ---
	--- END OF BLOCK #14 ---

	if slot1 == "forcestop" then
	JUMP TO BLOCK #15
	else
	JUMP TO BLOCK #16
	end


	--- BLOCK #15 77-80, warpins: 1 ---
	slot6.Stop(slot6, true)

	--- END OF BLOCK #15 ---

	FLOW; TARGET BLOCK #16


	--- BLOCK #16 81-81, warpins: 6 ---
	return 
	--- END OF BLOCK #16 ---



end
slot0.ShowWeapon = function (slot0, slot1, slot2)
	--- BLOCK #0 1-6, warpins: 1 ---
	LuaForUtil.ShowWeapon(slot1, slot2)

	return 
	--- END OF BLOCK #0 ---



end
slot0.CheckSpriteTmpPos = function (slot0, slot1, slot2)
	--- BLOCK #0 1-6, warpins: 1 ---
	slot0.spriteActors_[slot1] = slot2

	--- END OF BLOCK #0 ---

	for slot6, slot7 in pairs(slot0.spriteActors_)

	LOOP BLOCK #1
	GO OUT TO BLOCK #6


	--- BLOCK #1 7-8, warpins: 1 ---
	--- END OF BLOCK #1 ---

	if slot6 ~= slot1 then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #2 9-10, warpins: 1 ---
	--- END OF BLOCK #2 ---

	if slot7 == slot2 then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #3 11-16, warpins: 1 ---
	--- END OF BLOCK #3 ---

	slot8 = if not isNil(slot0.actors_[slot6])
	 then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #4 17-22, warpins: 1 ---
	slot0.actors_[slot6]:SetActive(false)
	--- END OF BLOCK #4 ---

	FLOW; TARGET BLOCK #5


	--- BLOCK #5 23-24, warpins: 5 ---
	--- END OF BLOCK #5 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #0


	--- BLOCK #6 25-30, warpins: 1 ---
	--- END OF BLOCK #6 ---

	slot3 = if not isNil(slot0.actors_[slot1])
	 then
	JUMP TO BLOCK #7
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #7 31-36, warpins: 1 ---
	slot0.actors_[slot1]:SetActive(true)

	--- END OF BLOCK #7 ---

	FLOW; TARGET BLOCK #8


	--- BLOCK #8 37-37, warpins: 2 ---
	return 
	--- END OF BLOCK #8 ---



end
slot0.PlayTimeline = function (slot0, slot1, slot2)
	--- BLOCK #0 1-4, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot0.actors_[slot1] == nil then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #1 5-33, warpins: 1 ---
	slot3 = Object.Instantiate(Asset.Load("Char/" .. slot1), slot0.stage_.transform)
	slot3.name = slot1
	slot3.transform.localPosition = Vector3.New(0, 100, 0)
	slot0.actors_[slot1] = slot3

	--- END OF BLOCK #1 ---

	slot4 = if slot3.transform:Find("Directional Light")
	 then
	JUMP TO BLOCK #2
	else
	JUMP TO BLOCK #3
	end


	--- BLOCK #2 34-37, warpins: 1 ---
	SetActive(slot4.gameObject, false)

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 38-54, warpins: 2 ---
	slot3.GetComponentInChildren(slot3, typeof(CharacterEffect)).enabled = true

	--- END OF BLOCK #3 ---

	slot6 = if GameObjectTools.GetOrAddComponent(slot3, typeof(DynamicBoneHelper))
	 then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #4 55-58, warpins: 1 ---
	slot6.EnableDynamicBone(slot6, false)
	--- END OF BLOCK #4 ---

	FLOW; TARGET BLOCK #5


	--- BLOCK #5 59-78, warpins: 2 ---
	slot0.ShowWeapon(slot0, slot5.transform, false)

	slot0.var_[slot1 .. "Animator"] = slot5.gameObject:GetComponent(typeof(UnityEngine.Animator))
	--- END OF BLOCK #5 ---

	slot4 = if slot4 then
	JUMP TO BLOCK #6
	else
	JUMP TO BLOCK #7
	end


	--- BLOCK #6 78-78, warpins: 1 ---
	slot4 = slot4
	--- END OF BLOCK #6 ---

	FLOW; TARGET BLOCK #7


	--- BLOCK #7 79-99, warpins: 2 ---
	slot0.var_[slot1 .. "Animator"].applyRootMotion = true
	slot0.var_[slot1 .. "LipSync"] = slot5.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))

	--- END OF BLOCK #7 ---

	FLOW; TARGET BLOCK #8


	--- BLOCK #8 100-132, warpins: 2 ---
	Asset.InstantiateWithoutCache(slot2).transform:SetParent(slot0.actors_[slot1].transform)

	slot6 = slot0.var_[slot1 .. "Animator"]
	slot7 = slot0.var_[slot1 .. "LipSync"]

	--- END OF BLOCK #8 ---

	slot5 = if Asset.InstantiateWithoutCache(slot2).transform:Find("Timeline").gameObject.GetComponent(slot4, "PlayableDirector")
	 then
	JUMP TO BLOCK #9
	else
	JUMP TO BLOCK #23
	end


	--- BLOCK #9 133-138, warpins: 1 ---
	--- END OF BLOCK #9 ---

	for slot13=0, slot5.playableAsset.outputTrackCount - 1, 1
	LOOP BLOCK #10
	GO OUT TO BLOCK #22

	--- BLOCK #10 139-145, warpins: 2 ---
	--- END OF BLOCK #10 ---

	if slot8.GetOutputTrack(slot8, slot13)
	.name ~= "Animator" then
	JUMP TO BLOCK #11
	else
	JUMP TO BLOCK #12
	end


	--- BLOCK #11 146-147, warpins: 1 ---
	--- END OF BLOCK #11 ---

	if slot15 == "Animator Track" then
	JUMP TO BLOCK #12
	else
	JUMP TO BLOCK #16
	end


	--- BLOCK #12 148-149, warpins: 2 ---
	--- END OF BLOCK #12 ---

	slot6 = if slot6 then
	JUMP TO BLOCK #13
	else
	JUMP TO BLOCK #16
	end


	--- BLOCK #13 150-161, warpins: 1 ---
	slot5.SetGenericBinding(slot5, slot14, slot6)
	--- END OF BLOCK #13 ---

	slot16 = if slot0.var_[slot1 .. "timelineAnimator"] then
	JUMP TO BLOCK #14
	else
	JUMP TO BLOCK #15
	end


	--- BLOCK #14 162-169, warpins: 1 ---
	Object.Destroy(slot0.var_[slot1 .. "timelineAnimator"])

	--- END OF BLOCK #14 ---

	FLOW; TARGET BLOCK #15


	--- BLOCK #15 170-175, warpins: 2 ---
	slot0.var_[slot1 .. "timelineAnimator"] = slot4

	--- END OF BLOCK #15 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #21


	--- BLOCK #16 176-177, warpins: 2 ---
	--- END OF BLOCK #16 ---

	if slot15 == "LipSync" then
	JUMP TO BLOCK #17
	else
	JUMP TO BLOCK #19
	end


	--- BLOCK #17 178-179, warpins: 1 ---
	--- END OF BLOCK #17 ---

	slot7 = if slot7 then
	JUMP TO BLOCK #18
	else
	JUMP TO BLOCK #19
	end


	--- BLOCK #18 180-185, warpins: 1 ---
	slot5.SetGenericBinding(slot5, slot14, slot7)
	--- END OF BLOCK #18 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #21


	--- BLOCK #19 186-187, warpins: 2 ---
	--- END OF BLOCK #19 ---

	if slot15 == "Story Timeline Enable Render Track" then
	JUMP TO BLOCK #20
	else
	JUMP TO BLOCK #21
	end


	--- BLOCK #20 188-192, warpins: 1 ---
	slot5.SetGenericBinding(slot5, slot14, slot3)

	--- END OF BLOCK #20 ---

	FLOW; TARGET BLOCK #21


	--- BLOCK #21 193-193, warpins: 4 ---
	--- END OF BLOCK #21 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #9


	--- BLOCK #22 194-207, warpins: 1 ---
	slot5.time = 0

	slot5.Play(slot5)

	slot5.stopped = slot5.stopped + function (slot0)
		--- BLOCK #0 1-8, warpins: 1 ---
		Object.Destroy(slot0.transform.parent.gameObject, 0.1)

		return 
		--- END OF BLOCK #0 ---



	end

	table.insert(slot0.timelineDirector, slot5)

	--- END OF BLOCK #22 ---

	FLOW; TARGET BLOCK #23


	--- BLOCK #23 208-208, warpins: 2 ---
	return 
	--- END OF BLOCK #23 ---



end
slot0.Dispose = function (slot0)
	--- BLOCK #0 1-5, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot1 = if not isNil(slot0.sceneSettingEffect_)

	 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 6-8, warpins: 1 ---
	slot0.sceneSettingEffect_.enabled = true

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 9-12, warpins: 2 ---
	--- END OF BLOCK #2 ---

	for slot4, slot5 in pairs(slot0.timelineDirector)

	LOOP BLOCK #3
	GO OUT TO BLOCK #6


	--- BLOCK #3 13-17, warpins: 1 ---
	--- END OF BLOCK #3 ---

	slot6 = if not isNil(slot5)
	 then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #4 18-20, warpins: 1 ---
	slot5.Stop(slot5)

	--- END OF BLOCK #4 ---

	FLOW; TARGET BLOCK #5


	--- BLOCK #5 21-22, warpins: 3 ---
	--- END OF BLOCK #5 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #2


	--- BLOCK #6 23-27, warpins: 1 ---
	slot0.timelineDirector = {}

	--- END OF BLOCK #6 ---

	slot1 = if slot0.gameObject_ then
	JUMP TO BLOCK #7
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #7 28-33, warpins: 1 ---
	Object.Destroy(slot0.gameObject_)

	slot0.gameObject_ = nil

	--- END OF BLOCK #7 ---

	FLOW; TARGET BLOCK #8


	--- BLOCK #8 34-37, warpins: 2 ---
	--- END OF BLOCK #8 ---

	for slot4, slot5 in pairs(slot0.bgs_)

	LOOP BLOCK #9
	GO OUT TO BLOCK #12


	--- BLOCK #9 38-39, warpins: 1 ---
	--- END OF BLOCK #9 ---

	slot5 = if slot5 then
	JUMP TO BLOCK #10
	else
	JUMP TO BLOCK #11
	end


	--- BLOCK #10 40-43, warpins: 1 ---
	Object.Destroy(slot5)
	--- END OF BLOCK #10 ---

	FLOW; TARGET BLOCK #11


	--- BLOCK #11 44-45, warpins: 3 ---
	--- END OF BLOCK #11 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #8


	--- BLOCK #12 46-49, warpins: 1 ---
	--- END OF BLOCK #12 ---

	for slot4, slot5 in pairs(slot0.actors_)

	LOOP BLOCK #13
	GO OUT TO BLOCK #16


	--- BLOCK #13 50-51, warpins: 1 ---
	--- END OF BLOCK #13 ---

	slot5 = if slot5 then
	JUMP TO BLOCK #14
	else
	JUMP TO BLOCK #15
	end


	--- BLOCK #14 52-55, warpins: 1 ---
	Object.Destroy(slot5)
	--- END OF BLOCK #14 ---

	FLOW; TARGET BLOCK #15


	--- BLOCK #15 56-57, warpins: 3 ---
	--- END OF BLOCK #15 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #12


	--- BLOCK #16 58-60, warpins: 1 ---
	--- END OF BLOCK #16 ---

	slot1 = if slot0.stage_ then
	JUMP TO BLOCK #17
	else
	JUMP TO BLOCK #18
	end


	--- BLOCK #17 61-67, warpins: 1 ---
	Object.Destroy(slot0.stage_, 1)

	slot0.stage_ = nil

	--- END OF BLOCK #17 ---

	FLOW; TARGET BLOCK #18


	--- BLOCK #18 68-71, warpins: 2 ---
	--- END OF BLOCK #18 ---

	for slot4, slot5 in pairs(slot0.CriAtomExPlaybacks_)

	LOOP BLOCK #19
	GO OUT TO BLOCK #22


	--- BLOCK #19 72-73, warpins: 1 ---
	--- END OF BLOCK #19 ---

	slot5 = if slot5 then
	JUMP TO BLOCK #20
	else
	JUMP TO BLOCK #21
	end


	--- BLOCK #20 74-76, warpins: 1 ---
	slot5.Stop(slot5)
	--- END OF BLOCK #20 ---

	FLOW; TARGET BLOCK #21


	--- BLOCK #21 77-78, warpins: 3 ---
	--- END OF BLOCK #21 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #18


	--- BLOCK #22 79-87, warpins: 1 ---
	manager.audio:ClearBGMFlag()
	--- END OF BLOCK #22 ---

	for slot4, slot5 in pairs(slot0.var_)

	LOOP BLOCK #23
	GO OUT TO BLOCK #28


	--- BLOCK #23 88-89, warpins: 1 ---
	--- END OF BLOCK #23 ---

	slot5 = if slot5 then
	JUMP TO BLOCK #24
	else
	JUMP TO BLOCK #27
	end


	--- BLOCK #24 90-94, warpins: 1 ---
	--- END OF BLOCK #24 ---

	if type(slot5)
	 == "userdata" then
	JUMP TO BLOCK #25
	else
	JUMP TO BLOCK #27
	end


	--- BLOCK #25 95-101, warpins: 1 ---
	--- END OF BLOCK #25 ---

	slot6 = if string.find(slot4, "effect")
	 then
	JUMP TO BLOCK #26
	else
	JUMP TO BLOCK #27
	end


	--- BLOCK #26 102-105, warpins: 1 ---
	Object.Destroy(slot5)
	--- END OF BLOCK #26 ---

	FLOW; TARGET BLOCK #27


	--- BLOCK #27 106-107, warpins: 5 ---
	--- END OF BLOCK #27 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #22


	--- BLOCK #28 108-110, warpins: 1 ---
	--- END OF BLOCK #28 ---

	slot1 = if slot0.skipView_ then
	JUMP TO BLOCK #29
	else
	JUMP TO BLOCK #30
	end


	--- BLOCK #29 111-116, warpins: 1 ---
	slot0.skipView_:Dispose()

	slot0.skipView_ = nil
	--- END OF BLOCK #29 ---

	FLOW; TARGET BLOCK #30


	--- BLOCK #30 117-160, warpins: 2 ---
	slot0.CriAtomExPlaybacks_ = {}
	slot0.isPlay_ = false
	slot0.auto_ = false
	slot0.time_ = 0
	slot0.duration_ = 0
	slot0.state_ = ""
	slot0.curStory_ = nil
	slot0.onSingleLineFinish_ = nil
	slot0.onSingleLineUpdate_ = nil
	slot0.onStoryFinished_ = nil
	slot0.playNext_ = nil
	slot0.bgs_ = {}
	slot0.actors_ = {}
	slot0.var_ = {}
	slot0.spriteActors_ = {}

	slot0.super.Dispose(slot0)
	slot0.AudioAction(slot0, "play", "voice", "story_v_empty", "empty", "")

	return 
	--- END OF BLOCK #30 ---



end
slot0.HideSkipBtn = function (slot0, slot1)
	--- BLOCK #0 1-6, warpins: 1 ---
	SetActive(slot0.skipBtn_.gameObject, not slot1)

	return 
	--- END OF BLOCK #0 ---



end
slot0.Play = function (slot0, slot1)
	--- BLOCK #0 1-16, warpins: 1 ---
	slot0.var_ = {}

	function _play()
		--- BLOCK #0 1-35, warpins: 1 ---
		slot0.curStory_ = StoryCfg[]
		slot0.curStoryInstance_ = StoryCfg

		StoryCfg["Play" .. slot0]("Play" .. slot0, slot0)

		slot0.isPlay_ = true

		manager.story:ResetStoryChoice()
		print("开始播放 " .. print .. ", " .. slot0.curStory_.start)

		return 
		--- END OF BLOCK #0 ---



	end

	slot0.CheckNeedDownloadAssets(slot0, _G["Story" .. slot1], _play)

	return 
	--- END OF BLOCK #0 ---



end
slot0.CheckNeedDownloadAssets = function (slot0, slot1, slot2)
	--- BLOCK #0 1-6, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot3 = if not AssetDownloadManager.CheckResourcesNeedDownload(slot1.assets)

	 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 7-10, warpins: 1 ---
	slot3 = AssetDownloadManager.CheckVoiceNeedDownload(slot1.voices)

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 11-12, warpins: 2 ---
	--- END OF BLOCK #2 ---

	slot3 = if slot3 then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 13-39, warpins: 1 ---
	SetForceShowQuanquan(true)
	AssetDownloadManager.Create()
	AssetDownloadManager.Instance:AddResourceToDownloadQueue(slot1.assets)
	AssetDownloadManager.Instance:AddVoiceToDownloadQueue(slot1.voices)
	AssetDownloadManager.Instance:Run(nil, function ()
		--- BLOCK #0 1-9, warpins: 1 ---
		AssetDownloadManager.Destroy()
		AssetDownloadManager.Destroy()
		SetForceShowQuanquan(false)

		return 
		--- END OF BLOCK #0 ---



	end, function ()
		--- BLOCK #0 1-11, warpins: 1 ---
		AssetDownloadManager.Destroy()
		SetForceShowQuanquan(false)
		SetForceShowQuanquan.onStoryFinished_(true)

		return 
		--- END OF BLOCK #0 ---



	end)
	--- END OF BLOCK #3 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #5


	--- BLOCK #4 40-41, warpins: 1 ---
	slot2()

	--- END OF BLOCK #4 ---

	FLOW; TARGET BLOCK #5


	--- BLOCK #5 42-43, warpins: 2 ---
	return 
	--- END OF BLOCK #5 ---



end
slot0.RecordAudio = function (slot0, slot1, slot2)
	--- BLOCK #0 1-3, warpins: 1 ---
	slot0.CriAtomExPlaybacks_[slot1] = slot2

	return 
	--- END OF BLOCK #0 ---



end
slot0.CheckCanSkipToEnd = function (slot0)
	--- BLOCK #0 1-4, warpins: 1 ---
	--- END OF BLOCK #0 ---

	slot1 = if slot0.curStoryInstance_.skipMarkers then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #1 5-10, warpins: 1 ---
	--- END OF BLOCK #1 ---

	for slot4=1, #slot0.curStoryInstance_.skipMarkers, 1
	LOOP BLOCK #2
	GO OUT TO BLOCK #5

	--- BLOCK #2 11-16, warpins: 2 ---
	--- END OF BLOCK #2 ---

	if slot0.curTalkId_ < slot0.curStoryInstance_.skipMarkers[slot4] then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 17-21, warpins: 1 ---
	return false, slot0.curStoryInstance_.skipMarkers[slot4]
	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 22-22, warpins: 2 ---
	--- END OF BLOCK #4 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #1


	--- BLOCK #5 23-25, warpins: 2 ---
	return true, nil
	--- END OF BLOCK #5 ---



end

return slot0
--- END OF BLOCK #0 ---



