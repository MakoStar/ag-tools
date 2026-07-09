--- BLOCK #0 1-133, warpins: 1 ---
return {
	Play900102003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102003
		slot1.duration_ = 1.033399999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102004(slot0.Play900102004)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.Volume == nil then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 7-38, warpins: 1 ---
			slot2 = Object.Instantiate(slot0.paintGo_)
			slot2.GetComponent(slot2, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot1)
			slot2.name = slot1
			slot2.transform.parent = slot0.stage_.transform
			slot2.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot1] = slot2
			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 39-43, warpins: 2 ---
			--- END OF BLOCK #2 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #3 44-48, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #4 49-84, warpins: 1 ---
			slot0.bgs_.Volume.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.Volume.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.Volume:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #5 85-87, warpins: 1 ---
			--- END OF BLOCK #5 ---

			slot7 = if slot6.sprite then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #6 88-118, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if (slot5.transform.localPosition - slot3.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot6.sprite.bounds.size.y < (slot5.transform.localPosition - slot3.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot6.sprite.bounds.size.x then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 119-120, warpins: 1 ---
			--- END OF BLOCK #7 ---

			slot16 = if not slot14 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 121-121, warpins: 2 ---
			slot16 = slot15
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 122-129, warpins: 2 ---
			slot5.transform.localScale = Vector3.New(slot16, slot16, 0)

			--- END OF BLOCK #9 ---

			FLOW; TARGET BLOCK #10


			--- BLOCK #10 130-134, warpins: 3 ---
			--- END OF BLOCK #10 ---

			for slot10, slot11 in pairs(slot0.bgs_)


			LOOP BLOCK #11
			GO OUT TO BLOCK #14


			--- BLOCK #11 135-136, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot10 ~= "Volume" then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 137-144, warpins: 1 ---
			slot11.transform.localPosition = Vector3.New(0, 100, 0)

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 145-146, warpins: 3 ---
			--- END OF BLOCK #13 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #10


			--- BLOCK #14 147-160, warpins: 3 ---
			ComponentBinder.GetInstance():BindCfgUI(slot1, slot0.narrativeGo_)

			--- END OF BLOCK #14 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 161-165, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 166-213, warpins: 1 ---
			slot0.auto_ = true

			SetActive(slot0.btns_, false)
			SetActive(slot0.narrativeGo_, true)

			slot1.narr_chapter_text.text = slot0:FormatText(StoryWordCfg[900102001].content)
			slot1.narr_time_text.text = slot0:FormatText(StoryWordCfg[900102002].content)
			slot0.narrativeListGo_.movementType = ScrollRect.MovementType.Clamped

			SetActive(slot0.narrativeContinueBtn_.gameObject, false)

			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 214-218, warpins: 3 ---
			slot4 = 0.0334
			--- END OF BLOCK #17 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 219-223, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 224-229, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if 0.001 <= slot0.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 230-233, warpins: 1 ---
			slot0.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 234-238, warpins: 4 ---
			--- END OF BLOCK #21 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 239-244, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #23 245-258, warpins: 3 ---
			ComponentBinder.GetInstance():BindCfgUI(slot1, slot0.narrativeGo_)

			--- END OF BLOCK #23 ---

			if 0.0334 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 259-263, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 264-325, warpins: 1 ---
			slot6 = Object.Instantiate(slot0.narrativeItemGo_)
			slot7 = slot6.GetComponent(slot6, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot1, slot6)

			slot1.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1033_split_1")
			slot1.narr_item_content.text = slot0:FormatText(StoryWordCfg[900102003].content)

			slot6.transform:SetParent(slot0.narrativeItemGo_.transform.parent)

			slot6.transform.localPosition = Vector3(0, 0, 0)
			slot6.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot6, true)

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 326-330, warpins: 3 ---
			slot6 = 1
			--- END OF BLOCK #26 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 331-335, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 336-341, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 0.001 <= slot0.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 342-345, warpins: 1 ---
			slot0.narrativeListGo_.verticalNormalizedPosition = 0
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 346-350, warpins: 4 ---
			--- END OF BLOCK #30 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 351-356, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #32 357-362, warpins: 3 ---
			slot8 = 1

			--- END OF BLOCK #32 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 363-367, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 368-378, warpins: 1 ---
			slot0:AudioAction("play", "music", "ui_battle", "ui_battle_stopbgm", "")

			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 379-379, warpins: 3 ---
			return 
			--- END OF BLOCK #35 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102004 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102004
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102005(slot0.Play900102005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1038_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102004].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0
			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-118, warpins: 3 ---
			slot4 = 1

			--- END OF BLOCK #9 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 119-123, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot1.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 124-134, warpins: 1 ---
			slot1:AudioAction("play", "music", "bgm_activity_1_3_story_outdoor", "bgm_activity_1_3_story_outdoor", "bgm_activity_1_3_story_outdoor.awb")

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 135-135, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102005 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102005
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102006(slot0.Play900102006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1033_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102005].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102006 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102006
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102007(slot0.Play900102007)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10022_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102006].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102007 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102007
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102008(slot0.Play900102008)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1038_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102007].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102008 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102008
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102009(slot0.Play900102009)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1019_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102008].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102009 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102009
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102010(slot0.Play900102010)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10022_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102009].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102010 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102010
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102011(slot0.Play900102011)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10022_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102010].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102011 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102011
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102012(slot0.Play900102012)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10022_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102011].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102012 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102012
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102013(slot0.Play900102013)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1019_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102012].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102013 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102013
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102014(slot0.Play900102014)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10022_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102013].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102014 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102014
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102015(slot0.Play900102015)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1033_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102014].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102015 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102015
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102016(slot0.Play900102016)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1033_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102015].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102016 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102016
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102017(slot0.Play900102017)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1019_split_4")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102016].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102017 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102017
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102018(slot0.Play900102018)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1033_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102017].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102018 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102018
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102019(slot0.Play900102019)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1033_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102018].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102019 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102019
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102020(slot0.Play900102020)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1019_split_4")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102019].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102020 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102020
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102021(slot0.Play900102021)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1038_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102020].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102021 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102021
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102022(slot0.Play900102022)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1019_split_1")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102021].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102022 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102022
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102023(slot0.Play900102023)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_citizenwc")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102022].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102023 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102023
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102024(slot0.Play900102024)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10026")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102023].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102024 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102024
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102025(slot0.Play900102025)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10026")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102024].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102025 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102025
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102026(slot0.Play900102026)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1038_split_5")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102025].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102026 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102026
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102027(slot0.Play900102027)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_yakuzab")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102026].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102027 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102027
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102028(slot0.Play900102028)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_fathera")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102027].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102028 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102028
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102029(slot0.Play900102029)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_fathera")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102028].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102029 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102029
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102030(slot0.Play900102030)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_fathera")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102029].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102030 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102030
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102031(slot0.Play900102031)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_citizenwc")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102030].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102031 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102031
		slot1.duration_ = 0.999999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play900102032(slot0.Play900102032)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_yakuzab")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102031].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-113, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play900102032 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 900102032
		slot1.duration_ = 1.033399999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-13, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"
			slot0.auto_ = false

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-4, warpins: 1 ---
			slot0.onStoryFinished_()

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #0 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 15-19, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot1.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 20-81, warpins: 1 ---
			slot2 = Object.Instantiate(slot1.narrativeItemGo_)
			slot3 = slot2.GetComponent(slot2, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot2)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10022_split_3")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[900102032].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 1
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 87-91, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 92-97, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 98-101, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 102-106, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 107-112, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 113-126, warpins: 3 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #9 ---

			if 1 < slot1.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 127-131, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot1.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #11 132-136, warpins: 3 ---
			slot4 = 0.0334
			--- END OF BLOCK #11 ---

			if slot3 <= slot1.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 137-141, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot1.time_ < slot3 + slot4 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 142-147, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 148-151, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 152-156, warpins: 4 ---
			--- END OF BLOCK #15 ---

			if slot3 + slot4 <= slot1.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 157-162, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot1.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 163-174, warpins: 1 ---
			slot1.narrativeListGo_.movementType = ScrollRect.MovementType.Elastic

			SetActive(slot1.narrativeContinueBtn_.gameObject, true)

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 175-175, warpins: 3 ---
			return 
			--- END OF BLOCK #18 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	assets = {
		"Textures/Story/Background/Volume"
	},
	voices = {},
	narrativeChapter = 900102001,
	narrativeTime = 900102002,
	narrativeData = {
		{
			"story_1033_split_1",
			900102003
		},
		{
			"story_1038_split_1",
			900102004
		},
		{
			"story_1033_split_1",
			900102005
		},
		{
			"story_10022_split_1",
			900102006
		},
		{
			"story_1038_split_1",
			900102007
		},
		{
			"story_1019_split_1",
			900102008
		},
		{
			"story_10022_split_1",
			900102009
		},
		{
			"story_10022_split_1",
			900102010
		},
		{
			"story_10022_split_1",
			900102011
		},
		{
			"story_1019_split_1",
			900102012
		},
		{
			"story_10022_split_1",
			900102013
		},
		{
			"story_1033_split_1",
			900102014
		},
		{
			"story_1033_split_1",
			900102015
		},
		{
			"story_1019_split_4",
			900102016
		},
		{
			"story_1033_split_1",
			900102017
		},
		{
			"story_1033_split_1",
			900102018
		},
		{
			"story_1019_split_4",
			900102019
		},
		{
			"story_1038_split_1",
			900102020
		},
		{
			"story_1019_split_1",
			900102021
		},
		{
			"story_citizenwc",
			900102022
		},
		{
			"story_10026",
			900102023
		},
		{
			"story_10026",
			900102024
		},
		{
			"story_1038_split_5",
			900102025
		},
		{
			"story_yakuzab",
			900102026
		},
		{
			"story_fathera",
			900102027
		},
		{
			"story_fathera",
			900102028
		},
		{
			"story_fathera",
			900102029
		},
		{
			"story_citizenwc",
			900102030
		},
		{
			"story_yakuzab",
			900102031
		},
		{
			"story_10022_split_3",
			900102032
		}
	}
}
--- END OF BLOCK #0 ---



