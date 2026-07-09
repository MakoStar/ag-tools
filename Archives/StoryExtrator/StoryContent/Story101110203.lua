--- BLOCK #0 1-27, warpins: 1 ---
return {
	Play111023001 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111023001
		slot1.duration_ = 5.8
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.4,
			ja = 5.8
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
			slot0:Play111023002(slot0.Play111023002)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.1039ui_story == nil then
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
			slot2 = slot0.actors_.1039ui_story.transform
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
			slot0.var_.moveOldPos1039ui_story = slot2.localPosition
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
			slot2.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1039ui_story, slot6, slot5)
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
			slot2.localPosition = Vector3.New(0, -1.01, -5.9)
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
			slot0:PlayTimeline("1039ui_story", "StoryTimeline/CharAction/1039/1039action/1039action5_1")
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
			slot0:PlayTimeline("1039ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2104cva")

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 232-239, warpins: 3 ---
			slot7 = slot0.actors_.1039ui_story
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

			if slot0.var_.characterEffect1039ui_story == nil then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 250-258, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story = slot7.GetComponentInChildren(slot7, typeof(CharacterEffect))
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

			slot11 = if slot0.var_.characterEffect1039ui_story then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 278-282, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story.fillFlat = false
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

			slot10 = if slot0.var_.characterEffect1039ui_story then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 299-303, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story.fillFlat = false
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 304-317, warpins: 4 ---
			slot10 = 0
			slot11 = 3.831

			--- END OF BLOCK #31 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023001", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #32 318-319, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot11 < slot12 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 320-324, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.duration_ < slot12 + slot10 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 325-328, warpins: 1 ---
			slot11 = slot12
			slot0.duration_ = slot12 + slot10

			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 329-332, warpins: 4 ---
			--- END OF BLOCK #35 ---

			if slot10 < slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 333-337, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 338-348, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023001", "story_v_out_111023.awb")

			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 349-354, warpins: 3 ---
			slot14 = 0.475
			--- END OF BLOCK #38 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #39 355-359, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #40 360-447, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[9].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[111023001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #40 ---

			if manager.audio:GetVoiceLength("story_v_out_111023", "111023001", "story_v_out_111023.awb")
			 ~= 0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #41 448-459, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023001", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #42 460-461, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot14 < slot18 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 462-466, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.duration_ < slot18 + slot13 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 467-470, warpins: 1 ---
			slot14 = slot18
			slot0.duration_ = slot18 + slot13

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 471-473, warpins: 4 ---
			--- END OF BLOCK #45 ---

			if slot16.prefab_name ~= "" then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 474-479, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.actors_[slot16.prefab_name] ~= nil then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 480-497, warpins: 1 ---
			slot0:RecordAudio("111023001", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot16.prefab_name].transform, "story_v_out_111023", "111023001", "story_v_out_111023.awb"))
			--- END OF BLOCK #47 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #49


			--- BLOCK #48 498-506, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023001", "story_v_out_111023.awb")
			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 507-513, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 514-535, warpins: 3 ---
			slot18 = string.split(slot16, ".")

			--- END OF BLOCK #50 ---

			if 4 > #string.split(slot16, "\n")

			 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 536-539, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if 4 <= #slot18 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 540-540, warpins: 2 ---
			slot14 = slot14*3
			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 541-544, warpins: 2 ---
			--- END OF BLOCK #53 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 545-549, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 550-561, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot13)/slot14

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 562-566, warpins: 3 ---
			--- END OF BLOCK #56 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #57 567-572, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 573-586, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 587-587, warpins: 3 ---
			return 
			--- END OF BLOCK #59 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play111023002 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111023002
		slot1.duration_ = 5.033
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.033,
			ja = 4.666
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
			slot0:Play111023003(slot0.Play111023003)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1039ui_story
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

			if slot0.var_.characterEffect1039ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1039ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story.fillFlat = true
			slot0.var_.characterEffect1039ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1039ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story.fillFlat = true
			slot0.var_.characterEffect1039ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-101, warpins: 4 ---
			slot4 = 0
			slot5 = 4.472

			--- END OF BLOCK #12 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023002", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 102-103, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot5 < slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 104-108, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.duration_ < slot6 + slot4 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 109-112, warpins: 1 ---
			slot5 = slot6
			slot0.duration_ = slot6 + slot4

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 113-116, warpins: 4 ---
			--- END OF BLOCK #16 ---

			if slot4 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 117-121, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 122-132, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023002", "story_v_out_111023.awb")

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 133-138, warpins: 3 ---
			slot8 = 0.275
			--- END OF BLOCK #19 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #20 139-143, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #21 144-245, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[180].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_shadowm")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[111023002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #21 ---

			if manager.audio:GetVoiceLength("story_v_out_111023", "111023002", "story_v_out_111023.awb")
			 ~= 0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #22 246-257, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023002", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 258-259, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 260-264, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 265-268, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 269-271, warpins: 4 ---
			--- END OF BLOCK #26 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 272-277, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 278-295, warpins: 1 ---
			slot0:RecordAudio("111023002", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_111023", "111023002", "story_v_out_111023.awb"))
			--- END OF BLOCK #28 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #30


			--- BLOCK #29 296-304, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023002", "story_v_out_111023.awb")
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 305-311, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 312-333, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #31 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 334-337, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 338-338, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 339-342, warpins: 2 ---
			--- END OF BLOCK #34 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 343-347, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 348-359, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 360-364, warpins: 3 ---
			--- END OF BLOCK #37 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 365-370, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 371-384, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 385-385, warpins: 3 ---
			return 
			--- END OF BLOCK #40 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play111023003 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111023003
		slot1.duration_ = 5.633
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.045999999999,
			ja = 5.633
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
			slot0:Play111023004(slot0.Play111023004)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.1084ui_story == nil then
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
			slot2 = slot0.actors_.1084ui_story.transform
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
			slot0.var_.moveOldPos1084ui_story = slot2.localPosition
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
			slot2.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1084ui_story, slot6, slot5)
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
			slot2.localPosition = Vector3.New(0.7, -1.11, -5.6)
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
			slot0:PlayTimeline("1084ui_story", "StoryTimeline/CharAction/1084/1084action/1084action1_1")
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
			slot0:PlayTimeline("1084ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2204cva")

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 232-239, warpins: 3 ---
			slot7 = slot0.actors_.1084ui_story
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

			if slot0.var_.characterEffect1084ui_story == nil then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 250-258, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story = slot7.GetComponentInChildren(slot7, typeof(CharacterEffect))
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

			slot11 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 278-282, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = false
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

			slot10 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 299-303, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = false
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 304-312, warpins: 4 ---
			slot10 = slot0.actors_.1039ui_story.transform
			--- END OF BLOCK #31 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 313-317, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 318-321, warpins: 1 ---
			slot0.var_.moveOldPos1039ui_story = slot10.localPosition
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 322-326, warpins: 3 ---
			slot12 = 0.5
			--- END OF BLOCK #34 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 327-331, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 332-370, warpins: 1 ---
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1039ui_story, slot14, slot13)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 371-375, warpins: 3 ---
			--- END OF BLOCK #37 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 376-381, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 382-408, warpins: 1 ---
			slot10.localPosition = Vector3.New(-0.7, -1.01, -5.9)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 409-422, warpins: 3 ---
			slot13 = 0
			slot14 = 3.046

			--- END OF BLOCK #40 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023003", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #41 423-424, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot14 < slot15 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 425-429, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.duration_ < slot15 + slot13 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 430-433, warpins: 1 ---
			slot14 = slot15
			slot0.duration_ = slot15 + slot13

			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 434-437, warpins: 4 ---
			--- END OF BLOCK #44 ---

			if slot13 < slot0.time_ then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #45 438-442, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 443-453, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023003", "story_v_out_111023.awb")

			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 454-459, warpins: 3 ---
			slot17 = 0.4
			--- END OF BLOCK #47 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #48 460-464, warpins: 1 ---
			--- END OF BLOCK #48 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #49 465-552, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[6].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[111023003].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #49 ---

			if manager.audio:GetVoiceLength("story_v_out_111023", "111023003", "story_v_out_111023.awb")
			 ~= 0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #50 553-564, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023003", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #51 565-566, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot17 < slot21 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 567-571, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.duration_ < slot21 + slot16 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 572-575, warpins: 1 ---
			slot17 = slot21
			slot0.duration_ = slot21 + slot16

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 576-578, warpins: 4 ---
			--- END OF BLOCK #54 ---

			if slot19.prefab_name ~= "" then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 579-584, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.actors_[slot19.prefab_name] ~= nil then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 585-602, warpins: 1 ---
			slot0:RecordAudio("111023003", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot19.prefab_name].transform, "story_v_out_111023", "111023003", "story_v_out_111023.awb"))
			--- END OF BLOCK #56 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #58


			--- BLOCK #57 603-611, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023003", "story_v_out_111023.awb")
			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 612-618, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 619-640, warpins: 3 ---
			slot21 = string.split(slot19, ".")

			--- END OF BLOCK #59 ---

			if 4 > #string.split(slot19, "\n")

			 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 641-644, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if 4 <= #slot21 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 645-645, warpins: 2 ---
			slot17 = slot17*3
			--- END OF BLOCK #61 ---

			FLOW; TARGET BLOCK #62


			--- BLOCK #62 646-649, warpins: 2 ---
			--- END OF BLOCK #62 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #63 650-654, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #64 655-666, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot16)/slot17

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #64 ---

			FLOW; TARGET BLOCK #65


			--- BLOCK #65 667-671, warpins: 3 ---
			--- END OF BLOCK #65 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #66 672-677, warpins: 1 ---
			--- END OF BLOCK #66 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #67 678-691, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #67 ---

			FLOW; TARGET BLOCK #68


			--- BLOCK #68 692-692, warpins: 3 ---
			return 
			--- END OF BLOCK #68 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play111023004 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111023004
		slot1.duration_ = 8.633
		--- END OF BLOCK #0 ---

		if ({
			zh = 8.633,
			ja = 8.105999999999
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
			slot0:Play111023005(slot0.Play111023005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1084ui_story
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

			if slot0.var_.characterEffect1084ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = true
			slot0.var_.characterEffect1084ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = true
			slot0.var_.characterEffect1084ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-101, warpins: 4 ---
			slot4 = 0
			slot5 = 8.106

			--- END OF BLOCK #12 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023004", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 102-103, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot5 < slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 104-108, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.duration_ < slot6 + slot4 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 109-112, warpins: 1 ---
			slot5 = slot6
			slot0.duration_ = slot6 + slot4

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 113-116, warpins: 4 ---
			--- END OF BLOCK #16 ---

			if slot4 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 117-121, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 122-132, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023004", "story_v_out_111023.awb")

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 133-138, warpins: 3 ---
			slot8 = 0.775
			--- END OF BLOCK #19 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #20 139-143, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #21 144-245, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[180].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_shadowm")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[111023004].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #21 ---

			if manager.audio:GetVoiceLength("story_v_out_111023", "111023004", "story_v_out_111023.awb")
			 ~= 0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #22 246-257, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023004", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 258-259, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 260-264, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 265-268, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 269-271, warpins: 4 ---
			--- END OF BLOCK #26 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 272-277, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 278-295, warpins: 1 ---
			slot0:RecordAudio("111023004", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_111023", "111023004", "story_v_out_111023.awb"))
			--- END OF BLOCK #28 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #30


			--- BLOCK #29 296-304, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023004", "story_v_out_111023.awb")
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 305-311, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 312-333, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #31 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 334-337, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 338-338, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 339-342, warpins: 2 ---
			--- END OF BLOCK #34 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 343-347, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 348-359, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 360-364, warpins: 3 ---
			--- END OF BLOCK #37 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 365-370, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 371-384, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 385-385, warpins: 3 ---
			return 
			--- END OF BLOCK #40 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play111023005 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111023005
		slot1.duration_ = 10.533
		--- END OF BLOCK #0 ---

		if ({
			zh = 10.533,
			ja = 10.132999999999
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
			slot0:Play111023006(slot0.Play111023006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			slot1 = 0
			slot2 = 10.133

			--- END OF BLOCK #0 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023005", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 15-16, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot2 < slot3 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 17-21, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.duration_ < slot3 + slot1 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 22-25, warpins: 1 ---
			slot2 = slot3
			slot0.duration_ = slot3 + slot1

			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 26-29, warpins: 4 ---
			--- END OF BLOCK #4 ---

			if slot1 < slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 30-34, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 35-45, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023005", "story_v_out_111023.awb")

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 46-51, warpins: 3 ---
			slot5 = 1
			--- END OF BLOCK #7 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #8 52-56, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #9 57-158, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[180].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_shadowm")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[111023005].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #9 ---

			if manager.audio:GetVoiceLength("story_v_out_111023", "111023005", "story_v_out_111023.awb")
			 ~= 0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #10 159-170, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023005", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #11 171-172, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #12 173-177, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 178-181, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 182-184, warpins: 4 ---
			--- END OF BLOCK #14 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 185-190, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 191-208, warpins: 1 ---
			slot0:RecordAudio("111023005", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_111023", "111023005", "story_v_out_111023.awb"))
			--- END OF BLOCK #16 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #18


			--- BLOCK #17 209-217, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023005", "story_v_out_111023.awb")
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 218-224, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 225-246, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #19 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 247-250, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 251-251, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 252-255, warpins: 2 ---
			--- END OF BLOCK #22 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 256-260, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 261-272, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 273-277, warpins: 3 ---
			--- END OF BLOCK #25 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 278-283, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 284-297, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 298-298, warpins: 3 ---
			return 
			--- END OF BLOCK #28 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play111023006 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111023006
		slot1.duration_ = 8.166
		--- END OF BLOCK #0 ---

		if ({
			zh = 8.166,
			ja = 7.763999999999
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
			slot0:Play111023007(slot0.Play111023007)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-14, warpins: 1 ---
			slot1 = 0
			slot2 = 7.764

			--- END OF BLOCK #0 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023006", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #1 15-16, warpins: 1 ---
			--- END OF BLOCK #1 ---

			if slot2 < slot3 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #2 17-21, warpins: 1 ---
			--- END OF BLOCK #2 ---

			if slot0.duration_ < slot3 + slot1 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 22-25, warpins: 1 ---
			slot2 = slot3
			slot0.duration_ = slot3 + slot1

			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 26-29, warpins: 4 ---
			--- END OF BLOCK #4 ---

			if slot1 < slot0.time_ then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 30-34, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.time_ <= slot1 + slot0 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 35-45, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023006", "story_v_out_111023.awb")

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 46-51, warpins: 3 ---
			slot5 = 0.525
			--- END OF BLOCK #7 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #8 52-56, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #9 57-158, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[180].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_shadowm")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[111023006].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #9 ---

			if manager.audio:GetVoiceLength("story_v_out_111023", "111023006", "story_v_out_111023.awb")
			 ~= 0 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #10 159-170, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023006", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #11 171-172, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #12 173-177, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 178-181, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 182-184, warpins: 4 ---
			--- END OF BLOCK #14 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 185-190, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 191-208, warpins: 1 ---
			slot0:RecordAudio("111023006", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_111023", "111023006", "story_v_out_111023.awb"))
			--- END OF BLOCK #16 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #18


			--- BLOCK #17 209-217, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023006", "story_v_out_111023.awb")
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 218-224, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 225-246, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #19 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 247-250, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 251-251, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 252-255, warpins: 2 ---
			--- END OF BLOCK #22 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 256-260, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 261-272, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 273-277, warpins: 3 ---
			--- END OF BLOCK #25 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 278-283, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 284-297, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 298-298, warpins: 3 ---
			return 
			--- END OF BLOCK #28 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play111023007 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111023007
		slot1.duration_ = 9.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.833,
			ja = 9.3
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
			slot0:Play111023008(slot0.Play111023008)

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
			slot0:PlayTimeline("1039ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface1104cva")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 17-24, warpins: 3 ---
			slot2 = slot0.actors_.1039ui_story
			--- END OF BLOCK #3 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 25-29, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 30-34, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.var_.characterEffect1039ui_story == nil then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 35-43, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story = slot2.GetComponentInChildren(slot2, typeof(CharacterEffect))
			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 44-48, warpins: 4 ---
			slot4 = 0.2
			--- END OF BLOCK #7 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #8 49-53, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #9 54-62, warpins: 1 ---
			slot5 = (slot0.time_ - slot3)/slot4
			--- END OF BLOCK #9 ---

			slot6 = if slot0.var_.characterEffect1039ui_story then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 63-67, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story.fillFlat = false
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 68-72, warpins: 4 ---
			--- END OF BLOCK #11 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 73-78, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 79-83, warpins: 1 ---
			--- END OF BLOCK #13 ---

			slot5 = if slot0.var_.characterEffect1039ui_story then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 84-88, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story.fillFlat = false
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 89-102, warpins: 4 ---
			slot5 = 0
			slot6 = 4.199

			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023007", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 103-104, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot6 < slot7 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 105-109, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot7 + slot5 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 110-113, warpins: 1 ---
			slot6 = slot7
			slot0.duration_ = slot7 + slot5

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 114-117, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot5 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 118-122, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023007", "story_v_out_111023.awb")

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 134-139, warpins: 3 ---
			slot9 = 0.55
			--- END OF BLOCK #22 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #23 140-144, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #24 145-232, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[9].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[111023007].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #24 ---

			if manager.audio:GetVoiceLength("story_v_out_111023", "111023007", "story_v_out_111023.awb")
			 ~= 0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #25 233-244, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023007", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #26 245-246, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 247-251, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 252-255, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 256-258, warpins: 4 ---
			--- END OF BLOCK #29 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 259-264, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 265-282, warpins: 1 ---
			slot0:RecordAudio("111023007", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_111023", "111023007", "story_v_out_111023.awb"))
			--- END OF BLOCK #31 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #33


			--- BLOCK #32 283-291, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023007", "story_v_out_111023.awb")
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 292-298, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 299-320, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #34 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 321-324, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 325-325, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 326-329, warpins: 2 ---
			--- END OF BLOCK #37 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 330-334, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 335-346, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 347-351, warpins: 3 ---
			--- END OF BLOCK #40 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 352-357, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 358-371, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 372-372, warpins: 3 ---
			return 
			--- END OF BLOCK #43 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play111023008 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111023008
		slot1.duration_ = 10.2
		--- END OF BLOCK #0 ---

		if ({
			zh = 10.2,
			ja = 9.957999999999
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
			slot0:Play111023009(slot0.Play111023009)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1039ui_story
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

			if slot0.var_.characterEffect1039ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1039ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story.fillFlat = true
			slot0.var_.characterEffect1039ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1039ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story.fillFlat = true
			slot0.var_.characterEffect1039ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-101, warpins: 4 ---
			slot4 = 0
			slot5 = 9.958

			--- END OF BLOCK #12 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023008", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 102-103, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot5 < slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 104-108, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.duration_ < slot6 + slot4 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 109-112, warpins: 1 ---
			slot5 = slot6
			slot0.duration_ = slot6 + slot4

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 113-116, warpins: 4 ---
			--- END OF BLOCK #16 ---

			if slot4 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 117-121, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 122-132, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023008", "story_v_out_111023.awb")

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 133-138, warpins: 3 ---
			slot8 = 0.275
			--- END OF BLOCK #19 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #20 139-143, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #21 144-245, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[180].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_shadowm")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[111023008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #21 ---

			if manager.audio:GetVoiceLength("story_v_out_111023", "111023008", "story_v_out_111023.awb")
			 ~= 0 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #22 246-257, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023008", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 258-259, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 260-264, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 265-268, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 269-271, warpins: 4 ---
			--- END OF BLOCK #26 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 272-277, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 278-295, warpins: 1 ---
			slot0:RecordAudio("111023008", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_111023", "111023008", "story_v_out_111023.awb"))
			--- END OF BLOCK #28 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #30


			--- BLOCK #29 296-304, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023008", "story_v_out_111023.awb")
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 305-311, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 312-333, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #31 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 334-337, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 338-338, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 339-342, warpins: 2 ---
			--- END OF BLOCK #34 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 343-347, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 348-359, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 360-364, warpins: 3 ---
			--- END OF BLOCK #37 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 365-370, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 371-384, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 385-385, warpins: 3 ---
			return 
			--- END OF BLOCK #40 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play111023009 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111023009
		slot1.duration_ = 7.7
		--- END OF BLOCK #0 ---

		if ({
			zh = 5,
			ja = 7.7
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
			slot0:Play111023010(slot0.Play111023010)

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
			slot0:PlayTimeline("1039ui_story", "StoryTimeline/CharAction/1039/1039action/1039action5_2")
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
			slot0:PlayTimeline("1039ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3104cva")

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 33-40, warpins: 3 ---
			slot3 = slot0.actors_.1039ui_story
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

			if slot0.var_.characterEffect1039ui_story == nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 51-59, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story = slot3.GetComponentInChildren(slot3, typeof(CharacterEffect))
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

			slot7 = if slot0.var_.characterEffect1039ui_story then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 79-83, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story.fillFlat = false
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

			slot6 = if slot0.var_.characterEffect1039ui_story then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 100-104, warpins: 1 ---
			slot0.var_.characterEffect1039ui_story.fillFlat = false
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-118, warpins: 4 ---
			slot6 = 0
			slot7 = 4.456

			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023009", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 119-120, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot7 < slot8 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 121-125, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot8 + slot6 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 126-129, warpins: 1 ---
			slot7 = slot8
			slot0.duration_ = slot8 + slot6

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 130-133, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot6 < slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 134-138, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 139-149, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023009", "story_v_out_111023.awb")

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 150-155, warpins: 3 ---
			slot10 = 0.65
			--- END OF BLOCK #25 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #26 156-160, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #27 161-248, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[9].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[111023009].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #27 ---

			if manager.audio:GetVoiceLength("story_v_out_111023", "111023009", "story_v_out_111023.awb")
			 ~= 0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #28 249-260, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023009", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 261-262, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 263-267, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 268-271, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 272-274, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 275-280, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 281-298, warpins: 1 ---
			slot0:RecordAudio("111023009", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_111023", "111023009", "story_v_out_111023.awb"))
			--- END OF BLOCK #34 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #36


			--- BLOCK #35 299-307, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023009", "story_v_out_111023.awb")
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 308-314, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 315-336, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #37 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 337-340, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 341-341, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 342-345, warpins: 2 ---
			--- END OF BLOCK #40 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 346-350, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 351-362, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 363-367, warpins: 3 ---
			--- END OF BLOCK #43 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 368-373, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 374-387, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 388-388, warpins: 3 ---
			return 
			--- END OF BLOCK #46 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play111023010 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 111023010
		slot1.duration_ = 9.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.166,
			ja = 9.3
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
			slot0:PlayTimeline("1084ui_story", "StoryTimeline/CharAction/1084/1084action/1084action12_1")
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
			slot0:PlayTimeline("1084ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2204cva")

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 33-40, warpins: 3 ---
			slot3 = slot0.actors_.1084ui_story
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

			if slot0.var_.characterEffect1084ui_story == nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 51-59, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story = slot3.GetComponentInChildren(slot3, typeof(CharacterEffect))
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

			slot7 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 79-83, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = false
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

			slot6 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 100-104, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = false
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-118, warpins: 4 ---
			slot6 = 0
			slot7 = 3.831

			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023010", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 119-120, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot7 < slot8 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 121-125, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot8 + slot6 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 126-129, warpins: 1 ---
			slot7 = slot8
			slot0.duration_ = slot8 + slot6

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 130-133, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot6 < slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 134-138, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 139-149, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023010", "story_v_out_111023.awb")

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 150-155, warpins: 3 ---
			slot10 = 0.775
			--- END OF BLOCK #25 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #26 156-160, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #27 161-248, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[6].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[111023010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #27 ---

			if manager.audio:GetVoiceLength("story_v_out_111023", "111023010", "story_v_out_111023.awb")
			 ~= 0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #28 249-260, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_111023", "111023010", "story_v_out_111023.awb")

			/1000 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 261-262, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 263-267, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 268-271, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 272-274, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 275-280, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 281-298, warpins: 1 ---
			slot0:RecordAudio("111023010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_111023", "111023010", "story_v_out_111023.awb"))
			--- END OF BLOCK #34 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #36


			--- BLOCK #35 299-307, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_111023", "111023010", "story_v_out_111023.awb")
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 308-314, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 315-336, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #37 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 337-340, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 341-341, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 342-345, warpins: 2 ---
			--- END OF BLOCK #40 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 346-350, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 351-362, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 363-367, warpins: 3 ---
			--- END OF BLOCK #43 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 368-373, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 374-387, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 388-388, warpins: 3 ---
			return 
			--- END OF BLOCK #46 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	assets = {},
	voices = {
		"story_v_out_111023.awb"
	}
}
--- END OF BLOCK #0 ---



