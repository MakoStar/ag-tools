--- BLOCK #0 1-101, warpins: 1 ---
return {
	Play901001001 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001001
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
			slot0:Play901001002(slot0.Play901001002)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.RG0001 == nil then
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
			slot0.bgs_.RG0001.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.RG0001.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.RG0001:GetComponent("SpriteRenderer")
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

			if slot10 ~= "RG0001" then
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

			slot1.narr_chapter_text.text = slot0:FormatText(StoryWordCfg[900801024].content)
			slot1.narr_time_text.text = slot0:FormatText(StoryWordCfg[901001023].content)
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

			slot1.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot1.narr_item_content.text = slot0:FormatText(StoryWordCfg[901001001].content)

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


			--- BLOCK #32 357-357, warpins: 3 ---
			return 
			--- END OF BLOCK #32 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play901001002 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001002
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
			slot0:Play901001003(slot0.Play901001003)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1048")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001002].content)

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
	Play901001003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001003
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
			slot0:Play901001004(slot0.Play901001004)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1048")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001003].content)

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
	Play901001004 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001004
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
			slot0:Play901001005(slot0.Play901001005)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001004].content)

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
	Play901001005 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001005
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
			slot0:Play901001006(slot0.Play901001006)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1059")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001005].content)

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
	Play901001006 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001006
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
			slot0:Play901001007(slot0.Play901001007)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001006].content)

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
	Play901001007 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001007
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
			slot0:Play901001008(slot0.Play901001008)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1059")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001007].content)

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
	Play901001008 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001008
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
			slot0:Play901001009(slot0.Play901001009)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001008].content)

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
	Play901001009 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001009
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
			slot0:Play901001010(slot0.Play901001010)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001009].content)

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
	Play901001010 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001010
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
			slot0:Play901001011(slot0.Play901001011)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001010].content)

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
	Play901001011 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001011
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
			slot0:Play901001012(slot0.Play901001012)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1048")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001011].content)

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
	Play901001012 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001012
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
			slot0:Play901001013(slot0.Play901001013)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001012].content)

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
	Play901001013 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001013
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
			slot0:Play901001014(slot0.Play901001014)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1059")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001013].content)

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
	Play901001014 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001014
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
			slot0:Play901001015(slot0.Play901001015)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1048")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001014].content)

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
	Play901001015 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001015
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
			slot0:Play901001016(slot0.Play901001016)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001015].content)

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
	Play901001016 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001016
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
			slot0:Play901001017(slot0.Play901001017)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001016].content)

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
	Play901001017 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001017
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
			slot0:Play901001018(slot0.Play901001018)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1048")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001017].content)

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
	Play901001018 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001018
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
			slot0:Play901001019(slot0.Play901001019)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1059")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001018].content)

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
	Play901001019 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001019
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
			slot0:Play901001020(slot0.Play901001020)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001019].content)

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
	Play901001020 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001020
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
			slot0:Play901001021(slot0.Play901001021)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001020].content)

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
	Play901001021 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001021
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
			slot0:Play901001022(slot0.Play901001022)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1059")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001021].content)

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
	Play901001022 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 901001022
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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1048")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[901001022].content)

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
		"Textures/Story/Background/RG0001"
	},
	voices = {},
	narrativeChapter = 900801024,
	narrativeTime = 901001023,
	narrativeData = {
		{
			"story_1011",
			901001001
		},
		{
			"story_1048",
			901001002
		},
		{
			"story_1048",
			901001003
		},
		{
			"story_1011",
			901001004
		},
		{
			"story_1059",
			901001005
		},
		{
			"story_1011",
			901001006
		},
		{
			"story_1059",
			901001007
		},
		{
			"story_1011",
			901001008
		},
		{
			"story_1011",
			901001009
		},
		{
			"story_1011",
			901001010
		},
		{
			"story_1048",
			901001011
		},
		{
			"story_1011",
			901001012
		},
		{
			"story_1059",
			901001013
		},
		{
			"story_1048",
			901001014
		},
		{
			"story_1011",
			901001015
		},
		{
			"story_1011",
			901001016
		},
		{
			"story_1048",
			901001017
		},
		{
			"story_1059",
			901001018
		},
		{
			"story_1011",
			901001019
		},
		{
			"story_1011",
			901001020
		},
		{
			"story_1059",
			901001021
		},
		{
			"story_1048",
			901001022
		}
	}
}
--- END OF BLOCK #0 ---



