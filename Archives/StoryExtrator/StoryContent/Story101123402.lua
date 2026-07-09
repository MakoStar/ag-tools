--- BLOCK #0 1-45, warpins: 1 ---
return {
	Play112342001 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342001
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
			slot0:Play112342002(slot0.Play112342002)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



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


			--- BLOCK #2 12-129, warpins: 1 ---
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

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 130-152, warpins: 3 ---
			slot1 = slot1 + 0.3
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #3 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 153-156, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 157-157, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 158-161, warpins: 2 ---
			--- END OF BLOCK #6 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 162-166, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 167-178, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 179-183, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 184-189, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 190-203, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 204-204, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play112342002 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342002
		slot1.duration_ = 5.433
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.433,
			ja = 5.2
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
			slot0:Play112342003(slot0.Play112342003)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.55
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[36].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_soundonly")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342002", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 114-125, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342002", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342002", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_112342", "112342002", "story_v_out_112342.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 164-172, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342002", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342003 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342003
		slot1.duration_ = 5.2
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.166,
			ja = 5.2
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
			slot0:Play112342004(slot0.Play112342004)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.1027 == nil then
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
			slot2 = slot0.actors_.1027.transform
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


			--- BLOCK #4 61-71, warpins: 1 ---
			slot0.var_.moveOldPos1027 = slot2.localPosition
			slot2.localScale = Vector3.New(1, 1, 1)
			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 72-76, warpins: 3 ---
			slot4 = 0.001
			--- END OF BLOCK #5 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #6 77-81, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 82-100, warpins: 1 ---
			slot2.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1027, Vector3.New(0, -450, 0), (slot0.time_ - slot3)/slot4)
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 101-105, warpins: 3 ---
			--- END OF BLOCK #8 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #9 106-111, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 112-118, warpins: 1 ---
			slot2.localPosition = Vector3.New(0, -450, 0)
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 119-126, warpins: 3 ---
			slot5 = slot0.actors_.1027

			--- END OF BLOCK #11 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 127-131, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 132-137, warpins: 1 ---
			--- END OF BLOCK #13 ---

			slot7 = if slot5.GetComponent(slot5, "Image")

			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 138-140, warpins: 1 ---
			slot0.var_.highlightMatValue1027 = slot7
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 141-145, warpins: 4 ---
			slot7 = 0.2
			--- END OF BLOCK #15 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 146-150, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 151-159, warpins: 1 ---
			slot8 = (slot0.time_ - slot6)/slot7
			--- END OF BLOCK #17 ---

			slot9 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 160-173, warpins: 1 ---
			slot9 = Mathf.Lerp(0.5, 1, slot8)
			slot0.var_.highlightMatValue1027.color.r = slot9
			slot0.var_.highlightMatValue1027.color.g = slot9
			slot0.var_.highlightMatValue1027.color.b = slot9
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 174-178, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 179-184, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 185-189, warpins: 1 ---
			--- END OF BLOCK #21 ---

			slot8 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 190-203, warpins: 1 ---
			slot5.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue1027.color.r = 1
			slot0.var_.highlightMatValue1027.color.g = 1
			slot0.var_.highlightMatValue1027.color.b = 1
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 204-209, warpins: 4 ---
			slot9 = 0.475
			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #24 210-214, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #25 215-302, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[56].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342003].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #25 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342003", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #26 303-314, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342003", "story_v_out_112342.awb")

			/1000 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 315-316, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 317-321, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 322-325, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 326-328, warpins: 4 ---
			--- END OF BLOCK #30 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 329-334, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 335-352, warpins: 1 ---
			slot0:RecordAudio("112342003", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_112342", "112342003", "story_v_out_112342.awb"))
			--- END OF BLOCK #32 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #34


			--- BLOCK #33 353-361, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342003", "story_v_out_112342.awb")
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 362-368, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 369-390, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #35 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 391-394, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 395-395, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 396-399, warpins: 2 ---
			--- END OF BLOCK #38 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 400-404, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 405-416, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 417-421, warpins: 3 ---
			--- END OF BLOCK #41 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 422-427, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 428-441, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 442-442, warpins: 3 ---
			return 
			--- END OF BLOCK #44 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play112342004 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342004
		slot1.duration_ = 7.366
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.433,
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
			slot0:Play112342005(slot0.Play112342005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.625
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[56].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342004].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342004", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342004", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342004", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_112342", "112342004", "story_v_out_112342.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342004", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342005 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342005
		slot1.duration_ = 14.733
		--- END OF BLOCK #0 ---

		if ({
			zh = 9.166,
			ja = 14.733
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
			slot0:Play112342006(slot0.Play112342006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1027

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
			slot0.var_.highlightMatValue1027 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.2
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

			slot5 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue1027.color.r = slot5
			slot0.var_.highlightMatValue1027.color.g = slot5
			slot0.var_.highlightMatValue1027.color.b = slot5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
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

			slot4 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue1027.color.r = 0.5
			slot0.var_.highlightMatValue1027.color.g = 0.5
			slot0.var_.highlightMatValue1027.color.b = 0.5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 1.1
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[36].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_soundonly")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342005].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342005", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 194-205, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342005", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342005", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_112342", "112342005", "story_v_out_112342.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 244-252, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342005", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342006 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342006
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
			slot0:Play112342007(slot0.Play112342007)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.15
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342006].content)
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
	Play112342007 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342007
		slot1.duration_ = 7.166
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.966,
			ja = 7.166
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
			slot0:Play112342008(slot0.Play112342008)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1027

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
			slot0.var_.highlightMatValue1027 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.2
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

			slot5 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue1027.color.r = slot5
			slot0.var_.highlightMatValue1027.color.g = slot5
			slot0.var_.highlightMatValue1027.color.b = slot5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color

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

			slot4 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue1027.color.r = 1
			slot0.var_.highlightMatValue1027.color.g = 1
			slot0.var_.highlightMatValue1027.color.b = 1
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-91, warpins: 4 ---
			slot5 = 0.45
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[56].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342007].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342007", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342007", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342007", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_112342", "112342007", "story_v_out_112342.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342007", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342008 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342008
		slot1.duration_ = 1.733
		--- END OF BLOCK #0 ---

		if ({
			zh = 1.7,
			ja = 1.733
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
			slot0:Play112342009(slot0.Play112342009)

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


			--- BLOCK #2 12-99, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[56].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342008", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342008", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342008", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_112342", "112342008", "story_v_out_112342.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342008", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342009 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342009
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
			slot0:Play112342010(slot0.Play112342010)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1027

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
			slot0.var_.highlightMatValue1027 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.2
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

			slot5 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue1027.color.r = slot5
			slot0.var_.highlightMatValue1027.color.g = slot5
			slot0.var_.highlightMatValue1027.color.b = slot5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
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

			slot4 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue1027.color.r = 0.5
			slot0.var_.highlightMatValue1027.color.g = 0.5
			slot0.var_.highlightMatValue1027.color.b = 0.5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 0.9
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342009].content)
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
	Play112342010 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342010
		slot1.duration_ = 8.8
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.566,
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
			slot0:Play112342011(slot0.Play112342011)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1027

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
			slot0.var_.highlightMatValue1027 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.2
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

			slot5 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue1027.color.r = slot5
			slot0.var_.highlightMatValue1027.color.g = slot5
			slot0.var_.highlightMatValue1027.color.b = slot5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color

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

			slot4 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue1027.color.r = 1
			slot0.var_.highlightMatValue1027.color.g = 1
			slot0.var_.highlightMatValue1027.color.b = 1
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-91, warpins: 4 ---
			slot5 = 0.525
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[56].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342010", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342010", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_112342", "112342010", "story_v_out_112342.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342010", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342011 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342011
		slot1.duration_ = 7.933
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.066,
			ja = 7.933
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
			slot0:Play112342012(slot0.Play112342012)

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[56].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342011].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342011", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342011", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342011", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_112342", "112342011", "story_v_out_112342.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342011", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342012 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342012
		slot1.duration_ = 3.633
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.633,
			ja = 1.9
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
			slot0:Play112342013(slot0.Play112342013)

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


			--- BLOCK #2 12-99, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[56].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342012].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342012", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342012", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342012", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_112342", "112342012", "story_v_out_112342.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342012", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342013 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342013
		slot1.duration_ = 10.233
		--- END OF BLOCK #0 ---

		if ({
			zh = 8.466,
			ja = 10.233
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
			slot0:Play112342014(slot0.Play112342014)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1027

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
			slot0.var_.highlightMatValue1027 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.2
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

			slot5 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue1027.color.r = slot5
			slot0.var_.highlightMatValue1027.color.g = slot5
			slot0.var_.highlightMatValue1027.color.b = slot5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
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

			slot4 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue1027.color.r = 0.5
			slot0.var_.highlightMatValue1027.color.g = 0.5
			slot0.var_.highlightMatValue1027.color.b = 0.5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 0.95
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[36].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_soundonly")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342013].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342013", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 194-205, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342013", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342013", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_112342", "112342013", "story_v_out_112342.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 244-252, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342013", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342014 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342014
		slot1.duration_ = 10.9
		--- END OF BLOCK #0 ---

		if ({
			zh = 9.233,
			ja = 10.9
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
			slot0:Play112342015(slot0.Play112342015)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.05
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[36].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_soundonly")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342014].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342014", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 114-125, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342014", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342014", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_112342", "112342014", "story_v_out_112342.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 164-172, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342014", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342015 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342015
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
			slot0:Play112342016(slot0.Play112342016)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.925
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342015].content)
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
	Play112342016 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342016
		slot1.duration_ = 5.833
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.9,
			ja = 5.833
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
			slot0:Play112342017(slot0.Play112342017)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1027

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
			slot0.var_.highlightMatValue1027 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.2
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

			slot5 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue1027.color.r = slot5
			slot0.var_.highlightMatValue1027.color.g = slot5
			slot0.var_.highlightMatValue1027.color.b = slot5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color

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

			slot4 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue1027.color.r = 1
			slot0.var_.highlightMatValue1027.color.g = 1
			slot0.var_.highlightMatValue1027.color.b = 1
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-91, warpins: 4 ---
			slot5 = 0.375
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[56].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342016].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342016", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342016", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342016", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_112342", "112342016", "story_v_out_112342.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342016", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342017 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342017
		slot1.duration_ = 5.133
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.933,
			ja = 5.133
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
			slot0:Play112342018(slot0.Play112342018)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1027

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
			slot0.var_.highlightMatValue1027 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.2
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

			slot5 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue1027.color.r = slot5
			slot0.var_.highlightMatValue1027.color.g = slot5
			slot0.var_.highlightMatValue1027.color.b = slot5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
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

			slot4 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue1027.color.r = 0.5
			slot0.var_.highlightMatValue1027.color.g = 0.5
			slot0.var_.highlightMatValue1027.color.b = 0.5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 0.225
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[36].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_soundonly")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342017].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342017", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 194-205, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342017", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342017", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_112342", "112342017", "story_v_out_112342.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 244-252, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342017", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342018 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342018
		slot1.duration_ = 7
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.8,
			ja = 7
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
			slot0:Play112342019(slot0.Play112342019)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1027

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
			slot0.var_.highlightMatValue1027 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.2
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

			slot5 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue1027.color.r = slot5
			slot0.var_.highlightMatValue1027.color.g = slot5
			slot0.var_.highlightMatValue1027.color.b = slot5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color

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

			slot4 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue1027.color.r = 1
			slot0.var_.highlightMatValue1027.color.g = 1
			slot0.var_.highlightMatValue1027.color.b = 1
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-91, warpins: 4 ---
			slot5 = 0.55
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[56].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342018].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_112342", "112342018", "story_v_out_112342.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_112342", "112342018", "story_v_out_112342.awb")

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
			slot0:RecordAudio("112342018", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_112342", "112342018", "story_v_out_112342.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_112342", "112342018", "story_v_out_112342.awb")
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
		--- END OF BLOCK #2 ---



	end,
	Play112342019 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 112342019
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
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1027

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
			slot0.var_.highlightMatValue1027 = slot3
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 23-27, warpins: 4 ---
			slot3 = 0.2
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

			slot5 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue1027.color.r = slot5
			slot0.var_.highlightMatValue1027.color.g = slot5
			slot0.var_.highlightMatValue1027.color.b = slot5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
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

			slot4 = if slot0.var_.highlightMatValue1027 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue1027.color.r = 0.5
			slot0.var_.highlightMatValue1027.color.g = 0.5
			slot0.var_.highlightMatValue1027.color.b = 0.5
			slot0.var_.highlightMatValue1027.color = slot0.var_.highlightMatValue1027.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 0.775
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[112342019].content)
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
	assets = {},
	voices = {
		"story_v_out_112342.awb"
	}
}
--- END OF BLOCK #0 ---



