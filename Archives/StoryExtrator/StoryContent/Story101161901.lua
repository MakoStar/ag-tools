--- BLOCK #0 1-117, warpins: 1 ---
return {
	Play116191001 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191001
		slot1.duration_ = 7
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
			slot0:Play116191002(slot0.Play116191002)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.ST36 == nil then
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
			slot0.bgs_.ST36.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.ST36.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.ST36:GetComponent("SpriteRenderer")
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

			if slot10 ~= "ST36" then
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


			--- BLOCK #14 147-151, warpins: 3 ---
			--- END OF BLOCK #14 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 152-156, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 157-169, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 170-174, warpins: 3 ---
			slot4 = 2
			--- END OF BLOCK #17 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 175-179, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 180-199, warpins: 1 ---
			Color.New(0, 0, 0).a = Mathf.Lerp(1, 0, (slot0.time_ - slot3)/slot4)
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 200-204, warpins: 3 ---
			--- END OF BLOCK #20 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 205-210, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 211-225, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(0, 0, 0).a = 0
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 226-231, warpins: 3 ---
			slot6 = 0.15

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 232-236, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 237-247, warpins: 1 ---
			slot0:AudioAction("play", "music", "ui_battle", "ui_battle_stopbgm", "")

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 248-253, warpins: 3 ---
			slot8 = 0.733333333333333

			--- END OF BLOCK #26 ---

			if 0.266666666666667 < slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 254-258, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 259-269, warpins: 1 ---
			slot0:AudioAction("play", "music", "bgm_activity_1_6_park_theme", "bgm_activity_1_6_park_theme", "bgm_activity_1_6_park_theme.awb")

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 270-275, warpins: 3 ---
			slot10 = 0.45
			--- END OF BLOCK #29 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 276-280, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 281-365, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[7].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 366-387, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #32 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 388-391, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 392-392, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 393-396, warpins: 2 ---
			--- END OF BLOCK #35 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 397-401, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 402-413, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 414-418, warpins: 3 ---
			--- END OF BLOCK #38 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 419-424, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 425-438, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 439-439, warpins: 3 ---
			return 
			--- END OF BLOCK #41 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191002 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191002
		slot1.duration_ = 5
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
			slot0:Play116191003(slot0.Play116191003)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.475
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191003
		slot1.duration_ = 5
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
			slot0:Play116191004(slot0.Play116191004)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.025
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191003].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191004 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191004
		slot1.duration_ = 3.566
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.566,
			ja = 1.4
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191005(slot0.Play116191005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.1
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #2 12-114, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10025")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191004].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191004", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191004", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 127-128, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 129-133, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 134-137, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 138-140, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 141-146, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 147-164, warpins: 1 ---
			slot0:RecordAudio("116191004", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_116191", "116191004", "story_v_out_116191.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191004", "story_v_out_116191.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 174-180, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 181-202, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 203-206, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 207-207, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 208-211, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 212-216, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 217-228, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 229-233, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 234-239, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 240-253, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 254-254, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191005 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191005
		slot1.duration_ = 5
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
			slot0:Play116191006(slot0.Play116191006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.10025ui_story == nil then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 7-47, warpins: 1 ---
			slot2 = Object.Instantiate(Asset.Load("Char/" .. slot1), slot0.stage_.transform)
			slot2.name = slot1
			slot2.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.actors_[slot1] = slot2
			slot2.GetComponentInChildren(slot2, typeof(CharacterEffect)).enabled = true

			--- END OF BLOCK #1 ---

			slot4 = if GameObjectTools.GetOrAddComponent(slot2, typeof(DynamicBoneHelper))
			 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 48-51, warpins: 1 ---
			slot4.EnableDynamicBone(slot4, false)
			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 52-94, warpins: 2 ---
			slot0:ShowWeapon(slot3.transform, false)

			slot0.var_[slot1 .. "Animator"] = slot3.gameObject:GetComponent(typeof(UnityEngine.Animator))
			slot0.var_[slot1 .. "Animator"].applyRootMotion = true
			slot0.var_[slot1 .. "LipSync"] = slot3.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 95-102, warpins: 2 ---
			slot2 = slot0.actors_.10025ui_story
			--- END OF BLOCK #4 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 103-107, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 108-112, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 113-121, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot2.GetComponentInChildren(slot2, typeof(CharacterEffect))
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 122-126, warpins: 4 ---
			slot4 = 0.2
			--- END OF BLOCK #8 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 127-131, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 132-140, warpins: 1 ---
			slot5 = (slot0.time_ - slot3)/slot4
			--- END OF BLOCK #10 ---

			slot6 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 141-155, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot5)
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-160, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 161-166, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 167-171, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 172-181, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 182-187, warpins: 4 ---
			slot6 = 0.5
			--- END OF BLOCK #16 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 188-192, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 193-263, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191005].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 264-285, warpins: 3 ---
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #19 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 286-289, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 290-290, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 291-294, warpins: 2 ---
			--- END OF BLOCK #22 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 295-299, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 300-311, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 312-316, warpins: 3 ---
			--- END OF BLOCK #25 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 317-322, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 323-336, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 337-337, warpins: 3 ---
			return 
			--- END OF BLOCK #28 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191006 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191006
		slot1.duration_ = 5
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
			slot0:Play116191007(slot0.Play116191007)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.6
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191006].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191007 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191007
		slot1.duration_ = 10.533
		--- END OF BLOCK #0 ---

		if ({
			zh = 10.533,
			ja = 8.966
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191008(slot0.Play116191008)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 52-56, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 57-62, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 63-67, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-77, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 78-82, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 83-88, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/story10025/story10025action/10025action8_1")
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-93, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 94-98, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 99-104, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface1104cva")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-113, warpins: 3 ---
			slot6 = slot0.actors_.10025ui_story.transform
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 114-118, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 119-122, warpins: 1 ---
			slot0.var_.moveOldPos10025ui_story = slot6.localPosition
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 123-127, warpins: 3 ---
			slot8 = 0.001
			--- END OF BLOCK #21 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 128-132, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 133-171, warpins: 1 ---
			slot6.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10025ui_story, slot10, slot9)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 172-176, warpins: 3 ---
			--- END OF BLOCK #24 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 177-182, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 183-209, warpins: 1 ---
			slot6.localPosition = Vector3.New(0, -1.1, -5.9)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
			slot10 = 0.825
			--- END OF BLOCK #27 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #28 216-220, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #29 221-309, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191007].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191007", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 310-321, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191007", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 322-323, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 324-328, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 329-332, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 333-335, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 336-341, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 342-359, warpins: 1 ---
			slot0:RecordAudio("116191007", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_116191", "116191007", "story_v_out_116191.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 360-368, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191007", "story_v_out_116191.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 369-375, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 376-397, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 398-401, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 402-402, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 403-406, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 407-411, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 412-423, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 424-428, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 429-434, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 435-448, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 449-449, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191008 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191008
		slot1.duration_ = 5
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
			slot0:Play116191009(slot0.Play116191009)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.6
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 99-183, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[7].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 184-205, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 206-209, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 210-210, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 211-214, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 215-219, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 220-231, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 232-236, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 237-242, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 243-256, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 257-257, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191009 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191009
		slot1.duration_ = 6.633
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.633,
			ja = 6.133
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191010(slot0.Play116191010)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 52-56, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 57-62, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 63-67, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-77, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 78-82, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 83-88, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/story10025/story10025actionlink/10025action485")
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-93, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 94-98, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 99-104, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface1103cva")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-110, warpins: 3 ---
			slot7 = 0.425
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #19 111-115, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #20 116-204, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191009].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #20 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191009", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #21 205-216, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191009", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 217-218, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot7 < slot11 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 219-223, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.duration_ < slot11 + slot6 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 224-227, warpins: 1 ---
			slot7 = slot11
			slot0.duration_ = slot11 + slot6

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 228-230, warpins: 4 ---
			--- END OF BLOCK #25 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 231-236, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 237-254, warpins: 1 ---
			slot0:RecordAudio("116191009", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_116191", "116191009", "story_v_out_116191.awb"))
			--- END OF BLOCK #27 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #29


			--- BLOCK #28 255-263, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191009", "story_v_out_116191.awb")
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 264-270, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 271-292, warpins: 3 ---
			slot11 = string.split(slot9, ".")

			--- END OF BLOCK #30 ---

			if 4 > #string.split(slot9, "\n")

			 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 293-296, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if 4 <= #slot11 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 297-297, warpins: 2 ---
			slot7 = slot7*3
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 298-301, warpins: 2 ---
			--- END OF BLOCK #33 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 302-306, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 307-318, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot6)/slot7

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 319-323, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 324-329, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 330-343, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 344-344, warpins: 3 ---
			return 
			--- END OF BLOCK #39 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191010 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191010
		slot1.duration_ = 7.5
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.4,
			ja = 7.5
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191011(slot0.Play116191011)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-5, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 6-10, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 11-16, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface1204cva")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 17-22, warpins: 3 ---
			slot3 = 0.675
			--- END OF BLOCK #3 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #4 23-27, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #5 28-116, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #5 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191010", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #6 117-128, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191010", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #7 129-130, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot3 < slot7 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 131-135, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.duration_ < slot7 + slot2 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 136-139, warpins: 1 ---
			slot3 = slot7
			slot0.duration_ = slot7 + slot2

			--- END OF BLOCK #9 ---

			FLOW; TARGET BLOCK #10


			--- BLOCK #10 140-142, warpins: 4 ---
			--- END OF BLOCK #10 ---

			if slot5.prefab_name ~= "" then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 143-148, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.actors_[slot5.prefab_name] ~= nil then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 149-166, warpins: 1 ---
			slot0:RecordAudio("116191010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot5.prefab_name].transform, "story_v_out_116191", "116191010", "story_v_out_116191.awb"))
			--- END OF BLOCK #12 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #14


			--- BLOCK #13 167-175, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191010", "story_v_out_116191.awb")
			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 176-182, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 183-204, warpins: 3 ---
			slot7 = string.split(slot5, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot5, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 205-208, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot7 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 209-209, warpins: 2 ---
			slot3 = slot3*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 210-213, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 214-218, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 219-230, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot2)/slot3

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 231-235, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 236-241, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 242-255, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 256-256, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191011 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191011
		slot1.duration_ = 0.199999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-19, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			SetActive(slot0.choicesGo_, true)
			--- END OF BLOCK #0 ---

			for slot3, slot4 in ipairs(slot0.choices_)


			LOOP BLOCK #1
			GO OUT TO BLOCK #6


			--- BLOCK #1 20-22, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot3 > 1 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 23-24, warpins: 1 ---
			slot5 = false
			--- END OF BLOCK #2 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #4


			--- BLOCK #3 25-25, warpins: 1 ---
			slot5 = true

			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 26-29, warpins: 2 ---
			SetActive(slot4.go, slot5)

			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 30-31, warpins: 2 ---
			--- END OF BLOCK #5 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #0


			--- BLOCK #6 32-44, warpins: 1 ---
			slot0.choices_[1].txt.text = slot0:FormatText(StoryChoiceCfg[254].name)

			return 
			--- END OF BLOCK #6 ---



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
			slot0:Play116191012(slot0.Play116191012)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-88, warpins: 4 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191012 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191012
		slot1.duration_ = 3.733
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.733,
			ja = 1.999999999999
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191013(slot0.Play116191013)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-5, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 6-10, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 11-16, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/story10025/story10025actionlink/10025action458")
			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 17-21, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 22-26, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 27-32, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2102cva")

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 33-40, warpins: 3 ---
			slot3 = slot0.actors_.10025ui_story
			--- END OF BLOCK #6 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #7 41-45, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 46-50, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 51-59, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot3.GetComponentInChildren(slot3, typeof(CharacterEffect))
			--- END OF BLOCK #9 ---

			FLOW; TARGET BLOCK #10


			--- BLOCK #10 60-64, warpins: 4 ---
			slot5 = 0.2
			--- END OF BLOCK #10 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #11 65-69, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #12 70-78, warpins: 1 ---
			slot6 = (slot0.time_ - slot4)/slot5
			--- END OF BLOCK #12 ---

			slot7 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 79-83, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 84-88, warpins: 4 ---
			--- END OF BLOCK #14 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #15 89-94, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 95-99, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot6 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 100-104, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-110, warpins: 4 ---
			slot7 = 0.1
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #19 111-115, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #20 116-204, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191012].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #20 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191012", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #21 205-216, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191012", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 217-218, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot7 < slot11 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 219-223, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.duration_ < slot11 + slot6 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 224-227, warpins: 1 ---
			slot7 = slot11
			slot0.duration_ = slot11 + slot6

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 228-230, warpins: 4 ---
			--- END OF BLOCK #25 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 231-236, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 237-254, warpins: 1 ---
			slot0:RecordAudio("116191012", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_116191", "116191012", "story_v_out_116191.awb"))
			--- END OF BLOCK #27 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #29


			--- BLOCK #28 255-263, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191012", "story_v_out_116191.awb")
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 264-270, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 271-292, warpins: 3 ---
			slot11 = string.split(slot9, ".")

			--- END OF BLOCK #30 ---

			if 4 > #string.split(slot9, "\n")

			 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 293-296, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if 4 <= #slot11 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 297-297, warpins: 2 ---
			slot7 = slot7*3
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 298-301, warpins: 2 ---
			--- END OF BLOCK #33 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 302-306, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 307-318, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot6)/slot7

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 319-323, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 324-329, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 330-343, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 344-344, warpins: 3 ---
			return 
			--- END OF BLOCK #39 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191013 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191013
		slot1.duration_ = 5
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
			slot0:Play116191014(slot0.Play116191014)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.55
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 99-169, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191013].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 170-191, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 192-195, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 196-196, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 197-200, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 201-205, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 206-217, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 218-222, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 223-228, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 229-242, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 243-243, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191014 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191014
		slot1.duration_ = 8.966
		--- END OF BLOCK #0 ---

		if ({
			zh = 8.966,
			ja = 8.8
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191015(slot0.Play116191015)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 52-56, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 57-62, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 63-67, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-77, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 78-82, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 83-88, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2104cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-94, warpins: 3 ---
			slot6 = 0.875
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #16 95-99, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #17 100-188, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191014].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191014", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 189-200, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191014", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 201-202, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot6 < slot10 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 203-207, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot10 + slot5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 208-211, warpins: 1 ---
			slot6 = slot10
			slot0.duration_ = slot10 + slot5

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 212-214, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot8.prefab_name ~= "" then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 215-220, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.actors_[slot8.prefab_name] ~= nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 221-238, warpins: 1 ---
			slot0:RecordAudio("116191014", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_116191", "116191014", "story_v_out_116191.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 239-247, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191014", "story_v_out_116191.awb")
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 248-254, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 255-276, warpins: 3 ---
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 277-280, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 281-281, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 282-285, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 286-290, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 291-302, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 303-307, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 308-313, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 314-327, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 328-328, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191015 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191015
		slot1.duration_ = 0.199999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-19, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			SetActive(slot0.choicesGo_, true)
			--- END OF BLOCK #0 ---

			for slot3, slot4 in ipairs(slot0.choices_)


			LOOP BLOCK #1
			GO OUT TO BLOCK #6


			--- BLOCK #1 20-22, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot3 > 1 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 23-24, warpins: 1 ---
			slot5 = false
			--- END OF BLOCK #2 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #4


			--- BLOCK #3 25-25, warpins: 1 ---
			slot5 = true

			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 26-29, warpins: 2 ---
			SetActive(slot4.go, slot5)

			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 30-31, warpins: 2 ---
			--- END OF BLOCK #5 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #0


			--- BLOCK #6 32-44, warpins: 1 ---
			slot0.choices_[1].txt.text = slot0:FormatText(StoryChoiceCfg[255].name)

			return 
			--- END OF BLOCK #6 ---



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
			slot0:Play116191016(slot0.Play116191016)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-88, warpins: 4 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191016 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191016
		slot1.duration_ = 12.833
		--- END OF BLOCK #0 ---

		if ({
			zh = 12.833,
			ja = 12.433
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191017(slot0.Play116191017)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-5, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 6-10, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 11-16, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2104cva")
			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 17-21, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 22-26, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 27-32, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/story10025/story10025action/10025action8_2")

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 33-40, warpins: 3 ---
			slot3 = slot0.actors_.10025ui_story
			--- END OF BLOCK #6 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #7 41-45, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 46-50, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 51-59, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot3.GetComponentInChildren(slot3, typeof(CharacterEffect))
			--- END OF BLOCK #9 ---

			FLOW; TARGET BLOCK #10


			--- BLOCK #10 60-64, warpins: 4 ---
			slot5 = 0.2
			--- END OF BLOCK #10 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #11 65-69, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #12 70-78, warpins: 1 ---
			slot6 = (slot0.time_ - slot4)/slot5
			--- END OF BLOCK #12 ---

			slot7 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 79-83, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 84-88, warpins: 4 ---
			--- END OF BLOCK #14 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #15 89-94, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 95-99, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot6 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 100-104, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-110, warpins: 4 ---
			slot7 = 0.875
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #19 111-115, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #20 116-204, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191016].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #20 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191016", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #21 205-216, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191016", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 217-218, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot7 < slot11 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 219-223, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.duration_ < slot11 + slot6 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 224-227, warpins: 1 ---
			slot7 = slot11
			slot0.duration_ = slot11 + slot6

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 228-230, warpins: 4 ---
			--- END OF BLOCK #25 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 231-236, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 237-254, warpins: 1 ---
			slot0:RecordAudio("116191016", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_116191", "116191016", "story_v_out_116191.awb"))
			--- END OF BLOCK #27 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #29


			--- BLOCK #28 255-263, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191016", "story_v_out_116191.awb")
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 264-270, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 271-292, warpins: 3 ---
			slot11 = string.split(slot9, ".")

			--- END OF BLOCK #30 ---

			if 4 > #string.split(slot9, "\n")

			 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 293-296, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if 4 <= #slot11 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 297-297, warpins: 2 ---
			slot7 = slot7*3
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 298-301, warpins: 2 ---
			--- END OF BLOCK #33 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 302-306, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 307-318, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot6)/slot7

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 319-323, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 324-329, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 330-343, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 344-344, warpins: 3 ---
			return 
			--- END OF BLOCK #39 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191017 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191017
		slot1.duration_ = 0.199999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-19, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			SetActive(slot0.choicesGo_, true)
			--- END OF BLOCK #0 ---

			for slot3, slot4 in ipairs(slot0.choices_)


			LOOP BLOCK #1
			GO OUT TO BLOCK #6


			--- BLOCK #1 20-22, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot3 > 1 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 23-24, warpins: 1 ---
			slot5 = false
			--- END OF BLOCK #2 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #4


			--- BLOCK #3 25-25, warpins: 1 ---
			slot5 = true

			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 26-29, warpins: 2 ---
			SetActive(slot4.go, slot5)

			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 30-31, warpins: 2 ---
			--- END OF BLOCK #5 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #0


			--- BLOCK #6 32-45, warpins: 1 ---
			slot0.choices_[1].txt.text = slot0:FormatText(StoryChoiceCfg[256].name)

			return 
			--- END OF BLOCK #6 ---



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
			slot0:Play116191018(slot0.Play116191018)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-88, warpins: 4 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191018 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191018
		slot1.duration_ = 5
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
			slot0:Play116191019(slot0.Play116191019)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-92, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 93-97, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 98-103, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/story10025/story10025action/10025action4_1")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 104-109, warpins: 3 ---
			slot6 = 1.05
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 110-114, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 115-185, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191018].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 186-207, warpins: 3 ---
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #18 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 208-211, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 212-212, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 213-216, warpins: 2 ---
			--- END OF BLOCK #21 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 217-221, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 222-233, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 234-238, warpins: 3 ---
			--- END OF BLOCK #24 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 239-244, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 245-258, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 259-259, warpins: 3 ---
			return 
			--- END OF BLOCK #27 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191019 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191019
		slot1.duration_ = 5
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
			slot0:Play116191020(slot0.Play116191020)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-5, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 6-10, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 11-16, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0101cva")
			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 17-21, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 22-26, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 27-32, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/story10025/story10025action/10025action4_2")

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 33-38, warpins: 3 ---
			slot4 = 0.675
			--- END OF BLOCK #6 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 39-43, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 44-114, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191019].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 115-136, warpins: 3 ---
			slot8 = string.split(slot6, ".")

			--- END OF BLOCK #9 ---

			if 4 > #string.split(slot6, "\n")

			 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 137-140, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if 4 <= #slot8 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 141-141, warpins: 2 ---
			slot4 = slot4*3
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 142-145, warpins: 2 ---
			--- END OF BLOCK #12 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 146-150, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 151-162, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot3)/slot4

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 163-167, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 168-173, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 174-187, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 188-188, warpins: 3 ---
			return 
			--- END OF BLOCK #18 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191020 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191020
		slot1.duration_ = 6.133
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.866,
			ja = 6.133
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191021(slot0.Play116191021)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 52-56, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 57-62, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 63-67, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-77, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 78-82, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 83-88, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0103cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-94, warpins: 3 ---
			slot6 = 0.325
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #16 95-99, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #17 100-188, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191020].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191020", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 189-200, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191020", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 201-202, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot6 < slot10 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 203-207, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot10 + slot5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 208-211, warpins: 1 ---
			slot6 = slot10
			slot0.duration_ = slot10 + slot5

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 212-214, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot8.prefab_name ~= "" then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 215-220, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.actors_[slot8.prefab_name] ~= nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 221-238, warpins: 1 ---
			slot0:RecordAudio("116191020", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_116191", "116191020", "story_v_out_116191.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 239-247, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191020", "story_v_out_116191.awb")
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 248-254, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 255-276, warpins: 3 ---
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 277-280, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 281-281, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 282-285, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 286-290, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 291-302, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 303-307, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 308-313, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 314-327, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 328-328, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191021 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191021
		slot1.duration_ = 5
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
			slot0:Play116191022(slot0.Play116191022)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.2
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 99-183, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[7].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191021].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 184-205, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 206-209, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 210-210, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 211-214, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 215-219, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 220-231, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 232-236, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 237-242, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 243-256, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 257-257, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191022 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191022
		slot1.duration_ = 11.7
		--- END OF BLOCK #0 ---

		if ({
			zh = 8.366,
			ja = 11.7
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191023(slot0.Play116191023)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 52-56, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 57-62, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 63-67, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-77, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 78-82, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 83-88, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/story10025/story10025action/10025action5_1")
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-93, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 94-98, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 99-104, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2103cva")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-110, warpins: 3 ---
			slot7 = 0.6
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #19 111-115, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #20 116-204, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191022].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #20 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191022", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #21 205-216, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191022", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 217-218, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot7 < slot11 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 219-223, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.duration_ < slot11 + slot6 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 224-227, warpins: 1 ---
			slot7 = slot11
			slot0.duration_ = slot11 + slot6

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 228-230, warpins: 4 ---
			--- END OF BLOCK #25 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 231-236, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 237-254, warpins: 1 ---
			slot0:RecordAudio("116191022", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_116191", "116191022", "story_v_out_116191.awb"))
			--- END OF BLOCK #27 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #29


			--- BLOCK #28 255-263, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191022", "story_v_out_116191.awb")
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 264-270, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 271-292, warpins: 3 ---
			slot11 = string.split(slot9, ".")

			--- END OF BLOCK #30 ---

			if 4 > #string.split(slot9, "\n")

			 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 293-296, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if 4 <= #slot11 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 297-297, warpins: 2 ---
			slot7 = slot7*3
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 298-301, warpins: 2 ---
			--- END OF BLOCK #33 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 302-306, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 307-318, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot6)/slot7

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 319-323, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 324-329, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 330-343, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 344-344, warpins: 3 ---
			return 
			--- END OF BLOCK #39 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191023 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191023
		slot1.duration_ = 5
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
			slot0:Play116191024(slot0.Play116191024)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.625
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 99-183, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[7].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191023].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 184-205, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 206-209, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 210-210, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 211-214, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 215-219, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 220-231, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 232-236, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 237-242, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 243-256, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 257-257, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191024 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191024
		slot1.duration_ = 10.866
		--- END OF BLOCK #0 ---

		if ({
			zh = 10.733,
			ja = 10.866
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191025(slot0.Play116191025)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 52-56, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 57-62, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 63-67, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-77, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 78-82, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 83-88, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/story10025/story10025actionlink/10025action458")
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-93, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 94-98, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 99-104, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0204cva")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-110, warpins: 3 ---
			slot7 = 0.8
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #19 111-115, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #20 116-204, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191024].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #20 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191024", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #21 205-216, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191024", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 217-218, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot7 < slot11 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 219-223, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.duration_ < slot11 + slot6 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 224-227, warpins: 1 ---
			slot7 = slot11
			slot0.duration_ = slot11 + slot6

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 228-230, warpins: 4 ---
			--- END OF BLOCK #25 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 231-236, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 237-254, warpins: 1 ---
			slot0:RecordAudio("116191024", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_116191", "116191024", "story_v_out_116191.awb"))
			--- END OF BLOCK #27 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #29


			--- BLOCK #28 255-263, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191024", "story_v_out_116191.awb")
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 264-270, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 271-292, warpins: 3 ---
			slot11 = string.split(slot9, ".")

			--- END OF BLOCK #30 ---

			if 4 > #string.split(slot9, "\n")

			 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 293-296, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if 4 <= #slot11 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 297-297, warpins: 2 ---
			slot7 = slot7*3
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 298-301, warpins: 2 ---
			--- END OF BLOCK #33 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 302-306, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 307-318, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot6)/slot7

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 319-323, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 324-329, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 330-343, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 344-344, warpins: 3 ---
			return 
			--- END OF BLOCK #39 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191025 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191025
		slot1.duration_ = 5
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
			slot0:Play116191026(slot0.Play116191026)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.25
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 99-183, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[7].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191025].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 184-205, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 206-209, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 210-210, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 211-214, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 215-219, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 220-231, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 232-236, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 237-242, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 243-256, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 257-257, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191026 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191026
		slot1.duration_ = 7.7
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.7,
			ja = 6.933
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191027(slot0.Play116191027)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 52-56, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 57-62, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 63-67, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-77, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 78-82, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 83-88, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2103cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-94, warpins: 3 ---
			slot6 = 0.475
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #16 95-99, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #17 100-188, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191026].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191026", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 189-200, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191026", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 201-202, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot6 < slot10 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 203-207, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot10 + slot5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 208-211, warpins: 1 ---
			slot6 = slot10
			slot0.duration_ = slot10 + slot5

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 212-214, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot8.prefab_name ~= "" then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 215-220, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.actors_[slot8.prefab_name] ~= nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 221-238, warpins: 1 ---
			slot0:RecordAudio("116191026", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_116191", "116191026", "story_v_out_116191.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 239-247, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191026", "story_v_out_116191.awb")
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 248-254, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 255-276, warpins: 3 ---
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 277-280, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 281-281, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 282-285, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 286-290, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 291-302, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 303-307, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 308-313, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 314-327, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 328-328, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191027 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191027
		slot1.duration_ = 5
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
			slot0:Play116191028(slot0.Play116191028)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.125
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 99-183, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[7].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191027].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 184-205, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 206-209, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 210-210, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 211-214, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 215-219, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 220-231, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 232-236, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 237-242, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 243-256, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 257-257, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191028 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191028
		slot1.duration_ = 5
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
			slot0:Play116191029(slot0.Play116191029)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story.transform
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 10-14, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 15-18, warpins: 1 ---
			slot0.var_.moveOldPos10025ui_story = slot1.localPosition
			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 19-23, warpins: 3 ---
			slot3 = 0.001
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 24-28, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 29-67, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10025ui_story, slot5, slot4)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 68-72, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 73-78, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 79-105, warpins: 1 ---
			slot1.localPosition = Vector3.New(0, 100, 0)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 106-111, warpins: 3 ---
			slot5 = 0.675
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 112-116, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 117-187, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191028].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 188-209, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 210-213, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 214-214, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 215-218, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 219-223, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 224-235, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 236-240, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 241-246, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 247-260, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 261-261, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191029 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191029
		slot1.duration_ = 5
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
			slot0:Play116191030(slot0.Play116191030)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.1
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191029].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191030 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191030
		slot1.duration_ = 5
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
			slot0:Play116191031(slot0.Play116191031)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.275
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191030].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191031 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191031
		slot1.duration_ = 5.5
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
			slot0:Play116191032(slot0.Play116191032)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = manager.ui.mainCamera.transform
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 10-14, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 15-18, warpins: 1 ---
			slot0.var_.shakeOldPos = slot1.localPosition
			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 19-23, warpins: 3 ---
			slot3 = 0.5
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 24-28, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 29-47, warpins: 1 ---
			slot5, slot6 = math.modf(slot4)
			slot1.localPosition = Vector3.New(slot6*0.13, slot6*0.13, slot6*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 48-52, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 53-58, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 59-62, warpins: 1 ---
			slot1.localPosition = slot0.var_.shakeOldPos

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 63-67, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 68-73, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 74-79, warpins: 2 ---
			slot5 = 1

			--- END OF BLOCK #11 ---

			if 0.5 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #12 80-84, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 85-202, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot6 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot6.setOnUpdate(slot6, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot6.setOnComplete(slot6, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191031].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 203-225, warpins: 3 ---
			slot4 = slot4 + 0.3
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #14 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 226-229, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 230-230, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 231-234, warpins: 2 ---
			--- END OF BLOCK #17 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 235-239, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 240-251, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 252-256, warpins: 3 ---
			--- END OF BLOCK #20 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 257-262, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 263-276, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 277-277, warpins: 3 ---
			return 
			--- END OF BLOCK #23 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191032 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191032
		slot1.duration_ = 7.6
		--- END OF BLOCK #0 ---

		if ({
			zh = 6,
			ja = 7.6
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191033(slot0.Play116191033)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 52-56, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 57-62, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 63-67, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-77, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 78-82, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 83-88, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/story10025/story10025action/10025action1_1")
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-93, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 94-98, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 99-104, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3203cva")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-113, warpins: 3 ---
			slot6 = slot0.actors_.10025ui_story.transform
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 114-118, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 119-122, warpins: 1 ---
			slot0.var_.moveOldPos10025ui_story = slot6.localPosition
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 123-127, warpins: 3 ---
			slot8 = 0.001
			--- END OF BLOCK #21 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 128-132, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 133-171, warpins: 1 ---
			slot6.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10025ui_story, slot10, slot9)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 172-176, warpins: 3 ---
			--- END OF BLOCK #24 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 177-182, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 183-209, warpins: 1 ---
			slot6.localPosition = Vector3.New(0, -1.1, -5.9)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
			slot10 = 0.4
			--- END OF BLOCK #27 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #28 216-220, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #29 221-309, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191032].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191032", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 310-321, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191032", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 322-323, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 324-328, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 329-332, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 333-335, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 336-341, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 342-359, warpins: 1 ---
			slot0:RecordAudio("116191032", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_116191", "116191032", "story_v_out_116191.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 360-368, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191032", "story_v_out_116191.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 369-375, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 376-397, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 398-401, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 402-402, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 403-406, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 407-411, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 412-423, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 424-428, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 429-434, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 435-448, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 449-449, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191033 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191033
		slot1.duration_ = 5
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
			slot0:Play116191034(slot0.Play116191034)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 62-66, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 67-72, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 73-77, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = true
			slot0.var_.characterEffect10025ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.725
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 99-183, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[7].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191033].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 184-205, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 206-209, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 210-210, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 211-214, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 215-219, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 220-231, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 232-236, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 237-242, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 243-256, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 257-257, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191034 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191034
		slot1.duration_ = 5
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
			slot0:Play116191035(slot0.Play116191035)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.275
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191034].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191035 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191035
		slot1.duration_ = 3.666
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.666,
			ja = 2.8
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191036(slot0.Play116191036)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10025ui_story
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 14-18, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.var_.characterEffect10025ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.2
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 33-37, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 38-46, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 52-56, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 57-62, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 63-67, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.characterEffect10025ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10025ui_story.fillFlat = false

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-77, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 78-82, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 83-88, warpins: 1 ---
			slot0:PlayTimeline("10025ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3104cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-94, warpins: 3 ---
			slot6 = 0.2
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #16 95-99, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #17 100-188, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191035].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191035", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 189-200, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191035", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 201-202, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot6 < slot10 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 203-207, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot10 + slot5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 208-211, warpins: 1 ---
			slot6 = slot10
			slot0.duration_ = slot10 + slot5

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 212-214, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot8.prefab_name ~= "" then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 215-220, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.actors_[slot8.prefab_name] ~= nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 221-238, warpins: 1 ---
			slot0:RecordAudio("116191035", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_116191", "116191035", "story_v_out_116191.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 239-247, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191035", "story_v_out_116191.awb")
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 248-254, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 255-276, warpins: 3 ---
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 277-280, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 281-281, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 282-285, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 286-290, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 291-302, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 303-307, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 308-313, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 314-327, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 328-328, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191036 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191036
		slot1.duration_ = 5.8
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
			slot0:Play116191037(slot0.Play116191037)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1

			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-22, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_15", "se_story_15_metal", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-31, warpins: 3 ---
			slot3 = slot0.actors_.10025ui_story.transform
			--- END OF BLOCK #3 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 32-36, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 37-40, warpins: 1 ---
			slot0.var_.moveOldPos10025ui_story = slot3.localPosition
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 41-45, warpins: 3 ---
			slot5 = 0.001
			--- END OF BLOCK #6 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 46-50, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 51-89, warpins: 1 ---
			slot3.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10025ui_story, slot7, slot6)
			slot3.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot3.position.x, manager.ui.mainCamera.transform.position - slot3.position.y, manager.ui.mainCamera.transform.position - slot3.position.z)
			slot3.localEulerAngles.z = 0
			slot3.localEulerAngles.x = 0
			slot3.localEulerAngles = slot3.localEulerAngles
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 90-94, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 95-100, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 101-127, warpins: 1 ---
			slot3.localPosition = Vector3.New(0, 100, 0)
			slot3.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot3.position.x, manager.ui.mainCamera.transform.position - slot3.position.y, manager.ui.mainCamera.transform.position - slot3.position.z)
			slot3.localEulerAngles.z = 0
			slot3.localEulerAngles.x = 0
			slot3.localEulerAngles = slot3.localEulerAngles
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 128-136, warpins: 3 ---
			slot6 = manager.ui.mainCamera.transform
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 137-141, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 142-145, warpins: 1 ---
			slot0.var_.shakeOldPos = slot6.localPosition
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 146-150, warpins: 3 ---
			slot8 = 1
			--- END OF BLOCK #15 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 151-155, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 156-174, warpins: 1 ---
			slot10, slot11 = math.modf(slot9)
			slot6.localPosition = Vector3.New(slot11*0.13, slot11*0.13, slot11*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 175-179, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 180-185, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 186-189, warpins: 1 ---
			slot6.localPosition = slot0.var_.shakeOldPos
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 190-194, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 195-199, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 200-203, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 204-209, warpins: 3 ---
			--- END OF BLOCK #24 ---

			if slot9 + 1 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 210-215, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 216-219, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 220-224, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 225-230, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 231-236, warpins: 2 ---
			slot12 = 0.675

			--- END OF BLOCK #29 ---

			if 0.8 < slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 237-241, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 242-359, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot13 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot13.setOnUpdate(slot13, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot13.setOnComplete(slot13, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191036].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 360-382, warpins: 3 ---
			slot11 = slot11 + 0.3
			slot16 = string.split(slot14, ".")

			--- END OF BLOCK #32 ---

			if 4 > #string.split(slot14, "\n")

			 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 383-386, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if 4 <= #slot16 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 387-387, warpins: 2 ---
			slot12 = slot12*3
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 388-391, warpins: 2 ---
			--- END OF BLOCK #35 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 392-396, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 397-408, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot11)/slot12

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 409-413, warpins: 3 ---
			--- END OF BLOCK #38 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 414-419, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 420-433, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 434-434, warpins: 3 ---
			return 
			--- END OF BLOCK #41 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191037 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191037
		slot1.duration_ = 5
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
			slot0:Play116191038(slot0.Play116191038)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.65
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191037].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191038 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191038
		slot1.duration_ = 6.2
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
			slot0:Play116191039(slot0.Play116191039)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-5, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 6-10, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 11-23, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 24-28, warpins: 3 ---
			slot2 = 1.5
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 29-33, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 34-53, warpins: 1 ---
			Color.New(1, 1, 1).a = Mathf.Lerp(1, 0, (slot0.time_ - slot1)/slot2)
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 54-58, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 59-64, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 65-79, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(1, 1, 1).a = 0
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 80-85, warpins: 3 ---
			slot4 = 0.3

			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 86-90, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 91-101, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_side_1026", "se_story_1026_smash02", "")

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 102-107, warpins: 3 ---
			slot6 = 0.466666666666667

			--- END OF BLOCK #12 ---

			if 0.2 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 108-112, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 113-123, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_side_1026", "se_story_1026_smash02", "")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 124-129, warpins: 3 ---
			slot8 = 0.433333333333333

			--- END OF BLOCK #15 ---

			if 0.566666666666667 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 130-134, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 135-145, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_side_1026", "se_story_1026_smash02", "")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 146-154, warpins: 3 ---
			slot9 = manager.ui.mainCamera.transform
			--- END OF BLOCK #18 ---

			if 0.666666666666667 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 155-159, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 160-163, warpins: 1 ---
			slot0.var_.shakeOldPos = slot9.localPosition
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 164-168, warpins: 3 ---
			slot11 = 0.6
			--- END OF BLOCK #21 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 169-173, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 174-192, warpins: 1 ---
			slot13, slot14 = math.modf(slot12)
			slot9.localPosition = Vector3.New(slot14*0.13, slot14*0.13, slot14*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 193-197, warpins: 3 ---
			--- END OF BLOCK #24 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 198-203, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 204-207, warpins: 1 ---
			slot9.localPosition = slot0.var_.shakeOldPos
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 208-216, warpins: 3 ---
			slot12 = manager.ui.mainCamera.transform
			--- END OF BLOCK #27 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 217-221, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 222-225, warpins: 1 ---
			slot0.var_.shakeOldPos = slot12.localPosition
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 226-230, warpins: 3 ---
			slot14 = 0.6
			--- END OF BLOCK #30 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 231-235, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 236-254, warpins: 1 ---
			slot16, slot17 = math.modf(slot15)
			slot12.localPosition = Vector3.New(slot17*0.13, slot17*0.13, slot17*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 255-259, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 260-265, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 266-269, warpins: 1 ---
			slot12.localPosition = slot0.var_.shakeOldPos
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 270-278, warpins: 3 ---
			slot15 = manager.ui.mainCamera.transform
			--- END OF BLOCK #36 ---

			if 1.36666666666667 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 279-283, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 284-287, warpins: 1 ---
			slot0.var_.shakeOldPos = slot15.localPosition
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 288-292, warpins: 3 ---
			slot17 = 0.6
			--- END OF BLOCK #39 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 293-297, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 298-316, warpins: 1 ---
			slot19, slot20 = math.modf(slot18)
			slot15.localPosition = Vector3.New(slot20*0.13, slot20*0.13, slot20*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 317-321, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 322-327, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 328-331, warpins: 1 ---
			slot15.localPosition = slot0.var_.shakeOldPos
			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 332-336, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 337-341, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ <= slot18 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 342-345, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 346-351, warpins: 3 ---
			--- END OF BLOCK #48 ---

			if slot18 + 1.96666666666667 <= slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 352-357, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ < slot18 + slot19 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 358-361, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 362-366, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 367-372, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 373-378, warpins: 2 ---
			slot21 = 0.3

			--- END OF BLOCK #53 ---

			if 1.2 < slot0.time_ then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 379-383, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.time_ <= slot20 + slot0 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 384-501, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot22 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot22.setOnUpdate(slot22, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot22.setOnComplete(slot22, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191038].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 502-524, warpins: 3 ---
			slot20 = slot20 + 0.3
			slot25 = string.split(slot23, ".")

			--- END OF BLOCK #56 ---

			if 4 > #string.split(slot23, "\n")

			 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 525-528, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if 4 <= #slot25 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 529-529, warpins: 2 ---
			slot21 = slot21*3
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 530-533, warpins: 2 ---
			--- END OF BLOCK #59 ---

			if slot20 <= slot0.time_ then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #60 534-538, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if slot0.time_ < slot20 + slot21 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 539-550, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot20)/slot21

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #61 ---

			FLOW; TARGET BLOCK #62


			--- BLOCK #62 551-555, warpins: 3 ---
			--- END OF BLOCK #62 ---

			if slot20 + slot21 <= slot0.time_ then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #63 556-561, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if slot0.time_ < slot20 + slot21 + slot0 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #64 562-575, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #64 ---

			FLOW; TARGET BLOCK #65


			--- BLOCK #65 576-576, warpins: 3 ---
			return 
			--- END OF BLOCK #65 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191039 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191039
		slot1.duration_ = 5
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
			slot0:Play116191040(slot0.Play116191040)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.65
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191039].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191040 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191040
		slot1.duration_ = 5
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
			slot0:Play116191041(slot0.Play116191041)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1

			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-22, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_16", "se_story_16_metal", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-31, warpins: 3 ---
			slot3 = manager.ui.mainCamera.transform
			--- END OF BLOCK #3 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 32-36, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 37-40, warpins: 1 ---
			slot0.var_.shakeOldPos = slot3.localPosition
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 41-45, warpins: 3 ---
			slot5 = 1
			--- END OF BLOCK #6 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 46-50, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 51-69, warpins: 1 ---
			slot7, slot8 = math.modf(slot6)
			slot3.localPosition = Vector3.New(slot8*0.13, slot8*0.13, slot8*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 70-74, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 75-80, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 81-84, warpins: 1 ---
			slot3.localPosition = slot0.var_.shakeOldPos
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 85-89, warpins: 3 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 90-94, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 95-98, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 99-104, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if slot6 + 1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 105-110, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 111-114, warpins: 1 ---
			slot0.allBtn_.enabled = true
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 115-120, warpins: 3 ---
			slot9 = 0.1
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 121-125, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 126-196, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191040].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 197-218, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #21 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 219-222, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 223-223, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 224-227, warpins: 2 ---
			--- END OF BLOCK #24 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 228-232, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 233-244, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 245-249, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 250-255, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 256-269, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 270-270, warpins: 3 ---
			return 
			--- END OF BLOCK #30 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191041 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191041
		slot1.duration_ = 7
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
			slot0:Play116191042(slot0.Play116191042)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.STwhite == nil then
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
			slot0.bgs_.STwhite.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.STwhite.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.STwhite:GetComponent("SpriteRenderer")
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

			if slot10 ~= "STwhite" then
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


			--- BLOCK #14 147-151, warpins: 3 ---
			--- END OF BLOCK #14 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 152-156, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 157-169, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 170-174, warpins: 3 ---
			slot4 = 2
			--- END OF BLOCK #17 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 175-179, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 180-199, warpins: 1 ---
			Color.New(1, 1, 1).a = Mathf.Lerp(1, 0, (slot0.time_ - slot3)/slot4)
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 200-204, warpins: 3 ---
			--- END OF BLOCK #20 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 205-210, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 211-225, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(1, 1, 1).a = 0
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 226-231, warpins: 3 ---
			slot6 = 1

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 232-236, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 237-247, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_16", "se_story_16_door02", "")

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 248-256, warpins: 3 ---
			slot7 = slot0.bgs_.STwhite.transform
			--- END OF BLOCK #26 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 257-261, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 262-272, warpins: 1 ---
			slot0.var_.moveOldPosSTwhite = slot7.localPosition
			slot7.localScale = Vector3.New(12, 12, 12)
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 273-277, warpins: 3 ---
			slot9 = 0.001
			--- END OF BLOCK #29 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 278-282, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 283-301, warpins: 1 ---
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPosSTwhite, Vector3.New(0, 0, 0), (slot0.time_ - slot8)/slot9)
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 302-306, warpins: 3 ---
			--- END OF BLOCK #32 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 307-312, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 313-319, warpins: 1 ---
			slot7.localPosition = Vector3.New(0, 0, 0)

			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 320-324, warpins: 3 ---
			--- END OF BLOCK #35 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 325-330, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 331-336, warpins: 2 ---
			slot11 = 0.775

			--- END OF BLOCK #37 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 337-341, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 342-459, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot12 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot12.setOnUpdate(slot12, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot12.setOnComplete(slot12, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191041].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 460-482, warpins: 3 ---
			slot10 = slot10 + 0.3
			slot15 = string.split(slot13, ".")

			--- END OF BLOCK #40 ---

			if 4 > #string.split(slot13, "\n")

			 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 483-486, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if 4 <= #slot15 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 487-487, warpins: 2 ---
			slot11 = slot11*3
			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 488-491, warpins: 2 ---
			--- END OF BLOCK #43 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 492-496, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 497-508, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot10)/slot11

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 509-513, warpins: 3 ---
			--- END OF BLOCK #46 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 514-519, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 520-533, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 534-534, warpins: 3 ---
			return 
			--- END OF BLOCK #49 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191042 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191042
		slot1.duration_ = 9.766666666666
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
			slot0:Play116191043(slot0.Play116191043)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.4
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #2 12-114, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[327].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1028")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191042].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191042", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191042", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 127-128, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 129-133, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 134-137, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 138-140, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 141-146, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 147-164, warpins: 1 ---
			slot0:RecordAudio("116191042", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_116191", "116191042", "story_v_out_116191.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191042", "story_v_out_116191.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 174-180, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 181-202, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 203-206, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 207-207, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 208-211, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 212-216, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 217-228, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 229-233, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 234-239, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 240-253, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 254-254, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191043 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191043
		slot1.duration_ = 0.016666666666
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-19, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			SetActive(slot0.choicesGo_, true)
			--- END OF BLOCK #0 ---

			for slot3, slot4 in ipairs(slot0.choices_)


			LOOP BLOCK #1
			GO OUT TO BLOCK #6


			--- BLOCK #1 20-22, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot3 > 1 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 23-24, warpins: 1 ---
			slot5 = false
			--- END OF BLOCK #2 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #4


			--- BLOCK #3 25-25, warpins: 1 ---
			slot5 = true

			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 26-29, warpins: 2 ---
			SetActive(slot4.go, slot5)

			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 30-31, warpins: 2 ---
			--- END OF BLOCK #5 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #0


			--- BLOCK #6 32-45, warpins: 1 ---
			slot0.choices_[1].txt.text = slot0:FormatText(StoryChoiceCfg[257].name)

			return 
			--- END OF BLOCK #6 ---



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
			slot0:Play116191044(slot0.Play116191044)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-1, warpins: 1 ---
			return 
			--- END OF BLOCK #0 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191044 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191044
		slot1.duration_ = 2.333
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.266,
			ja = 2.333
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191045(slot0.Play116191045)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.15

			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #2 12-146, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot3 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot3.setOnUpdate(slot3, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot3.setOnComplete(slot3, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191044].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191044", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 147-158, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191044", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 159-160, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot7 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 161-165, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot7 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 166-169, warpins: 1 ---
			slot2 = slot7
			slot0.duration_ = slot7 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 170-172, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot5.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 173-178, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot5.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 179-196, warpins: 1 ---
			slot0:RecordAudio("116191044", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot5.prefab_name].transform, "story_v_out_116191", "116191044", "story_v_out_116191.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 197-205, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191044", "story_v_out_116191.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 206-213, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 214-236, warpins: 3 ---
			slot1 = slot1 + 0.3
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 237-240, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 241-241, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 242-245, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 246-250, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 251-262, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 263-267, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 268-273, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 274-287, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 288-288, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191045 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191045
		slot1.duration_ = 7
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
			slot0:Play116191046(slot0.Play116191046)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1

			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-22, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_16", "se_story_16_metal", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-28, warpins: 3 ---
			slot4 = 1

			--- END OF BLOCK #3 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 29-33, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 34-44, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_16", "se_story_16_thunder", "")

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 45-53, warpins: 3 ---
			slot5 = manager.ui.mainCamera.transform
			--- END OF BLOCK #6 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 54-58, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 59-62, warpins: 1 ---
			slot0.var_.shakeOldPos = slot5.localPosition
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 63-67, warpins: 3 ---
			slot7 = 1.5
			--- END OF BLOCK #9 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 68-72, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 73-91, warpins: 1 ---
			slot9, slot10 = math.modf(slot8)
			slot5.localPosition = Vector3.New(slot10*0.13, slot10*0.13, slot10*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 92-96, warpins: 3 ---
			--- END OF BLOCK #12 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 97-102, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 103-106, warpins: 1 ---
			slot5.localPosition = slot0.var_.shakeOldPos
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 107-111, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 112-116, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 117-120, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 121-126, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot8 + 1.5 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 127-132, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 133-136, warpins: 1 ---
			slot0.allBtn_.enabled = true
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 137-142, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot0.bgs_.SK0201 == nil then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 143-174, warpins: 1 ---
			slot11 = Object.Instantiate(slot0.paintGo_)
			slot11.GetComponent(slot11, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot10)
			slot11.name = slot10
			slot11.transform.parent = slot0.stage_.transform
			slot11.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot10] = slot11
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 175-179, warpins: 2 ---
			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #24 180-184, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #25 185-220, warpins: 1 ---
			slot0.bgs_.SK0201.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.SK0201.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #25 ---

			slot15 = if slot0.bgs_.SK0201:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #26 221-223, warpins: 1 ---
			--- END OF BLOCK #26 ---

			slot16 = if slot15.sprite then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #27 224-254, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if (slot14.transform.localPosition - slot12.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot15.sprite.bounds.size.y < (slot14.transform.localPosition - slot12.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot15.sprite.bounds.size.x then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 255-256, warpins: 1 ---
			--- END OF BLOCK #28 ---

			slot25 = if not slot23 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 257-257, warpins: 2 ---
			slot25 = slot24
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 258-265, warpins: 2 ---
			slot14.transform.localScale = Vector3.New(slot25, slot25, 0)

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 266-270, warpins: 3 ---
			--- END OF BLOCK #31 ---

			for slot19, slot20 in pairs(slot0.bgs_)


			LOOP BLOCK #32
			GO OUT TO BLOCK #35


			--- BLOCK #32 271-272, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot19 ~= "SK0201" then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 273-280, warpins: 1 ---
			slot20.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 281-282, warpins: 3 ---
			--- END OF BLOCK #34 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #31


			--- BLOCK #35 283-287, warpins: 3 ---
			--- END OF BLOCK #35 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 288-292, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 293-305, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 306-310, warpins: 3 ---
			slot13 = 2
			--- END OF BLOCK #38 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 311-315, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 316-335, warpins: 1 ---
			Color.New(1, 1, 1).a = Mathf.Lerp(1, 0, (slot0.time_ - slot12)/slot13)
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 336-340, warpins: 3 ---
			--- END OF BLOCK #41 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 341-346, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 347-361, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(1, 1, 1).a = 0
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 362-370, warpins: 3 ---
			slot14 = slot0.bgs_.SK0201.transform
			--- END OF BLOCK #44 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #45 371-375, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 376-379, warpins: 1 ---
			slot0.var_.moveOldPosSK0201 = slot14.localPosition
			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 380-384, warpins: 3 ---
			slot16 = 0.001
			--- END OF BLOCK #47 ---

			if slot15 <= slot0.time_ then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #48 385-389, warpins: 1 ---
			--- END OF BLOCK #48 ---

			if slot0.time_ < slot15 + slot16 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 390-408, warpins: 1 ---
			slot14.localPosition = Vector3.Lerp(slot0.var_.moveOldPosSK0201, Vector3.New(0, 0, 6), (slot0.time_ - slot15)/slot16)
			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 409-413, warpins: 3 ---
			--- END OF BLOCK #50 ---

			if slot15 + slot16 <= slot0.time_ then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 414-419, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 420-426, warpins: 1 ---
			slot14.localPosition = Vector3.New(0, 0, 6)
			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 427-435, warpins: 3 ---
			slot17 = slot0.bgs_.SK0201.transform
			--- END OF BLOCK #53 ---

			if 0.0340000000000012 < slot0.time_ then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 436-440, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.time_ <= slot18 + slot0 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 441-444, warpins: 1 ---
			slot0.var_.moveOldPosSK0201 = slot17.localPosition
			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 445-449, warpins: 3 ---
			slot19 = 6
			--- END OF BLOCK #56 ---

			if slot18 <= slot0.time_ then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #57 450-454, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if slot0.time_ < slot18 + slot19 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 455-473, warpins: 1 ---
			slot17.localPosition = Vector3.Lerp(slot0.var_.moveOldPosSK0201, Vector3.New(0, 1, 10), (slot0.time_ - slot18)/slot19)
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 474-478, warpins: 3 ---
			--- END OF BLOCK #59 ---

			if slot18 + slot19 <= slot0.time_ then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #60 479-484, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if slot0.time_ < slot18 + slot19 + slot0 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 485-491, warpins: 1 ---
			slot17.localPosition = Vector3.New(0, 1, 10)
			--- END OF BLOCK #61 ---

			FLOW; TARGET BLOCK #62


			--- BLOCK #62 492-496, warpins: 3 ---
			--- END OF BLOCK #62 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #63 497-501, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if slot0.time_ <= slot20 + slot0 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #64 502-505, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #64 ---

			FLOW; TARGET BLOCK #65


			--- BLOCK #65 506-511, warpins: 3 ---
			--- END OF BLOCK #65 ---

			if slot20 + 6.034 <= slot0.time_ then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #66 512-517, warpins: 1 ---
			--- END OF BLOCK #66 ---

			if slot0.time_ < slot20 + slot21 + slot0 then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #67 518-521, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #67 ---

			FLOW; TARGET BLOCK #68


			--- BLOCK #68 522-526, warpins: 3 ---
			--- END OF BLOCK #68 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #69 527-532, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 533-538, warpins: 2 ---
			slot23 = 1.225

			--- END OF BLOCK #70 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 539-543, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.time_ <= slot22 + slot0 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 544-661, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot24 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot24.setOnUpdate(slot24, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot24.setOnComplete(slot24, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191045].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 662-684, warpins: 3 ---
			slot22 = slot22 + 0.3
			slot27 = string.split(slot25, ".")

			--- END OF BLOCK #73 ---

			if 4 > #string.split(slot25, "\n")

			 then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #75
			end


			--- BLOCK #74 685-688, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if 4 <= #slot27 then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 689-689, warpins: 2 ---
			slot23 = slot23*3
			--- END OF BLOCK #75 ---

			FLOW; TARGET BLOCK #76


			--- BLOCK #76 690-693, warpins: 2 ---
			--- END OF BLOCK #76 ---

			if slot22 <= slot0.time_ then
			JUMP TO BLOCK #77
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #77 694-698, warpins: 1 ---
			--- END OF BLOCK #77 ---

			if slot0.time_ < slot22 + slot23 then
			JUMP TO BLOCK #78
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #78 699-710, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot22)/slot23

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #78 ---

			FLOW; TARGET BLOCK #79


			--- BLOCK #79 711-715, warpins: 3 ---
			--- END OF BLOCK #79 ---

			if slot22 + slot23 <= slot0.time_ then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #80 716-721, warpins: 1 ---
			--- END OF BLOCK #80 ---

			if slot0.time_ < slot22 + slot23 + slot0 then
			JUMP TO BLOCK #81
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #81 722-735, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #81 ---

			FLOW; TARGET BLOCK #82


			--- BLOCK #82 736-736, warpins: 3 ---
			return 
			--- END OF BLOCK #82 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191046 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191046
		slot1.duration_ = 4.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.3,
			ja = 2.5
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191047(slot0.Play116191047)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.425
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #2 12-114, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[327].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1028")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191046].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191046", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191046", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 127-128, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 129-133, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 134-137, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 138-140, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 141-146, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 147-164, warpins: 1 ---
			slot0:RecordAudio("116191046", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_116191", "116191046", "story_v_out_116191.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191046", "story_v_out_116191.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 174-180, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 181-202, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 203-206, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 207-207, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 208-211, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 212-216, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 217-228, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 229-233, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 234-239, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 240-253, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 254-254, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191047 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191047
		slot1.duration_ = 5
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
			slot0:Play116191048(slot0.Play116191048)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.25
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-96, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[7].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191047].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 97-118, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 119-122, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 123-123, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 124-127, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 128-132, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 133-144, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 145-149, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 150-155, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 156-169, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 170-170, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191048 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191048
		slot1.duration_ = 11.366
		--- END OF BLOCK #0 ---

		if ({
			zh = 11.366,
			ja = 7.366
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191049(slot0.Play116191049)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.975
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #2 12-114, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[327].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1028")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191048].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191048", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191048", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 127-128, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 129-133, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 134-137, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 138-140, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 141-146, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 147-164, warpins: 1 ---
			slot0:RecordAudio("116191048", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_116191", "116191048", "story_v_out_116191.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191048", "story_v_out_116191.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 174-180, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 181-202, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 203-206, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 207-207, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 208-211, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 212-216, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 217-228, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 229-233, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 234-239, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 240-253, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 254-254, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191049 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191049
		slot1.duration_ = 5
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
			slot0:Play116191050(slot0.Play116191050)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.175
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191049].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191050 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191050
		slot1.duration_ = 7.233
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.233,
			ja = 6.5
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191051(slot0.Play116191051)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.7
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #2 12-114, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[327].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1028")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191050].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191050", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191050", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 127-128, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 129-133, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 134-137, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 138-140, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 141-146, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 147-164, warpins: 1 ---
			slot0:RecordAudio("116191050", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_116191", "116191050", "story_v_out_116191.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191050", "story_v_out_116191.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 174-180, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 181-202, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 203-206, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 207-207, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 208-211, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 212-216, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 217-228, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 229-233, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 234-239, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 240-253, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 254-254, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191051 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191051
		slot1.duration_ = 9.033
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.333,
			ja = 9.033
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191052(slot0.Play116191052)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.475
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #2 12-114, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[327].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1028")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191051].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191051", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191051", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 127-128, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 129-133, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 134-137, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 138-140, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 141-146, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 147-164, warpins: 1 ---
			slot0:RecordAudio("116191051", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_116191", "116191051", "story_v_out_116191.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191051", "story_v_out_116191.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 174-180, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 181-202, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 203-206, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 207-207, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 208-211, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 212-216, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 217-228, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 229-233, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 234-239, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 240-253, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 254-254, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191052 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191052
		slot1.duration_ = 5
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
			slot0:Play116191053(slot0.Play116191053)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.3
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191052].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191053 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191053
		slot1.duration_ = 4.333
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.533,
			ja = 4.333
		})[manager.audio:GetLocalizationFlag()

		] ~= nil then
		JUMP TO BLOCK #1
		else
		JUMP TO BLOCK #2
		end


		--- BLOCK #1 20-21, warpins: 1 ---
		slot1.duration_ = slot2[slot3]
		--- END OF BLOCK #1 ---

		FLOW; TARGET BLOCK #2


		--- BLOCK #2 22-29, warpins: 2 ---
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
			slot0:Play116191054(slot0.Play116191054)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.STblack == nil then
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
			slot0.bgs_.STblack.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.STblack.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.STblack:GetComponent("SpriteRenderer")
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

			if slot10 ~= "STblack" then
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


			--- BLOCK #14 147-151, warpins: 3 ---
			--- END OF BLOCK #14 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 152-156, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 157-169, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 170-174, warpins: 3 ---
			slot4 = 2
			--- END OF BLOCK #17 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 175-179, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 180-199, warpins: 1 ---
			Color.New(1, 1, 1).a = Mathf.Lerp(1, 0, (slot0.time_ - slot3)/slot4)
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 200-204, warpins: 3 ---
			--- END OF BLOCK #20 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 205-210, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 211-225, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(1, 1, 1).a = 0
			slot0.mask_.color = Color.New(1, 1, 1)

			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 226-230, warpins: 3 ---
			--- END OF BLOCK #23 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 231-236, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 237-242, warpins: 2 ---
			slot6 = 0.125

			--- END OF BLOCK #25 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #26 243-247, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #27 248-396, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot7 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot7.setOnUpdate(slot7, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot7.setOnComplete(slot7, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[328].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10025")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191053].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #27 ---

			if manager.audio:GetVoiceLength("story_v_out_116191", "116191053", "story_v_out_116191.awb")
			 ~= 0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #28 397-408, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116191", "116191053", "story_v_out_116191.awb")

			/1000 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 409-410, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot6 < slot11 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 411-415, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.duration_ < slot11 + slot5 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 416-419, warpins: 1 ---
			slot6 = slot11
			slot0.duration_ = slot11 + slot5

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 420-422, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 423-428, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 429-446, warpins: 1 ---
			slot0:RecordAudio("116191053", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_116191", "116191053", "story_v_out_116191.awb"))
			--- END OF BLOCK #34 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #36


			--- BLOCK #35 447-455, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116191", "116191053", "story_v_out_116191.awb")
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 456-463, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 464-486, warpins: 3 ---
			slot5 = slot5 + 0.3
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #37 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 487-490, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 491-491, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 492-495, warpins: 2 ---
			--- END OF BLOCK #40 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 496-500, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 501-512, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 513-517, warpins: 3 ---
			--- END OF BLOCK #43 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 518-523, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 524-537, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 538-538, warpins: 3 ---
			return 
			--- END OF BLOCK #46 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116191054 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191054
		slot1.duration_ = 5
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
			slot0:Play116191055(slot0.Play116191055)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.9
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191054].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116191055 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116191055
		slot1.duration_ = 5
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
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.75
			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #1 7-11, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 12-82, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116191055].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 83-104, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 105-108, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 109-109, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 110-113, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 114-118, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 119-130, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 131-135, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-141, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 142-155, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 156-156, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	assets = {
		"Textures/Story/Background/ST36",
		"Textures/Story/Background/STwhite",
		"Textures/Story/Background/SK0201",
		"Textures/Story/Background/STblack"
	},
	voices = {
		"story_v_out_116191.awb"
	}
}
--- END OF BLOCK #0 ---



