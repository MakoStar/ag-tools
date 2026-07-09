--- BLOCK #0 1-85, warpins: 1 ---
return {
	Play122481001 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481001
		slot1.duration_ = 6.333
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
			slot0:Play122481002(slot0.Play122481002)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.J08h == nil then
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
			slot0.bgs_.J08h.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.J08h.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.J08h:GetComponent("SpriteRenderer")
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

			if slot10 ~= "J08h" then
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
			--- END OF BLOCK #23 ---

			if slot0.actors_.1075ui_story == nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 232-272, warpins: 1 ---
			slot6 = Object.Instantiate(Asset.Load("Char/" .. slot5), slot0.stage_.transform)
			slot6.name = slot5
			slot6.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.actors_[slot5] = slot6
			slot6.GetComponentInChildren(slot6, typeof(CharacterEffect)).enabled = true

			--- END OF BLOCK #24 ---

			slot8 = if GameObjectTools.GetOrAddComponent(slot6, typeof(DynamicBoneHelper))
			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 273-276, warpins: 1 ---
			slot8.EnableDynamicBone(slot8, false)
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 277-319, warpins: 2 ---
			slot0:ShowWeapon(slot7.transform, false)

			slot0.var_[slot5 .. "Animator"] = slot7.gameObject:GetComponent(typeof(UnityEngine.Animator))
			slot0.var_[slot5 .. "Animator"].applyRootMotion = true
			slot0.var_[slot5 .. "LipSync"] = slot7.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 320-328, warpins: 2 ---
			slot6 = slot0.actors_.1075ui_story.transform
			--- END OF BLOCK #27 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 329-333, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 334-337, warpins: 1 ---
			slot0.var_.moveOldPos1075ui_story = slot6.localPosition
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 338-342, warpins: 3 ---
			slot8 = 0.001
			--- END OF BLOCK #30 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 343-347, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 348-386, warpins: 1 ---
			slot6.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1075ui_story, slot10, slot9)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 387-391, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 392-397, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 398-424, warpins: 1 ---
			slot6.localPosition = Vector3.New(0, -1.055, -6.16)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 425-432, warpins: 3 ---
			slot9 = slot0.actors_.1075ui_story
			--- END OF BLOCK #36 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #37 433-437, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 438-442, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 443-451, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot9.GetComponentInChildren(slot9, typeof(CharacterEffect))
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 452-456, warpins: 4 ---
			slot11 = 0.200000002980232
			--- END OF BLOCK #40 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #41 457-461, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 462-470, warpins: 1 ---
			slot12 = (slot0.time_ - slot10)/slot11
			--- END OF BLOCK #42 ---

			slot13 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 471-475, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 476-480, warpins: 4 ---
			--- END OF BLOCK #44 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #45 481-486, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 487-491, warpins: 1 ---
			--- END OF BLOCK #46 ---

			slot12 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 492-496, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 497-501, warpins: 4 ---
			--- END OF BLOCK #48 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 502-506, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 507-512, warpins: 1 ---
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/story1075/story1075action/1075action1_1")
			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 513-517, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 518-522, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 523-528, warpins: 1 ---
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 529-534, warpins: 3 ---
			slot15 = 1

			--- END OF BLOCK #54 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 535-539, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 540-550, warpins: 1 ---
			slot0:AudioAction("play", "music", "ui_battle", "ui_battle_stopbgm", "")

			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 551-556, warpins: 3 ---
			slot17 = 1

			--- END OF BLOCK #57 ---

			if 1.5 < slot0.time_ then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #58 557-561, warpins: 1 ---
			--- END OF BLOCK #58 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 562-572, warpins: 1 ---
			slot0:AudioAction("play", "music", "bgm_activity_2_2_story_tiantongyinqing", "bgm_activity_2_2_story_tiantongyinqing", "bgm_activity_2_2_story_tiantongyinqing.awb")
			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 573-577, warpins: 3 ---
			--- END OF BLOCK #60 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 578-583, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #61 ---

			FLOW; TARGET BLOCK #62


			--- BLOCK #62 584-589, warpins: 2 ---
			slot19 = 0.35

			--- END OF BLOCK #62 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #74
			end


			--- BLOCK #63 590-594, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if slot0.time_ <= slot18 + slot0 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #74
			end


			--- BLOCK #64 595-729, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot20 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot20.setOnUpdate(slot20, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot20.setOnComplete(slot20, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #64 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481001", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #65 730-741, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481001", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #66 742-743, warpins: 1 ---
			--- END OF BLOCK #66 ---

			if slot19 < slot24 then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #67 744-748, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.duration_ < slot24 + slot18 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 749-752, warpins: 1 ---
			slot19 = slot24
			slot0.duration_ = slot24 + slot18

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 753-755, warpins: 4 ---
			--- END OF BLOCK #69 ---

			if slot22.prefab_name ~= "" then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #70 756-761, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if slot0.actors_[slot22.prefab_name] ~= nil then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #71 762-779, warpins: 1 ---
			slot0:RecordAudio("122481001", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot22.prefab_name].transform, "story_v_out_122481", "122481001", "story_v_out_122481.awb"))
			--- END OF BLOCK #71 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #73


			--- BLOCK #72 780-788, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481001", "story_v_out_122481.awb")
			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 789-796, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #73 ---

			FLOW; TARGET BLOCK #74


			--- BLOCK #74 797-819, warpins: 3 ---
			slot18 = slot18 + 0.3
			slot23 = string.split(slot21, ".")

			--- END OF BLOCK #74 ---

			if 4 > #string.split(slot21, "\n")

			 then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 820-823, warpins: 1 ---
			--- END OF BLOCK #75 ---

			if 4 <= #slot23 then
			JUMP TO BLOCK #76
			else
			JUMP TO BLOCK #77
			end


			--- BLOCK #76 824-824, warpins: 2 ---
			slot19 = slot19*3
			--- END OF BLOCK #76 ---

			FLOW; TARGET BLOCK #77


			--- BLOCK #77 825-828, warpins: 2 ---
			--- END OF BLOCK #77 ---

			if slot18 <= slot0.time_ then
			JUMP TO BLOCK #78
			else
			JUMP TO BLOCK #80
			end


			--- BLOCK #78 829-833, warpins: 1 ---
			--- END OF BLOCK #78 ---

			if slot0.time_ < slot18 + slot19 then
			JUMP TO BLOCK #79
			else
			JUMP TO BLOCK #80
			end


			--- BLOCK #79 834-845, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot18)/slot19

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #79 ---

			FLOW; TARGET BLOCK #80


			--- BLOCK #80 846-850, warpins: 3 ---
			--- END OF BLOCK #80 ---

			if slot18 + slot19 <= slot0.time_ then
			JUMP TO BLOCK #81
			else
			JUMP TO BLOCK #83
			end


			--- BLOCK #81 851-856, warpins: 1 ---
			--- END OF BLOCK #81 ---

			if slot0.time_ < slot18 + slot19 + slot0 then
			JUMP TO BLOCK #82
			else
			JUMP TO BLOCK #83
			end


			--- BLOCK #82 857-870, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #82 ---

			FLOW; TARGET BLOCK #83


			--- BLOCK #83 871-871, warpins: 3 ---
			return 
			--- END OF BLOCK #83 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481002 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481002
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
			slot0:Play122481003(slot0.Play122481003)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.25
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[453].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_4037")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481002", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 202-213, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481002", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481002", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_122481", "122481002", "story_v_out_122481.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 252-260, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481002", "story_v_out_122481.awb")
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
		--- END OF BLOCK #0 ---



	end,
	Play122481003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481003
		slot1.duration_ = 3.166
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
			slot0:Play122481004(slot0.Play122481004)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.375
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[389].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1076")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481003].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481003", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481003", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481003", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_122481", "122481003", "story_v_out_122481.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481003", "story_v_out_122481.awb")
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
	Play122481004 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481004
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
			slot0:Play122481005(slot0.Play122481005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story.transform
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
			slot0.var_.moveOldPos1075ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1075ui_story, slot5, slot4)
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
			slot1.localPosition = Vector3.New(0, -1.055, -6.16)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 106-113, warpins: 3 ---
			slot4 = slot0.actors_.1075ui_story
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 114-118, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 119-123, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 124-132, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 133-137, warpins: 4 ---
			slot6 = 0.200000002980232
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 138-142, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 143-151, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 152-156, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 157-161, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 162-167, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 168-172, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 173-177, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 178-182, warpins: 4 ---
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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/story1075/story1075action/1075action4_1")
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 194-198, warpins: 3 ---
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 199-203, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 204-209, warpins: 1 ---
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2101cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
			slot10 = 0.075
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481004].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481004", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 310-321, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481004", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481004", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_122481", "122481004", "story_v_out_122481.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 360-368, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481004", "story_v_out_122481.awb")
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
		--- END OF BLOCK #0 ---



	end,
	Play122481005 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481005
		slot1.duration_ = 8.284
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
			slot0:Play122481006(slot0.Play122481006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.XH0602 == nil then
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
			slot0.bgs_.XH0602.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.XH0602.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.XH0602:GetComponent("SpriteRenderer")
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

			if slot10 ~= "XH0602" then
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
			slot4 = 3.5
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


			--- BLOCK #23 226-234, warpins: 3 ---
			slot5 = slot0.actors_.1075ui_story.transform
			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 235-239, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 240-243, warpins: 1 ---
			slot0.var_.moveOldPos1075ui_story = slot5.localPosition
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 244-248, warpins: 3 ---
			slot7 = 0.001
			--- END OF BLOCK #26 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 249-253, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 254-292, warpins: 1 ---
			slot5.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1075ui_story, slot9, slot8)
			slot5.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot5.position.x, manager.ui.mainCamera.transform.position - slot5.position.y, manager.ui.mainCamera.transform.position - slot5.position.z)
			slot5.localEulerAngles.z = 0
			slot5.localEulerAngles.x = 0
			slot5.localEulerAngles = slot5.localEulerAngles
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 293-297, warpins: 3 ---
			--- END OF BLOCK #29 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 298-303, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 304-330, warpins: 1 ---
			slot5.localPosition = Vector3.New(0, 100, 0)
			slot5.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot5.position.x, manager.ui.mainCamera.transform.position - slot5.position.y, manager.ui.mainCamera.transform.position - slot5.position.z)
			slot5.localEulerAngles.z = 0
			slot5.localEulerAngles.x = 0
			slot5.localEulerAngles = slot5.localEulerAngles
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 331-339, warpins: 3 ---
			slot8 = slot0.bgs_.XH0602.transform
			--- END OF BLOCK #32 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 340-344, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 345-348, warpins: 1 ---
			slot0.var_.moveOldPosXH0602 = slot8.localPosition
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 349-353, warpins: 3 ---
			slot10 = 0.001
			--- END OF BLOCK #35 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 354-358, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 359-377, warpins: 1 ---
			slot8.localPosition = Vector3.Lerp(slot0.var_.moveOldPosXH0602, Vector3.New(0, 2, 5), (slot0.time_ - slot9)/slot10)
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 378-382, warpins: 3 ---
			--- END OF BLOCK #38 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 383-388, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 389-395, warpins: 1 ---
			slot8.localPosition = Vector3.New(0, 2, 5)
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 396-404, warpins: 3 ---
			slot11 = slot0.bgs_.XH0602.transform
			--- END OF BLOCK #41 ---

			if 0.0339999999999998 < slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 405-409, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 410-413, warpins: 1 ---
			slot0.var_.moveOldPosXH0602 = slot11.localPosition
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 414-418, warpins: 3 ---
			slot13 = 5.5
			--- END OF BLOCK #44 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #45 419-423, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 424-442, warpins: 1 ---
			slot11.localPosition = Vector3.Lerp(slot0.var_.moveOldPosXH0602, Vector3.New(0, 1, 7), (slot0.time_ - slot12)/slot13)
			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 443-447, warpins: 3 ---
			--- END OF BLOCK #47 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #48 448-453, warpins: 1 ---
			--- END OF BLOCK #48 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 454-460, warpins: 1 ---
			slot11.localPosition = Vector3.New(0, 1, 7)
			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 461-465, warpins: 3 ---
			--- END OF BLOCK #50 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 466-470, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 471-474, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 475-480, warpins: 3 ---
			--- END OF BLOCK #53 ---

			if slot14 + 3.533999999999 <= slot0.time_ then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 481-486, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 487-490, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 491-495, warpins: 3 ---
			--- END OF BLOCK #56 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 496-501, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 502-507, warpins: 2 ---
			slot17 = 1.25

			--- END OF BLOCK #58 ---

			if 3.284 < slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 508-512, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 513-630, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot18 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot18.setOnUpdate(slot18, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot18.setOnComplete(slot18, System.Action(function ()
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481005].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 631-653, warpins: 3 ---
			slot16 = slot16 + 0.3
			slot21 = string.split(slot19, ".")

			--- END OF BLOCK #61 ---

			if 4 > #string.split(slot19, "\n")

			 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #62 654-657, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if 4 <= #slot21 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 658-658, warpins: 2 ---
			slot17 = slot17*3
			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 659-662, warpins: 2 ---
			--- END OF BLOCK #64 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 663-667, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 668-679, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot16)/slot17

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 680-684, warpins: 3 ---
			--- END OF BLOCK #67 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #68 685-690, warpins: 1 ---
			--- END OF BLOCK #68 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #69 691-704, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 705-705, warpins: 3 ---
			return 
			--- END OF BLOCK #70 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481006 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481006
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
			slot0:Play122481007(slot0.Play122481007)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481006].content)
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
	Play122481007 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481007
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
			slot0:Play122481008(slot0.Play122481008)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.075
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1075")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481007].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481007", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481007", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481007", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_122481", "122481007", "story_v_out_122481.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481007", "story_v_out_122481.awb")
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
	Play122481008 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481008
		slot1.duration_ = 2.066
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
			slot0:Play122481009(slot0.Play122481009)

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[389].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1076")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481008", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481008", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481008", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_122481", "122481008", "story_v_out_122481.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481008", "story_v_out_122481.awb")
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
	Play122481009 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481009
		slot1.duration_ = 1.566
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
			slot0:Play122481010(slot0.Play122481010)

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1075")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481009].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481009", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481009", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481009", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_122481", "122481009", "story_v_out_122481.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481009", "story_v_out_122481.awb")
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
	Play122481010 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481010
		slot1.duration_ = 1.533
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
			slot0:Play122481011(slot0.Play122481011)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.175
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[389].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1076")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481010", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481010", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_122481", "122481010", "story_v_out_122481.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481010", "story_v_out_122481.awb")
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
	Play122481011 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481011
		slot1.duration_ = 2.6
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
			slot0:Play122481012(slot0.Play122481012)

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[389].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1076")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481011].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481011", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481011", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481011", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_122481", "122481011", "story_v_out_122481.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481011", "story_v_out_122481.awb")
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
	Play122481012 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481012
		slot1.duration_ = 1.233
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
			slot0:Play122481013(slot0.Play122481013)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.125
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1075")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481012].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481012", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481012", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481012", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_122481", "122481012", "story_v_out_122481.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481012", "story_v_out_122481.awb")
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
	Play122481013 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481013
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
			slot0:Play122481014(slot0.Play122481014)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481013].content)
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
	Play122481014 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481014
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
			slot0:Play122481015(slot0.Play122481015)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481014].content)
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
	Play122481015 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481015
		slot1.duration_ = 7.66666666666667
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
			slot0:Play122481016(slot0.Play122481016)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.bgs_.XH0602.transform
			--- END OF BLOCK #0 ---

			if 0.666666666666667 < slot0.time_ then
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
			slot0.var_.moveOldPosXH0602 = slot1.localPosition
			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 19-23, warpins: 3 ---
			slot3 = 2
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPosXH0602, Vector3.New(0, 1, 8), (slot0.time_ - slot2)/slot3)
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


			--- BLOCK #8 59-65, warpins: 1 ---
			slot1.localPosition = Vector3.New(0, 1, 8)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 66-70, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if 0.666666666666667 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 71-75, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 76-88, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = false

			slot0:SetGaussion(false)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 89-93, warpins: 3 ---
			slot5 = 2
			--- END OF BLOCK #12 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 94-98, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 99-118, warpins: 1 ---
			Color.New(0, 0, 0).a = Mathf.Lerp(0, 1, (slot0.time_ - slot4)/slot5)
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 119-123, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 124-129, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 130-140, warpins: 1 ---
			Color.New(0, 0, 0).a = 1
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 141-145, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if 2.66666666666667 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 146-150, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 151-163, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = false

			slot0:SetGaussion(false)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 164-168, warpins: 3 ---
			slot7 = 2
			--- END OF BLOCK #21 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 169-173, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 174-193, warpins: 1 ---
			Color.New(0, 0, 0).a = Mathf.Lerp(1, 0, (slot0.time_ - slot6)/slot7)
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 194-198, warpins: 3 ---
			--- END OF BLOCK #24 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 199-204, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 205-219, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(0, 0, 0).a = 0
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 220-225, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if slot0.bgs_.STblack == nil then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 226-257, warpins: 1 ---
			slot9 = Object.Instantiate(slot0.paintGo_)
			slot9.GetComponent(slot9, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot8)
			slot9.name = slot8
			slot9.transform.parent = slot0.stage_.transform
			slot9.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot8] = slot9
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 258-262, warpins: 2 ---
			--- END OF BLOCK #29 ---

			if 2.66666666666667 < slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #30 263-267, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #31 268-303, warpins: 1 ---
			slot0.bgs_.STblack.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.STblack.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #31 ---

			slot13 = if slot0.bgs_.STblack:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #32 304-306, warpins: 1 ---
			--- END OF BLOCK #32 ---

			slot14 = if slot13.sprite then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #33 307-337, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if (slot12.transform.localPosition - slot10.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot13.sprite.bounds.size.y < (slot12.transform.localPosition - slot10.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot13.sprite.bounds.size.x then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 338-339, warpins: 1 ---
			--- END OF BLOCK #34 ---

			slot23 = if not slot21 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 340-340, warpins: 2 ---
			slot23 = slot22
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 341-348, warpins: 2 ---
			slot12.transform.localScale = Vector3.New(slot23, slot23, 0)

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 349-353, warpins: 3 ---
			--- END OF BLOCK #37 ---

			for slot17, slot18 in pairs(slot0.bgs_)


			LOOP BLOCK #38
			GO OUT TO BLOCK #41


			--- BLOCK #38 354-355, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot17 ~= "STblack" then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 356-363, warpins: 1 ---
			slot18.transform.localPosition = Vector3.New(0, 100, 0)

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 364-365, warpins: 3 ---
			--- END OF BLOCK #40 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #37


			--- BLOCK #41 366-370, warpins: 3 ---
			--- END OF BLOCK #41 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 371-376, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 377-382, warpins: 2 ---
			slot11 = 0.975

			--- END OF BLOCK #43 ---

			if 2.66666666666667 < slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 383-387, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 388-505, warpins: 1 ---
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481015].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 506-528, warpins: 3 ---
			slot10 = slot10 + 0.3
			slot15 = string.split(slot13, ".")

			--- END OF BLOCK #46 ---

			if 4 > #string.split(slot13, "\n")

			 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 529-532, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if 4 <= #slot15 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 533-533, warpins: 2 ---
			slot11 = slot11*3
			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 534-537, warpins: 2 ---
			--- END OF BLOCK #49 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 538-542, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 543-554, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot10)/slot11

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 555-559, warpins: 3 ---
			--- END OF BLOCK #52 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 560-565, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 566-579, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 580-580, warpins: 3 ---
			return 
			--- END OF BLOCK #55 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481016 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481016
		slot1.duration_ = 4.466666666666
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
			slot0:Play122481017(slot0.Play122481017)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.ST42a == nil then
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
			slot0.bgs_.ST42a.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.ST42a.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.ST42a:GetComponent("SpriteRenderer")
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

			if slot10 ~= "ST42a" then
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


			--- BLOCK #23 226-234, warpins: 3 ---
			slot5 = slot0.actors_.1075ui_story.transform
			--- END OF BLOCK #23 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 235-239, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 240-243, warpins: 1 ---
			slot0.var_.moveOldPos1075ui_story = slot5.localPosition
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 244-248, warpins: 3 ---
			slot7 = 0.001
			--- END OF BLOCK #26 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 249-253, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 254-292, warpins: 1 ---
			slot5.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1075ui_story, slot9, slot8)
			slot5.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot5.position.x, manager.ui.mainCamera.transform.position - slot5.position.y, manager.ui.mainCamera.transform.position - slot5.position.z)
			slot5.localEulerAngles.z = 0
			slot5.localEulerAngles.x = 0
			slot5.localEulerAngles = slot5.localEulerAngles
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 293-297, warpins: 3 ---
			--- END OF BLOCK #29 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 298-303, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 304-330, warpins: 1 ---
			slot5.localPosition = Vector3.New(0, -1.055, -6.16)
			slot5.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot5.position.x, manager.ui.mainCamera.transform.position - slot5.position.y, manager.ui.mainCamera.transform.position - slot5.position.z)
			slot5.localEulerAngles.z = 0
			slot5.localEulerAngles.x = 0
			slot5.localEulerAngles = slot5.localEulerAngles
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 331-338, warpins: 3 ---
			slot8 = slot0.actors_.1075ui_story
			--- END OF BLOCK #32 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #33 339-343, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 344-348, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 349-357, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot8.GetComponentInChildren(slot8, typeof(CharacterEffect))
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 358-362, warpins: 4 ---
			slot10 = 0.200000002980232
			--- END OF BLOCK #36 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #37 363-367, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 368-376, warpins: 1 ---
			slot11 = (slot0.time_ - slot9)/slot10
			--- END OF BLOCK #38 ---

			slot12 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 377-381, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 382-386, warpins: 4 ---
			--- END OF BLOCK #40 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #41 387-392, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 393-397, warpins: 1 ---
			--- END OF BLOCK #42 ---

			slot11 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 398-402, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false

			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 403-407, warpins: 4 ---
			--- END OF BLOCK #44 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #45 408-412, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 413-418, warpins: 1 ---
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/story1075/story1075action/1075action1_1")
			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 419-423, warpins: 3 ---
			--- END OF BLOCK #47 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #48 424-428, warpins: 1 ---
			--- END OF BLOCK #48 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 429-434, warpins: 1 ---
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2101cva")
			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 435-439, warpins: 3 ---
			--- END OF BLOCK #50 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 440-445, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 446-451, warpins: 2 ---
			slot14 = 0.225

			--- END OF BLOCK #52 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #53 452-456, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #54 457-591, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot15 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot15.setOnUpdate(slot15, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot15.setOnComplete(slot15, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481016].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #54 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481016", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #55 592-603, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481016", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #56 604-605, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot14 < slot19 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #57 606-610, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if slot0.duration_ < slot19 + slot13 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 611-614, warpins: 1 ---
			slot14 = slot19
			slot0.duration_ = slot19 + slot13

			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 615-617, warpins: 4 ---
			--- END OF BLOCK #59 ---

			if slot17.prefab_name ~= "" then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #60 618-623, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if slot0.actors_[slot17.prefab_name] ~= nil then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 624-641, warpins: 1 ---
			slot0:RecordAudio("122481016", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot17.prefab_name].transform, "story_v_out_122481", "122481016", "story_v_out_122481.awb"))
			--- END OF BLOCK #61 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #63


			--- BLOCK #62 642-650, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481016", "story_v_out_122481.awb")
			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 651-658, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 659-681, warpins: 3 ---
			slot13 = slot13 + 0.3
			slot18 = string.split(slot16, ".")

			--- END OF BLOCK #64 ---

			if 4 > #string.split(slot16, "\n")

			 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 682-685, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if 4 <= #slot18 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 686-686, warpins: 2 ---
			slot14 = slot14*3
			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 687-690, warpins: 2 ---
			--- END OF BLOCK #67 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #68 691-695, warpins: 1 ---
			--- END OF BLOCK #68 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #69 696-707, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot13)/slot14

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 708-712, warpins: 3 ---
			--- END OF BLOCK #70 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 713-718, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 719-732, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 733-733, warpins: 3 ---
			return 
			--- END OF BLOCK #73 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481017 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481017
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
			slot0:Play122481018(slot0.Play122481018)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.35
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[384].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1071")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481017].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481017", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 202-213, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481017", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481017", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_122481", "122481017", "story_v_out_122481.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 252-260, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481017", "story_v_out_122481.awb")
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
		--- END OF BLOCK #0 ---



	end,
	Play122481018 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481018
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
			slot0:Play122481019(slot0.Play122481019)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story.transform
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
			slot0.var_.moveOldPos1075ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1075ui_story, slot5, slot4)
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
			slot5 = 1.025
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481018].content)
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
	Play122481019 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481019
		slot1.duration_ = 4.966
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
			slot0:Play122481020(slot0.Play122481020)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story.transform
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
			slot0.var_.moveOldPos1075ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1075ui_story, slot5, slot4)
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
			slot1.localPosition = Vector3.New(-0.7, -1.055, -6.16)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 106-113, warpins: 3 ---
			slot4 = slot0.actors_.1075ui_story
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 114-118, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 119-123, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 124-132, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 133-137, warpins: 4 ---
			slot6 = 0.200000002980232
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 138-142, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 143-151, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 152-156, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 157-161, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 162-167, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 168-172, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 173-177, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 178-182, warpins: 4 ---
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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/story1075/story1075action/1075action1_1")
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 194-198, warpins: 3 ---
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 199-203, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 204-209, warpins: 1 ---
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0102cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if slot0.actors_.1071ui_story == nil then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #28 216-246, warpins: 1 ---
			slot10 = Object.Instantiate(Asset.Load("Char/" .. slot9), slot0.stage_.transform)
			slot10.name = slot9
			slot10.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.actors_[slot9] = slot10

			--- END OF BLOCK #28 ---

			slot11 = if slot10.transform:Find("Directional Light")
			 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 247-250, warpins: 1 ---
			SetActive(slot11.gameObject, false)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 251-267, warpins: 2 ---
			slot10.GetComponentInChildren(slot10, typeof(CharacterEffect)).enabled = true

			--- END OF BLOCK #30 ---

			slot13 = if GameObjectTools.GetOrAddComponent(slot10, typeof(DynamicBoneHelper))
			 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 268-271, warpins: 1 ---
			slot13.EnableDynamicBone(slot13, false)
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 272-314, warpins: 2 ---
			slot0:ShowWeapon(slot12.transform, false)

			slot0.var_[slot9 .. "Animator"] = slot12.gameObject:GetComponent(typeof(UnityEngine.Animator))
			slot0.var_[slot9 .. "Animator"].applyRootMotion = true
			slot0.var_[slot9 .. "LipSync"] = slot12.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 315-323, warpins: 2 ---
			slot10 = slot0.actors_.1071ui_story.transform
			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 324-328, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 329-332, warpins: 1 ---
			slot0.var_.moveOldPos1071ui_story = slot10.localPosition
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 333-337, warpins: 3 ---
			slot12 = 0.001
			--- END OF BLOCK #36 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 338-342, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 343-381, warpins: 1 ---
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1071ui_story, slot14, slot13)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 382-386, warpins: 3 ---
			--- END OF BLOCK #39 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 387-392, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 393-419, warpins: 1 ---
			slot10.localPosition = Vector3.New(0.7, -1.05, -6.2)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 420-427, warpins: 3 ---
			slot13 = slot0.actors_.1071ui_story
			--- END OF BLOCK #42 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #43 428-432, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 433-437, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 438-446, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot13.GetComponentInChildren(slot13, typeof(CharacterEffect))
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 447-451, warpins: 4 ---
			slot15 = 0.200000002980232
			--- END OF BLOCK #46 ---

			if slot14 <= slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #47 452-456, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ < slot14 + slot15 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #48 457-465, warpins: 1 ---
			slot16 = (slot0.time_ - slot14)/slot15
			--- END OF BLOCK #48 ---

			slot17 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 466-480, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot16)
			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 481-485, warpins: 4 ---
			--- END OF BLOCK #50 ---

			if slot14 + slot15 <= slot0.time_ then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #51 486-491, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 492-496, warpins: 1 ---
			--- END OF BLOCK #52 ---

			slot16 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 497-506, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = 0.5

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 507-511, warpins: 4 ---
			--- END OF BLOCK #54 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 512-516, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 517-522, warpins: 1 ---
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/story1071/story1071action/1071action8_2")
			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 523-527, warpins: 3 ---
			--- END OF BLOCK #57 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #58 528-532, warpins: 1 ---
			--- END OF BLOCK #58 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 533-538, warpins: 1 ---
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 539-544, warpins: 3 ---
			slot19 = 0.5
			--- END OF BLOCK #60 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #61 545-549, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if slot0.time_ <= slot18 + slot0 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #62 550-638, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481019].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #62 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481019", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #71
			end


			--- BLOCK #63 639-650, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481019", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #64 651-652, warpins: 1 ---
			--- END OF BLOCK #64 ---

			if slot19 < slot23 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 653-657, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.duration_ < slot23 + slot18 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 658-661, warpins: 1 ---
			slot19 = slot23
			slot0.duration_ = slot23 + slot18

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 662-664, warpins: 4 ---
			--- END OF BLOCK #67 ---

			if slot21.prefab_name ~= "" then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #68 665-670, warpins: 1 ---
			--- END OF BLOCK #68 ---

			if slot0.actors_[slot21.prefab_name] ~= nil then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #69 671-688, warpins: 1 ---
			slot0:RecordAudio("122481019", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot21.prefab_name].transform, "story_v_out_122481", "122481019", "story_v_out_122481.awb"))
			--- END OF BLOCK #69 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #71


			--- BLOCK #70 689-697, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481019", "story_v_out_122481.awb")
			--- END OF BLOCK #70 ---

			FLOW; TARGET BLOCK #71


			--- BLOCK #71 698-704, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #71 ---

			FLOW; TARGET BLOCK #72


			--- BLOCK #72 705-726, warpins: 3 ---
			slot23 = string.split(slot21, ".")

			--- END OF BLOCK #72 ---

			if 4 > #string.split(slot21, "\n")

			 then
			JUMP TO BLOCK #73
			else
			JUMP TO BLOCK #74
			end


			--- BLOCK #73 727-730, warpins: 1 ---
			--- END OF BLOCK #73 ---

			if 4 <= #slot23 then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #75
			end


			--- BLOCK #74 731-731, warpins: 2 ---
			slot19 = slot19*3
			--- END OF BLOCK #74 ---

			FLOW; TARGET BLOCK #75


			--- BLOCK #75 732-735, warpins: 2 ---
			--- END OF BLOCK #75 ---

			if slot18 <= slot0.time_ then
			JUMP TO BLOCK #76
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #76 736-740, warpins: 1 ---
			--- END OF BLOCK #76 ---

			if slot0.time_ < slot18 + slot19 then
			JUMP TO BLOCK #77
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #77 741-752, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot18)/slot19

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #77 ---

			FLOW; TARGET BLOCK #78


			--- BLOCK #78 753-757, warpins: 3 ---
			--- END OF BLOCK #78 ---

			if slot18 + slot19 <= slot0.time_ then
			JUMP TO BLOCK #79
			else
			JUMP TO BLOCK #81
			end


			--- BLOCK #79 758-763, warpins: 1 ---
			--- END OF BLOCK #79 ---

			if slot0.time_ < slot18 + slot19 + slot0 then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #81
			end


			--- BLOCK #80 764-777, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #80 ---

			FLOW; TARGET BLOCK #81


			--- BLOCK #81 778-778, warpins: 3 ---
			return 
			--- END OF BLOCK #81 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481020 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481020
		slot1.duration_ = 6.133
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
			slot0:Play122481021(slot0.Play122481021)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1071ui_story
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

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 100-104, warpins: 4 ---
			slot6 = 0.200000002980232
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

			slot8 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = 0.5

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 176-181, warpins: 3 ---
			slot9 = 0.375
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


			--- BLOCK #29 187-275, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[384].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481020].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481020", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 276-287, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481020", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 288-289, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 290-294, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 295-298, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 299-301, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 302-307, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 308-325, warpins: 1 ---
			slot0:RecordAudio("122481020", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_122481", "122481020", "story_v_out_122481.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 326-334, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481020", "story_v_out_122481.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 335-341, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 342-363, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 364-367, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 368-368, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 369-372, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 373-377, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 378-389, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 390-394, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 395-400, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 401-414, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 415-415, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481021 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481021
		slot1.duration_ = 5.333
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
			slot0:Play122481022(slot0.Play122481022)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false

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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/story1075/story1075action/1075action4_1")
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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2101cva")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-112, warpins: 3 ---
			slot6 = slot0.actors_.1071ui_story
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 113-117, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 118-122, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 123-131, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot6.GetComponentInChildren(slot6, typeof(CharacterEffect))
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 132-136, warpins: 4 ---
			slot8 = 0.200000002980232
			--- END OF BLOCK #22 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 137-141, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 142-150, warpins: 1 ---
			slot9 = (slot0.time_ - slot7)/slot8
			--- END OF BLOCK #24 ---

			slot10 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 151-165, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot9)
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 166-170, warpins: 4 ---
			--- END OF BLOCK #26 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 171-176, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 177-181, warpins: 1 ---
			--- END OF BLOCK #28 ---

			slot9 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 182-191, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = 0.5

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 192-196, warpins: 4 ---
			--- END OF BLOCK #30 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 197-201, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 202-207, warpins: 1 ---
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 208-213, warpins: 3 ---
			slot11 = 0.6
			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #34 214-218, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #35 219-307, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481021].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #35 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481021", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #36 308-319, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481021", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #37 320-321, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot11 < slot15 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 322-326, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.duration_ < slot15 + slot10 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 327-330, warpins: 1 ---
			slot11 = slot15
			slot0.duration_ = slot15 + slot10

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 331-333, warpins: 4 ---
			--- END OF BLOCK #40 ---

			if slot13.prefab_name ~= "" then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 334-339, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.actors_[slot13.prefab_name] ~= nil then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 340-357, warpins: 1 ---
			slot0:RecordAudio("122481021", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot13.prefab_name].transform, "story_v_out_122481", "122481021", "story_v_out_122481.awb"))
			--- END OF BLOCK #42 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #44


			--- BLOCK #43 358-366, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481021", "story_v_out_122481.awb")
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 367-373, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 374-395, warpins: 3 ---
			slot15 = string.split(slot13, ".")

			--- END OF BLOCK #45 ---

			if 4 > #string.split(slot13, "\n")

			 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 396-399, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if 4 <= #slot15 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 400-400, warpins: 2 ---
			slot11 = slot11*3
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 401-404, warpins: 2 ---
			--- END OF BLOCK #48 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 405-409, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 410-421, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot10)/slot11

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 422-426, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 427-432, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 433-446, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 447-447, warpins: 3 ---
			return 
			--- END OF BLOCK #54 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481022 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481022
		slot1.duration_ = 10.033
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
			slot0:Play122481023(slot0.Play122481023)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1071ui_story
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

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 100-104, warpins: 4 ---
			slot6 = 0.200000002980232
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

			slot8 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = 0.5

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 176-181, warpins: 3 ---
			slot9 = 0.775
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


			--- BLOCK #29 187-275, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[384].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481022].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481022", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 276-287, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481022", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 288-289, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 290-294, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 295-298, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 299-301, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 302-307, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 308-325, warpins: 1 ---
			slot0:RecordAudio("122481022", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_122481", "122481022", "story_v_out_122481.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 326-334, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481022", "story_v_out_122481.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 335-341, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 342-363, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 364-367, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 368-368, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 369-372, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 373-377, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 378-389, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 390-394, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 395-400, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 401-414, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 415-415, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481023 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481023
		slot1.duration_ = 8.6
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
			slot0:Play122481024(slot0.Play122481024)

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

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


			--- BLOCK #5 28-116, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[384].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481023].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #5 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481023", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #6 117-128, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481023", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481023", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot5.prefab_name].transform, "story_v_out_122481", "122481023", "story_v_out_122481.awb"))
			--- END OF BLOCK #12 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #14


			--- BLOCK #13 167-175, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481023", "story_v_out_122481.awb")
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
		--- END OF BLOCK #0 ---



	end,
	Play122481024 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481024
		slot1.duration_ = 8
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
			slot0:Play122481025(slot0.Play122481025)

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 17-22, warpins: 3 ---
			slot3 = 0.575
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[384].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481024].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #5 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481024", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #6 117-128, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481024", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481024", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot5.prefab_name].transform, "story_v_out_122481", "122481024", "story_v_out_122481.awb"))
			--- END OF BLOCK #12 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #14


			--- BLOCK #13 167-175, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481024", "story_v_out_122481.awb")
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
		--- END OF BLOCK #0 ---



	end,
	Play122481025 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481025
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
			slot0:Play122481026(slot0.Play122481026)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false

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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/story1075/story1075action/1075action4_2")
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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0102cva")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-112, warpins: 3 ---
			slot6 = slot0.actors_.1071ui_story
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 113-117, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 118-122, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 123-131, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot6.GetComponentInChildren(slot6, typeof(CharacterEffect))
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 132-136, warpins: 4 ---
			slot8 = 0.200000002980232
			--- END OF BLOCK #22 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 137-141, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 142-150, warpins: 1 ---
			slot9 = (slot0.time_ - slot7)/slot8
			--- END OF BLOCK #24 ---

			slot10 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 151-165, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot9)
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 166-170, warpins: 4 ---
			--- END OF BLOCK #26 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 171-176, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 177-181, warpins: 1 ---
			--- END OF BLOCK #28 ---

			slot9 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 182-191, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = 0.5

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 192-196, warpins: 4 ---
			--- END OF BLOCK #30 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 197-201, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 202-207, warpins: 1 ---
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 208-213, warpins: 3 ---
			slot11 = 0.1
			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #34 214-218, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #35 219-307, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481025].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #35 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481025", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #36 308-319, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481025", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #37 320-321, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot11 < slot15 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 322-326, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.duration_ < slot15 + slot10 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 327-330, warpins: 1 ---
			slot11 = slot15
			slot0.duration_ = slot15 + slot10

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 331-333, warpins: 4 ---
			--- END OF BLOCK #40 ---

			if slot13.prefab_name ~= "" then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 334-339, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.actors_[slot13.prefab_name] ~= nil then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 340-357, warpins: 1 ---
			slot0:RecordAudio("122481025", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot13.prefab_name].transform, "story_v_out_122481", "122481025", "story_v_out_122481.awb"))
			--- END OF BLOCK #42 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #44


			--- BLOCK #43 358-366, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481025", "story_v_out_122481.awb")
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 367-373, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 374-395, warpins: 3 ---
			slot15 = string.split(slot13, ".")

			--- END OF BLOCK #45 ---

			if 4 > #string.split(slot13, "\n")

			 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 396-399, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if 4 <= #slot15 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 400-400, warpins: 2 ---
			slot11 = slot11*3
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 401-404, warpins: 2 ---
			--- END OF BLOCK #48 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 405-409, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 410-421, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot10)/slot11

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 422-426, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 427-432, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 433-446, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 447-447, warpins: 3 ---
			return 
			--- END OF BLOCK #54 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481026 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481026
		slot1.duration_ = 4.8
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
			slot0:Play122481027(slot0.Play122481027)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = 0.5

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 104-109, warpins: 3 ---
			slot6 = 0.425
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #16 110-114, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #17 115-217, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[406].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_sifang")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481026].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481026", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 218-229, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481026", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 230-231, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot6 < slot10 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 232-236, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot10 + slot5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 237-240, warpins: 1 ---
			slot6 = slot10
			slot0.duration_ = slot10 + slot5

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 241-243, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot8.prefab_name ~= "" then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 244-249, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.actors_[slot8.prefab_name] ~= nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 250-267, warpins: 1 ---
			slot0:RecordAudio("122481026", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_122481", "122481026", "story_v_out_122481.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 268-276, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481026", "story_v_out_122481.awb")
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 277-283, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 284-305, warpins: 3 ---
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 306-309, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 310-310, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 311-314, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 315-319, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 320-331, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 332-336, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 337-342, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 343-356, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 357-357, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481027 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481027
		slot1.duration_ = 4.166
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
			slot0:Play122481028(slot0.Play122481028)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false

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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/story1075/story1075action/1075action1_1")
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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3201cva")
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-109, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 110-114, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 115-120, warpins: 1 ---
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 121-126, warpins: 3 ---
			slot8 = 0.425
			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #22 127-131, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #23 132-220, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481027].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #23 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481027", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #24 221-232, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481027", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 233-234, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 235-239, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 240-243, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 244-246, warpins: 4 ---
			--- END OF BLOCK #28 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 247-252, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 253-270, warpins: 1 ---
			slot0:RecordAudio("122481027", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_122481", "122481027", "story_v_out_122481.awb"))
			--- END OF BLOCK #30 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #32


			--- BLOCK #31 271-279, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481027", "story_v_out_122481.awb")
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 280-286, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 287-308, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #33 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 309-312, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 313-313, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 314-317, warpins: 2 ---
			--- END OF BLOCK #36 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 318-322, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 323-334, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 335-339, warpins: 3 ---
			--- END OF BLOCK #39 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 340-345, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 346-359, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 360-360, warpins: 3 ---
			return 
			--- END OF BLOCK #42 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481028 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481028
		slot1.duration_ = 6.833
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
			slot0:Play122481029(slot0.Play122481029)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = 0.5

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 104-109, warpins: 3 ---
			slot6 = 0.925
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #16 110-114, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #17 115-217, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[406].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_sifang")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481028].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481028", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 218-229, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481028", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 230-231, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot6 < slot10 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 232-236, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot10 + slot5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 237-240, warpins: 1 ---
			slot6 = slot10
			slot0.duration_ = slot10 + slot5

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 241-243, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot8.prefab_name ~= "" then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 244-249, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.actors_[slot8.prefab_name] ~= nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 250-267, warpins: 1 ---
			slot0:RecordAudio("122481028", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_122481", "122481028", "story_v_out_122481.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 268-276, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481028", "story_v_out_122481.awb")
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 277-283, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 284-305, warpins: 3 ---
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 306-309, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 310-310, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 311-314, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 315-319, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 320-331, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 332-336, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 337-342, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 343-356, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 357-357, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481029 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481029
		slot1.duration_ = 6.4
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
			slot0:Play122481030(slot0.Play122481030)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1071ui_story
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

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = false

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-94, warpins: 3 ---
			slot6 = 0.675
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[384].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481029].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481029", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 189-200, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481029", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481029", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_122481", "122481029", "story_v_out_122481.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 239-247, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481029", "story_v_out_122481.awb")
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
		--- END OF BLOCK #0 ---



	end,
	Play122481030 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481030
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
			slot0:Play122481031(slot0.Play122481031)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1071ui_story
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

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = 0.5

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3101cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 104-109, warpins: 3 ---
			slot6 = 0.175
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #16 110-114, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #17 115-217, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[406].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_sifang")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481030].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481030", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 218-229, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481030", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 230-231, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot6 < slot10 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 232-236, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot10 + slot5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 237-240, warpins: 1 ---
			slot6 = slot10
			slot0.duration_ = slot10 + slot5

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 241-243, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot8.prefab_name ~= "" then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 244-249, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.actors_[slot8.prefab_name] ~= nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 250-267, warpins: 1 ---
			slot0:RecordAudio("122481030", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_122481", "122481030", "story_v_out_122481.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 268-276, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481030", "story_v_out_122481.awb")
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 277-283, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 284-305, warpins: 3 ---
			slot10 = string.split(slot8, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot8, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 306-309, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot10 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 310-310, warpins: 2 ---
			slot6 = slot6*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 311-314, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 315-319, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 320-331, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot5)/slot6

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 332-336, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 337-342, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 343-356, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 357-357, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481031 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481031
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
			slot0:Play122481032(slot0.Play122481032)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1071ui_story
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

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = false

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0102cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-94, warpins: 3 ---
			slot6 = 0.075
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[384].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481031].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481031", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 189-200, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481031", "story_v_out_122481.awb")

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
			slot0:RecordAudio("122481031", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot8.prefab_name].transform, "story_v_out_122481", "122481031", "story_v_out_122481.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 239-247, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481031", "story_v_out_122481.awb")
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
		--- END OF BLOCK #0 ---



	end,
	Play122481032 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481032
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
			slot0:Play122481033(slot0.Play122481033)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1071ui_story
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

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = 0.5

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0101cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 104-109, warpins: 3 ---
			slot6 = 1.175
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481032].content)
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
	Play122481033 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481033
		slot1.duration_ = 10.633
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
			slot0:Play122481034(slot0.Play122481034)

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0101cva")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 17-22, warpins: 3 ---
			slot3 = 1.4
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


			--- BLOCK #5 28-130, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[406].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_sifang")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481033].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #5 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481033", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #6 131-142, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481033", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #7 143-144, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot3 < slot7 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 145-149, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.duration_ < slot7 + slot2 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 150-153, warpins: 1 ---
			slot3 = slot7
			slot0.duration_ = slot7 + slot2

			--- END OF BLOCK #9 ---

			FLOW; TARGET BLOCK #10


			--- BLOCK #10 154-156, warpins: 4 ---
			--- END OF BLOCK #10 ---

			if slot5.prefab_name ~= "" then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 157-162, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.actors_[slot5.prefab_name] ~= nil then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 163-180, warpins: 1 ---
			slot0:RecordAudio("122481033", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot5.prefab_name].transform, "story_v_out_122481", "122481033", "story_v_out_122481.awb"))
			--- END OF BLOCK #12 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #14


			--- BLOCK #13 181-189, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481033", "story_v_out_122481.awb")
			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 190-196, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 197-218, warpins: 3 ---
			slot7 = string.split(slot5, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot5, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 219-222, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot7 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 223-223, warpins: 2 ---
			slot3 = slot3*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 224-227, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 228-232, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 233-244, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot2)/slot3

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 245-249, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 250-255, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 256-269, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 270-270, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481034 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481034
		slot1.duration_ = 6.3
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
			slot0:Play122481035(slot0.Play122481035)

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0101cva")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 17-22, warpins: 3 ---
			slot3 = 0.8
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


			--- BLOCK #5 28-130, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[406].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_sifang")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481034].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #5 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481034", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #6 131-142, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481034", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #7 143-144, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot3 < slot7 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 145-149, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.duration_ < slot7 + slot2 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 150-153, warpins: 1 ---
			slot3 = slot7
			slot0.duration_ = slot7 + slot2

			--- END OF BLOCK #9 ---

			FLOW; TARGET BLOCK #10


			--- BLOCK #10 154-156, warpins: 4 ---
			--- END OF BLOCK #10 ---

			if slot5.prefab_name ~= "" then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 157-162, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.actors_[slot5.prefab_name] ~= nil then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 163-180, warpins: 1 ---
			slot0:RecordAudio("122481034", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot5.prefab_name].transform, "story_v_out_122481", "122481034", "story_v_out_122481.awb"))
			--- END OF BLOCK #12 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #14


			--- BLOCK #13 181-189, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481034", "story_v_out_122481.awb")
			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 190-196, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 197-218, warpins: 3 ---
			slot7 = string.split(slot5, ".")

			--- END OF BLOCK #15 ---

			if 4 > #string.split(slot5, "\n")

			 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 219-222, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if 4 <= #slot7 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 223-223, warpins: 2 ---
			slot3 = slot3*3
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 224-227, warpins: 2 ---
			--- END OF BLOCK #18 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 228-232, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 233-244, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot2)/slot3

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 245-249, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 250-255, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 256-269, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 270-270, warpins: 3 ---
			return 
			--- END OF BLOCK #24 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481035 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481035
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
			slot0:Play122481036(slot0.Play122481036)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false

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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/story1075/story1075action/1075action5_1")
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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0102cva")
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-109, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 110-114, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 115-120, warpins: 1 ---
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0101cva")

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 121-126, warpins: 3 ---
			slot8 = 0.45
			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #22 127-131, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #23 132-220, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481035].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #23 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481035", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #24 221-232, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481035", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 233-234, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 235-239, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 240-243, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 244-246, warpins: 4 ---
			--- END OF BLOCK #28 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 247-252, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 253-270, warpins: 1 ---
			slot0:RecordAudio("122481035", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_122481", "122481035", "story_v_out_122481.awb"))
			--- END OF BLOCK #30 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #32


			--- BLOCK #31 271-279, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481035", "story_v_out_122481.awb")
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 280-286, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 287-308, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #33 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 309-312, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 313-313, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 314-317, warpins: 2 ---
			--- END OF BLOCK #36 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 318-322, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 323-334, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 335-339, warpins: 3 ---
			--- END OF BLOCK #39 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 340-345, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 346-359, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 360-360, warpins: 3 ---
			return 
			--- END OF BLOCK #42 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481036 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481036
		slot1.duration_ = 7.7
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
			slot0:Play122481037(slot0.Play122481037)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1071ui_story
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

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = false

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface1101cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-96, warpins: 3 ---
			slot5 = slot0.actors_.1075ui_story
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 97-101, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 102-106, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 107-115, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot5.GetComponentInChildren(slot5, typeof(CharacterEffect))
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 116-120, warpins: 4 ---
			slot7 = 0.200000002980232
			--- END OF BLOCK #19 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 121-125, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 126-134, warpins: 1 ---
			slot8 = (slot0.time_ - slot6)/slot7
			--- END OF BLOCK #21 ---

			slot9 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 135-149, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot8)
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 150-154, warpins: 4 ---
			--- END OF BLOCK #23 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 155-160, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 161-165, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot8 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 166-175, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = true
			slot0.var_.characterEffect1075ui_story.fillRatio = 0.5
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 176-181, warpins: 4 ---
			slot9 = 0.825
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


			--- BLOCK #29 187-275, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[384].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481036].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481036", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 276-287, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481036", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 288-289, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 290-294, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 295-298, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 299-301, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 302-307, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 308-325, warpins: 1 ---
			slot0:RecordAudio("122481036", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_122481", "122481036", "story_v_out_122481.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 326-334, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481036", "story_v_out_122481.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 335-341, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 342-363, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 364-367, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 368-368, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 369-372, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 373-377, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 378-389, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 390-394, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 395-400, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 401-414, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 415-415, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481037 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481037
		slot1.duration_ = 4.7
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
			slot0:Play122481038(slot0.Play122481038)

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
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0102cva")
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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/story1075/story1075action/1075action5_2")
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 33-37, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 38-42, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 43-48, warpins: 1 ---
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0101cva")

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 49-54, warpins: 3 ---
			slot5 = 0.5
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #10 55-59, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #11 60-148, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[384].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481037].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #11 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481037", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #12 149-160, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481037", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 161-162, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 163-167, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 168-171, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 172-174, warpins: 4 ---
			--- END OF BLOCK #16 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 175-180, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 181-198, warpins: 1 ---
			slot0:RecordAudio("122481037", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_122481", "122481037", "story_v_out_122481.awb"))
			--- END OF BLOCK #18 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #20


			--- BLOCK #19 199-207, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481037", "story_v_out_122481.awb")
			--- END OF BLOCK #19 ---

			FLOW; TARGET BLOCK #20


			--- BLOCK #20 208-214, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 215-236, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #21 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 237-240, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 241-241, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 242-245, warpins: 2 ---
			--- END OF BLOCK #24 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 246-250, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 251-262, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 263-267, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 268-273, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 274-287, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 288-288, warpins: 3 ---
			return 
			--- END OF BLOCK #30 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481038 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481038
		slot1.duration_ = 7.4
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
			slot0:Play122481039(slot0.Play122481039)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1075ui_story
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

			if slot0.var_.characterEffect1075ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-32, warpins: 4 ---
			slot3 = 0.200000002980232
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

			slot5 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1075ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1075ui_story.fillFlat = false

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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/story1075/story1075action/1075action1_1")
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
			slot0:PlayTimeline("1075ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0102cva")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-112, warpins: 3 ---
			slot6 = slot0.actors_.1071ui_story
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 113-117, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 118-122, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.var_.characterEffect1071ui_story == nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 123-131, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story = slot6.GetComponentInChildren(slot6, typeof(CharacterEffect))
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 132-136, warpins: 4 ---
			slot8 = 0.200000002980232
			--- END OF BLOCK #22 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 137-141, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 142-150, warpins: 1 ---
			slot9 = (slot0.time_ - slot7)/slot8
			--- END OF BLOCK #24 ---

			slot10 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 151-165, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot9)
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 166-170, warpins: 4 ---
			--- END OF BLOCK #26 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 171-176, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 177-181, warpins: 1 ---
			--- END OF BLOCK #28 ---

			slot9 = if slot0.var_.characterEffect1071ui_story then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 182-191, warpins: 1 ---
			slot0.var_.characterEffect1071ui_story.fillFlat = true
			slot0.var_.characterEffect1071ui_story.fillRatio = 0.5

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 192-196, warpins: 4 ---
			--- END OF BLOCK #30 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 197-201, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 202-207, warpins: 1 ---
			slot0:PlayTimeline("1071ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0101cva")

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 208-213, warpins: 3 ---
			slot11 = 0.85
			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #34 214-218, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #35 219-307, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[381].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481038].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #35 ---

			if manager.audio:GetVoiceLength("story_v_out_122481", "122481038", "story_v_out_122481.awb")
			 ~= 0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #36 308-319, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_122481", "122481038", "story_v_out_122481.awb")

			/1000 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #37 320-321, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot11 < slot15 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 322-326, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.duration_ < slot15 + slot10 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 327-330, warpins: 1 ---
			slot11 = slot15
			slot0.duration_ = slot15 + slot10

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 331-333, warpins: 4 ---
			--- END OF BLOCK #40 ---

			if slot13.prefab_name ~= "" then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 334-339, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.actors_[slot13.prefab_name] ~= nil then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 340-357, warpins: 1 ---
			slot0:RecordAudio("122481038", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot13.prefab_name].transform, "story_v_out_122481", "122481038", "story_v_out_122481.awb"))
			--- END OF BLOCK #42 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #44


			--- BLOCK #43 358-366, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_122481", "122481038", "story_v_out_122481.awb")
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 367-373, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 374-395, warpins: 3 ---
			slot15 = string.split(slot13, ".")

			--- END OF BLOCK #45 ---

			if 4 > #string.split(slot13, "\n")

			 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 396-399, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if 4 <= #slot15 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 400-400, warpins: 2 ---
			slot11 = slot11*3
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 401-404, warpins: 2 ---
			--- END OF BLOCK #48 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 405-409, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 410-421, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot10)/slot11

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 422-426, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 427-432, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 433-446, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 447-447, warpins: 3 ---
			return 
			--- END OF BLOCK #54 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play122481039 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 122481039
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
			slot1 = slot0.actors_.1075ui_story.transform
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
			slot0.var_.moveOldPos1075ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1075ui_story, slot5, slot4)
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
			slot4 = slot0.actors_.1071ui_story.transform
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
			slot0.var_.moveOldPos1071ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1071ui_story, slot8, slot7)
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
			slot8 = 0.85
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


			--- BLOCK #20 222-292, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[122481039].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 293-314, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #21 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 315-318, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 319-319, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 320-323, warpins: 2 ---
			--- END OF BLOCK #24 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 324-328, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 329-340, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 341-345, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 346-351, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 352-365, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 366-366, warpins: 3 ---
			return 
			--- END OF BLOCK #30 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	assets = {
		"Textures/Story/Background/J08h",
		"Textures/Story/Background/XH0602",
		"Textures/Story/Background/STblack",
		"Textures/Story/Background/ST42a"
	},
	voices = {
		"ui_battle.acb",
		"ui_battle.awb",
		"bgm_activity_2_2_story_tiantongyinqing.acb",
		"bgm_activity_2_2_story_tiantongyinqing.awb",
		"story_v_out_122481.acb",
		"story_v_out_122481.awb"
	}
}
--- END OF BLOCK #0 ---



