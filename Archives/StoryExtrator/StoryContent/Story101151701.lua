--- BLOCK #0 1-43, warpins: 1 ---
return {
	Play115171001 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171001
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
			slot0:Play115171002(slot0.Play115171002)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.G02b == nil then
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
			slot0.bgs_.G02b.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.G02b.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.G02b:GetComponent("SpriteRenderer")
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

			if slot10 ~= "G02b" then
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
			slot6 = 0.266666666666667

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
			slot8 = 0.575

			--- END OF BLOCK #26 ---

			if 0.425 < slot0.time_ then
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
			slot0:AudioAction("play", "music", "bgm_activity_1_5_story_3", "bgm_activity_1_5_story_3", "bgm_activity_1_5_story_3.awb")

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 270-278, warpins: 3 ---
			slot9 = manager.ui.mainCamera.transform
			--- END OF BLOCK #29 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 279-283, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 284-287, warpins: 1 ---
			slot0.var_.shakeOldPos = slot9.localPosition
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 288-292, warpins: 3 ---
			slot11 = 2
			--- END OF BLOCK #32 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 293-297, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 298-316, warpins: 1 ---
			slot13, slot14 = math.modf(slot12)
			slot9.localPosition = Vector3.New(slot14*0.13, slot14*0.13, slot14*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 317-321, warpins: 3 ---
			--- END OF BLOCK #35 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 322-327, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 328-331, warpins: 1 ---
			slot9.localPosition = slot0.var_.shakeOldPos

			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 332-336, warpins: 3 ---
			--- END OF BLOCK #38 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 337-342, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 343-348, warpins: 2 ---
			slot13 = 1.425

			--- END OF BLOCK #40 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 349-353, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 354-471, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot14 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot14.setOnUpdate(slot14, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot14.setOnComplete(slot14, System.Action(function ()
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 472-494, warpins: 3 ---
			slot12 = slot12 + 0.3
			slot17 = string.split(slot15, ".")

			--- END OF BLOCK #43 ---

			if 4 > #string.split(slot15, "\n")

			 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 495-498, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if 4 <= #slot17 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 499-499, warpins: 2 ---
			slot13 = slot13*3
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 500-503, warpins: 2 ---
			--- END OF BLOCK #46 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 504-508, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 509-520, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot12)/slot13

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 521-525, warpins: 3 ---
			--- END OF BLOCK #49 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 526-531, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 532-545, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 546-546, warpins: 3 ---
			return 
			--- END OF BLOCK #52 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play115171002 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171002
		slot1.duration_ = 8.5
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.233,
			ja = 8.5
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
			slot0:Play115171003(slot0.Play115171003)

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


			--- BLOCK #2 12-114, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[275].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_2074")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_115171", "115171002", "story_v_out_115171.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_115171", "115171002", "story_v_out_115171.awb")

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
			slot0:RecordAudio("115171002", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_115171", "115171002", "story_v_out_115171.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_115171", "115171002", "story_v_out_115171.awb")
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
	Play115171003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171003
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
			slot0:Play115171004(slot0.Play115171004)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171003].content)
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
	Play115171004 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171004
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
			slot0:Play115171005(slot0.Play115171005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.775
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171004].content)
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
	Play115171005 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171005
		slot1.duration_ = 5.933
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.766,
			ja = 5.933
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
			slot0:Play115171006(slot0.Play115171006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.1016ui_story == nil then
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


			--- BLOCK #4 95-103, warpins: 2 ---
			slot2 = slot0.actors_.1016ui_story.transform
			--- END OF BLOCK #4 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 104-108, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 109-112, warpins: 1 ---
			slot0.var_.moveOldPos1016ui_story = slot2.localPosition
			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 113-117, warpins: 3 ---
			slot4 = 0.001
			--- END OF BLOCK #7 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 118-122, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 123-161, warpins: 1 ---
			slot2.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1016ui_story, slot6, slot5)
			slot2.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot2.position.x, manager.ui.mainCamera.transform.position - slot2.position.y, manager.ui.mainCamera.transform.position - slot2.position.z)
			slot2.localEulerAngles.z = 0
			slot2.localEulerAngles.x = 0
			slot2.localEulerAngles = slot2.localEulerAngles
			--- END OF BLOCK #9 ---

			FLOW; TARGET BLOCK #10


			--- BLOCK #10 162-166, warpins: 3 ---
			--- END OF BLOCK #10 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 167-172, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 173-199, warpins: 1 ---
			slot2.localPosition = Vector3.New(0, -0.95, -6.2)
			slot2.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot2.position.x, manager.ui.mainCamera.transform.position - slot2.position.y, manager.ui.mainCamera.transform.position - slot2.position.z)
			slot2.localEulerAngles.z = 0
			slot2.localEulerAngles.x = 0
			slot2.localEulerAngles = slot2.localEulerAngles

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 200-204, warpins: 3 ---
			--- END OF BLOCK #13 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 205-209, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 210-215, warpins: 1 ---
			slot0:PlayTimeline("1016ui_story", "StoryTimeline/CharAction/1016/1016action/1016action1_1")
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 216-220, warpins: 3 ---
			--- END OF BLOCK #16 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 221-225, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 226-231, warpins: 1 ---
			slot0:PlayTimeline("1016ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3204cva")

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 232-239, warpins: 3 ---
			slot7 = slot0.actors_.1016ui_story
			--- END OF BLOCK #19 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 240-244, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 245-249, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.var_.characterEffect1016ui_story == nil then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 250-258, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story = slot7.GetComponentInChildren(slot7, typeof(CharacterEffect))
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 259-263, warpins: 4 ---
			slot9 = 0.2
			--- END OF BLOCK #23 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 264-268, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 269-277, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #25 ---

			slot11 = if slot0.var_.characterEffect1016ui_story then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 278-282, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story.fillFlat = false
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 283-287, warpins: 4 ---
			--- END OF BLOCK #27 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 288-293, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 294-298, warpins: 1 ---
			--- END OF BLOCK #29 ---

			slot10 = if slot0.var_.characterEffect1016ui_story then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 299-303, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story.fillFlat = false
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 304-309, warpins: 4 ---
			slot11 = 0.325
			--- END OF BLOCK #31 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #32 310-314, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #33 315-403, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[260].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171005].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #33 ---

			if manager.audio:GetVoiceLength("story_v_out_115171", "115171005", "story_v_out_115171.awb")
			 ~= 0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #34 404-415, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_115171", "115171005", "story_v_out_115171.awb")

			/1000 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #35 416-417, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot11 < slot15 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 418-422, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.duration_ < slot15 + slot10 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 423-426, warpins: 1 ---
			slot11 = slot15
			slot0.duration_ = slot15 + slot10

			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 427-429, warpins: 4 ---
			--- END OF BLOCK #38 ---

			if slot13.prefab_name ~= "" then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 430-435, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.actors_[slot13.prefab_name] ~= nil then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 436-453, warpins: 1 ---
			slot0:RecordAudio("115171005", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot13.prefab_name].transform, "story_v_out_115171", "115171005", "story_v_out_115171.awb"))
			--- END OF BLOCK #40 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #42


			--- BLOCK #41 454-462, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_115171", "115171005", "story_v_out_115171.awb")
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 463-469, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 470-491, warpins: 3 ---
			slot15 = string.split(slot13, ".")

			--- END OF BLOCK #43 ---

			if 4 > #string.split(slot13, "\n")

			 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 492-495, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if 4 <= #slot15 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 496-496, warpins: 2 ---
			slot11 = slot11*3
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 497-500, warpins: 2 ---
			--- END OF BLOCK #46 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 501-505, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 506-517, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot10)/slot11

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 518-522, warpins: 3 ---
			--- END OF BLOCK #49 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 523-528, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 529-542, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 543-543, warpins: 3 ---
			return 
			--- END OF BLOCK #52 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play115171006 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171006
		slot1.duration_ = 9.5
		--- END OF BLOCK #0 ---

		if ({
			zh = 9.5,
			ja = 8.466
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
			slot0:Play115171007(slot0.Play115171007)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1016ui_story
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

			if slot0.var_.characterEffect1016ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1016ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story.fillFlat = true
			slot0.var_.characterEffect1016ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1016ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story.fillFlat = true
			slot0.var_.characterEffect1016ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.5
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #14 99-201, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[275].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_2074")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171006].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_115171", "115171006", "story_v_out_115171.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 202-213, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_115171", "115171006", "story_v_out_115171.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 214-215, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 216-220, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 221-224, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 225-227, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 228-233, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 234-251, warpins: 1 ---
			slot0:RecordAudio("115171006", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_115171", "115171006", "story_v_out_115171.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 252-260, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_115171", "115171006", "story_v_out_115171.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 261-267, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 268-289, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 290-293, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 294-294, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 295-298, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 299-303, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 304-315, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 316-320, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 321-326, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 327-340, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 341-341, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play115171007 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171007
		slot1.duration_ = 6.7
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.266,
			ja = 6.7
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
			slot0:Play115171008(slot0.Play115171008)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1016ui_story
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

			if slot0.var_.characterEffect1016ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1016ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1016ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story.fillFlat = false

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
			slot0:PlayTimeline("1016ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3104cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-94, warpins: 3 ---
			slot6 = 0.65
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[260].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171007].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_115171", "115171007", "story_v_out_115171.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 189-200, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_115171", "115171007", "story_v_out_115171.awb")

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
			slot0:RecordAudio("115171007", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_115171", "115171007", "story_v_out_115171.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 239-247, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_115171", "115171007", "story_v_out_115171.awb")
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
	Play115171008 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171008
		slot1.duration_ = 3.9
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.133,
			ja = 3.9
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
			slot0:Play115171009(slot0.Play115171009)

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
			slot0:PlayTimeline("1016ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3204cva")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 17-22, warpins: 3 ---
			slot3 = 0.2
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[260].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #5 ---

			if manager.audio:GetVoiceLength("story_v_out_115171", "115171008", "story_v_out_115171.awb")
			 ~= 0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #6 117-128, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_115171", "115171008", "story_v_out_115171.awb")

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
			slot0:RecordAudio("115171008", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot5.prefab_name].transform, "story_v_out_115171", "115171008", "story_v_out_115171.awb"))
			--- END OF BLOCK #12 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #14


			--- BLOCK #13 167-175, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_115171", "115171008", "story_v_out_115171.awb")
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
	Play115171009 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171009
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
			slot0:Play115171010(slot0.Play115171010)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1016ui_story.transform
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
			slot0.var_.moveOldPos1016ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1016ui_story, slot5, slot4)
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
			slot5 = 0.5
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171009].content)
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
	Play115171010 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171010
		slot1.duration_ = 9.466
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.6,
			ja = 9.466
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
			slot0:Play115171011(slot0.Play115171011)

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[275].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_2074")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_115171", "115171010", "story_v_out_115171.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_115171", "115171010", "story_v_out_115171.awb")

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
			slot0:RecordAudio("115171010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_115171", "115171010", "story_v_out_115171.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_115171", "115171010", "story_v_out_115171.awb")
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
	Play115171011 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171011
		slot1.duration_ = 14.4
		--- END OF BLOCK #0 ---

		if ({
			zh = 10.833,
			ja = 14.4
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
			slot0:Play115171012(slot0.Play115171012)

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[275].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_2074")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171011].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_115171", "115171011", "story_v_out_115171.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_115171", "115171011", "story_v_out_115171.awb")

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
			slot0:RecordAudio("115171011", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_115171", "115171011", "story_v_out_115171.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_115171", "115171011", "story_v_out_115171.awb")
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
	Play115171012 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171012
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
			slot0:Play115171013(slot0.Play115171013)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.325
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171012].content)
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
	Play115171013 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171013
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
			slot0:Play115171014(slot0.Play115171014)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171013].content)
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
	Play115171014 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171014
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
			slot0:Play115171015(slot0.Play115171015)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.775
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171014].content)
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
	Play115171015 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171015
		slot1.duration_ = 9.033
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.533,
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
			slot0:Play115171016(slot0.Play115171016)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1016ui_story.transform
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
			slot0.var_.moveOldPos1016ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1016ui_story, slot5, slot4)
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
			slot1.localPosition = Vector3.New(0, -0.95, -6.2)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 106-110, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 111-115, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 116-121, warpins: 1 ---
			slot0:PlayTimeline("1016ui_story", "StoryTimeline/CharAction/1016/1016action/1016action1_1")
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 122-126, warpins: 3 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 127-131, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 132-137, warpins: 1 ---
			slot0:PlayTimeline("1016ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2104cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 138-145, warpins: 3 ---
			slot6 = slot0.actors_.1016ui_story
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 146-150, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 151-155, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.var_.characterEffect1016ui_story == nil then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 156-164, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story = slot6.GetComponentInChildren(slot6, typeof(CharacterEffect))
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 165-169, warpins: 4 ---
			slot8 = 0.2
			--- END OF BLOCK #19 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 170-174, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 175-183, warpins: 1 ---
			slot9 = (slot0.time_ - slot7)/slot8
			--- END OF BLOCK #21 ---

			slot10 = if slot0.var_.characterEffect1016ui_story then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 184-188, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story.fillFlat = false
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 189-193, warpins: 4 ---
			--- END OF BLOCK #23 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 194-199, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 200-204, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot9 = if slot0.var_.characterEffect1016ui_story then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 205-209, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story.fillFlat = false
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 4 ---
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[260].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171015].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_115171", "115171015", "story_v_out_115171.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 310-321, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_115171", "115171015", "story_v_out_115171.awb")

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
			slot0:RecordAudio("115171015", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_115171", "115171015", "story_v_out_115171.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 360-368, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_115171", "115171015", "story_v_out_115171.awb")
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
	Play115171016 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171016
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
			slot0:Play115171017(slot0.Play115171017)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1016ui_story.transform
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
			slot0.var_.moveOldPos1016ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1016ui_story, slot5, slot4)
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
			slot5 = 1.325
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171016].content)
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
	Play115171017 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171017
		slot1.duration_ = 7.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.2,
			ja = 7.3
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
			slot0:Play115171018(slot0.Play115171018)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1016ui_story.transform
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
			slot0.var_.moveOldPos1016ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1016ui_story, slot5, slot4)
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
			slot1.localPosition = Vector3.New(0, -0.95, -6.2)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 106-110, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 111-115, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 116-121, warpins: 1 ---
			slot0:PlayTimeline("1016ui_story", "StoryTimeline/CharAction/1016/1016action/1016action6_1")
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 122-126, warpins: 3 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 127-131, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 132-137, warpins: 1 ---
			slot0:PlayTimeline("1016ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2104cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 138-145, warpins: 3 ---
			slot6 = slot0.actors_.1016ui_story
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 146-150, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 151-155, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.var_.characterEffect1016ui_story == nil then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 156-164, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story = slot6.GetComponentInChildren(slot6, typeof(CharacterEffect))
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 165-169, warpins: 4 ---
			slot8 = 0.2
			--- END OF BLOCK #19 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 170-174, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 175-183, warpins: 1 ---
			slot9 = (slot0.time_ - slot7)/slot8
			--- END OF BLOCK #21 ---

			slot10 = if slot0.var_.characterEffect1016ui_story then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 184-188, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story.fillFlat = false
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 189-193, warpins: 4 ---
			--- END OF BLOCK #23 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 194-199, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 200-204, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot9 = if slot0.var_.characterEffect1016ui_story then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 205-209, warpins: 1 ---
			slot0.var_.characterEffect1016ui_story.fillFlat = false
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 4 ---
			slot10 = 0.25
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[260].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171017].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_115171", "115171017", "story_v_out_115171.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 310-321, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_115171", "115171017", "story_v_out_115171.awb")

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
			slot0:RecordAudio("115171017", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_115171", "115171017", "story_v_out_115171.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 360-368, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_115171", "115171017", "story_v_out_115171.awb")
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
	Play115171018 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 115171018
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
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1016ui_story.transform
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
			slot0.var_.moveOldPos1016ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1016ui_story, slot5, slot4)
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
			slot5 = 0.525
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[115171018].content)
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
	assets = {
		"Textures/Story/Background/G02b"
	},
	voices = {
		"story_v_out_115171.awb"
	}
}
--- END OF BLOCK #0 ---



