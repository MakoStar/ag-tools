--- BLOCK #0 1-71, warpins: 1 ---
return {
	Play105071001 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071001
		slot1.duration_ = 5.4
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.4,
			ja = 5.033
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
			slot0:Play105071002(slot0.Play105071002)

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
			slot0:AudioAction("play", "effect", "ui_battle", "ui_battle_stopbgm", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-28, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if slot0.actors_.1013ui_story == nil then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 29-69, warpins: 1 ---
			slot4 = Object.Instantiate(Asset.Load("Char/" .. slot3), slot0.stage_.transform)
			slot4.name = slot3
			slot4.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.actors_[slot3] = slot4
			slot4.GetComponentInChildren(slot4, typeof(CharacterEffect)).enabled = true

			--- END OF BLOCK #4 ---

			slot6 = if GameObjectTools.GetOrAddComponent(slot4, typeof(DynamicBoneHelper))
			 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 70-73, warpins: 1 ---
			slot6.EnableDynamicBone(slot6, false)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 74-116, warpins: 2 ---
			slot0:ShowWeapon(slot5.transform, false)

			slot0.var_[slot3 .. "Animator"] = slot5.gameObject:GetComponent(typeof(UnityEngine.Animator))
			slot0.var_[slot3 .. "Animator"].applyRootMotion = true
			slot0.var_[slot3 .. "LipSync"] = slot5.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))
			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 117-124, warpins: 2 ---
			slot4 = slot0.actors_.1013ui_story
			--- END OF BLOCK #7 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #8 125-129, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #9 130-134, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 135-143, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 144-148, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #11 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 149-153, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 154-162, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #13 ---

			slot8 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 163-167, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 168-172, warpins: 4 ---
			--- END OF BLOCK #15 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 173-178, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 179-183, warpins: 1 ---
			--- END OF BLOCK #17 ---

			slot7 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 184-188, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 189-194, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot0.bgs_.B01c == nil then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 195-226, warpins: 1 ---
			slot8 = Object.Instantiate(slot0.paintGo_)
			slot8.GetComponent(slot8, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot7)
			slot8.name = slot7
			slot8.transform.parent = slot0.stage_.transform
			slot8.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot7] = slot8
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 227-234, warpins: 2 ---
			slot8 = slot0.bgs_.B01c

			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #22 235-239, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 240-245, warpins: 1 ---
			--- END OF BLOCK #23 ---

			slot10 = if slot8.GetComponent(slot8, "SpriteRenderer")

			 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 246-265, warpins: 1 ---
			slot10.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueB01c = slot10.material.GetColor(slot11, "_Color").a
			slot0.var_.alphaMatValueB01c = slot10.material
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 266-269, warpins: 2 ---
			slot0.var_.alphaOldValueB01c = 0
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 270-274, warpins: 3 ---
			slot10 = 1.5
			--- END OF BLOCK #26 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 275-279, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 280-296, warpins: 1 ---
			slot12 = Mathf.Lerp(slot0.var_.alphaOldValueB01c, 1, (slot0.time_ - slot9)/slot10)
			--- END OF BLOCK #28 ---

			slot13 = if slot0.var_.alphaMatValueB01c then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 297-309, warpins: 1 ---
			slot0.var_.alphaMatValueB01c.GetColor(slot13, "_Color").a = slot12

			slot0.var_.alphaMatValueB01c:SetColor("_Color", slot0.var_.alphaMatValueB01c.GetColor(slot13, "_Color"))

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 310-314, warpins: 4 ---
			--- END OF BLOCK #30 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 315-320, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 321-325, warpins: 1 ---
			--- END OF BLOCK #32 ---

			slot11 = if slot0.var_.alphaMatValueB01c then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 326-339, warpins: 1 ---
			slot0.var_.alphaMatValueB01c.GetColor(slot11, "_Color").a = 1

			slot0.var_.alphaMatValueB01c:SetColor("_Color", slot0.var_.alphaMatValueB01c.GetColor(slot11, "_Color"))

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 340-344, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #35 345-349, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #36 350-385, warpins: 1 ---
			slot0.bgs_.B01c.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.B01c.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #36 ---

			slot15 = if slot0.bgs_.B01c:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #37 386-388, warpins: 1 ---
			--- END OF BLOCK #37 ---

			slot16 = if slot15.sprite then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #38 389-419, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if (slot14.transform.localPosition - slot12.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot15.sprite.bounds.size.y < (slot14.transform.localPosition - slot12.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot15.sprite.bounds.size.x then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 420-421, warpins: 1 ---
			--- END OF BLOCK #39 ---

			slot25 = if not slot23 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 422-422, warpins: 2 ---
			slot25 = slot24
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 423-430, warpins: 2 ---
			slot14.transform.localScale = Vector3.New(slot25, slot25, 0)

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 431-435, warpins: 3 ---
			--- END OF BLOCK #42 ---

			for slot19, slot20 in pairs(slot0.bgs_)


			LOOP BLOCK #43
			GO OUT TO BLOCK #46


			--- BLOCK #43 436-437, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot19 ~= "B01c" then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 438-445, warpins: 1 ---
			slot20.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 446-447, warpins: 3 ---
			--- END OF BLOCK #45 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #42


			--- BLOCK #46 448-456, warpins: 3 ---
			slot12 = slot0.actors_.1013ui_story.transform
			--- END OF BLOCK #46 ---

			if 1.79999995231628 < slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 457-461, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 462-465, warpins: 1 ---
			slot0.var_.moveOldPos1013ui_story = slot12.localPosition
			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 466-470, warpins: 3 ---
			slot14 = 0.001
			--- END OF BLOCK #49 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 471-475, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 476-514, warpins: 1 ---
			slot12.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot16, slot15)
			slot12.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot12.position.x, manager.ui.mainCamera.transform.position - slot12.position.y, manager.ui.mainCamera.transform.position - slot12.position.z)
			slot12.localEulerAngles.z = 0
			slot12.localEulerAngles.x = 0
			slot12.localEulerAngles = slot12.localEulerAngles
			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 515-519, warpins: 3 ---
			--- END OF BLOCK #52 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 520-525, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 526-552, warpins: 1 ---
			slot12.localPosition = Vector3.New(-0.7, -0.66, -6.15)
			slot12.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot12.position.x, manager.ui.mainCamera.transform.position - slot12.position.y, manager.ui.mainCamera.transform.position - slot12.position.z)
			slot12.localEulerAngles.z = 0
			slot12.localEulerAngles.x = 0
			slot12.localEulerAngles = slot12.localEulerAngles

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 553-557, warpins: 3 ---
			--- END OF BLOCK #55 ---

			if 1.79999995231628 < slot0.time_ then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 558-562, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 563-568, warpins: 1 ---
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013action/1013action10_1")

			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 569-573, warpins: 3 ---
			--- END OF BLOCK #58 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 574-578, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 579-582, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 583-588, warpins: 3 ---
			--- END OF BLOCK #61 ---

			if slot16 + 2 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 589-594, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 595-598, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 599-603, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 604-608, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ <= slot18 + slot0 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 609-614, warpins: 1 ---
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2104cva")
			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 615-619, warpins: 3 ---
			--- END OF BLOCK #67 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 620-625, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 626-631, warpins: 2 ---
			slot20 = 0.1

			--- END OF BLOCK #69 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #81
			end


			--- BLOCK #70 632-636, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if slot0.time_ <= slot19 + slot0 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #81
			end


			--- BLOCK #71 637-770, warpins: 1 ---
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #71 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071001", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #80
			end


			--- BLOCK #72 771-782, warpins: 1 ---
			--- END OF BLOCK #72 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071001", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #73
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #73 783-784, warpins: 1 ---
			--- END OF BLOCK #73 ---

			if slot20 < slot25 then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #74 785-789, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if slot0.duration_ < slot25 + slot19 then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 790-793, warpins: 1 ---
			slot20 = slot25
			slot0.duration_ = slot25 + slot19

			--- END OF BLOCK #75 ---

			FLOW; TARGET BLOCK #76


			--- BLOCK #76 794-796, warpins: 4 ---
			--- END OF BLOCK #76 ---

			if slot23.prefab_name ~= "" then
			JUMP TO BLOCK #77
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #77 797-802, warpins: 1 ---
			--- END OF BLOCK #77 ---

			if slot0.actors_[slot23.prefab_name] ~= nil then
			JUMP TO BLOCK #78
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #78 803-820, warpins: 1 ---
			slot0:RecordAudio("105071001", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot23.prefab_name].transform, "story_v_out_105071", "105071001", "story_v_out_105071.awb"))
			--- END OF BLOCK #78 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #80


			--- BLOCK #79 821-829, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071001", "story_v_out_105071.awb")
			--- END OF BLOCK #79 ---

			FLOW; TARGET BLOCK #80


			--- BLOCK #80 830-837, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #80 ---

			FLOW; TARGET BLOCK #81


			--- BLOCK #81 838-860, warpins: 3 ---
			slot19 = slot19 + 0.3
			slot24 = string.split(slot22, ".")

			--- END OF BLOCK #81 ---

			if 4 > #string.split(slot22, "\n")

			 then
			JUMP TO BLOCK #82
			else
			JUMP TO BLOCK #83
			end


			--- BLOCK #82 861-864, warpins: 1 ---
			--- END OF BLOCK #82 ---

			if 4 <= #slot24 then
			JUMP TO BLOCK #83
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #83 865-865, warpins: 2 ---
			slot20 = slot20*3
			--- END OF BLOCK #83 ---

			FLOW; TARGET BLOCK #84


			--- BLOCK #84 866-869, warpins: 2 ---
			--- END OF BLOCK #84 ---

			if slot19 <= slot0.time_ then
			JUMP TO BLOCK #85
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #85 870-874, warpins: 1 ---
			--- END OF BLOCK #85 ---

			if slot0.time_ < slot19 + slot20 then
			JUMP TO BLOCK #86
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #86 875-886, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot19)/slot20

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #86 ---

			FLOW; TARGET BLOCK #87


			--- BLOCK #87 887-891, warpins: 3 ---
			--- END OF BLOCK #87 ---

			if slot19 + slot20 <= slot0.time_ then
			JUMP TO BLOCK #88
			else
			JUMP TO BLOCK #90
			end


			--- BLOCK #88 892-897, warpins: 1 ---
			--- END OF BLOCK #88 ---

			if slot0.time_ < slot19 + slot20 + slot0 then
			JUMP TO BLOCK #89
			else
			JUMP TO BLOCK #90
			end


			--- BLOCK #89 898-911, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #89 ---

			FLOW; TARGET BLOCK #90


			--- BLOCK #90 912-912, warpins: 3 ---
			return 
			--- END OF BLOCK #90 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071002 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071002
		slot1.duration_ = 4.2
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.6,
			ja = 4.2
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
			slot0:Play105071003(slot0.Play105071003)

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
			slot0:AudioAction("play", "music", "bgm_story_v1_qiaolin", "bgm_story_v1_qiaolin", "bgm_story_v1_qiaolin")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-28, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if slot0.actors_.10002_tpose == nil then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 29-69, warpins: 1 ---
			slot4 = Object.Instantiate(Asset.Load("Char/" .. slot3), slot0.stage_.transform)
			slot4.name = slot3
			slot4.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.actors_[slot3] = slot4
			slot4.GetComponentInChildren(slot4, typeof(CharacterEffect)).enabled = true

			--- END OF BLOCK #4 ---

			slot6 = if GameObjectTools.GetOrAddComponent(slot4, typeof(DynamicBoneHelper))
			 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 70-73, warpins: 1 ---
			slot6.EnableDynamicBone(slot6, false)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 74-116, warpins: 2 ---
			slot0:ShowWeapon(slot5.transform, false)

			slot0.var_[slot3 .. "Animator"] = slot5.gameObject:GetComponent(typeof(UnityEngine.Animator))
			slot0.var_[slot3 .. "Animator"].applyRootMotion = true
			slot0.var_[slot3 .. "LipSync"] = slot5.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))
			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 117-124, warpins: 2 ---
			slot4 = slot0.actors_.10002_tpose
			--- END OF BLOCK #7 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #8 125-129, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #9 130-134, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 135-143, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 144-148, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #11 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 149-153, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 154-162, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #13 ---

			slot8 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 163-167, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 168-172, warpins: 4 ---
			--- END OF BLOCK #15 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 173-178, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 179-183, warpins: 1 ---
			--- END OF BLOCK #17 ---

			slot7 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 184-188, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 189-196, warpins: 4 ---
			slot7 = slot0.actors_.1013ui_story
			--- END OF BLOCK #19 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 197-201, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 202-206, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 207-215, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot7.GetComponentInChildren(slot7, typeof(CharacterEffect))
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 216-220, warpins: 4 ---
			slot9 = 0.1
			--- END OF BLOCK #23 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 221-225, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 226-234, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #25 ---

			slot11 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 235-249, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot10)
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 250-254, warpins: 4 ---
			--- END OF BLOCK #27 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 255-260, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 261-265, warpins: 1 ---
			--- END OF BLOCK #29 ---

			slot10 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 266-275, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = 0.5
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 276-284, warpins: 4 ---
			slot10 = slot0.actors_.10002_tpose.transform
			--- END OF BLOCK #31 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 285-289, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 290-293, warpins: 1 ---
			slot0.var_.moveOldPos10002_tpose = slot10.localPosition
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 294-298, warpins: 3 ---
			slot12 = 0.001
			--- END OF BLOCK #34 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 299-303, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 304-342, warpins: 1 ---
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10002_tpose, slot14, slot13)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 343-347, warpins: 3 ---
			--- END OF BLOCK #37 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 348-353, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 354-380, warpins: 1 ---
			slot10.localPosition = Vector3.New(0.7, -1.2, -5.8)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 381-385, warpins: 3 ---
			--- END OF BLOCK #40 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 386-390, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 391-396, warpins: 1 ---
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/story10002/story10002action/10002action1_1")
			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 397-401, warpins: 3 ---
			--- END OF BLOCK #43 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 402-406, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 407-412, warpins: 1 ---
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2103cva")

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 413-418, warpins: 3 ---
			slot16 = 0.25
			--- END OF BLOCK #46 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #47 419-423, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #48 424-511, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[39].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #48 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071002", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #49 512-523, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071002", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #50 524-525, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot16 < slot20 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 526-530, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.duration_ < slot20 + slot15 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 531-534, warpins: 1 ---
			slot16 = slot20
			slot0.duration_ = slot20 + slot15

			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 535-537, warpins: 4 ---
			--- END OF BLOCK #53 ---

			if slot18.prefab_name ~= "" then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 538-543, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.actors_[slot18.prefab_name] ~= nil then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 544-561, warpins: 1 ---
			slot0:RecordAudio("105071002", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot18.prefab_name].transform, "story_v_out_105071", "105071002", "story_v_out_105071.awb"))
			--- END OF BLOCK #55 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #57


			--- BLOCK #56 562-570, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071002", "story_v_out_105071.awb")
			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 571-577, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 578-599, warpins: 3 ---
			slot20 = string.split(slot18, ".")

			--- END OF BLOCK #58 ---

			if 4 > #string.split(slot18, "\n")

			 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 600-603, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if 4 <= #slot20 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 604-604, warpins: 2 ---
			slot16 = slot16*3
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 605-608, warpins: 2 ---
			--- END OF BLOCK #61 ---

			if slot15 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 609-613, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot15 + slot16 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 614-625, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot15)/slot16

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 626-630, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot15 + slot16 <= slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 631-636, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 637-650, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 651-651, warpins: 3 ---
			return 
			--- END OF BLOCK #67 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071003 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071003
		slot1.duration_ = 5
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.166,
			ja = 5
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
			slot0:Play105071004(slot0.Play105071004)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = 0.5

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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013actionlink/1013action4104")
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3104cva")

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 192-197, warpins: 3 ---
			slot10 = 0.25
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071003].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #32 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071003", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #33 291-302, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071003", "story_v_out_105071.awb")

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
			slot0:RecordAudio("105071003", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_105071", "105071003", "story_v_out_105071.awb"))
			--- END OF BLOCK #39 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #41


			--- BLOCK #40 341-349, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071003", "story_v_out_105071.awb")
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
	Play105071004 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071004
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
			slot0:Play105071005(slot0.Play105071005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.10002_tpose.transform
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
			slot0.var_.moveOldPos10002_tpose = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10002_tpose, slot5, slot4)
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
			slot4 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot8, slot7)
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
			slot8 = 0.825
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071004].content)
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
	Play105071005 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071005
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
			slot0:Play105071006(slot0.Play105071006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-81, warpins: 4 ---
			slot4 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot8, slot7)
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
			slot4.localPosition = Vector3.New(0, -0.66, -6.15)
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013action/1013action5_1")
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3104cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
			slot10 = 0.1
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


			--- BLOCK #29 221-308, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071005].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071005", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 309-320, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071005", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 321-322, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 323-327, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 328-331, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 332-334, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 335-340, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 341-358, warpins: 1 ---
			slot0:RecordAudio("105071005", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_105071", "105071005", "story_v_out_105071.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 359-367, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071005", "story_v_out_105071.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 368-374, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 375-396, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 397-400, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 401-401, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 402-405, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 406-410, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 411-422, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 423-427, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 428-433, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 434-447, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 448-448, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play105071006 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071006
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
			slot0:Play105071007(slot0.Play105071007)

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
			slot0.var_.shakeOldPosMainCamera = slot1.localPosition
			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 19-23, warpins: 3 ---
			slot3 = 0.600000023841858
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
			slot1.localPosition = Vector3.New(slot6*0.13, slot6*0.13, slot6*0.13) + slot0.var_.shakeOldPosMainCamera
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
			slot1.localPosition = slot0.var_.shakeOldPosMainCamera

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 63-67, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 68-72, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 73-78, warpins: 1 ---
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013actionlink/1013action459")
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 79-83, warpins: 3 ---
			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 84-88, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 89-94, warpins: 1 ---
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3102cva")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 95-100, warpins: 3 ---
			slot7 = 0.1
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #16 101-105, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #17 106-193, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071006].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071006", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 194-205, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071006", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 206-207, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot7 < slot11 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 208-212, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot11 + slot6 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 213-216, warpins: 1 ---
			slot7 = slot11
			slot0.duration_ = slot11 + slot6

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 217-219, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 220-225, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 226-243, warpins: 1 ---
			slot0:RecordAudio("105071006", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_105071", "105071006", "story_v_out_105071.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 244-252, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071006", "story_v_out_105071.awb")
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 253-259, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 260-281, warpins: 3 ---
			slot11 = string.split(slot9, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot9, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 282-285, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot11 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 286-286, warpins: 2 ---
			slot7 = slot7*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 287-290, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 291-295, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 296-307, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot6)/slot7

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 308-312, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 313-318, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 319-332, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 333-333, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play105071007 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071007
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
			slot0:Play105071008(slot0.Play105071008)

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
			slot0:AudioAction("play", "effect", "se_story_5", "se_story_5_fist", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-30, warpins: 3 ---
			slot3 = slot0.actors_.1013ui_story
			--- END OF BLOCK #3 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 31-35, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 36-40, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 41-49, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot3.GetComponentInChildren(slot3, typeof(CharacterEffect))
			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 50-54, warpins: 4 ---
			slot5 = 0.1
			--- END OF BLOCK #7 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #8 55-59, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #9 60-68, warpins: 1 ---
			slot6 = (slot0.time_ - slot4)/slot5
			--- END OF BLOCK #9 ---

			slot7 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 69-83, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot6)
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 84-88, warpins: 4 ---
			--- END OF BLOCK #11 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 89-94, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 95-99, warpins: 1 ---
			--- END OF BLOCK #13 ---

			slot6 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 100-109, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = 0.5
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 110-118, warpins: 4 ---
			slot6 = manager.ui.mainCamera.transform
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 119-123, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 124-127, warpins: 1 ---
			slot0.var_.shakeOldPosMainCamera = slot6.localPosition
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 128-132, warpins: 3 ---
			slot8 = 0.600000023841858
			--- END OF BLOCK #18 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 133-137, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 138-156, warpins: 1 ---
			slot10, slot11 = math.modf(slot9)
			slot6.localPosition = Vector3.New(slot11*0.13, slot11*0.13, slot11*0.13) + slot0.var_.shakeOldPosMainCamera
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 157-161, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 162-167, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 168-171, warpins: 1 ---
			slot6.localPosition = slot0.var_.shakeOldPosMainCamera
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 172-180, warpins: 3 ---
			slot9 = slot0.actors_.1013ui_story.transform
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 181-185, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 186-189, warpins: 1 ---
			slot0.var_.moveOldPos1013ui_story = slot9.localPosition
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 190-194, warpins: 3 ---
			slot11 = 0.001
			--- END OF BLOCK #27 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 195-199, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 200-238, warpins: 1 ---
			slot9.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot13, slot12)
			slot9.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot9.position.x, manager.ui.mainCamera.transform.position - slot9.position.y, manager.ui.mainCamera.transform.position - slot9.position.z)
			slot9.localEulerAngles.z = 0
			slot9.localEulerAngles.x = 0
			slot9.localEulerAngles = slot9.localEulerAngles
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 239-243, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 244-249, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 250-276, warpins: 1 ---
			slot9.localPosition = Vector3.New(0, 100, 0)
			slot9.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot9.position.x, manager.ui.mainCamera.transform.position - slot9.position.y, manager.ui.mainCamera.transform.position - slot9.position.z)
			slot9.localEulerAngles.z = 0
			slot9.localEulerAngles.x = 0
			slot9.localEulerAngles = slot9.localEulerAngles
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 277-282, warpins: 3 ---
			slot13 = 1.55
			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 283-287, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 288-358, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071007].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 359-380, warpins: 3 ---
			slot17 = string.split(slot15, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot15, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 381-384, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot17 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 385-385, warpins: 2 ---
			slot13 = slot13*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 386-389, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 390-394, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 395-406, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot12)/slot13

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 407-411, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 412-417, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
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
		--- END OF BLOCK #0 ---



	end,
	Play105071008 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071008
		slot1.duration_ = 3.8
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.8,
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
			slot0:Play105071009(slot0.Play105071009)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-81, warpins: 4 ---
			slot4 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot8, slot7)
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
			slot4.localPosition = Vector3.New(0, -0.66, -6.15)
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013action/1013action13_2")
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2102cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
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


			--- BLOCK #29 221-308, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071008", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 309-320, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071008", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 321-322, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 323-327, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 328-331, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 332-334, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 335-340, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 341-358, warpins: 1 ---
			slot0:RecordAudio("105071008", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_105071", "105071008", "story_v_out_105071.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 359-367, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071008", "story_v_out_105071.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 368-374, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 375-396, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 397-400, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 401-401, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 402-405, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 406-410, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 411-422, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 423-427, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 428-433, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 434-447, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 448-448, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071009 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071009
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
			slot0:Play105071010(slot0.Play105071010)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-168, warpins: 4 ---
			slot7 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot7.localPosition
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
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot11, slot10)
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
			slot7.localPosition = Vector3.New(0, 100, 0)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 265-273, warpins: 3 ---
			slot10 = slot0.actors_.10002_tpose.transform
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
			slot0.var_.moveOldPos10002_tpose = slot10.localPosition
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
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10002_tpose, slot14, slot13)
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
			slot10.localPosition = Vector3.New(0, -1.2, -5.8)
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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/story10002/story10002action/10002action3_1")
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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3202cva")

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 402-407, warpins: 3 ---
			slot16 = 0.1
			--- END OF BLOCK #48 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #49 408-412, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #50 413-500, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[39].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071009].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #50 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071009", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #51 501-512, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071009", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #52 513-514, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot16 < slot20 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 515-519, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.duration_ < slot20 + slot15 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 520-523, warpins: 1 ---
			slot16 = slot20
			slot0.duration_ = slot20 + slot15

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 524-526, warpins: 4 ---
			--- END OF BLOCK #55 ---

			if slot18.prefab_name ~= "" then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 527-532, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.actors_[slot18.prefab_name] ~= nil then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 533-550, warpins: 1 ---
			slot0:RecordAudio("105071009", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot18.prefab_name].transform, "story_v_out_105071", "105071009", "story_v_out_105071.awb"))
			--- END OF BLOCK #57 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #59


			--- BLOCK #58 551-559, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071009", "story_v_out_105071.awb")
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 560-566, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 567-588, warpins: 3 ---
			slot20 = string.split(slot18, ".")

			--- END OF BLOCK #60 ---

			if 4 > #string.split(slot18, "\n")

			 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 589-592, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if 4 <= #slot20 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #62 593-593, warpins: 2 ---
			slot16 = slot16*3
			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 594-597, warpins: 2 ---
			--- END OF BLOCK #63 ---

			if slot15 <= slot0.time_ then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #64 598-602, warpins: 1 ---
			--- END OF BLOCK #64 ---

			if slot0.time_ < slot15 + slot16 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 603-614, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot15)/slot16

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 615-619, warpins: 3 ---
			--- END OF BLOCK #66 ---

			if slot15 + slot16 <= slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #67 620-625, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 626-639, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 640-640, warpins: 3 ---
			return 
			--- END OF BLOCK #69 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play105071010 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071010
		slot1.duration_ = 4.366
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.366,
			ja = 3.466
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
			slot0:Play105071011(slot0.Play105071011)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-168, warpins: 4 ---
			slot7 = slot0.actors_.10002_tpose.transform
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
			slot0.var_.moveOldPos10002_tpose = slot7.localPosition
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
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10002_tpose, slot11, slot10)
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
			slot7.localPosition = Vector3.New(0, 100, 0)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 265-273, warpins: 3 ---
			slot10 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot10.localPosition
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
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot14, slot13)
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
			slot10.localPosition = Vector3.New(0, -0.66, -6.15)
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013action/1013action12_1")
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0204cva")

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 402-407, warpins: 3 ---
			slot16 = 0.25
			--- END OF BLOCK #48 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #49 408-412, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #50 413-500, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #50 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071010", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #51 501-512, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071010", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #52 513-514, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot16 < slot20 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 515-519, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.duration_ < slot20 + slot15 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 520-523, warpins: 1 ---
			slot16 = slot20
			slot0.duration_ = slot20 + slot15

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 524-526, warpins: 4 ---
			--- END OF BLOCK #55 ---

			if slot18.prefab_name ~= "" then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 527-532, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.actors_[slot18.prefab_name] ~= nil then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 533-550, warpins: 1 ---
			slot0:RecordAudio("105071010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot18.prefab_name].transform, "story_v_out_105071", "105071010", "story_v_out_105071.awb"))
			--- END OF BLOCK #57 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #59


			--- BLOCK #58 551-559, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071010", "story_v_out_105071.awb")
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 560-566, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 567-588, warpins: 3 ---
			slot20 = string.split(slot18, ".")

			--- END OF BLOCK #60 ---

			if 4 > #string.split(slot18, "\n")

			 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 589-592, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if 4 <= #slot20 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #62 593-593, warpins: 2 ---
			slot16 = slot16*3
			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 594-597, warpins: 2 ---
			--- END OF BLOCK #63 ---

			if slot15 <= slot0.time_ then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #64 598-602, warpins: 1 ---
			--- END OF BLOCK #64 ---

			if slot0.time_ < slot15 + slot16 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 603-614, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot15)/slot16

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 615-619, warpins: 3 ---
			--- END OF BLOCK #66 ---

			if slot15 + slot16 <= slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #67 620-625, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 626-639, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 640-640, warpins: 3 ---
			return 
			--- END OF BLOCK #69 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071011 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071011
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
			slot0:Play105071012(slot0.Play105071012)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-96, warpins: 4 ---
			slot4 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot8, slot7)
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
			slot8 = 1.05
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071011].content)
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
	Play105071012 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071012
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
			slot0:Play105071013(slot0.Play105071013)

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
			slot0:AudioAction("play", "effect", "se_story_5", "se_story_5_wall", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-28, warpins: 3 ---
			slot4 = 0.9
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071012].content)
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
	Play105071013 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071013
		slot1.duration_ = 3.7
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.666,
			ja = 3.7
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
			slot0:Play105071014(slot0.Play105071014)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-81, warpins: 4 ---
			slot4 = slot0.actors_.10002_tpose.transform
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
			slot0.var_.moveOldPos10002_tpose = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10002_tpose, slot8, slot7)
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
			slot4.localPosition = Vector3.New(-0.7, -1.2, -5.8)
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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/story10002/story10002action/10002action1_1")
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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3202cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
			slot10 = 0.225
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


			--- BLOCK #29 221-308, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[39].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071013].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071013", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 309-320, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071013", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 321-322, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 323-327, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 328-331, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 332-334, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 335-340, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 341-358, warpins: 1 ---
			slot0:RecordAudio("105071013", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_105071", "105071013", "story_v_out_105071.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 359-367, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071013", "story_v_out_105071.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 368-374, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 375-396, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 397-400, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 401-401, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 402-405, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 406-410, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 411-422, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 423-427, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 428-433, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 434-447, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 448-448, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071014 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071014
		slot1.duration_ = 8.7
		--- END OF BLOCK #0 ---

		if ({
			zh = 8.7,
			ja = 8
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
			slot0:Play105071015(slot0.Play105071015)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-168, warpins: 4 ---
			slot7 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot7.localPosition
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
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot11, slot10)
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
			slot7.localPosition = Vector3.New(0.7, -0.66, -6.15)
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013action/1013action7_1")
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2104cva")

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 297-302, warpins: 3 ---
			slot13 = 0.7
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071014].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #41 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071014", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #42 396-407, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071014", "story_v_out_105071.awb")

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
			slot0:RecordAudio("105071014", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot15.prefab_name].transform, "story_v_out_105071", "105071014", "story_v_out_105071.awb"))
			--- END OF BLOCK #48 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #50


			--- BLOCK #49 446-454, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071014", "story_v_out_105071.awb")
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
	Play105071015 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071015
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
			slot0:Play105071016(slot0.Play105071016)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
			--- END OF BLOCK #0 ---

			if 2 < slot0.time_ then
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-95, warpins: 4 ---
			slot4 = slot0.bgs_.B01c

			--- END OF BLOCK #12 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #13 96-100, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 101-106, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot6 = if slot4.GetComponent(slot4, "SpriteRenderer")

			 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 107-126, warpins: 1 ---
			slot6.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueB01c = slot6.material.GetColor(slot7, "_Color").a
			slot0.var_.alphaMatValueB01c = slot6.material
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 127-130, warpins: 2 ---
			slot0.var_.alphaOldValueB01c = 1
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 131-135, warpins: 3 ---
			slot6 = 1.5
			--- END OF BLOCK #17 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 136-140, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 141-157, warpins: 1 ---
			slot8 = Mathf.Lerp(slot0.var_.alphaOldValueB01c, 0, (slot0.time_ - slot5)/slot6)
			--- END OF BLOCK #19 ---

			slot9 = if slot0.var_.alphaMatValueB01c then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 158-170, warpins: 1 ---
			slot0.var_.alphaMatValueB01c.GetColor(slot9, "_Color").a = slot8

			slot0.var_.alphaMatValueB01c:SetColor("_Color", slot0.var_.alphaMatValueB01c.GetColor(slot9, "_Color"))

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 171-175, warpins: 4 ---
			--- END OF BLOCK #21 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 176-181, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 182-186, warpins: 1 ---
			--- END OF BLOCK #23 ---

			slot7 = if slot0.var_.alphaMatValueB01c then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 187-200, warpins: 1 ---
			slot0.var_.alphaMatValueB01c.GetColor(slot7, "_Color").a = 0

			slot0.var_.alphaMatValueB01c:SetColor("_Color", slot0.var_.alphaMatValueB01c.GetColor(slot7, "_Color"))

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 201-209, warpins: 4 ---
			slot7 = slot0.bgs_.B01c.transform
			--- END OF BLOCK #25 ---

			if 1.5 < slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 210-214, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 215-218, warpins: 1 ---
			slot0.var_.moveOldPosB01c = slot7.localPosition
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 219-223, warpins: 3 ---
			slot9 = 0.001
			--- END OF BLOCK #28 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 224-228, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 229-247, warpins: 1 ---
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPosB01c, Vector3.New(0, -100, 10), (slot0.time_ - slot8)/slot9)
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 248-252, warpins: 3 ---
			--- END OF BLOCK #31 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 253-258, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 259-265, warpins: 1 ---
			slot7.localPosition = Vector3.New(0, -100, 10)
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 266-271, warpins: 3 ---
			--- END OF BLOCK #34 ---

			if slot0.bgs_.B03f == nil then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 272-303, warpins: 1 ---
			slot11 = Object.Instantiate(slot0.paintGo_)
			slot11.GetComponent(slot11, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot10)
			slot11.name = slot10
			slot11.transform.parent = slot0.stage_.transform
			slot11.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot10] = slot11
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 304-311, warpins: 2 ---
			slot11 = slot0.bgs_.B03f

			--- END OF BLOCK #36 ---

			if 1.5 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #37 312-316, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #38 317-322, warpins: 1 ---
			--- END OF BLOCK #38 ---

			slot13 = if slot11.GetComponent(slot11, "SpriteRenderer")

			 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 323-342, warpins: 1 ---
			slot13.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueB03f = slot13.material.GetColor(slot14, "_Color").a
			slot0.var_.alphaMatValueB03f = slot13.material
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 343-346, warpins: 2 ---
			slot0.var_.alphaOldValueB03f = 0
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 347-351, warpins: 3 ---
			slot13 = 1.5
			--- END OF BLOCK #41 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #42 352-356, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 357-373, warpins: 1 ---
			slot15 = Mathf.Lerp(slot0.var_.alphaOldValueB03f, 1, (slot0.time_ - slot12)/slot13)
			--- END OF BLOCK #43 ---

			slot16 = if slot0.var_.alphaMatValueB03f then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 374-386, warpins: 1 ---
			slot0.var_.alphaMatValueB03f.GetColor(slot16, "_Color").a = slot15

			slot0.var_.alphaMatValueB03f:SetColor("_Color", slot0.var_.alphaMatValueB03f.GetColor(slot16, "_Color"))

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 387-391, warpins: 4 ---
			--- END OF BLOCK #45 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #46 392-397, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 398-402, warpins: 1 ---
			--- END OF BLOCK #47 ---

			slot14 = if slot0.var_.alphaMatValueB03f then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 403-416, warpins: 1 ---
			slot0.var_.alphaMatValueB03f.GetColor(slot14, "_Color").a = 1

			slot0.var_.alphaMatValueB03f:SetColor("_Color", slot0.var_.alphaMatValueB03f.GetColor(slot14, "_Color"))

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 417-421, warpins: 4 ---
			--- END OF BLOCK #49 ---

			if 1.5 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #50 422-426, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #51 427-462, warpins: 1 ---
			slot0.bgs_.B03f.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.B03f.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #51 ---

			slot18 = if slot0.bgs_.B03f:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #52 463-465, warpins: 1 ---
			--- END OF BLOCK #52 ---

			slot19 = if slot18.sprite then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #53 466-496, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if (slot17.transform.localPosition - slot15.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot18.sprite.bounds.size.y < (slot17.transform.localPosition - slot15.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot18.sprite.bounds.size.x then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 497-498, warpins: 1 ---
			--- END OF BLOCK #54 ---

			slot28 = if not slot26 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 499-499, warpins: 2 ---
			slot28 = slot27
			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 500-507, warpins: 2 ---
			slot17.transform.localScale = Vector3.New(slot28, slot28, 0)

			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 508-512, warpins: 3 ---
			--- END OF BLOCK #57 ---

			for slot22, slot23 in pairs(slot0.bgs_)


			LOOP BLOCK #58
			GO OUT TO BLOCK #61


			--- BLOCK #58 513-514, warpins: 1 ---
			--- END OF BLOCK #58 ---

			if slot22 ~= "B03f" then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 515-522, warpins: 1 ---
			slot23.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 523-524, warpins: 3 ---
			--- END OF BLOCK #60 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #57


			--- BLOCK #61 525-533, warpins: 3 ---
			slot15 = slot0.actors_.10002_tpose.transform
			--- END OF BLOCK #61 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 534-538, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 539-542, warpins: 1 ---
			slot0.var_.moveOldPos10002_tpose = slot15.localPosition
			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 543-547, warpins: 3 ---
			slot17 = 0.001
			--- END OF BLOCK #64 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 548-552, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 553-591, warpins: 1 ---
			slot15.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10002_tpose, slot19, slot18)
			slot15.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot15.position.x, manager.ui.mainCamera.transform.position - slot15.position.y, manager.ui.mainCamera.transform.position - slot15.position.z)
			slot15.localEulerAngles.z = 0
			slot15.localEulerAngles.x = 0
			slot15.localEulerAngles = slot15.localEulerAngles
			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 592-596, warpins: 3 ---
			--- END OF BLOCK #67 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #68 597-602, warpins: 1 ---
			--- END OF BLOCK #68 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #69 603-629, warpins: 1 ---
			slot15.localPosition = Vector3.New(0, 100, 0)
			slot15.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot15.position.x, manager.ui.mainCamera.transform.position - slot15.position.y, manager.ui.mainCamera.transform.position - slot15.position.z)
			slot15.localEulerAngles.z = 0
			slot15.localEulerAngles.x = 0
			slot15.localEulerAngles = slot15.localEulerAngles
			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 630-638, warpins: 3 ---
			slot18 = slot0.actors_.1013ui_story.transform
			--- END OF BLOCK #70 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 639-643, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.time_ <= slot19 + slot0 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 644-647, warpins: 1 ---
			slot0.var_.moveOldPos1013ui_story = slot18.localPosition
			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 648-652, warpins: 3 ---
			slot20 = 0.001
			--- END OF BLOCK #73 ---

			if slot19 <= slot0.time_ then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #74 653-657, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if slot0.time_ < slot19 + slot20 then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 658-696, warpins: 1 ---
			slot18.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot22, slot21)
			slot18.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot18.position.x, manager.ui.mainCamera.transform.position - slot18.position.y, manager.ui.mainCamera.transform.position - slot18.position.z)
			slot18.localEulerAngles.z = 0
			slot18.localEulerAngles.x = 0
			slot18.localEulerAngles = slot18.localEulerAngles
			--- END OF BLOCK #75 ---

			FLOW; TARGET BLOCK #76


			--- BLOCK #76 697-701, warpins: 3 ---
			--- END OF BLOCK #76 ---

			if slot19 + slot20 <= slot0.time_ then
			JUMP TO BLOCK #77
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #77 702-707, warpins: 1 ---
			--- END OF BLOCK #77 ---

			if slot0.time_ < slot19 + slot20 + slot0 then
			JUMP TO BLOCK #78
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #78 708-734, warpins: 1 ---
			slot18.localPosition = Vector3.New(0, 100, 0)
			slot18.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot18.position.x, manager.ui.mainCamera.transform.position - slot18.position.y, manager.ui.mainCamera.transform.position - slot18.position.z)
			slot18.localEulerAngles.z = 0
			slot18.localEulerAngles.x = 0
			slot18.localEulerAngles = slot18.localEulerAngles
			--- END OF BLOCK #78 ---

			FLOW; TARGET BLOCK #79


			--- BLOCK #79 735-739, warpins: 3 ---
			--- END OF BLOCK #79 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #80 740-744, warpins: 1 ---
			--- END OF BLOCK #80 ---

			if slot0.time_ <= slot21 + slot0 then
			JUMP TO BLOCK #81
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #81 745-748, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #81 ---

			FLOW; TARGET BLOCK #82


			--- BLOCK #82 749-754, warpins: 3 ---
			--- END OF BLOCK #82 ---

			if slot21 + 2 <= slot0.time_ then
			JUMP TO BLOCK #83
			else
			JUMP TO BLOCK #85
			end


			--- BLOCK #83 755-760, warpins: 1 ---
			--- END OF BLOCK #83 ---

			if slot0.time_ < slot21 + slot22 + slot0 then
			JUMP TO BLOCK #84
			else
			JUMP TO BLOCK #85
			end


			--- BLOCK #84 761-764, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #84 ---

			FLOW; TARGET BLOCK #85


			--- BLOCK #85 765-769, warpins: 3 ---
			--- END OF BLOCK #85 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #86
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #86 770-775, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #86 ---

			FLOW; TARGET BLOCK #87


			--- BLOCK #87 776-781, warpins: 2 ---
			slot24 = 1.4

			--- END OF BLOCK #87 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #88
			else
			JUMP TO BLOCK #90
			end


			--- BLOCK #88 782-786, warpins: 1 ---
			--- END OF BLOCK #88 ---

			if slot0.time_ <= slot23 + slot0 then
			JUMP TO BLOCK #89
			else
			JUMP TO BLOCK #90
			end


			--- BLOCK #89 787-904, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot25 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot25.setOnUpdate(slot25, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot25.setOnComplete(slot25, System.Action(function ()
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071015].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #89 ---

			FLOW; TARGET BLOCK #90


			--- BLOCK #90 905-927, warpins: 3 ---
			slot23 = slot23 + 0.3
			slot28 = string.split(slot26, ".")

			--- END OF BLOCK #90 ---

			if 4 > #string.split(slot26, "\n")

			 then
			JUMP TO BLOCK #91
			else
			JUMP TO BLOCK #92
			end


			--- BLOCK #91 928-931, warpins: 1 ---
			--- END OF BLOCK #91 ---

			if 4 <= #slot28 then
			JUMP TO BLOCK #92
			else
			JUMP TO BLOCK #93
			end


			--- BLOCK #92 932-932, warpins: 2 ---
			slot24 = slot24*3
			--- END OF BLOCK #92 ---

			FLOW; TARGET BLOCK #93


			--- BLOCK #93 933-936, warpins: 2 ---
			--- END OF BLOCK #93 ---

			if slot23 <= slot0.time_ then
			JUMP TO BLOCK #94
			else
			JUMP TO BLOCK #96
			end


			--- BLOCK #94 937-941, warpins: 1 ---
			--- END OF BLOCK #94 ---

			if slot0.time_ < slot23 + slot24 then
			JUMP TO BLOCK #95
			else
			JUMP TO BLOCK #96
			end


			--- BLOCK #95 942-953, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot23)/slot24

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #95 ---

			FLOW; TARGET BLOCK #96


			--- BLOCK #96 954-958, warpins: 3 ---
			--- END OF BLOCK #96 ---

			if slot23 + slot24 <= slot0.time_ then
			JUMP TO BLOCK #97
			else
			JUMP TO BLOCK #99
			end


			--- BLOCK #97 959-964, warpins: 1 ---
			--- END OF BLOCK #97 ---

			if slot0.time_ < slot23 + slot24 + slot0 then
			JUMP TO BLOCK #98
			else
			JUMP TO BLOCK #99
			end


			--- BLOCK #98 965-978, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #98 ---

			FLOW; TARGET BLOCK #99


			--- BLOCK #99 979-979, warpins: 3 ---
			return 
			--- END OF BLOCK #99 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play105071016 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071016
		slot1.duration_ = 5.166
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.566,
			ja = 5.166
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
			slot0:Play105071017(slot0.Play105071017)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-81, warpins: 4 ---
			slot4 = slot0.actors_.10002_tpose.transform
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
			slot0.var_.moveOldPos10002_tpose = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10002_tpose, slot8, slot7)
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
			slot4.localPosition = Vector3.New(-0.7, -1.2, -5.8)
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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/story10002/story10002action/10002action2_1")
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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0103cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
			slot10 = 0.5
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


			--- BLOCK #29 221-308, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[39].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071016].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071016", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 309-320, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071016", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 321-322, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 323-327, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 328-331, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 332-334, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 335-340, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 341-358, warpins: 1 ---
			slot0:RecordAudio("105071016", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_105071", "105071016", "story_v_out_105071.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 359-367, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071016", "story_v_out_105071.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 368-374, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 375-396, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 397-400, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 401-401, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 402-405, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 406-410, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 411-422, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 423-427, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 428-433, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 434-447, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 448-448, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071017 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071017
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
			slot0:Play105071018(slot0.Play105071018)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-81, warpins: 4 ---
			slot4 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot8, slot7)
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
			slot4.localPosition = Vector3.New(0.7, -0.66, -6.15)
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013action/1013action3_1")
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3202cva")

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


			--- BLOCK #29 221-308, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071017].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071017", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 309-320, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071017", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 321-322, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 323-327, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 328-331, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 332-334, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 335-340, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 341-358, warpins: 1 ---
			slot0:RecordAudio("105071017", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_105071", "105071017", "story_v_out_105071.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 359-367, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071017", "story_v_out_105071.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 368-374, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 375-396, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 397-400, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 401-401, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 402-405, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 406-410, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 411-422, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 423-427, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 428-433, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 434-447, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 448-448, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play105071018 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071018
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
			slot0:Play105071019(slot0.Play105071019)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = 0.5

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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/story10002/story10002action/10002action2_2")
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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0102cva")

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 192-197, warpins: 3 ---
			slot10 = 0.1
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[39].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071018].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #32 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071018", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #33 291-302, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071018", "story_v_out_105071.awb")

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
			slot0:RecordAudio("105071018", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_105071", "105071018", "story_v_out_105071.awb"))
			--- END OF BLOCK #39 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #41


			--- BLOCK #40 341-349, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071018", "story_v_out_105071.awb")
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
		--- END OF BLOCK #0 ---



	end,
	Play105071019 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071019
		slot1.duration_ = 7.8
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.8,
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
			slot0:Play105071020(slot0.Play105071020)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-168, warpins: 4 ---
			slot7 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot7.localPosition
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
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot11, slot10)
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
			slot7.localPosition = Vector3.New(0.7, -0.66, -6.15)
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013actionlink/1013action4311")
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3104cva")

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 297-302, warpins: 3 ---
			slot13 = 0.6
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071019].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #41 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071019", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #42 396-407, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071019", "story_v_out_105071.awb")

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
			slot0:RecordAudio("105071019", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot15.prefab_name].transform, "story_v_out_105071", "105071019", "story_v_out_105071.awb"))
			--- END OF BLOCK #48 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #50


			--- BLOCK #49 446-454, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071019", "story_v_out_105071.awb")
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
	Play105071020 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071020
		slot1.duration_ = 1.866
		--- END OF BLOCK #0 ---

		if ({
			zh = 1.866,
			ja = 1.433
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
			slot0:Play105071021(slot0.Play105071021)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = 0.5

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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3203cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 176-181, warpins: 3 ---
			slot9 = 0.075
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[39].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071020].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071020", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 275-286, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071020", "story_v_out_105071.awb")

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
			slot0:RecordAudio("105071020", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_105071", "105071020", "story_v_out_105071.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 325-333, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071020", "story_v_out_105071.awb")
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
	Play105071021 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071021
		slot1.duration_ = 5.833
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.833,
			ja = 5.266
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
			slot0:Play105071022(slot0.Play105071022)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-168, warpins: 4 ---
			slot7 = slot0.actors_.1013ui_story.transform
			--- END OF BLOCK #24 ---

			if 0.033 < slot0.time_ then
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
			slot0.var_.moveOldPos1013ui_story = slot7.localPosition
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 178-182, warpins: 3 ---
			slot9 = 0.5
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
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot11, slot10)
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
			slot7.localPosition = Vector3.New(0, -0.66, -6.15)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 265-273, warpins: 3 ---
			slot10 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot10.localPosition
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
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot14, slot13)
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
			slot10.localPosition = Vector3.New(0.7, -0.66, -6.15)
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013action/1013action11_2")

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 386-394, warpins: 3 ---
			slot14 = slot0.actors_.10002_tpose.transform
			--- END OF BLOCK #45 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 395-399, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 400-403, warpins: 1 ---
			slot0.var_.moveOldPos10002_tpose = slot14.localPosition
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 404-408, warpins: 3 ---
			slot16 = 0.001
			--- END OF BLOCK #48 ---

			if slot15 <= slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 409-413, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ < slot15 + slot16 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 414-452, warpins: 1 ---
			slot14.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10002_tpose, slot18, slot17)
			slot14.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot14.position.x, manager.ui.mainCamera.transform.position - slot14.position.y, manager.ui.mainCamera.transform.position - slot14.position.z)
			slot14.localEulerAngles.z = 0
			slot14.localEulerAngles.x = 0
			slot14.localEulerAngles = slot14.localEulerAngles
			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 453-457, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if slot15 + slot16 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 458-463, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 464-490, warpins: 1 ---
			slot14.localPosition = Vector3.New(0, 100, 0)
			slot14.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot14.position.x, manager.ui.mainCamera.transform.position - slot14.position.y, manager.ui.mainCamera.transform.position - slot14.position.z)
			slot14.localEulerAngles.z = 0
			slot14.localEulerAngles.x = 0
			slot14.localEulerAngles = slot14.localEulerAngles

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 491-495, warpins: 3 ---
			--- END OF BLOCK #54 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 496-500, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 501-506, warpins: 1 ---
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 507-512, warpins: 3 ---
			slot19 = 0.45
			--- END OF BLOCK #57 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #58 513-517, warpins: 1 ---
			--- END OF BLOCK #58 ---

			if slot0.time_ <= slot18 + slot0 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #59 518-605, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071021].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #59 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071021", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #60 606-617, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071021", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #61 618-619, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if slot19 < slot23 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 620-624, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.duration_ < slot23 + slot18 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 625-628, warpins: 1 ---
			slot19 = slot23
			slot0.duration_ = slot23 + slot18

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 629-631, warpins: 4 ---
			--- END OF BLOCK #64 ---

			if slot21.prefab_name ~= "" then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 632-637, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.actors_[slot21.prefab_name] ~= nil then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 638-655, warpins: 1 ---
			slot0:RecordAudio("105071021", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot21.prefab_name].transform, "story_v_out_105071", "105071021", "story_v_out_105071.awb"))
			--- END OF BLOCK #66 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #68


			--- BLOCK #67 656-664, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071021", "story_v_out_105071.awb")
			--- END OF BLOCK #67 ---

			FLOW; TARGET BLOCK #68


			--- BLOCK #68 665-671, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 672-693, warpins: 3 ---
			slot23 = string.split(slot21, ".")

			--- END OF BLOCK #69 ---

			if 4 > #string.split(slot21, "\n")

			 then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #71
			end


			--- BLOCK #70 694-697, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if 4 <= #slot23 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #71 698-698, warpins: 2 ---
			slot19 = slot19*3
			--- END OF BLOCK #71 ---

			FLOW; TARGET BLOCK #72


			--- BLOCK #72 699-702, warpins: 2 ---
			--- END OF BLOCK #72 ---

			if slot18 <= slot0.time_ then
			JUMP TO BLOCK #73
			else
			JUMP TO BLOCK #75
			end


			--- BLOCK #73 703-707, warpins: 1 ---
			--- END OF BLOCK #73 ---

			if slot0.time_ < slot18 + slot19 then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #75
			end


			--- BLOCK #74 708-719, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot18)/slot19

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #74 ---

			FLOW; TARGET BLOCK #75


			--- BLOCK #75 720-724, warpins: 3 ---
			--- END OF BLOCK #75 ---

			if slot18 + slot19 <= slot0.time_ then
			JUMP TO BLOCK #76
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #76 725-730, warpins: 1 ---
			--- END OF BLOCK #76 ---

			if slot0.time_ < slot18 + slot19 + slot0 then
			JUMP TO BLOCK #77
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #77 731-744, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #77 ---

			FLOW; TARGET BLOCK #78


			--- BLOCK #78 745-745, warpins: 3 ---
			return 
			--- END OF BLOCK #78 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071022 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071022
		slot1.duration_ = 7.733
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.733,
			ja = 5.466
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
			slot0:Play105071023(slot0.Play105071023)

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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013action/1013action3_1")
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3204cva")

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 33-38, warpins: 3 ---
			slot4 = 0.6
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071022].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #8 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071022", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #9 132-143, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071022", "story_v_out_105071.awb")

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
			slot0:RecordAudio("105071022", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot6.prefab_name].transform, "story_v_out_105071", "105071022", "story_v_out_105071.awb"))
			--- END OF BLOCK #15 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #17


			--- BLOCK #16 182-190, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071022", "story_v_out_105071.awb")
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
	Play105071023 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071023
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
			slot0:Play105071024(slot0.Play105071024)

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
			slot0:AudioAction("play", "effect", "se_story_5", "se_story_5_stone", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-30, warpins: 3 ---
			slot3 = slot0.actors_.1013ui_story
			--- END OF BLOCK #3 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 31-35, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 36-40, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 41-49, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot3.GetComponentInChildren(slot3, typeof(CharacterEffect))
			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 50-54, warpins: 4 ---
			slot5 = 0.1
			--- END OF BLOCK #7 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #8 55-59, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #9 60-68, warpins: 1 ---
			slot6 = (slot0.time_ - slot4)/slot5
			--- END OF BLOCK #9 ---

			slot7 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 69-83, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot6)
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 84-88, warpins: 4 ---
			--- END OF BLOCK #11 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 89-94, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 95-99, warpins: 1 ---
			--- END OF BLOCK #13 ---

			slot6 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 100-109, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = 0.5
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 110-118, warpins: 4 ---
			slot6 = slot0.actors_.1013ui_story.transform
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 119-123, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 124-127, warpins: 1 ---
			slot0.var_.moveOldPos1013ui_story = slot6.localPosition
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 128-132, warpins: 3 ---
			slot8 = 0.001
			--- END OF BLOCK #18 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 133-137, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 138-176, warpins: 1 ---
			slot6.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot10, slot9)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 177-181, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 182-187, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 188-214, warpins: 1 ---
			slot6.localPosition = Vector3.New(0, 100, 0)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 215-220, warpins: 3 ---
			slot10 = 0.925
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071023].content)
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
	Play105071024 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071024
		slot1.duration_ = 6.733
		--- END OF BLOCK #0 ---

		if ({
			zh = 3.7,
			ja = 6.733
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
			slot0:Play105071025(slot0.Play105071025)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-81, warpins: 4 ---
			slot4 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot8, slot7)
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
			slot4.localPosition = Vector3.New(0, -0.66, -6.15)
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013action/1013action2_1")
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
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
			slot10 = 0.35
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


			--- BLOCK #29 221-308, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071024].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071024", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 309-320, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071024", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 321-322, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot10 < slot14 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 323-327, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.duration_ < slot14 + slot9 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 328-331, warpins: 1 ---
			slot10 = slot14
			slot0.duration_ = slot14 + slot9

			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 332-334, warpins: 4 ---
			--- END OF BLOCK #34 ---

			if slot12.prefab_name ~= "" then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 335-340, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.actors_[slot12.prefab_name] ~= nil then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 341-358, warpins: 1 ---
			slot0:RecordAudio("105071024", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_105071", "105071024", "story_v_out_105071.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 359-367, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071024", "story_v_out_105071.awb")
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 368-374, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 375-396, warpins: 3 ---
			slot14 = string.split(slot12, ".")

			--- END OF BLOCK #39 ---

			if 4 > #string.split(slot12, "\n")

			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 397-400, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if 4 <= #slot14 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 401-401, warpins: 2 ---
			slot10 = slot10*3
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 402-405, warpins: 2 ---
			--- END OF BLOCK #42 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 406-410, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 411-422, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot9)/slot10

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 423-427, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 428-433, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 434-447, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 448-448, warpins: 3 ---
			return 
			--- END OF BLOCK #48 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071025 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071025
		slot1.duration_ = 4.6
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.333,
			ja = 4.6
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
			slot0:Play105071026(slot0.Play105071026)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10002_tpose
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

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-168, warpins: 4 ---
			slot7 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot7.localPosition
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
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot11, slot10)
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
			slot7.localPosition = Vector3.New(0, 100, 0)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 265-273, warpins: 3 ---
			slot10 = slot0.actors_.10002_tpose.transform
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
			slot0.var_.moveOldPos10002_tpose = slot10.localPosition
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
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10002_tpose, slot14, slot13)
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
			slot10.localPosition = Vector3.New(0, -1.2, -5.8)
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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/story10002/story10002action/10002action1_1")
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
			slot0:PlayTimeline("10002_tpose", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2103cva")

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 402-407, warpins: 3 ---
			slot16 = 0.3
			--- END OF BLOCK #48 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #49 408-412, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #50 413-500, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[39].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071025].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #50 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071025", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #51 501-512, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071025", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #52 513-514, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot16 < slot20 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 515-519, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.duration_ < slot20 + slot15 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 520-523, warpins: 1 ---
			slot16 = slot20
			slot0.duration_ = slot20 + slot15

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 524-526, warpins: 4 ---
			--- END OF BLOCK #55 ---

			if slot18.prefab_name ~= "" then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 527-532, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.actors_[slot18.prefab_name] ~= nil then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 533-550, warpins: 1 ---
			slot0:RecordAudio("105071025", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot18.prefab_name].transform, "story_v_out_105071", "105071025", "story_v_out_105071.awb"))
			--- END OF BLOCK #57 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #59


			--- BLOCK #58 551-559, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071025", "story_v_out_105071.awb")
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 560-566, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 567-588, warpins: 3 ---
			slot20 = string.split(slot18, ".")

			--- END OF BLOCK #60 ---

			if 4 > #string.split(slot18, "\n")

			 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 589-592, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if 4 <= #slot20 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #62 593-593, warpins: 2 ---
			slot16 = slot16*3
			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 594-597, warpins: 2 ---
			--- END OF BLOCK #63 ---

			if slot15 <= slot0.time_ then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #64 598-602, warpins: 1 ---
			--- END OF BLOCK #64 ---

			if slot0.time_ < slot15 + slot16 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 603-614, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot15)/slot16

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 615-619, warpins: 3 ---
			--- END OF BLOCK #66 ---

			if slot15 + slot16 <= slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #67 620-625, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 626-639, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 640-640, warpins: 3 ---
			return 
			--- END OF BLOCK #69 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071026 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071026
		slot1.duration_ = 9.366
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.333,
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
			slot0:Play105071027(slot0.Play105071027)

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
			slot0:AudioAction("play", "effect", "se_story", "se_story_robot_short", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-28, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if slot0.actors_.3005_tpose == nil then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 29-69, warpins: 1 ---
			slot4 = Object.Instantiate(Asset.Load("Char/" .. slot3), slot0.stage_.transform)
			slot4.name = slot3
			slot4.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.actors_[slot3] = slot4
			slot4.GetComponentInChildren(slot4, typeof(CharacterEffect)).enabled = true

			--- END OF BLOCK #4 ---

			slot6 = if GameObjectTools.GetOrAddComponent(slot4, typeof(DynamicBoneHelper))
			 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 70-73, warpins: 1 ---
			slot6.EnableDynamicBone(slot6, false)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 74-116, warpins: 2 ---
			slot0:ShowWeapon(slot5.transform, false)

			slot0.var_[slot3 .. "Animator"] = slot5.gameObject:GetComponent(typeof(UnityEngine.Animator))
			slot0.var_[slot3 .. "Animator"].applyRootMotion = true
			slot0.var_[slot3 .. "LipSync"] = slot5.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))
			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 117-124, warpins: 2 ---
			slot4 = slot0.actors_.3005_tpose
			--- END OF BLOCK #7 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #8 125-129, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #9 130-134, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.var_.characterEffect3005_tpose == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 135-143, warpins: 1 ---
			slot0.var_.characterEffect3005_tpose = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 144-148, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #11 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 149-153, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 154-162, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #13 ---

			slot8 = if slot0.var_.characterEffect3005_tpose then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 163-167, warpins: 1 ---
			slot0.var_.characterEffect3005_tpose.fillFlat = false
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 168-172, warpins: 4 ---
			--- END OF BLOCK #15 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 173-178, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 179-183, warpins: 1 ---
			--- END OF BLOCK #17 ---

			slot7 = if slot0.var_.characterEffect3005_tpose then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 184-188, warpins: 1 ---
			slot0.var_.characterEffect3005_tpose.fillFlat = false
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 189-196, warpins: 4 ---
			slot7 = slot0.actors_.10002_tpose
			--- END OF BLOCK #19 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 197-201, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 202-206, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.var_.characterEffect10002_tpose == nil then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 207-215, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose = slot7.GetComponentInChildren(slot7, typeof(CharacterEffect))
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 216-220, warpins: 4 ---
			slot9 = 0.1
			--- END OF BLOCK #23 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 221-225, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 226-234, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #25 ---

			slot11 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 235-249, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot10)
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 250-254, warpins: 4 ---
			--- END OF BLOCK #27 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 255-260, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 261-265, warpins: 1 ---
			--- END OF BLOCK #29 ---

			slot10 = if slot0.var_.characterEffect10002_tpose then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 266-275, warpins: 1 ---
			slot0.var_.characterEffect10002_tpose.fillFlat = true
			slot0.var_.characterEffect10002_tpose.fillRatio = 0.5
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 276-284, warpins: 4 ---
			slot10 = slot0.actors_.10002_tpose.transform
			--- END OF BLOCK #31 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 285-289, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 290-293, warpins: 1 ---
			slot0.var_.moveOldPos10002_tpose = slot10.localPosition
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 294-298, warpins: 3 ---
			slot12 = 0.001
			--- END OF BLOCK #34 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 299-303, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 304-342, warpins: 1 ---
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10002_tpose, slot14, slot13)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 343-347, warpins: 3 ---
			--- END OF BLOCK #37 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 348-353, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 354-380, warpins: 1 ---
			slot10.localPosition = Vector3.New(0, 100, 0)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 381-389, warpins: 3 ---
			slot13 = slot0.actors_.3005_tpose.transform
			--- END OF BLOCK #40 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 390-394, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 395-398, warpins: 1 ---
			slot0.var_.moveOldPos3005_tpose = slot13.localPosition
			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 399-403, warpins: 3 ---
			slot15 = 0.001
			--- END OF BLOCK #43 ---

			if slot14 <= slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 404-408, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ < slot14 + slot15 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 409-447, warpins: 1 ---
			slot13.localPosition = Vector3.Lerp(slot0.var_.moveOldPos3005_tpose, slot17, slot16)
			slot13.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot13.position.x, manager.ui.mainCamera.transform.position - slot13.position.y, manager.ui.mainCamera.transform.position - slot13.position.z)
			slot13.localEulerAngles.z = 0
			slot13.localEulerAngles.x = 0
			slot13.localEulerAngles = slot13.localEulerAngles
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 448-452, warpins: 3 ---
			--- END OF BLOCK #46 ---

			if slot14 + slot15 <= slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 453-458, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 459-485, warpins: 1 ---
			slot13.localPosition = Vector3.New(-0.7, -1.95, -3.4)
			slot13.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot13.position.x, manager.ui.mainCamera.transform.position - slot13.position.y, manager.ui.mainCamera.transform.position - slot13.position.z)
			slot13.localEulerAngles.z = 0
			slot13.localEulerAngles.x = 0
			slot13.localEulerAngles = slot13.localEulerAngles

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 486-490, warpins: 3 ---
			--- END OF BLOCK #49 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 491-495, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 496-501, warpins: 1 ---
			slot0:PlayTimeline("3005_tpose", "StoryTimeline/CharAction/story3005/story3005action/3005action1_1")

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 502-507, warpins: 3 ---
			slot18 = 0.35
			--- END OF BLOCK #52 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #53 508-512, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #54 513-600, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[69].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071026].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #54 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071026", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #55 601-612, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071026", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #56 613-614, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot18 < slot22 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #57 615-619, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if slot0.duration_ < slot22 + slot17 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 620-623, warpins: 1 ---
			slot18 = slot22
			slot0.duration_ = slot22 + slot17

			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 624-626, warpins: 4 ---
			--- END OF BLOCK #59 ---

			if slot20.prefab_name ~= "" then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #60 627-632, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if slot0.actors_[slot20.prefab_name] ~= nil then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 633-650, warpins: 1 ---
			slot0:RecordAudio("105071026", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot20.prefab_name].transform, "story_v_out_105071", "105071026", "story_v_out_105071.awb"))
			--- END OF BLOCK #61 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #63


			--- BLOCK #62 651-659, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071026", "story_v_out_105071.awb")
			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 660-666, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 667-688, warpins: 3 ---
			slot22 = string.split(slot20, ".")

			--- END OF BLOCK #64 ---

			if 4 > #string.split(slot20, "\n")

			 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 689-692, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if 4 <= #slot22 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 693-693, warpins: 2 ---
			slot18 = slot18*3
			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 694-697, warpins: 2 ---
			--- END OF BLOCK #67 ---

			if slot17 <= slot0.time_ then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #68 698-702, warpins: 1 ---
			--- END OF BLOCK #68 ---

			if slot0.time_ < slot17 + slot18 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #69 703-714, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot17)/slot18

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 715-719, warpins: 3 ---
			--- END OF BLOCK #70 ---

			if slot17 + slot18 <= slot0.time_ then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 720-725, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.time_ < slot17 + slot18 + slot0 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 726-739, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 740-740, warpins: 3 ---
			return 
			--- END OF BLOCK #73 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071027 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071027
		slot1.duration_ = 5.433
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.433,
			ja = 4.066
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
			slot0:Play105071028(slot0.Play105071028)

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
			slot0:AudioAction("play", "effect", "se_story", "se_story_robot_short", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-28, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if slot0.actors_.2043_tpose == nil then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 29-69, warpins: 1 ---
			slot4 = Object.Instantiate(Asset.Load("Char/" .. slot3), slot0.stage_.transform)
			slot4.name = slot3
			slot4.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.actors_[slot3] = slot4
			slot4.GetComponentInChildren(slot4, typeof(CharacterEffect)).enabled = true

			--- END OF BLOCK #4 ---

			slot6 = if GameObjectTools.GetOrAddComponent(slot4, typeof(DynamicBoneHelper))
			 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 70-73, warpins: 1 ---
			slot6.EnableDynamicBone(slot6, false)
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 74-116, warpins: 2 ---
			slot0:ShowWeapon(slot5.transform, false)

			slot0.var_[slot3 .. "Animator"] = slot5.gameObject:GetComponent(typeof(UnityEngine.Animator))
			slot0.var_[slot3 .. "Animator"].applyRootMotion = true
			slot0.var_[slot3 .. "LipSync"] = slot5.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))
			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 117-124, warpins: 2 ---
			slot4 = slot0.actors_.2043_tpose
			--- END OF BLOCK #7 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #8 125-129, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #9 130-134, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if slot0.var_.characterEffect2043_tpose == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 135-143, warpins: 1 ---
			slot0.var_.characterEffect2043_tpose = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 144-148, warpins: 4 ---
			slot6 = 0.1
			--- END OF BLOCK #11 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #12 149-153, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 154-162, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #13 ---

			slot8 = if slot0.var_.characterEffect2043_tpose then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 163-167, warpins: 1 ---
			slot0.var_.characterEffect2043_tpose.fillFlat = false
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 168-172, warpins: 4 ---
			--- END OF BLOCK #15 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 173-178, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 179-183, warpins: 1 ---
			--- END OF BLOCK #17 ---

			slot7 = if slot0.var_.characterEffect2043_tpose then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 184-188, warpins: 1 ---
			slot0.var_.characterEffect2043_tpose.fillFlat = false
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 189-196, warpins: 4 ---
			slot7 = slot0.actors_.3005_tpose
			--- END OF BLOCK #19 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 197-201, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 202-206, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.var_.characterEffect3005_tpose == nil then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 207-215, warpins: 1 ---
			slot0.var_.characterEffect3005_tpose = slot7.GetComponentInChildren(slot7, typeof(CharacterEffect))
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 216-220, warpins: 4 ---
			slot9 = 0.1
			--- END OF BLOCK #23 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 221-225, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 226-234, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #25 ---

			slot11 = if slot0.var_.characterEffect3005_tpose then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 235-249, warpins: 1 ---
			slot0.var_.characterEffect3005_tpose.fillFlat = true
			slot0.var_.characterEffect3005_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot10)
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 250-254, warpins: 4 ---
			--- END OF BLOCK #27 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 255-260, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 261-265, warpins: 1 ---
			--- END OF BLOCK #29 ---

			slot10 = if slot0.var_.characterEffect3005_tpose then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 266-275, warpins: 1 ---
			slot0.var_.characterEffect3005_tpose.fillFlat = true
			slot0.var_.characterEffect3005_tpose.fillRatio = 0.5
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 276-284, warpins: 4 ---
			slot10 = slot0.actors_.2043_tpose.transform
			--- END OF BLOCK #31 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 285-289, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 290-293, warpins: 1 ---
			slot0.var_.moveOldPos2043_tpose = slot10.localPosition
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 294-298, warpins: 3 ---
			slot12 = 0.001
			--- END OF BLOCK #34 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 299-303, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 304-342, warpins: 1 ---
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos2043_tpose, slot14, slot13)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 343-347, warpins: 3 ---
			--- END OF BLOCK #37 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 348-353, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 354-380, warpins: 1 ---
			slot10.localPosition = Vector3.New(0.7, -0.95, -2)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 381-385, warpins: 3 ---
			--- END OF BLOCK #40 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 386-390, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 391-396, warpins: 1 ---
			slot0:PlayTimeline("2043_tpose", "StoryTimeline/CharAction/story2043/story2043action/2043action1_1")

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 397-402, warpins: 3 ---
			slot15 = 0.3
			--- END OF BLOCK #43 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #44 403-407, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #45 408-495, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[69].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071027].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #45 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071027", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #46 496-507, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071027", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #47 508-509, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot15 < slot19 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #48 510-514, warpins: 1 ---
			--- END OF BLOCK #48 ---

			if slot0.duration_ < slot19 + slot14 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 515-518, warpins: 1 ---
			slot15 = slot19
			slot0.duration_ = slot19 + slot14

			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 519-521, warpins: 4 ---
			--- END OF BLOCK #50 ---

			if slot17.prefab_name ~= "" then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 522-527, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.actors_[slot17.prefab_name] ~= nil then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 528-545, warpins: 1 ---
			slot0:RecordAudio("105071027", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot17.prefab_name].transform, "story_v_out_105071", "105071027", "story_v_out_105071.awb"))
			--- END OF BLOCK #52 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #54


			--- BLOCK #53 546-554, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071027", "story_v_out_105071.awb")
			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 555-561, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 562-583, warpins: 3 ---
			slot19 = string.split(slot17, ".")

			--- END OF BLOCK #55 ---

			if 4 > #string.split(slot17, "\n")

			 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 584-587, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if 4 <= #slot19 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 588-588, warpins: 2 ---
			slot15 = slot15*3
			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 589-592, warpins: 2 ---
			--- END OF BLOCK #58 ---

			if slot14 <= slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 593-597, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ < slot14 + slot15 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 598-609, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot14)/slot15

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 610-614, warpins: 3 ---
			--- END OF BLOCK #61 ---

			if slot14 + slot15 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 615-620, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 621-634, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 635-635, warpins: 3 ---
			return 
			--- END OF BLOCK #64 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071028 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071028
		slot1.duration_ = 8.1
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.1,
			ja = 8.1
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
			slot0:Play105071029(slot0.Play105071029)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.2043_tpose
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

			if slot0.var_.characterEffect2043_tpose == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect2043_tpose = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect2043_tpose then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect2043_tpose.fillFlat = true
			slot0.var_.characterEffect2043_tpose.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect2043_tpose then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect2043_tpose.fillFlat = true
			slot0.var_.characterEffect2043_tpose.fillRatio = 0.5
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 160-168, warpins: 4 ---
			slot7 = slot0.actors_.3005_tpose.transform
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
			slot0.var_.moveOldPos3005_tpose = slot7.localPosition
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
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPos3005_tpose, slot11, slot10)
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
			slot7.localPosition = Vector3.New(0, 100, 0)
			slot7.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot7.position.x, manager.ui.mainCamera.transform.position - slot7.position.y, manager.ui.mainCamera.transform.position - slot7.position.z)
			slot7.localEulerAngles.z = 0
			slot7.localEulerAngles.x = 0
			slot7.localEulerAngles = slot7.localEulerAngles
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 265-273, warpins: 3 ---
			slot10 = slot0.actors_.2043_tpose.transform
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
			slot0.var_.moveOldPos2043_tpose = slot10.localPosition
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
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos2043_tpose, slot14, slot13)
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
			slot10.localPosition = Vector3.New(0, 100, 0)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 370-378, warpins: 3 ---
			slot13 = slot0.actors_.1013ui_story.transform
			--- END OF BLOCK #42 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 379-383, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 384-387, warpins: 1 ---
			slot0.var_.moveOldPos1013ui_story = slot13.localPosition
			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 388-392, warpins: 3 ---
			slot15 = 0.001
			--- END OF BLOCK #45 ---

			if slot14 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 393-397, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot14 + slot15 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 398-436, warpins: 1 ---
			slot13.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot17, slot16)
			slot13.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot13.position.x, manager.ui.mainCamera.transform.position - slot13.position.y, manager.ui.mainCamera.transform.position - slot13.position.z)
			slot13.localEulerAngles.z = 0
			slot13.localEulerAngles.x = 0
			slot13.localEulerAngles = slot13.localEulerAngles
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 437-441, warpins: 3 ---
			--- END OF BLOCK #48 ---

			if slot14 + slot15 <= slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 442-447, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 448-474, warpins: 1 ---
			slot13.localPosition = Vector3.New(0, -0.66, -6.15)
			slot13.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot13.position.x, manager.ui.mainCamera.transform.position - slot13.position.y, manager.ui.mainCamera.transform.position - slot13.position.z)
			slot13.localEulerAngles.z = 0
			slot13.localEulerAngles.x = 0
			slot13.localEulerAngles = slot13.localEulerAngles

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 475-479, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 480-484, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 485-490, warpins: 1 ---
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/1013/1013action/1013action4_1")
			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 491-495, warpins: 3 ---
			--- END OF BLOCK #54 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 496-500, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 501-506, warpins: 1 ---
			slot0:PlayTimeline("1013ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3104cva")

			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 507-512, warpins: 3 ---
			slot19 = 0.55
			--- END OF BLOCK #57 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #58 513-517, warpins: 1 ---
			--- END OF BLOCK #58 ---

			if slot0.time_ <= slot18 + slot0 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #59 518-605, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071028].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #59 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071028", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #60 606-617, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071028", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #61 618-619, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if slot19 < slot23 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 620-624, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.duration_ < slot23 + slot18 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 625-628, warpins: 1 ---
			slot19 = slot23
			slot0.duration_ = slot23 + slot18

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 629-631, warpins: 4 ---
			--- END OF BLOCK #64 ---

			if slot21.prefab_name ~= "" then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 632-637, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.actors_[slot21.prefab_name] ~= nil then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 638-655, warpins: 1 ---
			slot0:RecordAudio("105071028", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot21.prefab_name].transform, "story_v_out_105071", "105071028", "story_v_out_105071.awb"))
			--- END OF BLOCK #66 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #68


			--- BLOCK #67 656-664, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071028", "story_v_out_105071.awb")
			--- END OF BLOCK #67 ---

			FLOW; TARGET BLOCK #68


			--- BLOCK #68 665-671, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 672-693, warpins: 3 ---
			slot23 = string.split(slot21, ".")

			--- END OF BLOCK #69 ---

			if 4 > #string.split(slot21, "\n")

			 then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #71
			end


			--- BLOCK #70 694-697, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if 4 <= #slot23 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #71 698-698, warpins: 2 ---
			slot19 = slot19*3
			--- END OF BLOCK #71 ---

			FLOW; TARGET BLOCK #72


			--- BLOCK #72 699-702, warpins: 2 ---
			--- END OF BLOCK #72 ---

			if slot18 <= slot0.time_ then
			JUMP TO BLOCK #73
			else
			JUMP TO BLOCK #75
			end


			--- BLOCK #73 703-707, warpins: 1 ---
			--- END OF BLOCK #73 ---

			if slot0.time_ < slot18 + slot19 then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #75
			end


			--- BLOCK #74 708-719, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot18)/slot19

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #74 ---

			FLOW; TARGET BLOCK #75


			--- BLOCK #75 720-724, warpins: 3 ---
			--- END OF BLOCK #75 ---

			if slot18 + slot19 <= slot0.time_ then
			JUMP TO BLOCK #76
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #76 725-730, warpins: 1 ---
			--- END OF BLOCK #76 ---

			if slot0.time_ < slot18 + slot19 + slot0 then
			JUMP TO BLOCK #77
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #77 731-744, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #77 ---

			FLOW; TARGET BLOCK #78


			--- BLOCK #78 745-745, warpins: 3 ---
			return 
			--- END OF BLOCK #78 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play105071029 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071029
		slot1.duration_ = 9
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play105071030(slot0.Play105071030)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1013ui_story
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

			if slot0.var_.characterEffect1013ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1013ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1013ui_story.fillFlat = true
			slot0.var_.characterEffect1013ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-96, warpins: 4 ---
			slot4 = slot0.actors_.1013ui_story.transform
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
			slot0.var_.moveOldPos1013ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1013ui_story, slot8, slot7)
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


			--- BLOCK #21 193-197, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 198-202, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 203-215, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 216-220, warpins: 3 ---
			slot8 = 2
			--- END OF BLOCK #24 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 221-225, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 226-245, warpins: 1 ---
			Color.New(0, 0, 0).a = Mathf.Lerp(0, 1, (slot0.time_ - slot7)/slot8)
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 246-250, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 251-256, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 257-267, warpins: 1 ---
			Color.New(0, 0, 0).a = 1
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 268-272, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 273-277, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 278-290, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 291-295, warpins: 3 ---
			slot10 = 2
			--- END OF BLOCK #33 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 296-300, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 301-320, warpins: 1 ---
			Color.New(0, 0, 0).a = Mathf.Lerp(1, 0, (slot0.time_ - slot9)/slot10)
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 321-325, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 326-331, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 332-346, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(0, 0, 0).a = 0
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 347-352, warpins: 3 ---
			--- END OF BLOCK #39 ---

			if slot0.bgs_.S0507 == nil then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 353-384, warpins: 1 ---
			slot12 = Object.Instantiate(slot0.paintGo_)
			slot12.GetComponent(slot12, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot11)
			slot12.name = slot11
			slot12.transform.parent = slot0.stage_.transform
			slot12.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot11] = slot12
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 385-389, warpins: 2 ---
			--- END OF BLOCK #41 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #42 390-394, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #43 395-430, warpins: 1 ---
			slot0.bgs_.S0507.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.S0507.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #43 ---

			slot16 = if slot0.bgs_.S0507:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #44 431-433, warpins: 1 ---
			--- END OF BLOCK #44 ---

			slot17 = if slot16.sprite then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #45 434-464, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if (slot15.transform.localPosition - slot13.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot16.sprite.bounds.size.y < (slot15.transform.localPosition - slot13.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot16.sprite.bounds.size.x then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 465-466, warpins: 1 ---
			--- END OF BLOCK #46 ---

			slot26 = if not slot24 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 467-467, warpins: 2 ---
			slot26 = slot25
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 468-475, warpins: 2 ---
			slot15.transform.localScale = Vector3.New(slot26, slot26, 0)

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 476-480, warpins: 3 ---
			--- END OF BLOCK #49 ---

			for slot20, slot21 in pairs(slot0.bgs_)


			LOOP BLOCK #50
			GO OUT TO BLOCK #53


			--- BLOCK #50 481-482, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot20 ~= "S0507" then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 483-490, warpins: 1 ---
			slot21.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 491-492, warpins: 3 ---
			--- END OF BLOCK #52 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #49


			--- BLOCK #53 493-501, warpins: 3 ---
			slot13 = slot0.bgs_.S0507.transform
			--- END OF BLOCK #53 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 502-506, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 507-510, warpins: 1 ---
			slot0.var_.moveOldPosS0507 = slot13.localPosition
			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 511-515, warpins: 3 ---
			slot15 = 0.001
			--- END OF BLOCK #56 ---

			if slot14 <= slot0.time_ then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #57 516-520, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if slot0.time_ < slot14 + slot15 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 521-539, warpins: 1 ---
			slot13.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0507, Vector3.New(4.65, 3.19, -4.27), (slot0.time_ - slot14)/slot15)
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 540-544, warpins: 3 ---
			--- END OF BLOCK #59 ---

			if slot14 + slot15 <= slot0.time_ then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #60 545-550, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 551-557, warpins: 1 ---
			slot13.localPosition = Vector3.New(4.65, 3.19, -4.27)
			--- END OF BLOCK #61 ---

			FLOW; TARGET BLOCK #62


			--- BLOCK #62 558-566, warpins: 3 ---
			slot16 = slot0.bgs_.S0507.transform
			--- END OF BLOCK #62 ---

			if 2.01666666666667 < slot0.time_ then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #63 567-571, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #64 572-575, warpins: 1 ---
			slot0.var_.moveOldPosS0507 = slot16.localPosition
			--- END OF BLOCK #64 ---

			FLOW; TARGET BLOCK #65


			--- BLOCK #65 576-580, warpins: 3 ---
			slot18 = 4
			--- END OF BLOCK #65 ---

			if slot17 <= slot0.time_ then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #66 581-585, warpins: 1 ---
			--- END OF BLOCK #66 ---

			if slot0.time_ < slot17 + slot18 then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #67 586-604, warpins: 1 ---
			slot16.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0507, Vector3.New(4.65, 3.19, -3.01), (slot0.time_ - slot17)/slot18)
			--- END OF BLOCK #67 ---

			FLOW; TARGET BLOCK #68


			--- BLOCK #68 605-609, warpins: 3 ---
			--- END OF BLOCK #68 ---

			if slot17 + slot18 <= slot0.time_ then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #71
			end


			--- BLOCK #69 610-615, warpins: 1 ---
			--- END OF BLOCK #69 ---

			if slot0.time_ < slot17 + slot18 + slot0 then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #71
			end


			--- BLOCK #70 616-622, warpins: 1 ---
			slot16.localPosition = Vector3.New(4.65, 3.19, -3.01)

			--- END OF BLOCK #70 ---

			FLOW; TARGET BLOCK #71


			--- BLOCK #71 623-627, warpins: 3 ---
			--- END OF BLOCK #71 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 628-633, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 634-639, warpins: 2 ---
			slot20 = 0.6

			--- END OF BLOCK #73 ---

			if 4 < slot0.time_ then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #74 640-644, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if slot0.time_ <= slot19 + slot0 then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 645-762, warpins: 1 ---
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

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071029].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #75 ---

			FLOW; TARGET BLOCK #76


			--- BLOCK #76 763-785, warpins: 3 ---
			slot19 = slot19 + 0.3
			slot24 = string.split(slot22, ".")

			--- END OF BLOCK #76 ---

			if 4 > #string.split(slot22, "\n")

			 then
			JUMP TO BLOCK #77
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #77 786-789, warpins: 1 ---
			--- END OF BLOCK #77 ---

			if 4 <= #slot24 then
			JUMP TO BLOCK #78
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #78 790-790, warpins: 2 ---
			slot20 = slot20*3
			--- END OF BLOCK #78 ---

			FLOW; TARGET BLOCK #79


			--- BLOCK #79 791-794, warpins: 2 ---
			--- END OF BLOCK #79 ---

			if slot19 <= slot0.time_ then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #80 795-799, warpins: 1 ---
			--- END OF BLOCK #80 ---

			if slot0.time_ < slot19 + slot20 then
			JUMP TO BLOCK #81
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #81 800-811, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot19)/slot20

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #81 ---

			FLOW; TARGET BLOCK #82


			--- BLOCK #82 812-816, warpins: 3 ---
			--- END OF BLOCK #82 ---

			if slot19 + slot20 <= slot0.time_ then
			JUMP TO BLOCK #83
			else
			JUMP TO BLOCK #85
			end


			--- BLOCK #83 817-822, warpins: 1 ---
			--- END OF BLOCK #83 ---

			if slot0.time_ < slot19 + slot20 + slot0 then
			JUMP TO BLOCK #84
			else
			JUMP TO BLOCK #85
			end


			--- BLOCK #84 823-836, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #84 ---

			FLOW; TARGET BLOCK #85


			--- BLOCK #85 837-837, warpins: 3 ---
			return 
			--- END OF BLOCK #85 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play105071030 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071030
		slot1.duration_ = 7.533
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.466,
			ja = 7.533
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
			slot0:Play105071031(slot0.Play105071031)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.8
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[39].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_Jolin")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071030].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071030", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 114-125, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071030", "story_v_out_105071.awb")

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
			slot0:RecordAudio("105071030", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_105071", "105071030", "story_v_out_105071.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 164-172, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071030", "story_v_out_105071.awb")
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
	Play105071031 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071031
		slot1.duration_ = 4.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.3,
			ja = 3.3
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
			slot0:Play105071032(slot0.Play105071032)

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


			--- BLOCK #2 12-113, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[39].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_Jolin")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071031].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071031", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 114-125, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071031", "story_v_out_105071.awb")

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
			slot0:RecordAudio("105071031", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_105071", "105071031", "story_v_out_105071.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 164-172, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071031", "story_v_out_105071.awb")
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
	Play105071032 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 105071032
		slot1.duration_ = 12.166
		--- END OF BLOCK #0 ---

		if ({
			zh = 11.133,
			ja = 12.166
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
			Color.New(0, 0, 0).a = Mathf.Lerp(0, 1, (slot0.time_ - slot1)/slot2)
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


			--- BLOCK #8 65-75, warpins: 1 ---
			Color.New(0, 0, 0).a = 1
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 76-80, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 81-85, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 86-98, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 99-103, warpins: 3 ---
			slot4 = 2
			--- END OF BLOCK #12 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 104-108, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 109-128, warpins: 1 ---
			Color.New(0, 0, 0).a = Mathf.Lerp(1, 0, (slot0.time_ - slot3)/slot4)
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 129-133, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 134-139, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 140-154, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(0, 0, 0).a = 0
			slot0.mask_.color = Color.New(0, 0, 0)
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 155-159, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #19 160-164, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #20 165-200, warpins: 1 ---
			slot0.bgs_.S0507.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.S0507.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #20 ---

			slot9 = if slot0.bgs_.S0507:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #21 201-203, warpins: 1 ---
			--- END OF BLOCK #21 ---

			slot10 = if slot9.sprite then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #22 204-234, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot9.sprite.bounds.size.y < (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot9.sprite.bounds.size.x then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 235-236, warpins: 1 ---
			--- END OF BLOCK #23 ---

			slot19 = if not slot17 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 237-237, warpins: 2 ---
			slot19 = slot18
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 238-245, warpins: 2 ---
			slot8.transform.localScale = Vector3.New(slot19, slot19, 0)

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 246-250, warpins: 3 ---
			--- END OF BLOCK #26 ---

			for slot13, slot14 in pairs(slot0.bgs_)


			LOOP BLOCK #27
			GO OUT TO BLOCK #30


			--- BLOCK #27 251-252, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot13 ~= "S0507" then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 253-260, warpins: 1 ---
			slot14.transform.localPosition = Vector3.New(0, 100, 0)

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 261-262, warpins: 3 ---
			--- END OF BLOCK #29 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #30 263-267, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 268-273, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 274-279, warpins: 2 ---
			slot7 = 0.85

			--- END OF BLOCK #32 ---

			if 4 < slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #33 280-284, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #34 285-418, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot8 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot8.setOnUpdate(slot8, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot8.setOnComplete(slot8, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[35].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[105071032].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #34 ---

			if manager.audio:GetVoiceLength("story_v_out_105071", "105071032", "story_v_out_105071.awb")
			 ~= 0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #35 419-430, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_105071", "105071032", "story_v_out_105071.awb")

			/1000 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #36 431-432, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot7 < slot12 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 433-437, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.duration_ < slot12 + slot6 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 438-441, warpins: 1 ---
			slot7 = slot12
			slot0.duration_ = slot12 + slot6

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 442-444, warpins: 4 ---
			--- END OF BLOCK #39 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 445-450, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 451-468, warpins: 1 ---
			slot0:RecordAudio("105071032", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_105071", "105071032", "story_v_out_105071.awb"))
			--- END OF BLOCK #41 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #43


			--- BLOCK #42 469-477, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_105071", "105071032", "story_v_out_105071.awb")
			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 478-485, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 486-508, warpins: 3 ---
			slot6 = slot6 + 0.3
			slot11 = string.split(slot9, ".")

			--- END OF BLOCK #44 ---

			if 4 > #string.split(slot9, "\n")

			 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 509-512, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if 4 <= #slot11 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 513-513, warpins: 2 ---
			slot7 = slot7*3
			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 514-517, warpins: 2 ---
			--- END OF BLOCK #47 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #48 518-522, warpins: 1 ---
			--- END OF BLOCK #48 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 523-534, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot6)/slot7

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 535-539, warpins: 3 ---
			--- END OF BLOCK #50 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 540-545, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 546-559, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 560-560, warpins: 3 ---
			return 
			--- END OF BLOCK #53 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	assets = {
		"Textures/Story/Background/B01c",
		"Textures/Story/Background/B03f",
		"Textures/Story/Background/S0507"
	},
	voices = {
		"story_v_out_105071.awb"
	}
}
--- END OF BLOCK #0 ---



