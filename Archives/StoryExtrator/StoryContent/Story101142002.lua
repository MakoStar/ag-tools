--- BLOCK #0 1-107, warpins: 1 ---
return {
	Play114202001 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202001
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
			slot0:Play114202002(slot0.Play114202002)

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
			slot2 = 2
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
			Color.New(0, 0, 0).a = Mathf.Lerp(1, 0, (slot0.time_ - slot1)/slot2)
			slot0.mask_.color = Color.New(0, 0, 0)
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
			Color.New(0, 0, 0).a = 0
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 80-85, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot0.bgs_.F04 == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 86-117, warpins: 1 ---
			slot4 = Object.Instantiate(slot0.paintGo_)
			slot4.GetComponent(slot4, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot3)
			slot4.name = slot3
			slot4.transform.parent = slot0.stage_.transform
			slot4.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot3] = slot4
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 118-122, warpins: 2 ---
			--- END OF BLOCK #11 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #12 123-127, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #13 128-163, warpins: 1 ---
			slot0.bgs_.F04.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.F04.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #13 ---

			slot8 = if slot0.bgs_.F04:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #14 164-166, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot9 = if slot8.sprite then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #15 167-197, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if (slot7.transform.localPosition - slot5.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot8.sprite.bounds.size.y < (slot7.transform.localPosition - slot5.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot8.sprite.bounds.size.x then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 198-199, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot18 = if not slot16 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 200-200, warpins: 2 ---
			slot18 = slot17
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 201-208, warpins: 2 ---
			slot7.transform.localScale = Vector3.New(slot18, slot18, 0)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 209-213, warpins: 3 ---
			--- END OF BLOCK #19 ---

			for slot12, slot13 in pairs(slot0.bgs_)


			LOOP BLOCK #20
			GO OUT TO BLOCK #23


			--- BLOCK #20 214-215, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot12 ~= "F04" then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 216-223, warpins: 1 ---
			slot13.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 224-225, warpins: 3 ---
			--- END OF BLOCK #22 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #19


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
			slot0:AudioAction("play", "music", "ui_battle", "ui_battle_stopbgm", "")

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 248-253, warpins: 3 ---
			slot8 = 0.333333333333333

			--- END OF BLOCK #26 ---

			if 2 < slot0.time_ then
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
			slot0:AudioAction("play", "music", "bgm_activity_1_3_story_battle", "bgm_activity_1_3_story_battle", "bgm_activity_1_3_story_battle.awb")
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 270-274, warpins: 3 ---
			--- END OF BLOCK #29 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 275-280, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 281-286, warpins: 2 ---
			slot10 = 0.05

			--- END OF BLOCK #31 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 287-291, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 292-423, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot11 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot11.setOnUpdate(slot11, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot11.setOnComplete(slot11, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[234].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 424-446, warpins: 3 ---
			slot9 = slot9 + 0.3
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #34 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 447-450, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 451-451, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 452-455, warpins: 2 ---
			--- END OF BLOCK #37 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 456-460, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 461-472, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 473-477, warpins: 3 ---
			--- END OF BLOCK #40 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 478-483, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 484-497, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 498-498, warpins: 3 ---
			return 
			--- END OF BLOCK #43 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202002 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202002
		slot1.duration_ = 1.4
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
			slot0:Play114202003(slot0.Play114202003)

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


			--- BLOCK #2 12-113, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[209].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_2050")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202002", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 114-125, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202002", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 126-127, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 128-132, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 133-136, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 137-139, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 140-145, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 146-163, warpins: 1 ---
			slot0:RecordAudio("114202002", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_114202", "114202002", "story_v_out_114202.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 164-172, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202002", "story_v_out_114202.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 173-179, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 180-201, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 202-205, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 206-206, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 207-210, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 211-215, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 216-227, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 228-232, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 233-238, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 239-252, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 253-253, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202003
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
			slot0:Play114202004(slot0.Play114202004)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.95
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202003].content)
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
	Play114202004 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202004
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
			slot0:Play114202005(slot0.Play114202005)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202004].content)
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
	Play114202005 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202005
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
			slot0:Play114202006(slot0.Play114202006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.25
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202005].content)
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
	Play114202006 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202006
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
			slot0:Play114202007(slot0.Play114202007)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202006].content)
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
	Play114202007 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202007
		slot1.duration_ = 1.766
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
			slot0:Play114202008(slot0.Play114202008)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.10017 == nil then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 7-46, warpins: 1 ---
			slot2 = Object.Instantiate(slot0.imageGo_, slot0.canvasGo_.transform)

			slot2.transform:SetSiblingIndex(1)

			slot2.name = slot1
			slot3 = slot2.GetComponent(slot2, typeof(Image))
			slot3.sprite = getSpriteWithoutAtlas("Textures/Character/Portrait/" .. slot1)

			slot3.SetNativeSize(slot3)

			slot2.transform.localPosition = Vector3.New(0, 100000, 0)
			slot0.actors_[slot1] = slot2
			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 47-55, warpins: 2 ---
			slot2 = slot0.actors_.10017.transform
			--- END OF BLOCK #2 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #3 56-60, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 61-77, warpins: 1 ---
			slot0.var_.moveOldPos10017 = slot2.localPosition
			slot2.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10017", 2)

			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 78-82, warpins: 3 ---
			slot4 = 0.001
			--- END OF BLOCK #5 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 83-87, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 88-106, warpins: 1 ---
			slot2.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10017, Vector3.New(-390, -350, -180), (slot0.time_ - slot3)/slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 107-111, warpins: 3 ---
			--- END OF BLOCK #8 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #9 112-117, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 118-124, warpins: 1 ---
			slot2.localPosition = Vector3.New(-390, -350, -180)
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 125-132, warpins: 3 ---
			slot5 = slot0.actors_.10017

			--- END OF BLOCK #11 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 133-137, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 138-143, warpins: 1 ---
			--- END OF BLOCK #13 ---

			slot7 = if slot5.GetComponent(slot5, "Image")

			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 144-146, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot7
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 147-151, warpins: 4 ---
			slot7 = 0.034
			--- END OF BLOCK #15 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 152-156, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 157-165, warpins: 1 ---
			slot8 = (slot0.time_ - slot6)/slot7
			--- END OF BLOCK #17 ---

			slot9 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 166-179, warpins: 1 ---
			slot9 = Mathf.Lerp(0.5, 1, slot8)
			slot0.var_.highlightMatValue10017.color.r = slot9
			slot0.var_.highlightMatValue10017.color.g = slot9
			slot0.var_.highlightMatValue10017.color.b = slot9
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 180-184, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 185-190, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 191-195, warpins: 1 ---
			--- END OF BLOCK #21 ---

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 196-209, warpins: 1 ---
			slot5.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 210-217, warpins: 4 ---
			slot8 = slot0.actors_.10017

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #24 218-222, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 223-228, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot10 = if slot8.GetComponent(slot8, "Image")

			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 229-236, warpins: 1 ---
			slot0.var_.alphaMatValue10017 = slot10
			slot0.var_.alphaOldValue10017 = slot10.color.a
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 237-240, warpins: 2 ---
			slot0.var_.alphaOldValue10017 = 0
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 241-245, warpins: 3 ---
			slot10 = 0.5
			--- END OF BLOCK #28 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 246-250, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 251-267, warpins: 1 ---
			slot12 = Mathf.Lerp(slot0.var_.alphaOldValue10017, 1, (slot0.time_ - slot9)/slot10)
			--- END OF BLOCK #30 ---

			slot13 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 268-276, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = slot12
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 277-281, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #33 282-287, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 288-292, warpins: 1 ---
			--- END OF BLOCK #34 ---

			slot11 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 293-299, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = 1
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 300-305, warpins: 4 ---
			slot12 = 0.175
			--- END OF BLOCK #36 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #37 306-310, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #38 311-398, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202007].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #38 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202007", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #39 399-410, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202007", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #40 411-412, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot12 < slot16 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 413-417, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.duration_ < slot16 + slot11 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 418-421, warpins: 1 ---
			slot12 = slot16
			slot0.duration_ = slot16 + slot11

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 422-424, warpins: 4 ---
			--- END OF BLOCK #43 ---

			if slot14.prefab_name ~= "" then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 425-430, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.actors_[slot14.prefab_name] ~= nil then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 431-448, warpins: 1 ---
			slot0:RecordAudio("114202007", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot14.prefab_name].transform, "story_v_out_114202", "114202007", "story_v_out_114202.awb"))
			--- END OF BLOCK #45 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #47


			--- BLOCK #46 449-457, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202007", "story_v_out_114202.awb")
			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 458-464, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 465-486, warpins: 3 ---
			slot16 = string.split(slot14, ".")

			--- END OF BLOCK #48 ---

			if 4 > #string.split(slot14, "\n")

			 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 487-490, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if 4 <= #slot16 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 491-491, warpins: 2 ---
			slot12 = slot12*3
			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 492-495, warpins: 2 ---
			--- END OF BLOCK #51 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 496-500, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 501-512, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot11)/slot12

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 513-517, warpins: 3 ---
			--- END OF BLOCK #54 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 518-523, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 524-537, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 538-538, warpins: 3 ---
			return 
			--- END OF BLOCK #57 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202008 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202008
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
			slot0:Play114202009(slot0.Play114202009)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.5
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 1
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 87-91, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 92-162, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 163-184, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 185-188, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 189-189, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 190-193, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 194-198, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 199-210, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 211-215, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 216-221, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 222-235, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 236-236, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202009 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202009
		slot1.duration_ = 1.066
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
			slot0:Play114202010(slot0.Play114202010)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.10015_split_1 == nil then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 7-46, warpins: 1 ---
			slot2 = Object.Instantiate(slot0.imageGo_, slot0.canvasGo_.transform)

			slot2.transform:SetSiblingIndex(1)

			slot2.name = slot1
			slot3 = slot2.GetComponent(slot2, typeof(Image))
			slot3.sprite = getSpriteWithoutAtlas("Textures/Character/Portrait/" .. slot1)

			slot3.SetNativeSize(slot3)

			slot2.transform.localPosition = Vector3.New(0, 100000, 0)
			slot0.actors_[slot1] = slot2
			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 47-55, warpins: 2 ---
			slot2 = slot0.actors_.10015_split_1.transform
			--- END OF BLOCK #2 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #3 56-60, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 61-77, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_1 = slot2.localPosition
			slot2.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_1", 4)

			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 78-82, warpins: 3 ---
			slot4 = 0.001
			--- END OF BLOCK #5 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 83-87, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 88-106, warpins: 1 ---
			slot2.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_1, Vector3.New(390, -350, -180), (slot0.time_ - slot3)/slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 107-111, warpins: 3 ---
			--- END OF BLOCK #8 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #9 112-117, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 118-124, warpins: 1 ---
			slot2.localPosition = Vector3.New(390, -350, -180)
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 125-132, warpins: 3 ---
			slot5 = slot0.actors_.10015_split_1

			--- END OF BLOCK #11 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 133-137, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 138-143, warpins: 1 ---
			--- END OF BLOCK #13 ---

			slot7 = if slot5.GetComponent(slot5, "Image")

			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 144-146, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot7
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 147-151, warpins: 4 ---
			slot7 = 0.034
			--- END OF BLOCK #15 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 152-156, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 157-165, warpins: 1 ---
			slot8 = (slot0.time_ - slot6)/slot7
			--- END OF BLOCK #17 ---

			slot9 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 166-179, warpins: 1 ---
			slot9 = Mathf.Lerp(0.5, 1, slot8)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot9
			slot0.var_.highlightMatValue10015_split_1.color.g = slot9
			slot0.var_.highlightMatValue10015_split_1.color.b = slot9
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 180-184, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 185-190, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 191-195, warpins: 1 ---
			--- END OF BLOCK #21 ---

			slot8 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 196-209, warpins: 1 ---
			slot5.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_1.color.r = 1
			slot0.var_.highlightMatValue10015_split_1.color.g = 1
			slot0.var_.highlightMatValue10015_split_1.color.b = 1
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 210-217, warpins: 4 ---
			slot8 = slot0.actors_.10015_split_1

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #24 218-222, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 223-228, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot10 = if slot8.GetComponent(slot8, "Image")

			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 229-236, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1 = slot10
			slot0.var_.alphaOldValue10015_split_1 = slot10.color.a
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 237-240, warpins: 2 ---
			slot0.var_.alphaOldValue10015_split_1 = 0
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 241-245, warpins: 3 ---
			slot10 = 0.5
			--- END OF BLOCK #28 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 246-250, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 251-267, warpins: 1 ---
			slot12 = Mathf.Lerp(slot0.var_.alphaOldValue10015_split_1, 1, (slot0.time_ - slot9)/slot10)
			--- END OF BLOCK #30 ---

			slot13 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 268-276, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = slot12
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 277-281, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #33 282-287, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 288-292, warpins: 1 ---
			--- END OF BLOCK #34 ---

			slot11 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 293-299, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = 1
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 300-305, warpins: 4 ---
			slot12 = 0.075
			--- END OF BLOCK #36 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #37 306-310, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #38 311-398, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202009].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #38 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202009", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #39 399-410, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202009", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #40 411-412, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot12 < slot16 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 413-417, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.duration_ < slot16 + slot11 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 418-421, warpins: 1 ---
			slot12 = slot16
			slot0.duration_ = slot16 + slot11

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 422-424, warpins: 4 ---
			--- END OF BLOCK #43 ---

			if slot14.prefab_name ~= "" then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 425-430, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.actors_[slot14.prefab_name] ~= nil then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 431-448, warpins: 1 ---
			slot0:RecordAudio("114202009", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot14.prefab_name].transform, "story_v_out_114202", "114202009", "story_v_out_114202.awb"))
			--- END OF BLOCK #45 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #47


			--- BLOCK #46 449-457, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202009", "story_v_out_114202.awb")
			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 458-464, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 465-486, warpins: 3 ---
			slot16 = string.split(slot14, ".")

			--- END OF BLOCK #48 ---

			if 4 > #string.split(slot14, "\n")

			 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 487-490, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if 4 <= #slot16 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 491-491, warpins: 2 ---
			slot12 = slot12*3
			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 492-495, warpins: 2 ---
			--- END OF BLOCK #51 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 496-500, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 501-512, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot11)/slot12

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 513-517, warpins: 3 ---
			--- END OF BLOCK #54 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 518-523, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 524-537, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 538-538, warpins: 3 ---
			return 
			--- END OF BLOCK #57 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202010 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202010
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
			slot0:Play114202011(slot0.Play114202011)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot5
			slot0.var_.highlightMatValue10015_split_1.color.g = slot5
			slot0.var_.highlightMatValue10015_split_1.color.b = slot5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 0.6
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 87-91, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 92-162, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 163-184, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 185-188, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 189-189, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 190-193, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 194-198, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 199-210, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 211-215, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 216-221, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 222-235, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 236-236, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202011 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202011
		slot1.duration_ = 1.5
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
			slot0:Play114202012(slot0.Play114202012)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.10015_split_2 == nil then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 7-46, warpins: 1 ---
			slot2 = Object.Instantiate(slot0.imageGo_, slot0.canvasGo_.transform)

			slot2.transform:SetSiblingIndex(1)

			slot2.name = slot1
			slot3 = slot2.GetComponent(slot2, typeof(Image))
			slot3.sprite = getSpriteWithoutAtlas("Textures/Character/Portrait/" .. slot1)

			slot3.SetNativeSize(slot3)

			slot2.transform.localPosition = Vector3.New(0, 100000, 0)
			slot0.actors_[slot1] = slot2
			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 47-54, warpins: 2 ---
			slot2 = slot0.actors_.10015_split_2

			--- END OF BLOCK #2 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #3 55-59, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 60-65, warpins: 1 ---
			--- END OF BLOCK #4 ---

			slot4 = if slot2.GetComponent(slot2, "Image")

			 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 66-68, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_2 = slot4
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 69-73, warpins: 4 ---
			slot4 = 0.034
			--- END OF BLOCK #6 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #7 74-78, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 79-87, warpins: 1 ---
			slot5 = (slot0.time_ - slot3)/slot4
			--- END OF BLOCK #8 ---

			slot6 = if slot0.var_.highlightMatValue10015_split_2 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 88-101, warpins: 1 ---
			slot6 = Mathf.Lerp(0.5, 1, slot5)
			slot0.var_.highlightMatValue10015_split_2.color.r = slot6
			slot0.var_.highlightMatValue10015_split_2.color.g = slot6
			slot0.var_.highlightMatValue10015_split_2.color.b = slot6
			slot0.var_.highlightMatValue10015_split_2.color = slot0.var_.highlightMatValue10015_split_2.color

			--- END OF BLOCK #9 ---

			FLOW; TARGET BLOCK #10


			--- BLOCK #10 102-106, warpins: 4 ---
			--- END OF BLOCK #10 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #11 107-112, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #12 113-117, warpins: 1 ---
			--- END OF BLOCK #12 ---

			slot5 = if slot0.var_.highlightMatValue10015_split_2 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 118-131, warpins: 1 ---
			slot2.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_2.color.r = 1
			slot0.var_.highlightMatValue10015_split_2.color.g = 1
			slot0.var_.highlightMatValue10015_split_2.color.b = 1
			slot0.var_.highlightMatValue10015_split_2.color = slot0.var_.highlightMatValue10015_split_2.color
			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 132-140, warpins: 4 ---
			slot5 = slot0.actors_.10015_split_2.transform
			--- END OF BLOCK #14 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 141-145, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 146-162, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_2 = slot5.localPosition
			slot5.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_2", 4)

			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 163-167, warpins: 3 ---
			slot7 = 0.001
			--- END OF BLOCK #17 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 168-172, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 173-191, warpins: 1 ---
			slot5.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_2, Vector3.New(390, -350, -180), (slot0.time_ - slot6)/slot7)
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 192-196, warpins: 3 ---
			--- END OF BLOCK #20 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 197-202, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 203-209, warpins: 1 ---
			slot5.localPosition = Vector3.New(390, -350, -180)
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 210-215, warpins: 3 ---
			slot9 = 0.15
			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #24 216-220, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #25 221-308, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202011].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #25 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202011", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #26 309-320, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202011", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 321-322, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 323-327, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 328-331, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 332-334, warpins: 4 ---
			--- END OF BLOCK #30 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 335-340, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 341-358, warpins: 1 ---
			slot0:RecordAudio("114202011", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_114202", "114202011", "story_v_out_114202.awb"))
			--- END OF BLOCK #32 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #34


			--- BLOCK #33 359-367, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202011", "story_v_out_114202.awb")
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 368-374, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 375-396, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #35 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 397-400, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 401-401, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 402-405, warpins: 2 ---
			--- END OF BLOCK #38 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 406-410, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 411-422, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 423-427, warpins: 3 ---
			--- END OF BLOCK #41 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 428-433, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 434-447, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 448-448, warpins: 3 ---
			return 
			--- END OF BLOCK #44 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202012 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202012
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
			slot0:Play114202013(slot0.Play114202013)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_2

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_2 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10015_split_2 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10015_split_2.color.r = slot5
			slot0.var_.highlightMatValue10015_split_2.color.g = slot5
			slot0.var_.highlightMatValue10015_split_2.color.b = slot5
			slot0.var_.highlightMatValue10015_split_2.color = slot0.var_.highlightMatValue10015_split_2.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10015_split_2 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_2.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_2.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_2.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_2.color = slot0.var_.highlightMatValue10015_split_2.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 0.625
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 87-91, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 92-162, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202012].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 163-184, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 185-188, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 189-189, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 190-193, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 194-198, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 199-210, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 211-215, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 216-221, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 222-235, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 236-236, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202013 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202013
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
			slot0:Play114202014(slot0.Play114202014)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_2.transform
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


			--- BLOCK #2 15-31, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_2 = slot1.localPosition
			slot1.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_2", 7)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 32-36, warpins: 3 ---
			slot3 = 0.001
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 37-41, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 42-60, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_2, Vector3.New(0, -2000, -180), (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 61-65, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 66-71, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 72-78, warpins: 1 ---
			slot1.localPosition = Vector3.New(0, -2000, -180)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 79-87, warpins: 3 ---
			slot4 = slot0.actors_.10015_split_1.transform
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 88-92, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 93-109, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_1 = slot4.localPosition
			slot4.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_1", 3)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 110-114, warpins: 3 ---
			slot6 = 0.001
			--- END OF BLOCK #12 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 115-119, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 120-138, warpins: 1 ---
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_1, Vector3.New(0, -350, -180), (slot0.time_ - slot5)/slot6)
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 139-143, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 144-149, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 150-156, warpins: 1 ---
			slot4.localPosition = Vector3.New(0, -350, -180)
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 157-164, warpins: 3 ---
			slot7 = slot0.actors_.10017

			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 165-169, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 170-175, warpins: 1 ---
			--- END OF BLOCK #20 ---

			slot9 = if slot7.GetComponent(slot7, "Image")

			 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 176-178, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot9
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 179-183, warpins: 4 ---
			slot9 = 0.034
			--- END OF BLOCK #22 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 184-188, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 189-197, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #24 ---

			slot11 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 198-211, warpins: 1 ---
			slot11 = Mathf.Lerp(1, 0.5, slot10)
			slot0.var_.highlightMatValue10017.color.r = slot11
			slot0.var_.highlightMatValue10017.color.g = slot11
			slot0.var_.highlightMatValue10017.color.b = slot11
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 212-216, warpins: 4 ---
			--- END OF BLOCK #26 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 217-222, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 223-227, warpins: 1 ---
			--- END OF BLOCK #28 ---

			slot10 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 228-236, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 237-244, warpins: 4 ---
			slot10 = slot0.actors_.10015_split_1

			--- END OF BLOCK #30 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #31 245-249, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #32 250-255, warpins: 1 ---
			--- END OF BLOCK #32 ---

			slot12 = if slot10.GetComponent(slot10, "Image")

			 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 256-263, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1 = slot12
			slot0.var_.alphaOldValue10015_split_1 = slot12.color.a
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 264-267, warpins: 2 ---
			slot0.var_.alphaOldValue10015_split_1 = 0
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 268-272, warpins: 3 ---
			slot12 = 0.5
			--- END OF BLOCK #35 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #36 273-277, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 278-294, warpins: 1 ---
			slot14 = Mathf.Lerp(slot0.var_.alphaOldValue10015_split_1, 1, (slot0.time_ - slot11)/slot12)
			--- END OF BLOCK #37 ---

			slot15 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 295-303, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = slot14
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 304-308, warpins: 4 ---
			--- END OF BLOCK #39 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #40 309-314, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 315-319, warpins: 1 ---
			--- END OF BLOCK #41 ---

			slot13 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 320-326, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = 1
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 327-335, warpins: 4 ---
			slot13 = slot0.actors_.10017.transform
			--- END OF BLOCK #43 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 336-340, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 341-357, warpins: 1 ---
			slot0.var_.moveOldPos10017 = slot13.localPosition
			slot13.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10017", 7)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 358-362, warpins: 3 ---
			slot15 = 0.001
			--- END OF BLOCK #46 ---

			if slot14 <= slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 363-367, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ < slot14 + slot15 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 368-386, warpins: 1 ---
			slot13.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10017, Vector3.New(0, -2000, 300), (slot0.time_ - slot14)/slot15)
			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 387-391, warpins: 3 ---
			--- END OF BLOCK #49 ---

			if slot14 + slot15 <= slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 392-397, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 398-404, warpins: 1 ---
			slot13.localPosition = Vector3.New(0, -2000, 300)
			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 405-412, warpins: 3 ---
			slot16 = slot0.actors_.10015_split_1

			--- END OF BLOCK #52 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #53 413-417, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 418-423, warpins: 1 ---
			--- END OF BLOCK #54 ---

			slot18 = if slot16.GetComponent(slot16, "Image")

			 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 424-426, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot18
			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 427-431, warpins: 4 ---
			slot18 = 0.034
			--- END OF BLOCK #56 ---

			if slot17 <= slot0.time_ then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #57 432-436, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if slot0.time_ < slot17 + slot18 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #58 437-445, warpins: 1 ---
			slot19 = (slot0.time_ - slot17)/slot18
			--- END OF BLOCK #58 ---

			slot20 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 446-459, warpins: 1 ---
			slot20 = Mathf.Lerp(0.5, 1, slot19)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot20
			slot0.var_.highlightMatValue10015_split_1.color.g = slot20
			slot0.var_.highlightMatValue10015_split_1.color.b = slot20
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 460-464, warpins: 4 ---
			--- END OF BLOCK #60 ---

			if slot17 + slot18 <= slot0.time_ then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #61 465-470, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if slot0.time_ < slot17 + slot18 + slot0 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 471-475, warpins: 1 ---
			--- END OF BLOCK #62 ---

			slot19 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 476-489, warpins: 1 ---
			slot16.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_1.color.r = 1
			slot0.var_.highlightMatValue10015_split_1.color.g = 1
			slot0.var_.highlightMatValue10015_split_1.color.b = 1
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 490-495, warpins: 4 ---
			slot20 = 0.675
			--- END OF BLOCK #64 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 496-500, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ <= slot19 + slot0 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 501-571, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202013].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 572-593, warpins: 3 ---
			slot24 = string.split(slot22, ".")

			--- END OF BLOCK #67 ---

			if 4 > #string.split(slot22, "\n")

			 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 594-597, warpins: 1 ---
			--- END OF BLOCK #68 ---

			if 4 <= #slot24 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #69 598-598, warpins: 2 ---
			slot20 = slot20*3
			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 599-602, warpins: 2 ---
			--- END OF BLOCK #70 ---

			if slot19 <= slot0.time_ then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 603-607, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.time_ < slot19 + slot20 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 608-619, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot19)/slot20

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 620-624, warpins: 3 ---
			--- END OF BLOCK #73 ---

			if slot19 + slot20 <= slot0.time_ then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #74 625-630, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if slot0.time_ < slot19 + slot20 + slot0 then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 631-644, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #75 ---

			FLOW; TARGET BLOCK #76


			--- BLOCK #76 645-645, warpins: 3 ---
			return 
			--- END OF BLOCK #76 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202014 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202014
		slot1.duration_ = 5.366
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
			slot0:Play114202015(slot0.Play114202015)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot5
			slot0.var_.highlightMatValue10015_split_1.color.g = slot5
			slot0.var_.highlightMatValue10015_split_1.color.b = slot5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color

			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_1.color.r = 1
			slot0.var_.highlightMatValue10015_split_1.color.g = 1
			slot0.var_.highlightMatValue10015_split_1.color.b = 1
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-91, warpins: 4 ---
			slot5 = 0.7
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #13 92-96, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #14 97-184, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202014].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202014", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202014", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 197-198, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 199-203, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 204-207, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 208-210, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 211-216, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 217-234, warpins: 1 ---
			slot0:RecordAudio("114202014", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_114202", "114202014", "story_v_out_114202.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202014", "story_v_out_114202.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 244-250, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 251-272, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 273-276, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 277-277, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 278-281, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 282-286, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 287-298, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 299-303, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 304-309, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 310-323, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 324-324, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202015 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202015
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
			slot0:Play114202016(slot0.Play114202016)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1

			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-27, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1 = slot3
			slot0.var_.alphaOldValue10015_split_1 = slot3.color.a
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-31, warpins: 2 ---
			slot0.var_.alphaOldValue10015_split_1 = 1
			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 32-36, warpins: 3 ---
			slot3 = 0.5
			--- END OF BLOCK #5 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #6 37-41, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 42-58, warpins: 1 ---
			slot5 = Mathf.Lerp(slot0.var_.alphaOldValue10015_split_1, 0, (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #7 ---

			slot6 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 59-67, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = slot5
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 68-72, warpins: 4 ---
			--- END OF BLOCK #9 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 73-78, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 79-83, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot4 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 84-90, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = 0
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 91-96, warpins: 4 ---
			slot5 = 0.8
			--- END OF BLOCK #13 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 97-101, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 102-172, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202015].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 173-194, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #16 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 195-198, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 199-199, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 200-203, warpins: 2 ---
			--- END OF BLOCK #19 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 204-208, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 209-220, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 221-225, warpins: 3 ---
			--- END OF BLOCK #22 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 226-231, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 232-245, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 246-246, warpins: 3 ---
			return 
			--- END OF BLOCK #25 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202016 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202016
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
			slot0:Play114202017(slot0.Play114202017)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202016].content)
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
	Play114202017 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202017
		slot1.duration_ = 8.999999999999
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
			slot0:Play114202018(slot0.Play114202018)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.ST21 == nil then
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

			if 2 < slot0.time_ then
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
			slot0.bgs_.ST21.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.ST21.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.ST21:GetComponent("SpriteRenderer")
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

			if slot10 ~= "ST21" then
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
			slot4 = 1.999999999999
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
			Color.New(0, 0, 0).a = Mathf.Lerp(0, 1, (slot0.time_ - slot3)/slot4)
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


			--- BLOCK #22 211-221, warpins: 1 ---
			Color.New(0, 0, 0).a = 1
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 222-226, warpins: 3 ---
			--- END OF BLOCK #23 ---

			if 1.999999999999 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 227-231, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 232-244, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 245-249, warpins: 3 ---
			slot6 = 2
			--- END OF BLOCK #26 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 250-254, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 255-274, warpins: 1 ---
			Color.New(0, 0, 0).a = Mathf.Lerp(1, 0, (slot0.time_ - slot5)/slot6)
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 275-279, warpins: 3 ---
			--- END OF BLOCK #29 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 280-285, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 286-300, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(0, 0, 0).a = 0
			slot0.mask_.color = Color.New(0, 0, 0)

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 301-305, warpins: 3 ---
			--- END OF BLOCK #32 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 306-311, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 312-317, warpins: 2 ---
			slot8 = 0.175

			--- END OF BLOCK #34 ---

			if 3.999999999999 < slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 318-322, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 323-440, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot9 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot9.setOnUpdate(slot9, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot9.setOnComplete(slot9, System.Action(function ()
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202017].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 441-463, warpins: 3 ---
			slot7 = slot7 + 0.3
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #37 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 464-467, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 468-468, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 469-472, warpins: 2 ---
			--- END OF BLOCK #40 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 473-477, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 478-489, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 490-494, warpins: 3 ---
			--- END OF BLOCK #43 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 495-500, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 501-514, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 515-515, warpins: 3 ---
			return 
			--- END OF BLOCK #46 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202018 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202018
		slot1.duration_ = 3.866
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
			slot0:Play114202019(slot0.Play114202019)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10017.transform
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


			--- BLOCK #2 15-31, warpins: 1 ---
			slot0.var_.moveOldPos10017 = slot1.localPosition
			slot1.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10017", 2)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 32-36, warpins: 3 ---
			slot3 = 0.001
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 37-41, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 42-60, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10017, Vector3.New(-390, -350, -180), (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 61-65, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 66-71, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 72-78, warpins: 1 ---
			slot1.localPosition = Vector3.New(-390, -350, -180)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 79-86, warpins: 3 ---
			slot4 = slot0.actors_.10017

			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 87-91, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 92-97, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 98-100, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot6
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 101-105, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 106-110, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 111-119, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 120-133, warpins: 1 ---
			slot8 = Mathf.Lerp(0.5, 1, slot7)
			slot0.var_.highlightMatValue10017.color.r = slot8
			slot0.var_.highlightMatValue10017.color.g = slot8
			slot0.var_.highlightMatValue10017.color.b = slot8
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 134-138, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 139-144, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 145-149, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 150-163, warpins: 1 ---
			slot4.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 164-171, warpins: 4 ---
			slot7 = slot0.actors_.10017

			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #22 172-176, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 177-182, warpins: 1 ---
			--- END OF BLOCK #23 ---

			slot9 = if slot7.GetComponent(slot7, "Image")

			 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 183-190, warpins: 1 ---
			slot0.var_.alphaMatValue10017 = slot9
			slot0.var_.alphaOldValue10017 = slot9.color.a
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 191-194, warpins: 2 ---
			slot0.var_.alphaOldValue10017 = 0
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 195-199, warpins: 3 ---
			slot9 = 0.5
			--- END OF BLOCK #26 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 200-204, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 205-221, warpins: 1 ---
			slot11 = Mathf.Lerp(slot0.var_.alphaOldValue10017, 1, (slot0.time_ - slot8)/slot9)
			--- END OF BLOCK #28 ---

			slot12 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 222-230, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = slot11
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 231-235, warpins: 4 ---
			--- END OF BLOCK #30 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 236-241, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 242-246, warpins: 1 ---
			--- END OF BLOCK #32 ---

			slot10 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 247-253, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = 1
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 254-259, warpins: 4 ---
			slot11 = 0.4
			--- END OF BLOCK #34 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #35 260-264, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #36 265-352, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202018].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #36 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202018", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #37 353-364, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202018", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #38 365-366, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot11 < slot15 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 367-371, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.duration_ < slot15 + slot10 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 372-375, warpins: 1 ---
			slot11 = slot15
			slot0.duration_ = slot15 + slot10

			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 376-378, warpins: 4 ---
			--- END OF BLOCK #41 ---

			if slot13.prefab_name ~= "" then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 379-384, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.actors_[slot13.prefab_name] ~= nil then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 385-402, warpins: 1 ---
			slot0:RecordAudio("114202018", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot13.prefab_name].transform, "story_v_out_114202", "114202018", "story_v_out_114202.awb"))
			--- END OF BLOCK #43 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #45


			--- BLOCK #44 403-411, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202018", "story_v_out_114202.awb")
			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 412-418, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 419-440, warpins: 3 ---
			slot15 = string.split(slot13, ".")

			--- END OF BLOCK #46 ---

			if 4 > #string.split(slot13, "\n")

			 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 441-444, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if 4 <= #slot15 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 445-445, warpins: 2 ---
			slot11 = slot11*3
			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 446-449, warpins: 2 ---
			--- END OF BLOCK #49 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 450-454, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 455-466, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot10)/slot11

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 467-471, warpins: 3 ---
			--- END OF BLOCK #52 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 472-477, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 478-491, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 492-492, warpins: 3 ---
			return 
			--- END OF BLOCK #55 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202019 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202019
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
			slot0:Play114202020(slot0.Play114202020)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1.transform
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


			--- BLOCK #2 15-31, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_1 = slot1.localPosition
			slot1.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_1", 4)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 32-36, warpins: 3 ---
			slot3 = 0.001
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 37-41, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 42-60, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_1, Vector3.New(390, -350, -180), (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 61-65, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 66-71, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 72-78, warpins: 1 ---
			slot1.localPosition = Vector3.New(390, -350, -180)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 79-86, warpins: 3 ---
			slot4 = slot0.actors_.10017

			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 87-91, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 92-97, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 98-100, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot6
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 101-105, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 106-110, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 111-119, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 120-133, warpins: 1 ---
			slot8 = Mathf.Lerp(1, 0.5, slot7)
			slot0.var_.highlightMatValue10017.color.r = slot8
			slot0.var_.highlightMatValue10017.color.g = slot8
			slot0.var_.highlightMatValue10017.color.b = slot8
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 134-138, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 139-144, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 145-149, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 150-158, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 159-166, warpins: 4 ---
			slot7 = slot0.actors_.10015_split_1

			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 167-171, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 172-177, warpins: 1 ---
			--- END OF BLOCK #23 ---

			slot9 = if slot7.GetComponent(slot7, "Image")

			 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 178-180, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot9
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 181-185, warpins: 4 ---
			slot9 = 0.034
			--- END OF BLOCK #25 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #26 186-190, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 191-199, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #27 ---

			slot11 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 200-213, warpins: 1 ---
			slot11 = Mathf.Lerp(0.5, 1, slot10)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot11
			slot0.var_.highlightMatValue10015_split_1.color.g = slot11
			slot0.var_.highlightMatValue10015_split_1.color.b = slot11
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 214-218, warpins: 4 ---
			--- END OF BLOCK #29 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #30 219-224, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 225-229, warpins: 1 ---
			--- END OF BLOCK #31 ---

			slot10 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 230-243, warpins: 1 ---
			slot7.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_1.color.r = 1
			slot0.var_.highlightMatValue10015_split_1.color.g = 1
			slot0.var_.highlightMatValue10015_split_1.color.b = 1
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 244-251, warpins: 4 ---
			slot10 = slot0.actors_.10015_split_1

			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #34 252-256, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #35 257-262, warpins: 1 ---
			--- END OF BLOCK #35 ---

			slot12 = if slot10.GetComponent(slot10, "Image")

			 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 263-270, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1 = slot12
			slot0.var_.alphaOldValue10015_split_1 = slot12.color.a
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 271-274, warpins: 2 ---
			slot0.var_.alphaOldValue10015_split_1 = 0
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 275-279, warpins: 3 ---
			slot12 = 0.5
			--- END OF BLOCK #38 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #39 280-284, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 285-301, warpins: 1 ---
			slot14 = Mathf.Lerp(slot0.var_.alphaOldValue10015_split_1, 1, (slot0.time_ - slot11)/slot12)
			--- END OF BLOCK #40 ---

			slot15 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 302-310, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = slot14
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 311-315, warpins: 4 ---
			--- END OF BLOCK #42 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #43 316-321, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 322-326, warpins: 1 ---
			--- END OF BLOCK #44 ---

			slot13 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 327-333, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = 1
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 334-339, warpins: 4 ---
			slot14 = 0.6
			--- END OF BLOCK #46 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #47 340-344, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #48 345-432, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202019].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #48 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202019", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #49 433-444, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202019", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #50 445-446, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot14 < slot18 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 447-451, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.duration_ < slot18 + slot13 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 452-455, warpins: 1 ---
			slot14 = slot18
			slot0.duration_ = slot18 + slot13

			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 456-458, warpins: 4 ---
			--- END OF BLOCK #53 ---

			if slot16.prefab_name ~= "" then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 459-464, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.actors_[slot16.prefab_name] ~= nil then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 465-482, warpins: 1 ---
			slot0:RecordAudio("114202019", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot16.prefab_name].transform, "story_v_out_114202", "114202019", "story_v_out_114202.awb"))
			--- END OF BLOCK #55 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #57


			--- BLOCK #56 483-491, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202019", "story_v_out_114202.awb")
			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 492-498, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 499-520, warpins: 3 ---
			slot18 = string.split(slot16, ".")

			--- END OF BLOCK #58 ---

			if 4 > #string.split(slot16, "\n")

			 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 521-524, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if 4 <= #slot18 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 525-525, warpins: 2 ---
			slot14 = slot14*3
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 526-529, warpins: 2 ---
			--- END OF BLOCK #61 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 530-534, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 535-546, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot13)/slot14

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 547-551, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 552-557, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 558-571, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 572-572, warpins: 3 ---
			return 
			--- END OF BLOCK #67 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202020 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202020
		slot1.duration_ = 2.9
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
			slot0:Play114202021(slot0.Play114202021)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-93, warpins: 4 ---
			slot4 = slot0.actors_.10015_split_1

			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 99-104, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 105-107, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot6
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 108-112, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 113-117, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 118-126, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 127-140, warpins: 1 ---
			slot8 = Mathf.Lerp(1, 0.5, slot7)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot8
			slot0.var_.highlightMatValue10015_split_1.color.g = slot8
			slot0.var_.highlightMatValue10015_split_1.color.b = slot8
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 141-145, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 146-151, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 152-156, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 157-165, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 166-171, warpins: 4 ---
			slot8 = 0.35
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 172-176, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 177-264, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202020].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202020", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 265-276, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202020", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 277-278, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 279-283, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 284-287, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 288-290, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 291-296, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 297-314, warpins: 1 ---
			slot0:RecordAudio("114202020", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_114202", "114202020", "story_v_out_114202.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 315-323, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202020", "story_v_out_114202.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 324-330, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 331-352, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 353-356, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 357-357, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 358-361, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 362-366, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 367-378, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 379-383, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 384-389, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 390-403, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 404-404, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202021 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202021
		slot1.duration_ = 5.566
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
			slot0:Play114202022(slot0.Play114202022)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-88, warpins: 4 ---
			slot4 = slot0.actors_.10015_split_1

			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 89-93, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 94-99, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 100-102, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot6
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 103-107, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 108-112, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 113-121, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 122-135, warpins: 1 ---
			slot8 = Mathf.Lerp(0.5, 1, slot7)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot8
			slot0.var_.highlightMatValue10015_split_1.color.g = slot8
			slot0.var_.highlightMatValue10015_split_1.color.b = slot8
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color

			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 136-140, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 141-146, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 147-151, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 152-165, warpins: 1 ---
			slot4.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_1.color.r = 1
			slot0.var_.highlightMatValue10015_split_1.color.g = 1
			slot0.var_.highlightMatValue10015_split_1.color.b = 1
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 166-171, warpins: 4 ---
			slot8 = 0.625
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 172-176, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 177-264, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202021].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202021", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 265-276, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202021", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 277-278, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 279-283, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 284-287, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 288-290, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 291-296, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 297-314, warpins: 1 ---
			slot0:RecordAudio("114202021", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_114202", "114202021", "story_v_out_114202.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 315-323, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202021", "story_v_out_114202.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 324-330, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 331-352, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 353-356, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 357-357, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 358-361, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 362-366, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 367-378, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 379-383, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 384-389, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 390-403, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 404-404, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202022 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202022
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
			slot0:Play114202023(slot0.Play114202023)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot5
			slot0.var_.highlightMatValue10015_split_1.color.g = slot5
			slot0.var_.highlightMatValue10015_split_1.color.b = slot5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 1.35
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 87-91, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 92-162, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202022].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 163-184, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 185-188, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 189-189, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 190-193, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 194-198, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 199-210, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 211-215, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 216-221, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 222-235, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 236-236, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202023 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202023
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
			slot0:Play114202024(slot0.Play114202024)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.875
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202023].content)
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
	Play114202024 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202024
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
			slot0:Play114202025(slot0.Play114202025)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202024].content)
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
	Play114202025 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202025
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
			slot0:Play114202026(slot0.Play114202026)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.225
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202025].content)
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
	Play114202026 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202026
		slot1.duration_ = 7.733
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
			slot0:Play114202027(slot0.Play114202027)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-91, warpins: 4 ---
			slot5 = 0.7
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #13 92-96, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #14 97-184, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202026].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202026", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202026", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 197-198, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 199-203, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 204-207, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 208-210, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 211-216, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 217-234, warpins: 1 ---
			slot0:RecordAudio("114202026", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_114202", "114202026", "story_v_out_114202.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202026", "story_v_out_114202.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 244-250, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 251-272, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 273-276, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 277-277, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 278-281, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 282-286, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 287-298, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 299-303, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 304-309, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 310-323, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 324-324, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202027 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202027
		slot1.duration_ = 3.266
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
			slot0:Play114202028(slot0.Play114202028)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.45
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


			--- BLOCK #2 12-99, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202027].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202027", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202027", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 112-113, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 114-118, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 119-122, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 123-125, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 126-131, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 132-149, warpins: 1 ---
			slot0:RecordAudio("114202027", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_114202", "114202027", "story_v_out_114202.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202027", "story_v_out_114202.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 159-165, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 166-187, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 188-191, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 192-192, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 193-196, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 197-201, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 202-213, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 214-218, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 219-224, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 225-238, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 239-239, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202028 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202028
		slot1.duration_ = 7.333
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
			slot0:Play114202029(slot0.Play114202029)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.85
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


			--- BLOCK #2 12-99, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202028].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202028", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202028", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 112-113, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 114-118, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 119-122, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 123-125, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 126-131, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 132-149, warpins: 1 ---
			slot0:RecordAudio("114202028", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_114202", "114202028", "story_v_out_114202.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202028", "story_v_out_114202.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 159-165, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 166-187, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 188-191, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 192-192, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 193-196, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 197-201, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 202-213, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 214-218, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 219-224, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 225-238, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 239-239, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202029 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202029
		slot1.duration_ = 9.133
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
			slot0:Play114202030(slot0.Play114202030)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-88, warpins: 4 ---
			slot4 = slot0.actors_.10015_split_1

			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 89-93, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 94-99, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 100-102, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot6
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 103-107, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 108-112, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 113-121, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 122-135, warpins: 1 ---
			slot8 = Mathf.Lerp(0.5, 1, slot7)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot8
			slot0.var_.highlightMatValue10015_split_1.color.g = slot8
			slot0.var_.highlightMatValue10015_split_1.color.b = slot8
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color

			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 136-140, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 141-146, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 147-151, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 152-165, warpins: 1 ---
			slot4.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_1.color.r = 1
			slot0.var_.highlightMatValue10015_split_1.color.g = 1
			slot0.var_.highlightMatValue10015_split_1.color.b = 1
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 166-171, warpins: 4 ---
			slot8 = 1.025
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 172-176, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 177-264, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202029].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202029", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 265-276, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202029", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 277-278, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 279-283, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 284-287, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 288-290, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 291-296, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 297-314, warpins: 1 ---
			slot0:RecordAudio("114202029", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_114202", "114202029", "story_v_out_114202.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 315-323, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202029", "story_v_out_114202.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 324-330, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 331-352, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 353-356, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 357-357, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 358-361, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 362-366, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 367-378, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 379-383, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 384-389, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 390-403, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 404-404, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202030 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202030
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
			slot0:Play114202031(slot0.Play114202031)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1

			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-27, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1 = slot3
			slot0.var_.alphaOldValue10015_split_1 = slot3.color.a
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-31, warpins: 2 ---
			slot0.var_.alphaOldValue10015_split_1 = 1
			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 32-36, warpins: 3 ---
			slot3 = 0.5
			--- END OF BLOCK #5 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #6 37-41, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 42-58, warpins: 1 ---
			slot5 = Mathf.Lerp(slot0.var_.alphaOldValue10015_split_1, 0, (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #7 ---

			slot6 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 59-67, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = slot5
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 68-72, warpins: 4 ---
			--- END OF BLOCK #9 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 73-78, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 79-83, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot4 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 84-90, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = 0
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 91-98, warpins: 4 ---
			slot4 = slot0.actors_.10017

			--- END OF BLOCK #13 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #14 99-103, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #15 104-109, warpins: 1 ---
			--- END OF BLOCK #15 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 110-117, warpins: 1 ---
			slot0.var_.alphaMatValue10017 = slot6
			slot0.var_.alphaOldValue10017 = slot6.color.a
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 118-121, warpins: 2 ---
			slot0.var_.alphaOldValue10017 = 1
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 122-126, warpins: 3 ---
			slot6 = 0.5
			--- END OF BLOCK #18 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 127-131, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 132-148, warpins: 1 ---
			slot8 = Mathf.Lerp(slot0.var_.alphaOldValue10017, 0, (slot0.time_ - slot5)/slot6)
			--- END OF BLOCK #20 ---

			slot9 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 149-157, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = slot8
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 158-162, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 163-168, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 169-173, warpins: 1 ---
			--- END OF BLOCK #24 ---

			slot7 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 174-180, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = 0
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 181-186, warpins: 4 ---
			slot8 = 0.9
			--- END OF BLOCK #26 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 187-191, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 192-262, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202030].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 263-284, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #29 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 285-288, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 289-289, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 290-293, warpins: 2 ---
			--- END OF BLOCK #32 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 294-298, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 299-310, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 311-315, warpins: 3 ---
			--- END OF BLOCK #35 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 316-321, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 322-335, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 336-336, warpins: 3 ---
			return 
			--- END OF BLOCK #38 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202031 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202031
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
			slot0:Play114202032(slot0.Play114202032)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202031].content)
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
	Play114202032 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202032
		slot1.duration_ = 10.9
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
			slot0:Play114202033(slot0.Play114202033)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10017.transform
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


			--- BLOCK #2 15-31, warpins: 1 ---
			slot0.var_.moveOldPos10017 = slot1.localPosition
			slot1.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10017", 2)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 32-36, warpins: 3 ---
			slot3 = 0.001
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 37-41, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 42-60, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10017, Vector3.New(-390, -350, -180), (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 61-65, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 66-71, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 72-78, warpins: 1 ---
			slot1.localPosition = Vector3.New(-390, -350, -180)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 79-86, warpins: 3 ---
			slot4 = slot0.actors_.10017

			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 87-91, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 92-97, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 98-100, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot6
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 101-105, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 106-110, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 111-119, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 120-133, warpins: 1 ---
			slot8 = Mathf.Lerp(0.5, 1, slot7)
			slot0.var_.highlightMatValue10017.color.r = slot8
			slot0.var_.highlightMatValue10017.color.g = slot8
			slot0.var_.highlightMatValue10017.color.b = slot8
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 134-138, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 139-144, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 145-149, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 150-163, warpins: 1 ---
			slot4.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 164-171, warpins: 4 ---
			slot7 = slot0.actors_.10017

			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 172-176, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 177-182, warpins: 1 ---
			--- END OF BLOCK #23 ---

			slot9 = if slot7.GetComponent(slot7, "Image")

			 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 183-185, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot9
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 186-190, warpins: 4 ---
			slot9 = 0.2
			--- END OF BLOCK #25 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #26 191-195, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 196-204, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #27 ---

			slot11 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 205-218, warpins: 1 ---
			slot11 = Mathf.Lerp(0.5, 1, slot10)
			slot0.var_.highlightMatValue10017.color.r = slot11
			slot0.var_.highlightMatValue10017.color.g = slot11
			slot0.var_.highlightMatValue10017.color.b = slot11
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 219-223, warpins: 4 ---
			--- END OF BLOCK #29 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #30 224-229, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 230-234, warpins: 1 ---
			--- END OF BLOCK #31 ---

			slot10 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 235-248, warpins: 1 ---
			slot7.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 249-256, warpins: 4 ---
			slot10 = slot0.actors_.10017

			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #34 257-261, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #35 262-267, warpins: 1 ---
			--- END OF BLOCK #35 ---

			slot12 = if slot10.GetComponent(slot10, "Image")

			 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 268-275, warpins: 1 ---
			slot0.var_.alphaMatValue10017 = slot12
			slot0.var_.alphaOldValue10017 = slot12.color.a
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 276-279, warpins: 2 ---
			slot0.var_.alphaOldValue10017 = 0
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 280-284, warpins: 3 ---
			slot12 = 0.5
			--- END OF BLOCK #38 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #39 285-289, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 290-306, warpins: 1 ---
			slot14 = Mathf.Lerp(slot0.var_.alphaOldValue10017, 1, (slot0.time_ - slot11)/slot12)
			--- END OF BLOCK #40 ---

			slot15 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 307-315, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = slot14
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 316-320, warpins: 4 ---
			--- END OF BLOCK #42 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #43 321-326, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 327-331, warpins: 1 ---
			--- END OF BLOCK #44 ---

			slot13 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 332-338, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = 1
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 339-344, warpins: 4 ---
			slot14 = 1
			--- END OF BLOCK #46 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #47 345-349, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #48 350-437, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202032].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #48 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202032", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #49 438-449, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202032", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #50 450-451, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot14 < slot18 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 452-456, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.duration_ < slot18 + slot13 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 457-460, warpins: 1 ---
			slot14 = slot18
			slot0.duration_ = slot18 + slot13

			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 461-463, warpins: 4 ---
			--- END OF BLOCK #53 ---

			if slot16.prefab_name ~= "" then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 464-469, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.actors_[slot16.prefab_name] ~= nil then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 470-487, warpins: 1 ---
			slot0:RecordAudio("114202032", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot16.prefab_name].transform, "story_v_out_114202", "114202032", "story_v_out_114202.awb"))
			--- END OF BLOCK #55 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #57


			--- BLOCK #56 488-496, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202032", "story_v_out_114202.awb")
			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 497-503, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 504-525, warpins: 3 ---
			slot18 = string.split(slot16, ".")

			--- END OF BLOCK #58 ---

			if 4 > #string.split(slot16, "\n")

			 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 526-529, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if 4 <= #slot18 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 530-530, warpins: 2 ---
			slot14 = slot14*3
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 531-534, warpins: 2 ---
			--- END OF BLOCK #61 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 535-539, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 540-551, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot13)/slot14

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 552-556, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 557-562, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 563-576, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 577-577, warpins: 3 ---
			return 
			--- END OF BLOCK #67 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202033 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202033
		slot1.duration_ = 1.7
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
			slot0:Play114202034(slot0.Play114202034)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1.transform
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


			--- BLOCK #2 15-31, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_1 = slot1.localPosition
			slot1.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_1", 4)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 32-36, warpins: 3 ---
			slot3 = 0.001
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 37-41, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 42-60, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_1, Vector3.New(390, -350, -180), (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 61-65, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 66-71, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 72-78, warpins: 1 ---
			slot1.localPosition = Vector3.New(390, -350, -180)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 79-86, warpins: 3 ---
			slot4 = slot0.actors_.10017

			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 87-91, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 92-97, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 98-100, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot6
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 101-105, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 106-110, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 111-119, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 120-133, warpins: 1 ---
			slot8 = Mathf.Lerp(1, 0.5, slot7)
			slot0.var_.highlightMatValue10017.color.r = slot8
			slot0.var_.highlightMatValue10017.color.g = slot8
			slot0.var_.highlightMatValue10017.color.b = slot8
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 134-138, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 139-144, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 145-149, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 150-158, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 159-166, warpins: 4 ---
			slot7 = slot0.actors_.10015_split_1

			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 167-171, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 172-177, warpins: 1 ---
			--- END OF BLOCK #23 ---

			slot9 = if slot7.GetComponent(slot7, "Image")

			 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 178-180, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot9
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 181-185, warpins: 4 ---
			slot9 = 0.034
			--- END OF BLOCK #25 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #26 186-190, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 191-199, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #27 ---

			slot11 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 200-213, warpins: 1 ---
			slot11 = Mathf.Lerp(0.5, 1, slot10)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot11
			slot0.var_.highlightMatValue10015_split_1.color.g = slot11
			slot0.var_.highlightMatValue10015_split_1.color.b = slot11
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 214-218, warpins: 4 ---
			--- END OF BLOCK #29 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #30 219-224, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 225-229, warpins: 1 ---
			--- END OF BLOCK #31 ---

			slot10 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 230-243, warpins: 1 ---
			slot7.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_1.color.r = 1
			slot0.var_.highlightMatValue10015_split_1.color.g = 1
			slot0.var_.highlightMatValue10015_split_1.color.b = 1
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 244-251, warpins: 4 ---
			slot10 = slot0.actors_.10015_split_1

			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #34 252-256, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #35 257-262, warpins: 1 ---
			--- END OF BLOCK #35 ---

			slot12 = if slot10.GetComponent(slot10, "Image")

			 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 263-270, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1 = slot12
			slot0.var_.alphaOldValue10015_split_1 = slot12.color.a
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 271-274, warpins: 2 ---
			slot0.var_.alphaOldValue10015_split_1 = 0
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 275-279, warpins: 3 ---
			slot12 = 0.5
			--- END OF BLOCK #38 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #39 280-284, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 285-301, warpins: 1 ---
			slot14 = Mathf.Lerp(slot0.var_.alphaOldValue10015_split_1, 1, (slot0.time_ - slot11)/slot12)
			--- END OF BLOCK #40 ---

			slot15 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 302-310, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = slot14
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 311-315, warpins: 4 ---
			--- END OF BLOCK #42 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #43 316-321, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 322-326, warpins: 1 ---
			--- END OF BLOCK #44 ---

			slot13 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 327-333, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = 1
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 334-339, warpins: 4 ---
			slot14 = 0.275
			--- END OF BLOCK #46 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #47 340-344, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #48 345-432, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202033].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #48 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202033", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #49 433-444, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202033", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #50 445-446, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot14 < slot18 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 447-451, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.duration_ < slot18 + slot13 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 452-455, warpins: 1 ---
			slot14 = slot18
			slot0.duration_ = slot18 + slot13

			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 456-458, warpins: 4 ---
			--- END OF BLOCK #53 ---

			if slot16.prefab_name ~= "" then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 459-464, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.actors_[slot16.prefab_name] ~= nil then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 465-482, warpins: 1 ---
			slot0:RecordAudio("114202033", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot16.prefab_name].transform, "story_v_out_114202", "114202033", "story_v_out_114202.awb"))
			--- END OF BLOCK #55 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #57


			--- BLOCK #56 483-491, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202033", "story_v_out_114202.awb")
			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 492-498, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 499-520, warpins: 3 ---
			slot18 = string.split(slot16, ".")

			--- END OF BLOCK #58 ---

			if 4 > #string.split(slot16, "\n")

			 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 521-524, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if 4 <= #slot18 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 525-525, warpins: 2 ---
			slot14 = slot14*3
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 526-529, warpins: 2 ---
			--- END OF BLOCK #61 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 530-534, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 535-546, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot13)/slot14

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 547-551, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 552-557, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 558-571, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 572-572, warpins: 3 ---
			return 
			--- END OF BLOCK #67 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202034 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202034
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
			slot0:Play114202035(slot0.Play114202035)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot5
			slot0.var_.highlightMatValue10015_split_1.color.g = slot5
			slot0.var_.highlightMatValue10015_split_1.color.b = slot5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 1.3
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 87-91, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 92-162, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202034].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 163-184, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 185-188, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 189-189, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 190-193, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 194-198, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 199-210, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 211-215, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 216-221, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 222-235, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 236-236, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202035 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202035
		slot1.duration_ = 2.033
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
			slot0:Play114202036(slot0.Play114202036)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-93, warpins: 4 ---
			slot4 = slot0.actors_.10015_split_1

			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 99-104, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 105-107, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot6
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 108-112, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 113-117, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 118-126, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 127-140, warpins: 1 ---
			slot8 = Mathf.Lerp(1, 0.5, slot7)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot8
			slot0.var_.highlightMatValue10015_split_1.color.g = slot8
			slot0.var_.highlightMatValue10015_split_1.color.b = slot8
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 141-145, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 146-151, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 152-156, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 157-165, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 166-171, warpins: 4 ---
			slot8 = 0.075
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 172-176, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 177-264, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202035].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202035", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 265-276, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202035", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 277-278, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 279-283, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 284-287, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 288-290, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 291-296, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 297-314, warpins: 1 ---
			slot0:RecordAudio("114202035", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_114202", "114202035", "story_v_out_114202.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 315-323, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202035", "story_v_out_114202.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 324-330, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 331-352, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 353-356, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 357-357, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 358-361, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 362-366, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 367-378, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 379-383, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 384-389, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 390-403, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 404-404, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202036 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202036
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
			slot0:Play114202037(slot0.Play114202037)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 1.475
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 87-91, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 92-162, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202036].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 163-184, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 185-188, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 189-189, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 190-193, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 194-198, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 199-210, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 211-215, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 216-221, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 222-235, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 236-236, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202037 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202037
		slot1.duration_ = 8.9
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
			slot0:Play114202038(slot0.Play114202038)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-91, warpins: 4 ---
			slot5 = 1
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #13 92-96, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #14 97-184, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202037].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202037", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202037", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 197-198, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 199-203, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 204-207, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 208-210, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 211-216, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 217-234, warpins: 1 ---
			slot0:RecordAudio("114202037", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_114202", "114202037", "story_v_out_114202.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202037", "story_v_out_114202.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 244-250, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 251-272, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 273-276, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 277-277, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 278-281, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 282-286, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 287-298, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 299-303, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 304-309, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 310-323, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 324-324, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202038 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202038
		slot1.duration_ = 10.966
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
			slot0:Play114202039(slot0.Play114202039)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.325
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


			--- BLOCK #2 12-99, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202038].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202038", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202038", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 112-113, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 114-118, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 119-122, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 123-125, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 126-131, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 132-149, warpins: 1 ---
			slot0:RecordAudio("114202038", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_114202", "114202038", "story_v_out_114202.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202038", "story_v_out_114202.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 159-165, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 166-187, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 188-191, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 192-192, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 193-196, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 197-201, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 202-213, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 214-218, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 219-224, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 225-238, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 239-239, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202039 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202039
		slot1.duration_ = 12.4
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
			slot0:Play114202040(slot0.Play114202040)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.225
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


			--- BLOCK #2 12-99, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202039].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202039", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202039", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 112-113, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 114-118, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 119-122, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 123-125, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 126-131, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 132-149, warpins: 1 ---
			slot0:RecordAudio("114202039", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_114202", "114202039", "story_v_out_114202.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202039", "story_v_out_114202.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 159-165, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 166-187, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 188-191, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 192-192, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 193-196, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 197-201, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 202-213, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 214-218, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 219-224, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 225-238, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 239-239, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202040 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202040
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
			slot0:Play114202041(slot0.Play114202041)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-88, warpins: 4 ---
			slot4 = slot0.actors_.10015_split_1

			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 89-93, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 94-99, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 100-102, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot6
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 103-107, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 108-112, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 113-121, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 122-135, warpins: 1 ---
			slot8 = Mathf.Lerp(0.5, 1, slot7)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot8
			slot0.var_.highlightMatValue10015_split_1.color.g = slot8
			slot0.var_.highlightMatValue10015_split_1.color.b = slot8
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color

			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 136-140, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 141-146, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 147-151, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 152-165, warpins: 1 ---
			slot4.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_1.color.r = 1
			slot0.var_.highlightMatValue10015_split_1.color.g = 1
			slot0.var_.highlightMatValue10015_split_1.color.b = 1
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 166-171, warpins: 4 ---
			slot8 = 0.05
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 172-176, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 177-264, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202040].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202040", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 265-276, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202040", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 277-278, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 279-283, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 284-287, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 288-290, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 291-296, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 297-314, warpins: 1 ---
			slot0:RecordAudio("114202040", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_114202", "114202040", "story_v_out_114202.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 315-323, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202040", "story_v_out_114202.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 324-330, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 331-352, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 353-356, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 357-357, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 358-361, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 362-366, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 367-378, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 379-383, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 384-389, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 390-403, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 404-404, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202041 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202041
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
			slot0:Play114202042(slot0.Play114202042)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot5
			slot0.var_.highlightMatValue10015_split_1.color.g = slot5
			slot0.var_.highlightMatValue10015_split_1.color.b = slot5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 1.65
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 87-91, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 92-162, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202041].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 163-184, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 185-188, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 189-189, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 190-193, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 194-198, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 199-210, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 211-215, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 216-221, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 222-235, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 236-236, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202042 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202042
		slot1.duration_ = 11.7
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
			slot0:Play114202043(slot0.Play114202043)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10017.transform
			--- END OF BLOCK #0 ---

			if 2 < slot0.time_ then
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


			--- BLOCK #2 15-31, warpins: 1 ---
			slot0.var_.moveOldPos10017 = slot1.localPosition
			slot1.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10017", 3)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 32-36, warpins: 3 ---
			slot3 = 0.001
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 37-41, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 42-60, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10017, Vector3.New(0, -350, -180), (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 61-65, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 66-71, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 72-78, warpins: 1 ---
			slot1.localPosition = Vector3.New(0, -350, -180)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 79-86, warpins: 3 ---
			slot4 = slot0.actors_.10017

			--- END OF BLOCK #9 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 87-91, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 92-97, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 98-100, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot6
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 101-105, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 106-110, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 111-119, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 120-133, warpins: 1 ---
			slot8 = Mathf.Lerp(0.5, 1, slot7)
			slot0.var_.highlightMatValue10017.color.r = slot8
			slot0.var_.highlightMatValue10017.color.g = slot8
			slot0.var_.highlightMatValue10017.color.b = slot8
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 134-138, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 139-144, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 145-149, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 150-163, warpins: 1 ---
			slot4.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 164-168, warpins: 4 ---
			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 169-173, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 174-186, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 187-191, warpins: 3 ---
			slot8 = 2
			--- END OF BLOCK #24 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 192-196, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 197-216, warpins: 1 ---
			Color.New(1, 1, 1).a = Mathf.Lerp(1, 0, (slot0.time_ - slot7)/slot8)
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 217-221, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 222-227, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 228-242, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(1, 1, 1).a = 0
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 243-250, warpins: 3 ---
			slot9 = slot0.actors_.10017

			--- END OF BLOCK #30 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #31 251-255, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #32 256-261, warpins: 1 ---
			--- END OF BLOCK #32 ---

			slot11 = if slot9.GetComponent(slot9, "Image")

			 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 262-269, warpins: 1 ---
			slot0.var_.alphaMatValue10017 = slot11
			slot0.var_.alphaOldValue10017 = slot11.color.a
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 270-273, warpins: 2 ---
			slot0.var_.alphaOldValue10017 = 0
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 274-278, warpins: 3 ---
			slot11 = 0.5
			--- END OF BLOCK #35 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #36 279-283, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 284-300, warpins: 1 ---
			slot13 = Mathf.Lerp(slot0.var_.alphaOldValue10017, 1, (slot0.time_ - slot10)/slot11)
			--- END OF BLOCK #37 ---

			slot14 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 301-309, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = slot13
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 310-314, warpins: 4 ---
			--- END OF BLOCK #39 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #40 315-320, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 321-325, warpins: 1 ---
			--- END OF BLOCK #41 ---

			slot12 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 326-332, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = 1
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 333-341, warpins: 4 ---
			slot12 = slot0.actors_.10017.transform
			--- END OF BLOCK #43 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 342-346, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 347-363, warpins: 1 ---
			slot0.var_.moveOldPos10017 = slot12.localPosition
			slot12.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10017", 7)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 364-368, warpins: 3 ---
			slot14 = 0.001
			--- END OF BLOCK #46 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 369-373, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 374-392, warpins: 1 ---
			slot12.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10017, Vector3.New(0, -2000, 300), (slot0.time_ - slot13)/slot14)
			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 393-397, warpins: 3 ---
			--- END OF BLOCK #49 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 398-403, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 404-410, warpins: 1 ---
			slot12.localPosition = Vector3.New(0, -2000, 300)
			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 411-419, warpins: 3 ---
			slot15 = slot0.actors_.10015_split_1.transform
			--- END OF BLOCK #52 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 420-424, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 425-441, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_1 = slot15.localPosition
			slot15.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_1", 7)

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 442-446, warpins: 3 ---
			slot17 = 0.001
			--- END OF BLOCK #55 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 447-451, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 452-470, warpins: 1 ---
			slot15.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_1, Vector3.New(0, -2000, 300), (slot0.time_ - slot16)/slot17)
			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 471-475, warpins: 3 ---
			--- END OF BLOCK #58 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 476-481, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 482-488, warpins: 1 ---
			slot15.localPosition = Vector3.New(0, -2000, 300)
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 489-493, warpins: 3 ---
			--- END OF BLOCK #61 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #62 494-498, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ <= slot18 + slot0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #63 499-534, warpins: 1 ---
			slot0.bgs_.F04.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.F04.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #63 ---

			slot22 = if slot0.bgs_.F04:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #64 535-537, warpins: 1 ---
			--- END OF BLOCK #64 ---

			slot23 = if slot22.sprite then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #65 538-568, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if (slot21.transform.localPosition - slot19.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot22.sprite.bounds.size.y < (slot21.transform.localPosition - slot19.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot22.sprite.bounds.size.x then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 569-570, warpins: 1 ---
			--- END OF BLOCK #66 ---

			slot32 = if not slot30 then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #67 571-571, warpins: 2 ---
			slot32 = slot31
			--- END OF BLOCK #67 ---

			FLOW; TARGET BLOCK #68


			--- BLOCK #68 572-579, warpins: 2 ---
			slot21.transform.localScale = Vector3.New(slot32, slot32, 0)

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 580-584, warpins: 3 ---
			--- END OF BLOCK #69 ---

			for slot26, slot27 in pairs(slot0.bgs_)


			LOOP BLOCK #70
			GO OUT TO BLOCK #73


			--- BLOCK #70 585-586, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if slot26 ~= "F04" then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #71 587-594, warpins: 1 ---
			slot27.transform.localPosition = Vector3.New(0, 100, 0)

			--- END OF BLOCK #71 ---

			FLOW; TARGET BLOCK #72


			--- BLOCK #72 595-596, warpins: 3 ---
			--- END OF BLOCK #72 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #69


			--- BLOCK #73 597-601, warpins: 3 ---
			--- END OF BLOCK #73 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #75
			end


			--- BLOCK #74 602-607, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #74 ---

			FLOW; TARGET BLOCK #75


			--- BLOCK #75 608-613, warpins: 2 ---
			slot20 = 1.125

			--- END OF BLOCK #75 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #76
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #76 614-618, warpins: 1 ---
			--- END OF BLOCK #76 ---

			if slot0.time_ <= slot19 + slot0 then
			JUMP TO BLOCK #77
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #77 619-752, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot21 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot21.setOnUpdate(slot21, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot21.setOnComplete(slot21, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202042].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #77 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202042", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #78
			else
			JUMP TO BLOCK #86
			end


			--- BLOCK #78 753-764, warpins: 1 ---
			--- END OF BLOCK #78 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202042", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #79
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #79 765-766, warpins: 1 ---
			--- END OF BLOCK #79 ---

			if slot20 < slot25 then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #80 767-771, warpins: 1 ---
			--- END OF BLOCK #80 ---

			if slot0.duration_ < slot25 + slot19 then
			JUMP TO BLOCK #81
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #81 772-775, warpins: 1 ---
			slot20 = slot25
			slot0.duration_ = slot25 + slot19

			--- END OF BLOCK #81 ---

			FLOW; TARGET BLOCK #82


			--- BLOCK #82 776-778, warpins: 4 ---
			--- END OF BLOCK #82 ---

			if slot23.prefab_name ~= "" then
			JUMP TO BLOCK #83
			else
			JUMP TO BLOCK #85
			end


			--- BLOCK #83 779-784, warpins: 1 ---
			--- END OF BLOCK #83 ---

			if slot0.actors_[slot23.prefab_name] ~= nil then
			JUMP TO BLOCK #84
			else
			JUMP TO BLOCK #85
			end


			--- BLOCK #84 785-802, warpins: 1 ---
			slot0:RecordAudio("114202042", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot23.prefab_name].transform, "story_v_out_114202", "114202042", "story_v_out_114202.awb"))
			--- END OF BLOCK #84 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #86


			--- BLOCK #85 803-811, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202042", "story_v_out_114202.awb")
			--- END OF BLOCK #85 ---

			FLOW; TARGET BLOCK #86


			--- BLOCK #86 812-819, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #86 ---

			FLOW; TARGET BLOCK #87


			--- BLOCK #87 820-842, warpins: 3 ---
			slot19 = slot19 + 0.3
			slot24 = string.split(slot22, ".")

			--- END OF BLOCK #87 ---

			if 4 > #string.split(slot22, "\n")

			 then
			JUMP TO BLOCK #88
			else
			JUMP TO BLOCK #89
			end


			--- BLOCK #88 843-846, warpins: 1 ---
			--- END OF BLOCK #88 ---

			if 4 <= #slot24 then
			JUMP TO BLOCK #89
			else
			JUMP TO BLOCK #90
			end


			--- BLOCK #89 847-847, warpins: 2 ---
			slot20 = slot20*3
			--- END OF BLOCK #89 ---

			FLOW; TARGET BLOCK #90


			--- BLOCK #90 848-851, warpins: 2 ---
			--- END OF BLOCK #90 ---

			if slot19 <= slot0.time_ then
			JUMP TO BLOCK #91
			else
			JUMP TO BLOCK #93
			end


			--- BLOCK #91 852-856, warpins: 1 ---
			--- END OF BLOCK #91 ---

			if slot0.time_ < slot19 + slot20 then
			JUMP TO BLOCK #92
			else
			JUMP TO BLOCK #93
			end


			--- BLOCK #92 857-868, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot19)/slot20

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #92 ---

			FLOW; TARGET BLOCK #93


			--- BLOCK #93 869-873, warpins: 3 ---
			--- END OF BLOCK #93 ---

			if slot19 + slot20 <= slot0.time_ then
			JUMP TO BLOCK #94
			else
			JUMP TO BLOCK #96
			end


			--- BLOCK #94 874-879, warpins: 1 ---
			--- END OF BLOCK #94 ---

			if slot0.time_ < slot19 + slot20 + slot0 then
			JUMP TO BLOCK #95
			else
			JUMP TO BLOCK #96
			end


			--- BLOCK #95 880-893, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #95 ---

			FLOW; TARGET BLOCK #96


			--- BLOCK #96 894-894, warpins: 3 ---
			return 
			--- END OF BLOCK #96 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202043 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202043
		slot1.duration_ = 4.9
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
			slot0:Play114202044(slot0.Play114202044)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 0.55
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #13 87-91, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #14 92-193, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[209].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_2050")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202043].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202043", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 194-205, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202043", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 206-207, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 208-212, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 213-216, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 217-219, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 220-225, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 226-243, warpins: 1 ---
			slot0:RecordAudio("114202043", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_114202", "114202043", "story_v_out_114202.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 244-252, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202043", "story_v_out_114202.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 253-259, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 260-281, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 282-285, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 286-286, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 287-290, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 291-295, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 296-307, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 308-312, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 313-318, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 319-332, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 333-333, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202044 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202044
		slot1.duration_ = 4.466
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
			slot0:Play114202045(slot0.Play114202045)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-91, warpins: 4 ---
			slot5 = 0.425
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #13 92-96, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #14 97-184, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202044].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202044", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202044", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 197-198, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 199-203, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 204-207, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 208-210, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 211-216, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 217-234, warpins: 1 ---
			slot0:RecordAudio("114202044", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_114202", "114202044", "story_v_out_114202.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202044", "story_v_out_114202.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 244-250, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 251-272, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 273-276, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 277-277, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 278-281, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 282-286, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 287-298, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 299-303, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 304-309, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 310-323, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 324-324, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202045 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202045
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
			slot0:Play114202046(slot0.Play114202046)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

			--- END OF BLOCK #0 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #1 9-13, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-27, warpins: 1 ---
			slot0.var_.alphaMatValue10017 = slot3
			slot0.var_.alphaOldValue10017 = slot3.color.a
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-31, warpins: 2 ---
			slot0.var_.alphaOldValue10017 = 0
			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 32-36, warpins: 3 ---
			slot3 = 0.5
			--- END OF BLOCK #5 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #6 37-41, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 42-58, warpins: 1 ---
			slot5 = Mathf.Lerp(slot0.var_.alphaOldValue10017, 1, (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #7 ---

			slot6 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 59-67, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = slot5
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 68-72, warpins: 4 ---
			--- END OF BLOCK #9 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 73-78, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 79-83, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot4 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 84-90, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = 1
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 91-96, warpins: 4 ---
			slot5 = 0.725
			--- END OF BLOCK #13 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 97-101, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 102-172, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202045].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 173-194, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #16 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 195-198, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 199-199, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 200-203, warpins: 2 ---
			--- END OF BLOCK #19 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 204-208, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 209-220, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 221-225, warpins: 3 ---
			--- END OF BLOCK #22 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 226-231, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 232-245, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 246-246, warpins: 3 ---
			return 
			--- END OF BLOCK #25 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202046 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202046
		slot1.duration_ = 11.133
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
			slot0:Play114202047(slot0.Play114202047)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10017.transform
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


			--- BLOCK #2 15-31, warpins: 1 ---
			slot0.var_.moveOldPos10017 = slot1.localPosition
			slot1.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10017", 2)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 32-36, warpins: 3 ---
			slot3 = 0.001
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 37-41, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 42-60, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10017, Vector3.New(-390, -350, -180), (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 61-65, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 66-71, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 72-78, warpins: 1 ---
			slot1.localPosition = Vector3.New(-390, -350, -180)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 79-86, warpins: 3 ---
			slot4 = slot0.actors_.10017

			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 87-91, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 92-97, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 98-100, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot6
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 101-105, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 106-110, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 111-119, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 120-133, warpins: 1 ---
			slot8 = Mathf.Lerp(0.5, 1, slot7)
			slot0.var_.highlightMatValue10017.color.r = slot8
			slot0.var_.highlightMatValue10017.color.g = slot8
			slot0.var_.highlightMatValue10017.color.b = slot8
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 134-138, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 139-144, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 145-149, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 150-163, warpins: 1 ---
			slot4.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 164-171, warpins: 4 ---
			slot7 = slot0.actors_.10017

			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #22 172-176, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 177-182, warpins: 1 ---
			--- END OF BLOCK #23 ---

			slot9 = if slot7.GetComponent(slot7, "Image")

			 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 183-190, warpins: 1 ---
			slot0.var_.alphaMatValue10017 = slot9
			slot0.var_.alphaOldValue10017 = slot9.color.a
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 191-194, warpins: 2 ---
			slot0.var_.alphaOldValue10017 = 0
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 195-199, warpins: 3 ---
			slot9 = 0.5
			--- END OF BLOCK #26 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 200-204, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 205-221, warpins: 1 ---
			slot11 = Mathf.Lerp(slot0.var_.alphaOldValue10017, 1, (slot0.time_ - slot8)/slot9)
			--- END OF BLOCK #28 ---

			slot12 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 222-230, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = slot11
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 231-235, warpins: 4 ---
			--- END OF BLOCK #30 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 236-241, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 242-246, warpins: 1 ---
			--- END OF BLOCK #32 ---

			slot10 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 247-253, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = 1
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 254-259, warpins: 4 ---
			slot11 = 1.1
			--- END OF BLOCK #34 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #35 260-264, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #36 265-352, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202046].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #36 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202046", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #37 353-364, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202046", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #38 365-366, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot11 < slot15 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 367-371, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.duration_ < slot15 + slot10 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 372-375, warpins: 1 ---
			slot11 = slot15
			slot0.duration_ = slot15 + slot10

			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 376-378, warpins: 4 ---
			--- END OF BLOCK #41 ---

			if slot13.prefab_name ~= "" then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 379-384, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.actors_[slot13.prefab_name] ~= nil then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 385-402, warpins: 1 ---
			slot0:RecordAudio("114202046", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot13.prefab_name].transform, "story_v_out_114202", "114202046", "story_v_out_114202.awb"))
			--- END OF BLOCK #43 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #45


			--- BLOCK #44 403-411, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202046", "story_v_out_114202.awb")
			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 412-418, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 419-440, warpins: 3 ---
			slot15 = string.split(slot13, ".")

			--- END OF BLOCK #46 ---

			if 4 > #string.split(slot13, "\n")

			 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 441-444, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if 4 <= #slot15 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 445-445, warpins: 2 ---
			slot11 = slot11*3
			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 446-449, warpins: 2 ---
			--- END OF BLOCK #49 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 450-454, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 455-466, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot10)/slot11

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 467-471, warpins: 3 ---
			--- END OF BLOCK #52 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 472-477, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 478-491, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 492-492, warpins: 3 ---
			return 
			--- END OF BLOCK #55 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202047 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202047
		slot1.duration_ = 3.9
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
			slot0:Play114202048(slot0.Play114202048)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1.transform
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


			--- BLOCK #2 15-31, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_1 = slot1.localPosition
			slot1.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_1", 4)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 32-36, warpins: 3 ---
			slot3 = 0.001
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 37-41, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 42-60, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_1, Vector3.New(390, -350, -180), (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 61-65, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 66-71, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 72-78, warpins: 1 ---
			slot1.localPosition = Vector3.New(390, -350, -180)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 79-86, warpins: 3 ---
			slot4 = slot0.actors_.10017

			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 87-91, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 92-97, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 98-100, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot6
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 101-105, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 106-110, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 111-119, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 120-133, warpins: 1 ---
			slot8 = Mathf.Lerp(1, 0.5, slot7)
			slot0.var_.highlightMatValue10017.color.r = slot8
			slot0.var_.highlightMatValue10017.color.g = slot8
			slot0.var_.highlightMatValue10017.color.b = slot8
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 134-138, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 139-144, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 145-149, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 150-158, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 159-166, warpins: 4 ---
			slot7 = slot0.actors_.10015_split_1

			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 167-171, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 172-177, warpins: 1 ---
			--- END OF BLOCK #23 ---

			slot9 = if slot7.GetComponent(slot7, "Image")

			 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 178-180, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot9
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 181-185, warpins: 4 ---
			slot9 = 0.034
			--- END OF BLOCK #25 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #26 186-190, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 191-199, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #27 ---

			slot11 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 200-213, warpins: 1 ---
			slot11 = Mathf.Lerp(0.5, 1, slot10)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot11
			slot0.var_.highlightMatValue10015_split_1.color.g = slot11
			slot0.var_.highlightMatValue10015_split_1.color.b = slot11
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 214-218, warpins: 4 ---
			--- END OF BLOCK #29 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #30 219-224, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 225-229, warpins: 1 ---
			--- END OF BLOCK #31 ---

			slot10 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 230-243, warpins: 1 ---
			slot7.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_1.color.r = 1
			slot0.var_.highlightMatValue10015_split_1.color.g = 1
			slot0.var_.highlightMatValue10015_split_1.color.b = 1
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 244-251, warpins: 4 ---
			slot10 = slot0.actors_.10015_split_1

			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #34 252-256, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #35 257-262, warpins: 1 ---
			--- END OF BLOCK #35 ---

			slot12 = if slot10.GetComponent(slot10, "Image")

			 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 263-270, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1 = slot12
			slot0.var_.alphaOldValue10015_split_1 = slot12.color.a
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 271-274, warpins: 2 ---
			slot0.var_.alphaOldValue10015_split_1 = 0
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 275-279, warpins: 3 ---
			slot12 = 0.5
			--- END OF BLOCK #38 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #39 280-284, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 285-301, warpins: 1 ---
			slot14 = Mathf.Lerp(slot0.var_.alphaOldValue10015_split_1, 1, (slot0.time_ - slot11)/slot12)
			--- END OF BLOCK #40 ---

			slot15 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 302-310, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = slot14
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 311-315, warpins: 4 ---
			--- END OF BLOCK #42 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #43 316-321, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 322-326, warpins: 1 ---
			--- END OF BLOCK #44 ---

			slot13 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 327-333, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = 1
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 334-339, warpins: 4 ---
			slot14 = 0.375
			--- END OF BLOCK #46 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #47 340-344, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #48 345-432, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202047].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #48 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202047", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #49 433-444, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202047", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #50 445-446, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot14 < slot18 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 447-451, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.duration_ < slot18 + slot13 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 452-455, warpins: 1 ---
			slot14 = slot18
			slot0.duration_ = slot18 + slot13

			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 456-458, warpins: 4 ---
			--- END OF BLOCK #53 ---

			if slot16.prefab_name ~= "" then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 459-464, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.actors_[slot16.prefab_name] ~= nil then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 465-482, warpins: 1 ---
			slot0:RecordAudio("114202047", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot16.prefab_name].transform, "story_v_out_114202", "114202047", "story_v_out_114202.awb"))
			--- END OF BLOCK #55 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #57


			--- BLOCK #56 483-491, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202047", "story_v_out_114202.awb")
			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 492-498, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 499-520, warpins: 3 ---
			slot18 = string.split(slot16, ".")

			--- END OF BLOCK #58 ---

			if 4 > #string.split(slot16, "\n")

			 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 521-524, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if 4 <= #slot18 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 525-525, warpins: 2 ---
			slot14 = slot14*3
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 526-529, warpins: 2 ---
			--- END OF BLOCK #61 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 530-534, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 535-546, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot13)/slot14

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 547-551, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 552-557, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 558-571, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 572-572, warpins: 3 ---
			return 
			--- END OF BLOCK #67 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202048 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202048
		slot1.duration_ = 5.733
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
			slot0:Play114202049(slot0.Play114202049)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10017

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


			--- BLOCK #2 14-19, warpins: 1 ---
			--- END OF BLOCK #2 ---

			slot3 = if slot1.GetComponent(slot1, "Image")

			 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 20-22, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.034
			--- END OF BLOCK #4 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #5 28-32, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 33-41, warpins: 1 ---
			slot4 = (slot0.time_ - slot2)/slot3
			--- END OF BLOCK #6 ---

			slot5 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10017.color.r = slot5
			slot0.var_.highlightMatValue10017.color.g = slot5
			slot0.var_.highlightMatValue10017.color.b = slot5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 56-60, warpins: 4 ---
			--- END OF BLOCK #8 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #9 61-66, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 67-71, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot4 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-93, warpins: 4 ---
			slot4 = slot0.actors_.10015_split_1

			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 99-104, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 105-107, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1 = slot6
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 108-112, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 113-117, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 118-126, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 127-140, warpins: 1 ---
			slot8 = Mathf.Lerp(1, 0.5, slot7)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot8
			slot0.var_.highlightMatValue10015_split_1.color.g = slot8
			slot0.var_.highlightMatValue10015_split_1.color.b = slot8
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 141-145, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 146-151, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 152-156, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 157-165, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_1.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_1.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 166-171, warpins: 4 ---
			slot8 = 0.6
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 172-176, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 177-264, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202048].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202048", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 265-276, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202048", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 277-278, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 279-283, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 284-287, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 288-290, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 291-296, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 297-314, warpins: 1 ---
			slot0:RecordAudio("114202048", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_114202", "114202048", "story_v_out_114202.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 315-323, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202048", "story_v_out_114202.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 324-330, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 331-352, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 353-356, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 357-357, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 358-361, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 362-366, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 367-378, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 379-383, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 384-389, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 390-403, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 404-404, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202049 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202049
		slot1.duration_ = 8.866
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
			slot0:Play114202050(slot0.Play114202050)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.95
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


			--- BLOCK #2 12-99, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202049].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202049", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202049", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 112-113, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 114-118, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 119-122, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 123-125, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 126-131, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 132-149, warpins: 1 ---
			slot0:RecordAudio("114202049", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_114202", "114202049", "story_v_out_114202.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202049", "story_v_out_114202.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 159-165, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 166-187, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 188-191, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 192-192, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 193-196, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 197-201, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 202-213, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 214-218, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 219-224, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 225-238, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 239-239, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114202050 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114202050
		slot1.duration_ = 1.4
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
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_1.transform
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


			--- BLOCK #2 15-31, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_1 = slot1.localPosition
			slot1.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_1", 7)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 32-36, warpins: 3 ---
			slot3 = 0.001
			--- END OF BLOCK #3 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 37-41, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 42-60, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_1, Vector3.New(0, -2000, 300), (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 61-65, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 66-71, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 72-78, warpins: 1 ---
			slot1.localPosition = Vector3.New(0, -2000, 300)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 79-86, warpins: 3 ---
			slot4 = slot0.actors_.10017

			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 87-91, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 92-97, warpins: 1 ---
			--- END OF BLOCK #11 ---

			slot6 = if slot4.GetComponent(slot4, "Image")

			 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 98-100, warpins: 1 ---
			slot0.var_.highlightMatValue10017 = slot6
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 101-105, warpins: 4 ---
			slot6 = 0.034
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 106-110, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 111-119, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 120-133, warpins: 1 ---
			slot8 = Mathf.Lerp(1, 0.5, slot7)
			slot0.var_.highlightMatValue10017.color.r = slot8
			slot0.var_.highlightMatValue10017.color.g = slot8
			slot0.var_.highlightMatValue10017.color.b = slot8
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 134-138, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 139-144, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 145-149, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 150-158, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 159-164, warpins: 4 ---
			--- END OF BLOCK #21 ---

			if slot0.actors_.10015_split_5 == nil then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 165-204, warpins: 1 ---
			slot8 = Object.Instantiate(slot0.imageGo_, slot0.canvasGo_.transform)

			slot8.transform:SetSiblingIndex(1)

			slot8.name = slot7
			slot9 = slot8.GetComponent(slot8, typeof(Image))
			slot9.sprite = getSpriteWithoutAtlas("Textures/Character/Portrait/" .. slot7)

			slot9.SetNativeSize(slot9)

			slot8.transform.localPosition = Vector3.New(0, 100000, 0)
			slot0.actors_[slot7] = slot8
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 205-212, warpins: 2 ---
			slot8 = slot0.actors_.10015_split_5

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 213-217, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 218-223, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot10 = if slot8.GetComponent(slot8, "Image")

			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 224-226, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_5 = slot10
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 227-231, warpins: 4 ---
			slot10 = 0.034
			--- END OF BLOCK #27 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 232-236, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 237-245, warpins: 1 ---
			slot11 = (slot0.time_ - slot9)/slot10
			--- END OF BLOCK #29 ---

			slot12 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 246-259, warpins: 1 ---
			slot12 = Mathf.Lerp(0.5, 1, slot11)
			slot0.var_.highlightMatValue10015_split_5.color.r = slot12
			slot0.var_.highlightMatValue10015_split_5.color.g = slot12
			slot0.var_.highlightMatValue10015_split_5.color.b = slot12
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 260-264, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #32 265-270, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 271-275, warpins: 1 ---
			--- END OF BLOCK #33 ---

			slot11 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 276-289, warpins: 1 ---
			slot8.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_5.color.r = 1
			slot0.var_.highlightMatValue10015_split_5.color.g = 1
			slot0.var_.highlightMatValue10015_split_5.color.b = 1
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 290-298, warpins: 4 ---
			slot11 = slot0.actors_.10015_split_5.transform
			--- END OF BLOCK #35 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 299-303, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 304-320, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_5 = slot11.localPosition
			slot11.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_5", 4)

			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 321-325, warpins: 3 ---
			slot13 = 0.001
			--- END OF BLOCK #38 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 326-330, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 331-349, warpins: 1 ---
			slot11.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_5, Vector3.New(390, -350, -180), (slot0.time_ - slot12)/slot13)
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 350-354, warpins: 3 ---
			--- END OF BLOCK #41 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 355-360, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 361-367, warpins: 1 ---
			slot11.localPosition = Vector3.New(390, -350, -180)
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 368-373, warpins: 3 ---
			slot15 = 0.125
			--- END OF BLOCK #44 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #45 374-378, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #46 379-466, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114202050].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #46 ---

			if manager.audio:GetVoiceLength("story_v_out_114202", "114202050", "story_v_out_114202.awb")
			 ~= 0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #47 467-478, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114202", "114202050", "story_v_out_114202.awb")

			/1000 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #48 479-480, warpins: 1 ---
			--- END OF BLOCK #48 ---

			if slot15 < slot19 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 481-485, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.duration_ < slot19 + slot14 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 486-489, warpins: 1 ---
			slot15 = slot19
			slot0.duration_ = slot19 + slot14

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 490-492, warpins: 4 ---
			--- END OF BLOCK #51 ---

			if slot17.prefab_name ~= "" then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 493-498, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.actors_[slot17.prefab_name] ~= nil then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 499-516, warpins: 1 ---
			slot0:RecordAudio("114202050", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot17.prefab_name].transform, "story_v_out_114202", "114202050", "story_v_out_114202.awb"))
			--- END OF BLOCK #53 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #55


			--- BLOCK #54 517-525, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114202", "114202050", "story_v_out_114202.awb")
			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 526-532, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 533-554, warpins: 3 ---
			slot19 = string.split(slot17, ".")

			--- END OF BLOCK #56 ---

			if 4 > #string.split(slot17, "\n")

			 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 555-558, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if 4 <= #slot19 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 559-559, warpins: 2 ---
			slot15 = slot15*3
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 560-563, warpins: 2 ---
			--- END OF BLOCK #59 ---

			if slot14 <= slot0.time_ then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #60 564-568, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if slot0.time_ < slot14 + slot15 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 569-580, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot14)/slot15

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #61 ---

			FLOW; TARGET BLOCK #62


			--- BLOCK #62 581-585, warpins: 3 ---
			--- END OF BLOCK #62 ---

			if slot14 + slot15 <= slot0.time_ then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #63 586-591, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #64 592-605, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #64 ---

			FLOW; TARGET BLOCK #65


			--- BLOCK #65 606-606, warpins: 3 ---
			return 
			--- END OF BLOCK #65 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	assets = {
		"Textures/Story/Background/F04",
		"Textures/Story/Background/ST21"
	},
	voices = {
		"story_v_out_114202.awb"
	}
}
--- END OF BLOCK #0 ---



