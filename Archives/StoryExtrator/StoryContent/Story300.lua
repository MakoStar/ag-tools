--- BLOCK #0 1-65, warpins: 1 ---
return {
	Play100 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100
		slot1.duration_ = 0.666666666666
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
			slot0:Play101(slot0.Play101)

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


			--- BLOCK #2 20-65, warpins: 1 ---
			slot1.auto_ = true

			SetActive(slot1.btns_, false)
			SetActive(slot1.narrativeGo_, true)

			slot0.narr_chapter_text.text = slot1:FormatText(StoryWordCfg[100].content)
			slot0.narr_time_text.text = slot1:FormatText(StoryWordCfg[100].content)
			slot1.narrativeListGo_.movementType = ScrollRect.MovementType.Clamped

			SetActive(slot1.narrativeContinueBtn_.gameObject, false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 66-70, warpins: 3 ---
			slot2 = 0.0333333333333333
			--- END OF BLOCK #3 ---

			if slot1 <= slot1.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 71-75, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot1.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 76-81, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 82-85, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 86-90, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot1 + slot2 <= slot1.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 91-96, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot1.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #9 97-110, warpins: 3 ---
			ComponentBinder.GetInstance():BindCfgUI(slot0, slot1.narrativeGo_)

			--- END OF BLOCK #9 ---

			if 0.0333333333333333 < slot1.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 111-115, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot1.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 116-177, warpins: 1 ---
			slot4 = Object.Instantiate(slot1.narrativeItemGo_)
			slot5 = slot4.GetComponent(slot4, "ComponentCfger")

			ComponentBinder.GetInstance():BindCfgUI(slot0, slot4)

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1011")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011001].content)

			slot4.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot4.transform.localPosition = Vector3(0, 0, 0)
			slot4.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot4, true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 178-182, warpins: 3 ---
			slot4 = 0.633333333333333
			--- END OF BLOCK #12 ---

			if slot3 <= slot1.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 183-187, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot1.time_ < slot3 + slot4 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 188-193, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if 0.001 <= slot1.narrativeListGo_.verticalNormalizedPosition then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 194-197, warpins: 1 ---
			slot1.narrativeListGo_.verticalNormalizedPosition = 0
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 198-202, warpins: 4 ---
			--- END OF BLOCK #16 ---

			if slot3 + slot4 <= slot1.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 203-208, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot1.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #18 209-214, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1.bgs_.A02a == nil then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 215-246, warpins: 1 ---
			slot6 = Object.Instantiate(slot1.paintGo_)
			slot6.GetComponent(slot6, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot5)
			slot6.name = slot5
			slot6.transform.parent = slot1.stage_.transform
			slot6.transform.localPosition = Vector3.New(0, 100, 0)
			slot1.bgs_[slot5] = slot6
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 247-255, warpins: 2 ---
			slot6 = slot1.bgs_.A02a.transform
			--- END OF BLOCK #20 ---

			if 0 < slot1.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 256-260, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot1.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 261-264, warpins: 1 ---
			slot1.var_.moveOldPosA02a = slot6.localPosition
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 265-269, warpins: 3 ---
			slot8 = 0.1
			--- END OF BLOCK #23 ---

			if slot7 <= slot1.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 270-274, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot1.time_ < slot7 + slot8 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 275-293, warpins: 1 ---
			slot6.localPosition = Vector3.Lerp(slot1.var_.moveOldPosA02a, Vector3.New(0, 0, 0), (slot1.time_ - slot7)/slot8)
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 294-298, warpins: 3 ---
			--- END OF BLOCK #26 ---

			if slot7 + slot8 <= slot1.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 299-304, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot1.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 305-311, warpins: 1 ---
			slot6.localPosition = Vector3.New(0, 0, 0)

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 312-312, warpins: 3 ---
			return 
			--- END OF BLOCK #29 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play101 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 101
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
			slot0:Play102(slot0.Play102)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "1013")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011001].content)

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
	Play102 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 102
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
			slot0:Play103(slot0.Play103)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1019")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011002].content)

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
	Play103 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103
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
			slot0:Play104(slot0.Play104)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1026")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011003].content)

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
	Play104 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 104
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
			slot0:Play105(slot0.Play105)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1027")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011004].content)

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
	Play105 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105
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
			slot0:Play106(slot0.Play106)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1032")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011005].content)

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
	Play106 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106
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
			slot0:Play107(slot0.Play107)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1035")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011006].content)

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
	Play107 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 107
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
			slot0:Play108(slot0.Play108)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1036")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011007].content)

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
	Play108 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 108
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
			slot0:Play109(slot0.Play109)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1037")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011008].content)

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
	Play109 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 109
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
			slot0:Play110(slot0.Play110)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1038")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011009].content)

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
	Play110 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110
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
			slot0:Play111(slot0.Play111)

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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1039")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011010].content)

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
	Play111 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111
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
			slot0:Play112(slot0.Play112)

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
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011008].content)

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
	Play112 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112
		slot1.duration_ = 0.999999999999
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

			slot0.narr_item_head.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "1050")
			slot0.narr_item_content.text = slot1:FormatText(StoryWordCfg[100011006].content)

			slot2.transform:SetParent(slot1.narrativeItemGo_.transform.parent)

			slot2.transform.localPosition = Vector3(0, 0, 0)
			slot2.transform.localScale = Vector3(1, 1, 1)

			SetActive(slot2, true)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 82-86, warpins: 3 ---
			slot2 = 0.866666666666667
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

			if 0.866666666666667 < slot1.time_ then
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
			slot4 = 0.0666666666666667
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
	assets = {},
	voices = {},
	narrativeChapter = 100,
	narrativeTime = 100,
	narrativeData = {
		{
			"story_1011",
			100011001
		},
		{
			"1013",
			100011001
		},
		{
			"story_1019",
			100011002
		},
		{
			"story_1026",
			100011003
		},
		{
			"story_1027",
			100011004
		},
		{
			"story_1032",
			100011005
		},
		{
			"story_1035",
			100011006
		},
		{
			"story_1036",
			100011007
		},
		{
			"story_1037",
			100011008
		},
		{
			"story_1038",
			100011009
		},
		{
			"story_1039",
			100011010
		},
		{
			"story_1048",
			100011008
		},
		{
			"1050",
			100011006
		}
	}
}
--- END OF BLOCK #0 ---



