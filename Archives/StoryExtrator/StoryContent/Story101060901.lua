--- BLOCK #0 1-91, warpins: 1 ---
return {
	Play106091001 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091001
		slot1.duration_ = 7.733
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.733,
			ja = 6.8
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
			slot0:Play106091002(slot0.Play106091002)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.C05b == nil then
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
			slot0.bgs_.C05b.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.C05b.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.C05b:GetComponent("SpriteRenderer")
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

			if slot10 ~= "C05b" then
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


			--- BLOCK #14 147-154, warpins: 3 ---
			slot3 = slot0.bgs_.C05b

			--- END OF BLOCK #14 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #15 155-159, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 160-165, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot5 = if slot3.GetComponent(slot3, "SpriteRenderer")

			 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 166-185, warpins: 1 ---
			slot5.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueC05b = slot5.material.GetColor(slot6, "_Color").a
			slot0.var_.alphaMatValueC05b = slot5.material
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 186-189, warpins: 2 ---
			slot0.var_.alphaOldValueC05b = 0
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 190-194, warpins: 3 ---
			slot5 = 1.5
			--- END OF BLOCK #19 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 195-199, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 200-216, warpins: 1 ---
			slot7 = Mathf.Lerp(slot0.var_.alphaOldValueC05b, 1, (slot0.time_ - slot4)/slot5)
			--- END OF BLOCK #21 ---

			slot8 = if slot0.var_.alphaMatValueC05b then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 217-229, warpins: 1 ---
			slot0.var_.alphaMatValueC05b.GetColor(slot8, "_Color").a = slot7

			slot0.var_.alphaMatValueC05b:SetColor("_Color", slot0.var_.alphaMatValueC05b.GetColor(slot8, "_Color"))

			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 230-234, warpins: 4 ---
			--- END OF BLOCK #23 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 235-240, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 241-245, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot6 = if slot0.var_.alphaMatValueC05b then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 246-259, warpins: 1 ---
			slot0.var_.alphaMatValueC05b.GetColor(slot6, "_Color").a = 1

			slot0.var_.alphaMatValueC05b:SetColor("_Color", slot0.var_.alphaMatValueC05b.GetColor(slot6, "_Color"))

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 260-268, warpins: 4 ---
			slot6 = manager.ui.mainCamera.transform
			--- END OF BLOCK #27 ---

			if 1.5 < slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 269-273, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 274-277, warpins: 1 ---
			slot0.var_.shakeOldPos = slot6.localPosition
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 278-282, warpins: 3 ---
			slot8 = 0.6
			--- END OF BLOCK #30 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 283-287, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 288-306, warpins: 1 ---
			slot10, slot11 = math.modf(slot9)
			slot6.localPosition = Vector3.New(slot11*0.13, slot11*0.13, slot11*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 307-311, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 312-317, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 318-321, warpins: 1 ---
			slot6.localPosition = slot0.var_.shakeOldPos
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 322-326, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if 1.825 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 327-331, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 332-344, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = false

			slot0:SetGaussion(false)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 345-349, warpins: 3 ---
			slot10 = 0.5
			--- END OF BLOCK #39 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 350-354, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 355-374, warpins: 1 ---
			Color.New(1, 1, 1).a = Mathf.Lerp(1, 0, (slot0.time_ - slot9)/slot10)
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 375-379, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 380-385, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 386-400, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(1, 1, 1).a = 0
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 401-406, warpins: 3 ---
			slot12 = 1

			--- END OF BLOCK #45 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 407-411, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 412-422, warpins: 1 ---
			slot0:AudioAction("play", "music", "bgm_story_scheme", "bgm_story_scheme", "bgm_story_scheme.awb")

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 423-427, warpins: 3 ---
			--- END OF BLOCK #48 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 428-432, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 433-436, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 437-442, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if slot13 + 2 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 443-448, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 449-452, warpins: 1 ---
			slot0.allBtn_.enabled = true
			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 453-458, warpins: 3 ---
			slot16 = 1

			--- END OF BLOCK #54 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 459-463, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 464-474, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_6", "se_story_6_slap01", "")
			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 475-479, warpins: 3 ---
			--- END OF BLOCK #57 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 480-485, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 486-491, warpins: 2 ---
			slot18 = 0.325

			--- END OF BLOCK #59 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #71
			end


			--- BLOCK #60 492-496, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #71
			end


			--- BLOCK #61 497-644, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot19 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot19.setOnUpdate(slot19, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot19.setOnComplete(slot19, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[88].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_shadowm")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #61 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091001", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #62 645-656, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091001", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #63 657-658, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if slot18 < slot23 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #64 659-663, warpins: 1 ---
			--- END OF BLOCK #64 ---

			if slot0.duration_ < slot23 + slot17 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 664-667, warpins: 1 ---
			slot18 = slot23
			slot0.duration_ = slot23 + slot17

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 668-670, warpins: 4 ---
			--- END OF BLOCK #66 ---

			if slot21.prefab_name ~= "" then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #67 671-676, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.actors_[slot21.prefab_name] ~= nil then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 677-694, warpins: 1 ---
			slot0:RecordAudio("106091001", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot21.prefab_name].transform, "story_v_out_106091", "106091001", "story_v_out_106091.awb"))
			--- END OF BLOCK #68 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #70


			--- BLOCK #69 695-703, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091001", "story_v_out_106091.awb")
			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 704-711, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #70 ---

			FLOW; TARGET BLOCK #71


			--- BLOCK #71 712-734, warpins: 3 ---
			slot17 = slot17 + 0.3
			slot22 = string.split(slot20, ".")

			--- END OF BLOCK #71 ---

			if 4 > #string.split(slot20, "\n")

			 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 735-738, warpins: 1 ---
			--- END OF BLOCK #72 ---

			if 4 <= #slot22 then
			JUMP TO BLOCK #73
			else
			JUMP TO BLOCK #74
			end


			--- BLOCK #73 739-739, warpins: 2 ---
			slot18 = slot18*3
			--- END OF BLOCK #73 ---

			FLOW; TARGET BLOCK #74


			--- BLOCK #74 740-743, warpins: 2 ---
			--- END OF BLOCK #74 ---

			if slot17 <= slot0.time_ then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #77
			end


			--- BLOCK #75 744-748, warpins: 1 ---
			--- END OF BLOCK #75 ---

			if slot0.time_ < slot17 + slot18 then
			JUMP TO BLOCK #76
			else
			JUMP TO BLOCK #77
			end


			--- BLOCK #76 749-760, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot17)/slot18

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #76 ---

			FLOW; TARGET BLOCK #77


			--- BLOCK #77 761-765, warpins: 3 ---
			--- END OF BLOCK #77 ---

			if slot17 + slot18 <= slot0.time_ then
			JUMP TO BLOCK #78
			else
			JUMP TO BLOCK #80
			end


			--- BLOCK #78 766-771, warpins: 1 ---
			--- END OF BLOCK #78 ---

			if slot0.time_ < slot17 + slot18 + slot0 then
			JUMP TO BLOCK #79
			else
			JUMP TO BLOCK #80
			end


			--- BLOCK #79 772-785, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #79 ---

			FLOW; TARGET BLOCK #80


			--- BLOCK #80 786-786, warpins: 3 ---
			return 
			--- END OF BLOCK #80 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091002 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091002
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
			slot0:Play106091003(slot0.Play106091003)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.2026_tpose == nil then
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
			slot2 = slot0.actors_.2026_tpose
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

			if slot0.var_.characterEffect2026_tpose == nil then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 113-121, warpins: 1 ---
			slot0.var_.characterEffect2026_tpose = slot2.GetComponentInChildren(slot2, typeof(CharacterEffect))
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 122-126, warpins: 4 ---
			slot4 = 0.1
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

			slot6 = if slot0.var_.characterEffect2026_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 141-145, warpins: 1 ---
			slot0.var_.characterEffect2026_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 146-150, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 151-156, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 157-161, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot5 = if slot0.var_.characterEffect2026_tpose then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 162-166, warpins: 1 ---
			slot0.var_.characterEffect2026_tpose.fillFlat = false
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 167-172, warpins: 4 ---
			slot6 = 1

			--- END OF BLOCK #16 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 173-177, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 178-188, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_6", "se_story_6_monster", "")

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 189-194, warpins: 3 ---
			slot8 = 0.1
			--- END OF BLOCK #19 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 195-199, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 200-298, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[68].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_2037")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 299-320, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #22 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 321-324, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 325-325, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 326-329, warpins: 2 ---
			--- END OF BLOCK #25 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 330-334, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 335-346, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 347-351, warpins: 3 ---
			--- END OF BLOCK #28 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 352-357, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 358-371, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 372-372, warpins: 3 ---
			return 
			--- END OF BLOCK #31 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play106091003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091003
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
			slot0:Play106091004(slot0.Play106091004)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.2026_tpose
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

			if slot0.var_.characterEffect2026_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect2026_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect2026_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect2026_tpose.fillFlat = true
			slot0.var_.characterEffect2026_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect2026_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect2026_tpose.fillFlat = true
			slot0.var_.characterEffect2026_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-96, warpins: 4 ---
			slot4 = slot0.actors_.2026_tpose.transform
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 97-101, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 102-105, warpins: 1 ---
			slot0.var_.moveOldPos2026_tpose = slot4.localPosition
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 106-110, warpins: 3 ---
			slot6 = 0.001
			--- END OF BLOCK #15 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 111-115, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 116-154, warpins: 1 ---
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos2026_tpose, slot8, slot7)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 155-159, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 160-165, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 166-192, warpins: 1 ---
			slot4.localPosition = Vector3.New(0, 100, 0)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 193-198, warpins: 3 ---
			slot8 = 1

			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 199-203, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 204-214, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_6", "se_story_6_slap02", "")

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 215-220, warpins: 3 ---
			slot10 = 1.075
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 221-225, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 226-296, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091003].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 297-318, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 319-322, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 323-323, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 324-327, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 328-332, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 333-344, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 345-349, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 350-355, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 356-369, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 370-370, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play106091004 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091004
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
			slot0:Play106091005(slot0.Play106091005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.125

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
			slot0:AudioAction("play", "effect", "se_story_6", "se_story_6_corrosion_loop", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-28, warpins: 3 ---
			slot4 = 1.125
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


			--- BLOCK #5 34-104, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091004].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 105-126, warpins: 3 ---
			slot8 = string.split(slot6, ".")

			--- END OF BLOCK #6 ---

			if 4 > #string.split(slot6, "\n")

			 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 127-130, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if 4 <= #slot8 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 131-131, warpins: 2 ---
			slot4 = slot4*3
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 132-135, warpins: 2 ---
			--- END OF BLOCK #9 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 136-140, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 141-152, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot3)/slot4

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 153-157, warpins: 3 ---
			--- END OF BLOCK #12 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 158-163, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 164-177, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 178-178, warpins: 3 ---
			return 
			--- END OF BLOCK #15 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play106091005 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091005
		slot1.duration_ = 1.999999999999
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
			slot0:Play106091006(slot0.Play106091006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.4014_tpose == nil then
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
			slot2 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 113-121, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot2.GetComponentInChildren(slot2, typeof(CharacterEffect))
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 122-126, warpins: 4 ---
			slot4 = 0.1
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

			slot6 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 141-145, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 146-150, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 151-156, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 157-161, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 162-166, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 167-175, warpins: 4 ---
			slot5 = slot0.actors_.4014_tpose.transform
			--- END OF BLOCK #16 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 176-180, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 181-184, warpins: 1 ---
			slot0.var_.moveOldPos4014_tpose = slot5.localPosition
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 185-189, warpins: 3 ---
			slot7 = 0.001
			--- END OF BLOCK #19 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 190-194, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 195-233, warpins: 1 ---
			slot5.localPosition = Vector3.Lerp(slot0.var_.moveOldPos4014_tpose, slot9, slot8)
			slot5.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot5.position.x, manager.ui.mainCamera.transform.position - slot5.position.y, manager.ui.mainCamera.transform.position - slot5.position.z)
			slot5.localEulerAngles.z = 0
			slot5.localEulerAngles.x = 0
			slot5.localEulerAngles = slot5.localEulerAngles
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 234-238, warpins: 3 ---
			--- END OF BLOCK #22 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 239-244, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 245-271, warpins: 1 ---
			slot5.localPosition = Vector3.New(0, -1.95, -4.2)
			slot5.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot5.position.x, manager.ui.mainCamera.transform.position - slot5.position.y, manager.ui.mainCamera.transform.position - slot5.position.z)
			slot5.localEulerAngles.z = 0
			slot5.localEulerAngles.x = 0
			slot5.localEulerAngles = slot5.localEulerAngles

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 272-276, warpins: 3 ---
			--- END OF BLOCK #25 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 277-281, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 282-287, warpins: 1 ---
			slot0:PlayTimeline("4014_tpose", "StoryTimeline/CharAction/story4014/story4014action/4014action1_1")

			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 288-293, warpins: 3 ---
			slot10 = 1

			--- END OF BLOCK #28 ---

			if 0.4 < slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 294-298, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 299-309, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_6", "se_story_6_slap03", "")

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 310-315, warpins: 3 ---
			slot12 = 1

			--- END OF BLOCK #31 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 316-320, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 321-331, warpins: 1 ---
			slot0:AudioAction("stop", "effect", "se_story_6", "se_story_6_corrosion_loop", "")

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 332-337, warpins: 3 ---
			slot14 = 0.125
			--- END OF BLOCK #34 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #35 338-342, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #36 343-430, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091005].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #36 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091005", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #37 431-442, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091005", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #38 443-444, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot14 < slot18 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 445-449, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.duration_ < slot18 + slot13 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 450-453, warpins: 1 ---
			slot14 = slot18
			slot0.duration_ = slot18 + slot13

			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 454-456, warpins: 4 ---
			--- END OF BLOCK #41 ---

			if slot16.prefab_name ~= "" then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 457-462, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.actors_[slot16.prefab_name] ~= nil then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 463-480, warpins: 1 ---
			slot0:RecordAudio("106091005", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot16.prefab_name].transform, "story_v_out_106091", "106091005", "story_v_out_106091.awb"))
			--- END OF BLOCK #43 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #45


			--- BLOCK #44 481-489, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091005", "story_v_out_106091.awb")
			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 490-496, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 497-518, warpins: 3 ---
			slot18 = string.split(slot16, ".")

			--- END OF BLOCK #46 ---

			if 4 > #string.split(slot16, "\n")

			 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 519-522, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if 4 <= #slot18 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 523-523, warpins: 2 ---
			slot14 = slot14*3
			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 524-527, warpins: 2 ---
			--- END OF BLOCK #49 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 528-532, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 533-544, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot13)/slot14

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 545-549, warpins: 3 ---
			--- END OF BLOCK #52 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 550-555, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 556-569, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 570-570, warpins: 3 ---
			return 
			--- END OF BLOCK #55 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play106091006 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091006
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
			slot0:Play106091007(slot0.Play106091007)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-96, warpins: 4 ---
			slot4 = slot0.actors_.4014_tpose.transform
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 97-101, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 102-105, warpins: 1 ---
			slot0.var_.moveOldPos4014_tpose = slot4.localPosition
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 106-110, warpins: 3 ---
			slot6 = 0.001
			--- END OF BLOCK #15 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 111-115, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 116-154, warpins: 1 ---
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos4014_tpose, slot8, slot7)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 155-159, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 160-165, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 166-192, warpins: 1 ---
			slot4.localPosition = Vector3.New(0, 100, 0)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 193-198, warpins: 3 ---
			slot8 = 1

			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 199-203, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 204-214, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_6", "se_story_6_vessel_open", "")

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 215-220, warpins: 3 ---
			slot10 = 1.3
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 221-225, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 226-296, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091006].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 297-318, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 319-322, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 323-323, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 324-327, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 328-332, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 333-344, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 345-349, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 350-355, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 356-369, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 370-370, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play106091007 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091007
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
			slot0:Play106091008(slot0.Play106091008)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091007].content)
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
	Play106091008 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091008
		slot1.duration_ = 7.2
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.166,
			ja = 7.2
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
			slot0:Play106091009(slot0.Play106091009)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-78, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if slot0.actors_.10004ui_story == nil then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 79-119, warpins: 1 ---
			slot5 = Object.Instantiate(Asset.Load("Char/" .. slot4), slot0.stage_.transform)
			slot5.name = slot4
			slot5.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.actors_[slot4] = slot5
			slot5.GetComponentInChildren(slot5, typeof(CharacterEffect)).enabled = true

			--- END OF BLOCK #13 ---

			slot7 = if GameObjectTools.GetOrAddComponent(slot5, typeof(DynamicBoneHelper))
			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 120-123, warpins: 1 ---
			slot7.EnableDynamicBone(slot7, false)
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 124-166, warpins: 2 ---
			slot0:ShowWeapon(slot6.transform, false)

			slot0.var_[slot4 .. "Animator"] = slot6.gameObject:GetComponent(typeof(UnityEngine.Animator))
			slot0.var_[slot4 .. "Animator"].applyRootMotion = true
			slot0.var_[slot4 .. "LipSync"] = slot6.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 167-174, warpins: 2 ---
			slot5 = slot0.actors_.10004ui_story
			--- END OF BLOCK #16 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 175-179, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 180-184, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 185-193, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot5.GetComponentInChildren(slot5, typeof(CharacterEffect))
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 194-198, warpins: 4 ---
			slot7 = 0.1
			--- END OF BLOCK #20 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 199-203, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 204-212, warpins: 1 ---
			slot8 = (slot0.time_ - slot6)/slot7
			--- END OF BLOCK #22 ---

			slot9 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 213-227, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot8)
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 228-232, warpins: 4 ---
			--- END OF BLOCK #24 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 233-238, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 239-243, warpins: 1 ---
			--- END OF BLOCK #26 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 244-253, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = 0.5
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 254-262, warpins: 4 ---
			slot8 = slot0.actors_.4014_tpose.transform
			--- END OF BLOCK #28 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 263-267, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 268-271, warpins: 1 ---
			slot0.var_.moveOldPos4014_tpose = slot8.localPosition
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 272-276, warpins: 3 ---
			slot10 = 0.001
			--- END OF BLOCK #31 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 277-281, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 282-320, warpins: 1 ---
			slot8.localPosition = Vector3.Lerp(slot0.var_.moveOldPos4014_tpose, slot12, slot11)
			slot8.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot8.position.x, manager.ui.mainCamera.transform.position - slot8.position.y, manager.ui.mainCamera.transform.position - slot8.position.z)
			slot8.localEulerAngles.z = 0
			slot8.localEulerAngles.x = 0
			slot8.localEulerAngles = slot8.localEulerAngles
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 321-325, warpins: 3 ---
			--- END OF BLOCK #34 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 326-331, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 332-358, warpins: 1 ---
			slot8.localPosition = Vector3.New(-0.7, -1.95, -4.2)
			slot8.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot8.position.x, manager.ui.mainCamera.transform.position - slot8.position.y, manager.ui.mainCamera.transform.position - slot8.position.z)
			slot8.localEulerAngles.z = 0
			slot8.localEulerAngles.x = 0
			slot8.localEulerAngles = slot8.localEulerAngles
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 359-367, warpins: 3 ---
			slot11 = slot0.actors_.10004ui_story.transform
			--- END OF BLOCK #37 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 368-372, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 373-376, warpins: 1 ---
			slot0.var_.moveOldPos10004ui_story = slot11.localPosition
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 377-381, warpins: 3 ---
			slot13 = 0.001
			--- END OF BLOCK #40 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 382-386, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 387-425, warpins: 1 ---
			slot11.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10004ui_story, slot15, slot14)
			slot11.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot11.position.x, manager.ui.mainCamera.transform.position - slot11.position.y, manager.ui.mainCamera.transform.position - slot11.position.z)
			slot11.localEulerAngles.z = 0
			slot11.localEulerAngles.x = 0
			slot11.localEulerAngles = slot11.localEulerAngles
			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 426-430, warpins: 3 ---
			--- END OF BLOCK #43 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 431-436, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 437-463, warpins: 1 ---
			slot11.localPosition = Vector3.New(0.7, -1.1, -5.6)
			slot11.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot11.position.x, manager.ui.mainCamera.transform.position - slot11.position.y, manager.ui.mainCamera.transform.position - slot11.position.z)
			slot11.localEulerAngles.z = 0
			slot11.localEulerAngles.x = 0
			slot11.localEulerAngles = slot11.localEulerAngles

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 464-468, warpins: 3 ---
			--- END OF BLOCK #46 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 469-473, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 474-479, warpins: 1 ---
			slot0:PlayTimeline("4014_tpose", "StoryTimeline/CharAction/story4014/story4014action/4014action1_1")
			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 480-484, warpins: 3 ---
			--- END OF BLOCK #49 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 485-489, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 490-495, warpins: 1 ---
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/story10004/story10004action/10004action1_1")

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 496-501, warpins: 3 ---
			slot17 = 0.525
			--- END OF BLOCK #52 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #53 502-506, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #54 507-594, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #54 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091008", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #55 595-606, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091008", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #56 607-608, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot17 < slot21 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #57 609-613, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if slot0.duration_ < slot21 + slot16 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 614-617, warpins: 1 ---
			slot17 = slot21
			slot0.duration_ = slot21 + slot16

			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 618-620, warpins: 4 ---
			--- END OF BLOCK #59 ---

			if slot19.prefab_name ~= "" then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #60 621-626, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if slot0.actors_[slot19.prefab_name] ~= nil then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 627-644, warpins: 1 ---
			slot0:RecordAudio("106091008", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot19.prefab_name].transform, "story_v_out_106091", "106091008", "story_v_out_106091.awb"))
			--- END OF BLOCK #61 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #63


			--- BLOCK #62 645-653, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091008", "story_v_out_106091.awb")
			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 654-660, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 661-682, warpins: 3 ---
			slot21 = string.split(slot19, ".")

			--- END OF BLOCK #64 ---

			if 4 > #string.split(slot19, "\n")

			 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 683-686, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if 4 <= #slot21 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 687-687, warpins: 2 ---
			slot17 = slot17*3
			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 688-691, warpins: 2 ---
			--- END OF BLOCK #67 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #68 692-696, warpins: 1 ---
			--- END OF BLOCK #68 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #69 697-708, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot16)/slot17

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 709-713, warpins: 3 ---
			--- END OF BLOCK #70 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 714-719, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 720-733, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 734-734, warpins: 3 ---
			return 
			--- END OF BLOCK #73 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091009 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091009
		slot1.duration_ = 9.4
		--- END OF BLOCK #0 ---

		if ({
			zh = 9.4,
			ja = 9.1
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
			slot0:Play106091010(slot0.Play106091010)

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


			--- BLOCK #2 12-99, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091009].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091009", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091009", "story_v_out_106091.awb")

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
			slot0:RecordAudio("106091009", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_106091", "106091009", "story_v_out_106091.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091009", "story_v_out_106091.awb")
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
	Play106091010 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091010
		slot1.duration_ = 12.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.366,
			ja = 12.3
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
			slot0:Play106091011(slot0.Play106091011)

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


			--- BLOCK #2 12-99, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091010", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091010", "story_v_out_106091.awb")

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
			slot0:RecordAudio("106091010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_106091", "106091010", "story_v_out_106091.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091010", "story_v_out_106091.awb")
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
	Play106091011 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091011
		slot1.duration_ = 9.7
		--- END OF BLOCK #0 ---

		if ({
			zh = 9.566,
			ja = 9.7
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
			slot0:Play106091012(slot0.Play106091012)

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091011].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091011", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091011", "story_v_out_106091.awb")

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
			slot0:RecordAudio("106091011", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_106091", "106091011", "story_v_out_106091.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091011", "story_v_out_106091.awb")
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
	Play106091012 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091012
		slot1.duration_ = 4.433
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.433,
			ja = 0.9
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
			slot0:Play106091013(slot0.Play106091013)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-95, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 96-100, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 101-105, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 106-114, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 115-119, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 120-124, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 125-133, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 134-138, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 139-143, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 144-149, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 150-154, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 155-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-165, warpins: 4 ---
			slot8 = 0.05
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 166-170, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 171-258, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[80].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091012].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091012", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 259-270, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091012", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 271-272, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 273-277, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 278-281, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 282-284, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 285-290, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 291-308, warpins: 1 ---
			slot0:RecordAudio("106091012", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_106091", "106091012", "story_v_out_106091.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 309-317, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091012", "story_v_out_106091.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 318-324, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-346, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 347-350, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 351-351, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 352-355, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 356-360, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 361-372, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 373-377, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-383, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 384-397, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 398-398, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091013 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091013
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
			slot0:Play106091014(slot0.Play106091014)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose.transform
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
			slot0.var_.moveOldPos4014_tpose = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos4014_tpose, slot5, slot4)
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


			--- BLOCK #9 106-114, warpins: 3 ---
			slot4 = slot0.actors_.10004ui_story.transform
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 115-119, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 120-123, warpins: 1 ---
			slot0.var_.moveOldPos10004ui_story = slot4.localPosition
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 124-128, warpins: 3 ---
			slot6 = 0.001
			--- END OF BLOCK #12 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 129-133, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 134-172, warpins: 1 ---
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10004ui_story, slot8, slot7)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 173-177, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 178-183, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 184-210, warpins: 1 ---
			slot4.localPosition = Vector3.New(0, 100, 0)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 211-216, warpins: 3 ---
			slot8 = 1

			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 217-221, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 222-232, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_6", "se_story_6_foot", "")

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 233-238, warpins: 3 ---
			slot10 = 1.099999999999

			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 239-243, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 244-254, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_6", "se_story_6_black_fog03", "")

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 255-260, warpins: 3 ---
			slot12 = 1.1
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 261-265, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 266-336, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091013].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 337-358, warpins: 3 ---
			slot16 = string.split(slot14, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot14, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 359-362, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot16 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 363-363, warpins: 2 ---
			slot12 = slot12*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 364-367, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 368-372, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 373-384, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot11)/slot12

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 385-389, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 390-395, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 396-409, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 410-410, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play106091014 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091014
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
			slot0:Play106091015(slot0.Play106091015)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.475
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091014].content)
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
	Play106091015 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091015
		slot1.duration_ = 5.6
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.866,
			ja = 5.6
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
			slot0:Play106091016(slot0.Play106091016)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.3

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


			--- BLOCK #2 12-145, warpins: 1 ---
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[89].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091015].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091015", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 146-157, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091015", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 158-159, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot7 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 160-164, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot7 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 165-168, warpins: 1 ---
			slot2 = slot7
			slot0.duration_ = slot7 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 169-171, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot5.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 172-177, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot5.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 178-195, warpins: 1 ---
			slot0:RecordAudio("106091015", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot5.prefab_name].transform, "story_v_out_106091", "106091015", "story_v_out_106091.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 196-204, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091015", "story_v_out_106091.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 205-212, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 213-235, warpins: 3 ---
			slot1 = slot1 + 0.3
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 236-239, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 240-240, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 241-244, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 245-249, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 250-261, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 262-266, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 267-272, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 273-286, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 287-287, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091016 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091016
		slot1.duration_ = 8.166
		--- END OF BLOCK #0 ---

		if ({
			zh = 8.166,
			ja = 7.866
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
			slot0:Play106091017(slot0.Play106091017)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.2032_tpose == nil then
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
			slot2 = slot0.actors_.2032_tpose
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

			if slot0.var_.characterEffect2032_tpose == nil then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 113-121, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose = slot2.GetComponentInChildren(slot2, typeof(CharacterEffect))
			--- END OF BLOCK #7 ---

			FLOW; TARGET BLOCK #8


			--- BLOCK #8 122-126, warpins: 4 ---
			slot4 = 0.1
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

			slot6 = if slot0.var_.characterEffect2032_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 141-145, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 146-150, warpins: 4 ---
			--- END OF BLOCK #12 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 151-156, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 157-161, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot5 = if slot0.var_.characterEffect2032_tpose then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 162-166, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose.fillFlat = false

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 167-171, warpins: 4 ---
			--- END OF BLOCK #16 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 172-176, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 177-182, warpins: 1 ---
			slot0:PlayTimeline("2032_tpose", "StoryTimeline/CharAction/story2032/story2032action/2032action1_1")

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 183-191, warpins: 3 ---
			slot6 = slot0.actors_.2032_tpose.transform
			--- END OF BLOCK #19 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 192-196, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 197-200, warpins: 1 ---
			slot0.var_.moveOldPos2032_tpose = slot6.localPosition
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 201-205, warpins: 3 ---
			slot8 = 0.001
			--- END OF BLOCK #22 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 206-210, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 211-249, warpins: 1 ---
			slot6.localPosition = Vector3.Lerp(slot0.var_.moveOldPos2032_tpose, slot10, slot9)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 250-254, warpins: 3 ---
			--- END OF BLOCK #25 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 255-260, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 261-287, warpins: 1 ---
			slot6.localPosition = Vector3.New(0, -1.15, -4.2)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 288-293, warpins: 3 ---
			slot10 = 0.325
			--- END OF BLOCK #28 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #29 294-298, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #30 299-386, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[88].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091016].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #30 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091016", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #31 387-398, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091016", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #32 399-400, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 401-405, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 406-409, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 410-412, warpins: 4 ---
			--- END OF BLOCK #35 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 413-418, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 419-436, warpins: 1 ---
			slot0:RecordAudio("106091016", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_106091", "106091016", "story_v_out_106091.awb"))
			--- END OF BLOCK #37 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #39


			--- BLOCK #38 437-445, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091016", "story_v_out_106091.awb")
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 446-452, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 453-474, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #40 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 475-478, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 479-479, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 480-483, warpins: 2 ---
			--- END OF BLOCK #43 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 484-488, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 489-500, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 501-505, warpins: 3 ---
			--- END OF BLOCK #46 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 506-511, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 512-525, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 526-526, warpins: 3 ---
			return 
			--- END OF BLOCK #49 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091017 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091017
		slot1.duration_ = 9.366
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.766,
			ja = 9.366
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
			slot0:Play106091018(slot0.Play106091018)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.2032_tpose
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

			if slot0.var_.characterEffect2032_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect2032_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose.fillFlat = true
			slot0.var_.characterEffect2032_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect2032_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose.fillFlat = true
			slot0.var_.characterEffect2032_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.475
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


			--- BLOCK #14 99-186, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[89].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091017].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091017", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 187-198, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091017", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 199-200, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 201-205, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 206-209, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 210-212, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 213-218, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 219-236, warpins: 1 ---
			slot0:RecordAudio("106091017", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_106091", "106091017", "story_v_out_106091.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 237-245, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091017", "story_v_out_106091.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 246-252, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 253-274, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 275-278, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 279-279, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 280-283, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 284-288, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 289-300, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 301-305, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 306-311, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 312-325, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 326-326, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091018 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091018
		slot1.duration_ = 8.533
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.766,
			ja = 8.533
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
			slot0:Play106091019(slot0.Play106091019)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.2032_tpose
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

			if slot0.var_.characterEffect2032_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect2032_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect2032_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-78, warpins: 4 ---
			slot5 = 0.25
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #13 79-83, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #14 84-171, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[88].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091018].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091018", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 172-183, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091018", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 184-185, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 186-190, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 191-194, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 195-197, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 198-203, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 204-221, warpins: 1 ---
			slot0:RecordAudio("106091018", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_106091", "106091018", "story_v_out_106091.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 222-230, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091018", "story_v_out_106091.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 231-237, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 238-259, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 260-263, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 264-264, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 265-268, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 269-273, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 274-285, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 286-290, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 291-296, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 297-310, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 311-311, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091019 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091019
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
			slot0:Play106091020(slot0.Play106091020)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.2032_tpose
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

			if slot0.var_.characterEffect2032_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect2032_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose.fillFlat = true
			slot0.var_.characterEffect2032_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect2032_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose.fillFlat = true
			slot0.var_.characterEffect2032_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-96, warpins: 4 ---
			slot4 = slot0.actors_.2032_tpose.transform
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 97-101, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 102-105, warpins: 1 ---
			slot0.var_.moveOldPos2032_tpose = slot4.localPosition
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 106-110, warpins: 3 ---
			slot6 = 0.001
			--- END OF BLOCK #15 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 111-115, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 116-154, warpins: 1 ---
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos2032_tpose, slot8, slot7)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 155-159, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 160-165, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 166-192, warpins: 1 ---
			slot4.localPosition = Vector3.New(0, 100, 0)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 193-198, warpins: 3 ---
			slot8 = 0.725
			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 199-203, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 204-274, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091019].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 275-296, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 297-300, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 301-301, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 302-305, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 306-310, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 311-322, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 323-327, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 328-333, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 334-347, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 348-348, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play106091020 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091020
		slot1.duration_ = 2.5
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.5,
			ja = 2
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
			slot0:Play106091021(slot0.Play106091021)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-95, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 96-100, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 101-105, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 106-114, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 115-119, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 120-124, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 125-133, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 134-138, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 139-143, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 144-149, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 150-154, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 155-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-168, warpins: 4 ---
			slot7 = slot0.actors_.4014_tpose.transform
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 169-173, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 174-177, warpins: 1 ---
			slot0.var_.moveOldPos4014_tpose = slot7.localPosition
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 178-182, warpins: 3 ---
			slot9 = 0.001
			--- END OF BLOCK #27 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 183-187, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 188-226, warpins: 1 ---
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPos4014_tpose, slot11, slot10)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 227-231, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 232-237, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 238-264, warpins: 1 ---
			slot7.localPosition = Vector3.New(-0.7, -1.95, -4.2)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 265-273, warpins: 3 ---
			slot10 = slot0.actors_.10004ui_story.transform
			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 274-278, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 279-282, warpins: 1 ---
			slot0.var_.moveOldPos10004ui_story = slot10.localPosition
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 283-287, warpins: 3 ---
			slot12 = 0.001
			--- END OF BLOCK #36 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 288-292, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 293-331, warpins: 1 ---
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10004ui_story, slot14, slot13)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 332-336, warpins: 3 ---
			--- END OF BLOCK #39 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 337-342, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 343-369, warpins: 1 ---
			slot10.localPosition = Vector3.New(0.7, -1.1, -5.6)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 370-374, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 375-379, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 380-385, warpins: 1 ---
			slot0:PlayTimeline("4014_tpose", "StoryTimeline/CharAction/story4014/story4014action/4014action1_1")
			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 386-390, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 391-395, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 396-401, warpins: 1 ---
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/story10004/story10004action/10004action1_1")
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 402-406, warpins: 3 ---
			--- END OF BLOCK #48 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 407-411, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 412-417, warpins: 1 ---
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3104cva")

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 418-423, warpins: 3 ---
			slot17 = 0.25
			--- END OF BLOCK #51 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #52 424-428, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #53 429-516, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[80].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091020].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #53 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091020", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #54 517-528, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091020", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #55 529-530, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot17 < slot21 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 531-535, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.duration_ < slot21 + slot16 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 536-539, warpins: 1 ---
			slot17 = slot21
			slot0.duration_ = slot21 + slot16

			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 540-542, warpins: 4 ---
			--- END OF BLOCK #58 ---

			if slot19.prefab_name ~= "" then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 543-548, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.actors_[slot19.prefab_name] ~= nil then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 549-566, warpins: 1 ---
			slot0:RecordAudio("106091020", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot19.prefab_name].transform, "story_v_out_106091", "106091020", "story_v_out_106091.awb"))
			--- END OF BLOCK #60 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #62


			--- BLOCK #61 567-575, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091020", "story_v_out_106091.awb")
			--- END OF BLOCK #61 ---

			FLOW; TARGET BLOCK #62


			--- BLOCK #62 576-582, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 583-604, warpins: 3 ---
			slot21 = string.split(slot19, ".")

			--- END OF BLOCK #63 ---

			if 4 > #string.split(slot19, "\n")

			 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #64 605-608, warpins: 1 ---
			--- END OF BLOCK #64 ---

			if 4 <= #slot21 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 609-609, warpins: 2 ---
			slot17 = slot17*3
			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 610-613, warpins: 2 ---
			--- END OF BLOCK #66 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #67 614-618, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 619-630, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot16)/slot17

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 631-635, warpins: 3 ---
			--- END OF BLOCK #69 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #70 636-641, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #71 642-655, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #71 ---

			FLOW; TARGET BLOCK #72


			--- BLOCK #72 656-656, warpins: 3 ---
			return 
			--- END OF BLOCK #72 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091021 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091021
		slot1.duration_ = 6.233
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.733,
			ja = 6.233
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
			slot0:Play106091022(slot0.Play106091022)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 81-85, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 86-90, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 100-104, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 105-109, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 110-118, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 134-138, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 139-144, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 145-149, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-165, warpins: 4 ---
			slot8 = 0.55
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 166-170, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 171-258, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091021].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091021", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 259-270, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091021", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 271-272, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 273-277, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 278-281, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 282-284, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 285-290, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 291-308, warpins: 1 ---
			slot0:RecordAudio("106091021", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_106091", "106091021", "story_v_out_106091.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 309-317, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091021", "story_v_out_106091.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 318-324, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-346, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 347-350, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 351-351, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 352-355, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 356-360, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 361-372, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 373-377, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-383, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 384-397, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 398-398, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091022 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091022
		slot1.duration_ = 8.633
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
			slot0:Play106091023(slot0.Play106091023)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-95, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 96-100, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 101-105, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 106-114, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 115-119, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 120-124, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 125-133, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 134-138, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 139-143, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 144-149, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 150-154, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 155-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-164, warpins: 4 ---
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 165-169, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 170-175, warpins: 1 ---
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 176-181, warpins: 3 ---
			slot9 = 0.95
			--- END OF BLOCK #27 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #28 182-186, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #29 187-274, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[80].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091022].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091022", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 275-286, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091022", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 287-288, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 289-293, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 294-297, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 298-300, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 301-306, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 307-324, warpins: 1 ---
			slot0:RecordAudio("106091022", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_106091", "106091022", "story_v_out_106091.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 325-333, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091022", "story_v_out_106091.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 334-340, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 341-362, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 363-366, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 367-367, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 368-371, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 372-376, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 377-388, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 389-393, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 394-399, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 400-413, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 414-414, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play106091023 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091023
		slot1.duration_ = 15.6
		--- END OF BLOCK #0 ---

		if ({
			zh = 11.766,
			ja = 15.6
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
			slot0:Play106091024(slot0.Play106091024)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 81-85, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 86-90, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 100-104, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 105-109, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 110-118, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 134-138, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 139-144, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 145-149, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-165, warpins: 4 ---
			slot8 = 1.175
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 166-170, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 171-258, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091023].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091023", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 259-270, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091023", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 271-272, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 273-277, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 278-281, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 282-284, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 285-290, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 291-308, warpins: 1 ---
			slot0:RecordAudio("106091023", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_106091", "106091023", "story_v_out_106091.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 309-317, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091023", "story_v_out_106091.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 318-324, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-346, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 347-350, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 351-351, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 352-355, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 356-360, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 361-372, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 373-377, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-383, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 384-397, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 398-398, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091024 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091024
		slot1.duration_ = 20.133
		--- END OF BLOCK #0 ---

		if ({
			zh = 11.966,
			ja = 20.133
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
			slot0:Play106091025(slot0.Play106091025)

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091024].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091024", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091024", "story_v_out_106091.awb")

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
			slot0:RecordAudio("106091024", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_106091", "106091024", "story_v_out_106091.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091024", "story_v_out_106091.awb")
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
	Play106091025 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091025
		slot1.duration_ = 6.766
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.533,
			ja = 6.766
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
			slot0:Play106091026(slot0.Play106091026)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-95, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 96-100, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 101-105, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 106-114, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 115-119, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 120-124, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 125-133, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 134-138, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 139-143, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 144-149, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 150-154, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 155-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-164, warpins: 4 ---
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 165-169, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 170-175, warpins: 1 ---
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 176-181, warpins: 3 ---
			slot9 = 0.4
			--- END OF BLOCK #27 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #28 182-186, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #29 187-274, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[80].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091025].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091025", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 275-286, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091025", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 287-288, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 289-293, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 294-297, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 298-300, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 301-306, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 307-324, warpins: 1 ---
			slot0:RecordAudio("106091025", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_106091", "106091025", "story_v_out_106091.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 325-333, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091025", "story_v_out_106091.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 334-340, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 341-362, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 363-366, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 367-367, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 368-371, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 372-376, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 377-388, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 389-393, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 394-399, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 400-413, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 414-414, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091026 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091026
		slot1.duration_ = 12.633
		--- END OF BLOCK #0 ---

		if ({
			zh = 12.633,
			ja = 10.433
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
			slot0:Play106091027(slot0.Play106091027)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 81-85, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 86-90, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 100-104, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 105-109, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 110-118, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 134-138, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 139-144, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 145-149, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-165, warpins: 4 ---
			slot8 = 1.05
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 166-170, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 171-258, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091026].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091026", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 259-270, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091026", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 271-272, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 273-277, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 278-281, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 282-284, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 285-290, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 291-308, warpins: 1 ---
			slot0:RecordAudio("106091026", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_106091", "106091026", "story_v_out_106091.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 309-317, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091026", "story_v_out_106091.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 318-324, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-346, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 347-350, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 351-351, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 352-355, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 356-360, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 361-372, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 373-377, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-383, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 384-397, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 398-398, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091027 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091027
		slot1.duration_ = 2.433
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.3,
			ja = 2.433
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
			slot0:Play106091028(slot0.Play106091028)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.15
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


			--- BLOCK #14 99-200, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[90].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10012")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091027].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091027", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 201-212, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091027", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 213-214, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 215-219, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 220-223, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 224-226, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 227-232, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 233-250, warpins: 1 ---
			slot0:RecordAudio("106091027", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_106091", "106091027", "story_v_out_106091.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 251-259, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091027", "story_v_out_106091.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 260-266, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 267-288, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 289-292, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 293-293, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 294-297, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 298-302, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 303-314, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 315-319, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 320-325, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 326-339, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 340-340, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091028 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091028
		slot1.duration_ = 1
		--- END OF BLOCK #0 ---

		if ({
			zh = 1,
			ja = 0.9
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
			slot0:Play106091029(slot0.Play106091029)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-78, warpins: 4 ---
			slot5 = 0.05
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #13 79-83, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #14 84-171, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091028].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091028", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 172-183, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091028", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 184-185, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 186-190, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 191-194, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 195-197, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 198-203, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 204-221, warpins: 1 ---
			slot0:RecordAudio("106091028", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_106091", "106091028", "story_v_out_106091.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 222-230, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091028", "story_v_out_106091.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 231-237, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 238-259, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 260-263, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 264-264, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 265-268, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 269-273, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 274-285, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 286-290, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 291-296, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 297-310, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 311-311, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091029 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091029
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
			slot0:Play106091030(slot0.Play106091030)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-96, warpins: 4 ---
			slot4 = slot0.actors_.4014_tpose.transform
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 97-101, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 102-105, warpins: 1 ---
			slot0.var_.moveOldPos4014_tpose = slot4.localPosition
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 106-110, warpins: 3 ---
			slot6 = 0.001
			--- END OF BLOCK #15 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 111-115, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 116-154, warpins: 1 ---
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos4014_tpose, slot8, slot7)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 155-159, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 160-165, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 166-192, warpins: 1 ---
			slot4.localPosition = Vector3.New(0, 100, 0)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 193-201, warpins: 3 ---
			slot7 = slot0.actors_.10004ui_story.transform
			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 202-206, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 207-210, warpins: 1 ---
			slot0.var_.moveOldPos10004ui_story = slot7.localPosition
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 211-215, warpins: 3 ---
			slot9 = 0.001
			--- END OF BLOCK #24 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 216-220, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 221-259, warpins: 1 ---
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10004ui_story, slot11, slot10)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 260-264, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 265-270, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 271-297, warpins: 1 ---
			slot7.localPosition = Vector3.New(0, 100, 0)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 298-303, warpins: 3 ---
			slot11 = 0.875

			--- END OF BLOCK #30 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 304-308, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 309-426, warpins: 1 ---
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091029].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 427-449, warpins: 3 ---
			slot10 = slot10 + 0.3
			slot15 = string.split(slot13, ".")

			--- END OF BLOCK #33 ---

			if 4 > #string.split(slot13, "\n")

			 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 450-453, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if 4 <= #slot15 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 454-454, warpins: 2 ---
			slot11 = slot11*3
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 455-458, warpins: 2 ---
			--- END OF BLOCK #36 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 459-463, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 464-475, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot10)/slot11

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 476-480, warpins: 3 ---
			--- END OF BLOCK #39 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 481-486, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 487-500, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 501-501, warpins: 3 ---
			return 
			--- END OF BLOCK #42 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play106091030 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091030
		slot1.duration_ = 4.466
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.466,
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
			slot0:Play106091031(slot0.Play106091031)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.525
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[89].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091030].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091030", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 100-111, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091030", "story_v_out_106091.awb")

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
			slot0:RecordAudio("106091030", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_106091", "106091030", "story_v_out_106091.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 150-158, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091030", "story_v_out_106091.awb")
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
	Play106091031 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091031
		slot1.duration_ = 8.8
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.366,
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
			slot0:Play106091032(slot0.Play106091032)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.2032_tpose.transform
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
			slot0.var_.moveOldPos2032_tpose = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos2032_tpose, slot5, slot4)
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
			slot1.localPosition = Vector3.New(0, -1.15, -4.2)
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
			slot0:PlayTimeline("2032_tpose", "StoryTimeline/CharAction/story2032/story2032action/2032action1_1")

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 122-127, warpins: 3 ---
			slot6 = 0.775
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #13 128-132, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #14 133-234, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[90].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_10012")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091031].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091031", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 235-246, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091031", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 247-248, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot6 < slot10 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 249-253, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot10 + slot5 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 254-257, warpins: 1 ---
			slot6 = slot10
			slot0.duration_ = slot10 + slot5

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 258-260, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot8.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 261-266, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot8.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 267-284, warpins: 1 ---
			slot0:RecordAudio("106091031", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_106091", "106091031", "story_v_out_106091.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 285-293, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091031", "story_v_out_106091.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 294-300, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 301-322, warpins: 3 ---
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 323-326, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 327-327, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 328-331, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 332-336, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 337-348, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 349-353, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 354-359, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 360-373, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 374-374, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091032 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091032
		slot1.duration_ = 5.7
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.366,
			ja = 5.7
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
			slot0:Play106091033(slot0.Play106091033)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.2032_tpose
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

			if slot0.var_.characterEffect2032_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect2032_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect2032_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect2032_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-78, warpins: 4 ---
			slot5 = 0.05
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #13 79-83, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #14 84-171, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[88].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091032].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091032", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 172-183, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091032", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 184-185, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 186-190, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 191-194, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 195-197, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 198-203, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 204-221, warpins: 1 ---
			slot0:RecordAudio("106091032", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_106091", "106091032", "story_v_out_106091.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 222-230, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091032", "story_v_out_106091.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 231-237, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 238-259, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 260-263, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 264-264, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 265-268, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 269-273, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 274-285, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 286-290, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 291-296, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 297-310, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 311-311, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091033 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091033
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
			slot0:Play106091034(slot0.Play106091034)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.2032_tpose.transform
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
			slot0.var_.moveOldPos2032_tpose = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos2032_tpose, slot5, slot4)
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
			slot5 = 1.2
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091033].content)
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
	Play106091034 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091034
		slot1.duration_ = 10.1
		--- END OF BLOCK #0 ---

		if ({
			zh = 10.1,
			ja = 8.666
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
			slot0:Play106091035(slot0.Play106091035)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-81, warpins: 4 ---
			slot4 = slot0.actors_.4014_tpose.transform
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 82-86, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 87-90, warpins: 1 ---
			slot0.var_.moveOldPos4014_tpose = slot4.localPosition
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 91-95, warpins: 3 ---
			slot6 = 0.001
			--- END OF BLOCK #15 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 96-100, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 101-139, warpins: 1 ---
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos4014_tpose, slot8, slot7)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 140-144, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 145-150, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 151-177, warpins: 1 ---
			slot4.localPosition = Vector3.New(-0.7, -1.95, -4.2)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 178-182, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 183-187, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 188-193, warpins: 1 ---
			slot0:PlayTimeline("4014_tpose", "StoryTimeline/CharAction/story4014/story4014action/4014action1_1")

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 194-199, warpins: 3 ---
			slot9 = 0.8
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 200-204, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 205-292, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091034].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091034", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 293-304, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091034", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 305-306, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 307-311, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 312-315, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 316-318, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 319-324, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 325-342, warpins: 1 ---
			slot0:RecordAudio("106091034", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_106091", "106091034", "story_v_out_106091.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 343-351, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091034", "story_v_out_106091.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 352-358, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 359-380, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 381-384, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 385-385, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 386-389, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 390-394, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 395-406, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 407-411, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 412-417, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 418-431, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 432-432, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091035 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091035
		slot1.duration_ = 2.433
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.433,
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
			slot0:Play106091036(slot0.Play106091036)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-95, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 96-100, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 101-105, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 106-114, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 115-119, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 120-124, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 125-133, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 134-138, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 139-143, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 144-149, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 150-154, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 155-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-168, warpins: 4 ---
			slot7 = slot0.actors_.10004ui_story.transform
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 169-173, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 174-177, warpins: 1 ---
			slot0.var_.moveOldPos10004ui_story = slot7.localPosition
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 178-182, warpins: 3 ---
			slot9 = 0.001
			--- END OF BLOCK #27 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 183-187, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 188-226, warpins: 1 ---
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10004ui_story, slot11, slot10)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 227-231, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 232-237, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 238-264, warpins: 1 ---
			slot7.localPosition = Vector3.New(0.7, -1.1, -5.6)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 265-269, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 270-274, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 275-280, warpins: 1 ---
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/story10004/story10004action/10004action3_2")
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 281-285, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 286-290, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 291-296, warpins: 1 ---
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 297-302, warpins: 3 ---
			slot13 = 0.2
			--- END OF BLOCK #39 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #40 303-307, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #41 308-395, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[80].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091035].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #41 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091035", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #42 396-407, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091035", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #43 408-409, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot13 < slot17 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 410-414, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.duration_ < slot17 + slot12 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 415-418, warpins: 1 ---
			slot13 = slot17
			slot0.duration_ = slot17 + slot12

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 419-421, warpins: 4 ---
			--- END OF BLOCK #46 ---

			if slot15.prefab_name ~= "" then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 422-427, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.actors_[slot15.prefab_name] ~= nil then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 428-445, warpins: 1 ---
			slot0:RecordAudio("106091035", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot15.prefab_name].transform, "story_v_out_106091", "106091035", "story_v_out_106091.awb"))
			--- END OF BLOCK #48 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #50


			--- BLOCK #49 446-454, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091035", "story_v_out_106091.awb")
			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 455-461, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 462-483, warpins: 3 ---
			slot17 = string.split(slot15, ".")

			--- END OF BLOCK #51 ---

			if 4 > #string.split(slot15, "\n")

			 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 484-487, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if 4 <= #slot17 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 488-488, warpins: 2 ---
			slot13 = slot13*3
			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 489-492, warpins: 2 ---
			--- END OF BLOCK #54 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 493-497, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 498-509, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot12)/slot13

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 510-514, warpins: 3 ---
			--- END OF BLOCK #57 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #58 515-520, warpins: 1 ---
			--- END OF BLOCK #58 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 521-534, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 535-535, warpins: 3 ---
			return 
			--- END OF BLOCK #60 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091036 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091036
		slot1.duration_ = 1.5
		--- END OF BLOCK #0 ---

		if ({
			zh = 1.4,
			ja = 1.5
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
			slot0:Play106091037(slot0.Play106091037)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 81-85, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 86-90, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 100-104, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 105-109, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 110-118, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 134-138, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 139-144, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 145-149, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-165, warpins: 4 ---
			slot8 = 0.1
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 166-170, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 171-258, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091036].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091036", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 259-270, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091036", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 271-272, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 273-277, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 278-281, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 282-284, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 285-290, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 291-308, warpins: 1 ---
			slot0:RecordAudio("106091036", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_106091", "106091036", "story_v_out_106091.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 309-317, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091036", "story_v_out_106091.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 318-324, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-346, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 347-350, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 351-351, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 352-355, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 356-360, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 361-372, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 373-377, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-383, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 384-397, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 398-398, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091037 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091037
		slot1.duration_ = 4.7
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.7,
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
			slot0:Play106091038(slot0.Play106091038)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-95, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 96-100, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 101-105, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 106-114, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 115-119, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 120-124, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 125-133, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 134-138, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 139-143, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 144-149, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 150-154, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 155-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-164, warpins: 4 ---
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 165-169, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 170-175, warpins: 1 ---
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 176-181, warpins: 3 ---
			slot9 = 0.35
			--- END OF BLOCK #27 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #28 182-186, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #29 187-274, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[80].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091037].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091037", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 275-286, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091037", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 287-288, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 289-293, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 294-297, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 298-300, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 301-306, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 307-324, warpins: 1 ---
			slot0:RecordAudio("106091037", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_106091", "106091037", "story_v_out_106091.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 325-333, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091037", "story_v_out_106091.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 334-340, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 341-362, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 363-366, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 367-367, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 368-371, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 372-376, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 377-388, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 389-393, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 394-399, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 400-413, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 414-414, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091038 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091038
		slot1.duration_ = 3.833
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.833,
			ja = 2.9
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
			slot0:Play106091039(slot0.Play106091039)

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
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/story10004/story10004action/10004action5_1")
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
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 33-38, warpins: 3 ---
			slot4 = 0.325
			--- END OF BLOCK #6 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #7 39-43, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #8 44-131, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[80].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091038].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #8 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091038", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #9 132-143, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091038", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 144-145, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot8 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 146-150, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot8 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 151-154, warpins: 1 ---
			slot4 = slot8
			slot0.duration_ = slot8 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 155-157, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot6.prefab_name ~= "" then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 158-163, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.actors_[slot6.prefab_name] ~= nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 164-181, warpins: 1 ---
			slot0:RecordAudio("106091038", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot6.prefab_name].transform, "story_v_out_106091", "106091038", "story_v_out_106091.awb"))
			--- END OF BLOCK #15 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #17


			--- BLOCK #16 182-190, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091038", "story_v_out_106091.awb")
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 191-197, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 198-219, warpins: 3 ---
			slot8 = string.split(slot6, ".")

			--- END OF BLOCK #18 ---

			if 4 > #string.split(slot6, "\n")

			 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 220-223, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if 4 <= #slot8 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 224-224, warpins: 2 ---
			slot4 = slot4*3
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 225-228, warpins: 2 ---
			--- END OF BLOCK #21 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 229-233, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 234-245, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot3)/slot4

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 246-250, warpins: 3 ---
			--- END OF BLOCK #24 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 251-256, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 257-270, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 271-271, warpins: 3 ---
			return 
			--- END OF BLOCK #27 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091039 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091039
		slot1.duration_ = 1.1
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
			slot0:Play106091040(slot0.Play106091040)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10004ui_story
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

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.05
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


			--- BLOCK #14 99-200, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[82].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_3004")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091039].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091039", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 201-212, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091039", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 213-214, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 215-219, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 220-223, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 224-226, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 227-232, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 233-250, warpins: 1 ---
			slot0:RecordAudio("106091039", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_106091", "106091039", "story_v_out_106091.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 251-259, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091039", "story_v_out_106091.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 260-266, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 267-288, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 289-292, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 293-293, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 294-297, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 298-302, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 303-314, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 315-319, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 320-325, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 326-339, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 340-340, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play106091040 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091040
		slot1.duration_ = 8.933
		--- END OF BLOCK #0 ---

		if ({
			zh = 8.933,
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
			slot0:Play106091041(slot0.Play106091041)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 81-85, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 86-90, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 100-104, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 105-109, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 110-118, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 134-138, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 139-144, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 145-149, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = true
			slot0.var_.characterEffect10004ui_story.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-165, warpins: 4 ---
			slot8 = 0.95
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #25 166-170, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #26 171-258, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[87].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091040].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091040", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 259-270, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091040", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 271-272, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 273-277, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 278-281, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 282-284, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 285-290, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 291-308, warpins: 1 ---
			slot0:RecordAudio("106091040", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_106091", "106091040", "story_v_out_106091.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 309-317, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091040", "story_v_out_106091.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 318-324, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-346, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 347-350, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 351-351, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 352-355, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 356-360, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 361-372, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 373-377, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-383, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 384-397, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 398-398, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091041 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091041
		slot1.duration_ = 2.9
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.9,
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
			slot0:Play106091042(slot0.Play106091042)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.4014_tpose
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

			if slot0.var_.characterEffect4014_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.1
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

			slot5 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect4014_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect4014_tpose.fillFlat = true
			slot0.var_.characterEffect4014_tpose.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-95, warpins: 4 ---
			slot4 = slot0.actors_.10004ui_story
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 96-100, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 101-105, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.var_.characterEffect10004ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 106-114, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 115-119, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #16 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #17 120-124, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #18 125-133, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #18 ---

			slot8 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 134-138, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 139-143, warpins: 4 ---
			--- END OF BLOCK #20 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 144-149, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 150-154, warpins: 1 ---
			--- END OF BLOCK #22 ---

			slot7 = if slot0.var_.characterEffect10004ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 155-159, warpins: 1 ---
			slot0.var_.characterEffect10004ui_story.fillFlat = false

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-164, warpins: 4 ---
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 165-169, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 170-175, warpins: 1 ---
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/story10004/story10004action/10004action5_2")
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 176-180, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 181-185, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 186-191, warpins: 1 ---
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 192-197, warpins: 3 ---
			slot10 = 0.15
			--- END OF BLOCK #30 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #31 198-202, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #32 203-290, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[80].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091041].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #32 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091041", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #33 291-302, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091041", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #34 303-304, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 305-309, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 310-313, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 314-316, warpins: 4 ---
			--- END OF BLOCK #37 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 317-322, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 323-340, warpins: 1 ---
			slot0:RecordAudio("106091041", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_106091", "106091041", "story_v_out_106091.awb"))
			--- END OF BLOCK #39 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #41


			--- BLOCK #40 341-349, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091041", "story_v_out_106091.awb")
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 350-356, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 357-378, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #42 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 379-382, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 383-383, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 384-387, warpins: 2 ---
			--- END OF BLOCK #45 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 388-392, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 393-404, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 405-409, warpins: 3 ---
			--- END OF BLOCK #48 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 410-415, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 416-429, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 430-430, warpins: 3 ---
			return 
			--- END OF BLOCK #51 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play106091042 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 106091042
		slot1.duration_ = 6.133
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.133,
			ja = 2.3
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
			slot0:PlayTimeline("10004ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 17-22, warpins: 3 ---
			slot3 = 0.55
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


			--- BLOCK #5 28-115, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[80].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[106091042].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #5 ---

			if manager.audio:GetVoiceLength("story_v_out_106091", "106091042", "story_v_out_106091.awb")
			 ~= 0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #6 116-127, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_106091", "106091042", "story_v_out_106091.awb")

			/1000 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #7 128-129, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot3 < slot7 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 130-134, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.duration_ < slot7 + slot2 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 135-138, warpins: 1 ---
			slot3 = slot7
			slot0.duration_ = slot7 + slot2

			--- END OF BLOCK #9 ---

			FLOW; TARGET BLOCK #10


			--- BLOCK #10 139-141, warpins: 4 ---
			--- END OF BLOCK #10 ---

			if slot5.prefab_name ~= "" then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 142-147, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.actors_[slot5.prefab_name] ~= nil then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 148-165, warpins: 1 ---
			slot0:RecordAudio("106091042", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot5.prefab_name].transform, "story_v_out_106091", "106091042", "story_v_out_106091.awb"))
			--- END OF BLOCK #12 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #14


			--- BLOCK #13 166-174, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_106091", "106091042", "story_v_out_106091.awb")
			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 175-181, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 182-203, warpins: 3 ---
			slot7 = string.split(slot5, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot5, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 204-207, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot7 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 208-208, warpins: 2 ---
			slot3 = slot3*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 209-212, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 213-217, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 218-229, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot2)/slot3

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 230-234, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 235-240, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 241-254, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 255-255, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	assets = {
		"Textures/Story/Background/C05b"
	},
	voices = {
		"story_v_out_106091.awb"
	}
}
--- END OF BLOCK #0 ---



