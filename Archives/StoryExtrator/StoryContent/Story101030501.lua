--- BLOCK #0 1-47, warpins: 1 ---
return {
	Play103051001 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051001
		slot1.duration_ = 6.333
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.366,
			ja = 6.333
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
			slot0:Play103051002(slot0.Play103051002)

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
			slot0:AudioAction("play", "music", "bgm_story_v1_battleground_1", "bgm_story_v1_battleground_1", "bgm_story_v1_battleground_1")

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
			slot0:AudioAction("play", "effect", "se_story_v1_environment_factory", "se_story_v1_environment_factory", "se_story_v1_environment_factory")

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 45-50, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot0.actors_.1019ui_story == nil then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #7 51-91, warpins: 1 ---
			slot6 = Object.Instantiate(Asset.Load("Char/" .. slot5), slot0.stage_.transform)
			slot6.name = slot5
			slot6.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.actors_[slot5] = slot6
			slot6.GetComponentInChildren(slot6, typeof(CharacterEffect)).enabled = true

			--- END OF BLOCK #7 ---

			slot8 = if GameObjectTools.GetOrAddComponent(slot6, typeof(DynamicBoneHelper))
			 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 92-95, warpins: 1 ---
			slot8.EnableDynamicBone(slot8, false)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 96-138, warpins: 2 ---
			slot0:ShowWeapon(slot7.transform, false)

			slot0.var_[slot5 .. "Animator"] = slot7.gameObject:GetComponent(typeof(UnityEngine.Animator))
			slot0.var_[slot5 .. "Animator"].applyRootMotion = true
			slot0.var_[slot5 .. "LipSync"] = slot7.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))
			--- END OF BLOCK #9 ---

			FLOW; TARGET BLOCK #10


			--- BLOCK #10 139-146, warpins: 2 ---
			slot6 = slot0.actors_.1019ui_story
			--- END OF BLOCK #10 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #11 147-151, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #12 152-156, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.var_.characterEffect1019ui_story == nil then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 157-165, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story = slot6.GetComponentInChildren(slot6, typeof(CharacterEffect))
			--- END OF BLOCK #13 ---

			FLOW; TARGET BLOCK #14


			--- BLOCK #14 166-170, warpins: 4 ---
			slot8 = 0.1
			--- END OF BLOCK #14 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #15 171-175, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 176-184, warpins: 1 ---
			slot9 = (slot0.time_ - slot7)/slot8
			--- END OF BLOCK #16 ---

			slot10 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 185-189, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = false
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 190-194, warpins: 4 ---
			--- END OF BLOCK #18 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 195-200, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 201-205, warpins: 1 ---
			--- END OF BLOCK #20 ---

			slot9 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 206-210, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = false
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 211-216, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot0.bgs_.B07b == nil then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 217-248, warpins: 1 ---
			slot10 = Object.Instantiate(slot0.paintGo_)
			slot10.GetComponent(slot10, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot9)
			slot10.name = slot9
			slot10.transform.parent = slot0.stage_.transform
			slot10.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot9] = slot10
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 249-256, warpins: 2 ---
			slot10 = slot0.bgs_.B07b

			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #25 257-261, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #26 262-267, warpins: 1 ---
			--- END OF BLOCK #26 ---

			slot12 = if slot10.GetComponent(slot10, "SpriteRenderer")

			 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 268-287, warpins: 1 ---
			slot12.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueB07b = slot12.material.GetColor(slot13, "_Color").a
			slot0.var_.alphaMatValueB07b = slot12.material
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 288-291, warpins: 2 ---
			slot0.var_.alphaOldValueB07b = 0
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 292-296, warpins: 3 ---
			slot12 = 1.5
			--- END OF BLOCK #29 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #30 297-301, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 302-318, warpins: 1 ---
			slot14 = Mathf.Lerp(slot0.var_.alphaOldValueB07b, 1, (slot0.time_ - slot11)/slot12)
			--- END OF BLOCK #31 ---

			slot15 = if slot0.var_.alphaMatValueB07b then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 319-331, warpins: 1 ---
			slot0.var_.alphaMatValueB07b.GetColor(slot15, "_Color").a = slot14

			slot0.var_.alphaMatValueB07b:SetColor("_Color", slot0.var_.alphaMatValueB07b.GetColor(slot15, "_Color"))

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 332-336, warpins: 4 ---
			--- END OF BLOCK #33 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #34 337-342, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 343-347, warpins: 1 ---
			--- END OF BLOCK #35 ---

			slot13 = if slot0.var_.alphaMatValueB07b then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 348-361, warpins: 1 ---
			slot0.var_.alphaMatValueB07b.GetColor(slot13, "_Color").a = 1

			slot0.var_.alphaMatValueB07b:SetColor("_Color", slot0.var_.alphaMatValueB07b.GetColor(slot13, "_Color"))

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 362-366, warpins: 4 ---
			--- END OF BLOCK #37 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #38 367-371, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #39 372-407, warpins: 1 ---
			slot0.bgs_.B07b.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.B07b.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #39 ---

			slot17 = if slot0.bgs_.B07b:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #40 408-410, warpins: 1 ---
			--- END OF BLOCK #40 ---

			slot18 = if slot17.sprite then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #41 411-441, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if (slot16.transform.localPosition - slot14.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot17.sprite.bounds.size.y < (slot16.transform.localPosition - slot14.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot17.sprite.bounds.size.x then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 442-443, warpins: 1 ---
			--- END OF BLOCK #42 ---

			slot27 = if not slot25 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 444-444, warpins: 2 ---
			slot27 = slot26
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 445-452, warpins: 2 ---
			slot16.transform.localScale = Vector3.New(slot27, slot27, 0)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 453-457, warpins: 3 ---
			--- END OF BLOCK #45 ---

			for slot21, slot22 in pairs(slot0.bgs_)


			LOOP BLOCK #46
			GO OUT TO BLOCK #49


			--- BLOCK #46 458-459, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot21 ~= "B07b" then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 460-467, warpins: 1 ---
			slot22.transform.localPosition = Vector3.New(0, 100, 0)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 468-469, warpins: 3 ---
			--- END OF BLOCK #48 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #45


			--- BLOCK #49 470-474, warpins: 3 ---
			--- END OF BLOCK #49 ---

			if 1.5 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 475-479, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 480-485, warpins: 1 ---
			slot0:PlayTimeline("1019ui_story", "StoryTimeline/CharAction/1019/1019action/1019action2_1")

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 486-494, warpins: 3 ---
			slot15 = slot0.actors_.1019ui_story.transform
			--- END OF BLOCK #52 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 495-499, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 500-503, warpins: 1 ---
			slot0.var_.moveOldPos1019ui_story = slot15.localPosition
			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 504-508, warpins: 3 ---
			slot17 = 0.001
			--- END OF BLOCK #55 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 509-513, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 514-552, warpins: 1 ---
			slot15.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1019ui_story, slot19, slot18)
			slot15.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot15.position.x, manager.ui.mainCamera.transform.position - slot15.position.y, manager.ui.mainCamera.transform.position - slot15.position.z)
			slot15.localEulerAngles.z = 0
			slot15.localEulerAngles.x = 0
			slot15.localEulerAngles = slot15.localEulerAngles
			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 553-557, warpins: 3 ---
			--- END OF BLOCK #58 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 558-563, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 564-590, warpins: 1 ---
			slot15.localPosition = Vector3.New(0, -1.08, -5.9)
			slot15.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot15.position.x, manager.ui.mainCamera.transform.position - slot15.position.y, manager.ui.mainCamera.transform.position - slot15.position.z)
			slot15.localEulerAngles.z = 0
			slot15.localEulerAngles.x = 0
			slot15.localEulerAngles = slot15.localEulerAngles
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 591-595, warpins: 3 ---
			--- END OF BLOCK #61 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 596-600, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ <= slot18 + slot0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 601-604, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 605-610, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot18 + 2 <= slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 611-616, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ < slot18 + slot19 + slot0 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 617-620, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 621-625, warpins: 3 ---
			--- END OF BLOCK #67 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #68 626-630, warpins: 1 ---
			--- END OF BLOCK #68 ---

			if slot0.time_ <= slot20 + slot0 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #69 631-636, warpins: 1 ---
			slot0:PlayTimeline("1019ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0102cva")
			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 637-641, warpins: 3 ---
			--- END OF BLOCK #70 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #71 642-647, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #71 ---

			FLOW; TARGET BLOCK #72


			--- BLOCK #72 648-653, warpins: 2 ---
			slot22 = 0.225

			--- END OF BLOCK #72 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #73
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #73 654-658, warpins: 1 ---
			--- END OF BLOCK #73 ---

			if slot0.time_ <= slot21 + slot0 then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #74 659-792, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot23 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot23.setOnUpdate(slot23, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot23.setOnComplete(slot23, System.Action(function ()
				--- BLOCK #0 1-15, warpins: 1 ---
				LeanTween.cancel(slot0.dialog_)
				slot0.dialog_:setOnUpdate(nil):setOnComplete(nil)

				return 
				--- END OF BLOCK #0 ---



			end))

			slot0.duration_ = slot0.duration_ + 0.3

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[13].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #74 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051001", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #83
			end


			--- BLOCK #75 793-804, warpins: 1 ---
			--- END OF BLOCK #75 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051001", "story_v_out_103051.awb")

			/1000 then
			JUMP TO BLOCK #76
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #76 805-806, warpins: 1 ---
			--- END OF BLOCK #76 ---

			if slot22 < slot27 then
			JUMP TO BLOCK #77
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #77 807-811, warpins: 1 ---
			--- END OF BLOCK #77 ---

			if slot0.duration_ < slot27 + slot21 then
			JUMP TO BLOCK #78
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #78 812-815, warpins: 1 ---
			slot22 = slot27
			slot0.duration_ = slot27 + slot21

			--- END OF BLOCK #78 ---

			FLOW; TARGET BLOCK #79


			--- BLOCK #79 816-818, warpins: 4 ---
			--- END OF BLOCK #79 ---

			if slot25.prefab_name ~= "" then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #80 819-824, warpins: 1 ---
			--- END OF BLOCK #80 ---

			if slot0.actors_[slot25.prefab_name] ~= nil then
			JUMP TO BLOCK #81
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #81 825-842, warpins: 1 ---
			slot0:RecordAudio("103051001", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot25.prefab_name].transform, "story_v_out_103051", "103051001", "story_v_out_103051.awb"))
			--- END OF BLOCK #81 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #83


			--- BLOCK #82 843-851, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051001", "story_v_out_103051.awb")
			--- END OF BLOCK #82 ---

			FLOW; TARGET BLOCK #83


			--- BLOCK #83 852-859, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #83 ---

			FLOW; TARGET BLOCK #84


			--- BLOCK #84 860-882, warpins: 3 ---
			slot21 = slot21 + 0.3
			slot26 = string.split(slot24, ".")

			--- END OF BLOCK #84 ---

			if 4 > #string.split(slot24, "\n")

			 then
			JUMP TO BLOCK #85
			else
			JUMP TO BLOCK #86
			end


			--- BLOCK #85 883-886, warpins: 1 ---
			--- END OF BLOCK #85 ---

			if 4 <= #slot26 then
			JUMP TO BLOCK #86
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #86 887-887, warpins: 2 ---
			slot22 = slot22*3
			--- END OF BLOCK #86 ---

			FLOW; TARGET BLOCK #87


			--- BLOCK #87 888-891, warpins: 2 ---
			--- END OF BLOCK #87 ---

			if slot21 <= slot0.time_ then
			JUMP TO BLOCK #88
			else
			JUMP TO BLOCK #90
			end


			--- BLOCK #88 892-896, warpins: 1 ---
			--- END OF BLOCK #88 ---

			if slot0.time_ < slot21 + slot22 then
			JUMP TO BLOCK #89
			else
			JUMP TO BLOCK #90
			end


			--- BLOCK #89 897-908, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot21)/slot22

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #89 ---

			FLOW; TARGET BLOCK #90


			--- BLOCK #90 909-913, warpins: 3 ---
			--- END OF BLOCK #90 ---

			if slot21 + slot22 <= slot0.time_ then
			JUMP TO BLOCK #91
			else
			JUMP TO BLOCK #93
			end


			--- BLOCK #91 914-919, warpins: 1 ---
			--- END OF BLOCK #91 ---

			if slot0.time_ < slot21 + slot22 + slot0 then
			JUMP TO BLOCK #92
			else
			JUMP TO BLOCK #93
			end


			--- BLOCK #92 920-933, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #92 ---

			FLOW; TARGET BLOCK #93


			--- BLOCK #93 934-934, warpins: 3 ---
			return 
			--- END OF BLOCK #93 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play103051002 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051002
		slot1.duration_ = 8.066
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.2,
			ja = 8.066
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
			slot0:Play103051003(slot0.Play103051003)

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
			slot0:AudioAction("play", "effect", "se_story_3", "se_story_3_wrongpassword", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-30, warpins: 3 ---
			slot3 = slot0.actors_.1019ui_story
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

			if slot0.var_.characterEffect1019ui_story == nil then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 41-49, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story = slot3.GetComponentInChildren(slot3, typeof(CharacterEffect))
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

			slot7 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 69-83, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = true
			slot0.var_.characterEffect1019ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot6)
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

			slot6 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 100-109, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = true
			slot0.var_.characterEffect1019ui_story.fillRatio = 0.5
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 110-115, warpins: 4 ---
			slot7 = 0.525
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #16 116-120, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #17 121-208, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[51].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #17 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051002", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #18 209-220, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051002", "story_v_out_103051.awb")

			/1000 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 221-222, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot7 < slot11 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 223-227, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.duration_ < slot11 + slot6 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 228-231, warpins: 1 ---
			slot7 = slot11
			slot0.duration_ = slot11 + slot6

			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 232-234, warpins: 4 ---
			--- END OF BLOCK #22 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 235-240, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 241-258, warpins: 1 ---
			slot0:RecordAudio("103051002", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_103051", "103051002", "story_v_out_103051.awb"))
			--- END OF BLOCK #24 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #26


			--- BLOCK #25 259-267, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051002", "story_v_out_103051.awb")
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 268-274, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 275-296, warpins: 3 ---
			slot11 = string.split(slot9, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot9, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 297-300, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot11 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 301-301, warpins: 2 ---
			slot7 = slot7*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 302-305, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 306-310, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 311-322, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot6)/slot7

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 323-327, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 328-333, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 334-347, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 348-348, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play103051003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051003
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
			slot0:Play103051004(slot0.Play103051004)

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


			--- BLOCK #4 95-102, warpins: 2 ---
			slot2 = slot0.actors_.1084ui_story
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

			if slot0.var_.characterEffect1084ui_story == nil then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 113-121, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story = slot2.GetComponentInChildren(slot2, typeof(CharacterEffect))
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

			slot6 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 141-145, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = false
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

			slot5 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 162-166, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = false
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 167-175, warpins: 4 ---
			slot5 = slot0.actors_.1019ui_story.transform
			--- END OF BLOCK #16 ---

			if 0.033 < slot0.time_ then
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
			slot0.var_.moveOldPos1019ui_story = slot5.localPosition
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 185-189, warpins: 3 ---
			slot7 = 0.5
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
			slot5.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1019ui_story, slot9, slot8)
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
			slot5.localPosition = Vector3.New(-0.7, -1.08, -5.9)
			slot5.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot5.position.x, manager.ui.mainCamera.transform.position - slot5.position.y, manager.ui.mainCamera.transform.position - slot5.position.z)
			slot5.localEulerAngles.z = 0
			slot5.localEulerAngles.x = 0
			slot5.localEulerAngles = slot5.localEulerAngles
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 272-280, warpins: 3 ---
			slot8 = slot0.actors_.1019ui_story.transform
			--- END OF BLOCK #25 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 281-285, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 286-289, warpins: 1 ---
			slot0.var_.moveOldPos1019ui_story = slot8.localPosition
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 290-294, warpins: 3 ---
			slot10 = 0.001
			--- END OF BLOCK #28 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 295-299, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 300-338, warpins: 1 ---
			slot8.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1019ui_story, slot12, slot11)
			slot8.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot8.position.x, manager.ui.mainCamera.transform.position - slot8.position.y, manager.ui.mainCamera.transform.position - slot8.position.z)
			slot8.localEulerAngles.z = 0
			slot8.localEulerAngles.x = 0
			slot8.localEulerAngles = slot8.localEulerAngles
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 339-343, warpins: 3 ---
			--- END OF BLOCK #31 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 344-349, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 350-376, warpins: 1 ---
			slot8.localPosition = Vector3.New(0, -1.08, -5.9)
			slot8.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot8.position.x, manager.ui.mainCamera.transform.position - slot8.position.y, manager.ui.mainCamera.transform.position - slot8.position.z)
			slot8.localEulerAngles.z = 0
			slot8.localEulerAngles.x = 0
			slot8.localEulerAngles = slot8.localEulerAngles
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 377-385, warpins: 3 ---
			slot11 = slot0.actors_.1084ui_story.transform
			--- END OF BLOCK #34 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #35 386-390, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #36 391-394, warpins: 1 ---
			slot0.var_.moveOldPos1084ui_story = slot11.localPosition
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 395-399, warpins: 3 ---
			slot13 = 0.001
			--- END OF BLOCK #37 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 400-404, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 405-443, warpins: 1 ---
			slot11.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1084ui_story, slot15, slot14)
			slot11.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot11.position.x, manager.ui.mainCamera.transform.position - slot11.position.y, manager.ui.mainCamera.transform.position - slot11.position.z)
			slot11.localEulerAngles.z = 0
			slot11.localEulerAngles.x = 0
			slot11.localEulerAngles = slot11.localEulerAngles
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 444-448, warpins: 3 ---
			--- END OF BLOCK #40 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 449-454, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 455-481, warpins: 1 ---
			slot11.localPosition = Vector3.New(0.7, -1.11, -5.6)
			slot11.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot11.position.x, manager.ui.mainCamera.transform.position - slot11.position.y, manager.ui.mainCamera.transform.position - slot11.position.z)
			slot11.localEulerAngles.z = 0
			slot11.localEulerAngles.x = 0
			slot11.localEulerAngles = slot11.localEulerAngles

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 482-486, warpins: 3 ---
			--- END OF BLOCK #43 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 487-491, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 492-497, warpins: 1 ---
			slot0:PlayTimeline("1084ui_story", "StoryTimeline/CharAction/1084/1084action/1084action4_1")
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 498-502, warpins: 3 ---
			--- END OF BLOCK #46 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 503-507, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 508-513, warpins: 1 ---
			slot0:PlayTimeline("1084ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3201cva")

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 514-519, warpins: 3 ---
			slot17 = 0.075
			--- END OF BLOCK #49 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #50 520-524, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #51 525-612, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[6].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051003].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #51 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051003", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #52 613-624, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051003", "story_v_out_103051.awb")

			/1000 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #53 625-626, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot17 < slot21 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 627-631, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.duration_ < slot21 + slot16 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 632-635, warpins: 1 ---
			slot17 = slot21
			slot0.duration_ = slot21 + slot16

			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 636-638, warpins: 4 ---
			--- END OF BLOCK #56 ---

			if slot19.prefab_name ~= "" then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #57 639-644, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if slot0.actors_[slot19.prefab_name] ~= nil then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 645-662, warpins: 1 ---
			slot0:RecordAudio("103051003", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot19.prefab_name].transform, "story_v_out_103051", "103051003", "story_v_out_103051.awb"))
			--- END OF BLOCK #58 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #60


			--- BLOCK #59 663-671, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051003", "story_v_out_103051.awb")
			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 672-678, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 679-700, warpins: 3 ---
			slot21 = string.split(slot19, ".")

			--- END OF BLOCK #61 ---

			if 4 > #string.split(slot19, "\n")

			 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #62 701-704, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if 4 <= #slot21 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 705-705, warpins: 2 ---
			slot17 = slot17*3
			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 706-709, warpins: 2 ---
			--- END OF BLOCK #64 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #65 710-714, warpins: 1 ---
			--- END OF BLOCK #65 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 715-726, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot16)/slot17

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 727-731, warpins: 3 ---
			--- END OF BLOCK #67 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #68 732-737, warpins: 1 ---
			--- END OF BLOCK #68 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #69 738-751, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 752-752, warpins: 3 ---
			return 
			--- END OF BLOCK #70 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play103051004 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051004
		slot1.duration_ = 2.7
		--- END OF BLOCK #0 ---

		if ({
			zh = 1.999999999999,
			ja = 2.7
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
			slot0:Play103051005(slot0.Play103051005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1019ui_story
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

			if slot0.var_.characterEffect1019ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.1084ui_story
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

			if slot0.var_.characterEffect1084ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = true
			slot0.var_.characterEffect1084ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = true
			slot0.var_.characterEffect1084ui_story.fillRatio = 0.5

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
			slot0:PlayTimeline("1019ui_story", "StoryTimeline/CharAction/1019/1019actionlink/1019action425")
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
			slot0:PlayTimeline("1019ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 192-197, warpins: 3 ---
			slot10 = 0.225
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[13].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051004].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #32 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051004", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #33 291-302, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051004", "story_v_out_103051.awb")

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
			slot0:RecordAudio("103051004", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_103051", "103051004", "story_v_out_103051.awb"))
			--- END OF BLOCK #39 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #41


			--- BLOCK #40 341-349, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051004", "story_v_out_103051.awb")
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
	Play103051005 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051005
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
			slot0:Play103051006(slot0.Play103051006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1019ui_story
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

			if slot0.var_.characterEffect1019ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = true
			slot0.var_.characterEffect1019ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = true
			slot0.var_.characterEffect1019ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.35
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051005].content)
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
	Play103051006 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051006
		slot1.duration_ = 12.1
		--- END OF BLOCK #0 ---

		if ({
			zh = 7.233,
			ja = 12.1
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
			slot0:Play103051007(slot0.Play103051007)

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[10].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_mmr")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051006].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051006", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 114-125, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051006", "story_v_out_103051.awb")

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
			slot0:RecordAudio("103051006", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_103051", "103051006", "story_v_out_103051.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 164-172, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051006", "story_v_out_103051.awb")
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
	Play103051007 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051007
		slot1.duration_ = 2.066
		--- END OF BLOCK #0 ---

		if ({
			zh = 1.999999999999,
			ja = 2.066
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
			slot0:Play103051008(slot0.Play103051008)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1019ui_story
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

			if slot0.var_.characterEffect1019ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = false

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
			slot0:PlayTimeline("1019ui_story", "StoryTimeline/CharAction/1019/1019actionlink/1019action456")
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
			slot0:PlayTimeline("1019ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3102cva")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-110, warpins: 3 ---
			slot7 = 0.2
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


			--- BLOCK #20 116-203, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[13].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051007].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #20 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051007", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #21 204-215, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051007", "story_v_out_103051.awb")

			/1000 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 216-217, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot7 < slot11 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 218-222, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.duration_ < slot11 + slot6 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 223-226, warpins: 1 ---
			slot7 = slot11
			slot0.duration_ = slot11 + slot6

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 227-229, warpins: 4 ---
			--- END OF BLOCK #25 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 230-235, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 236-253, warpins: 1 ---
			slot0:RecordAudio("103051007", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_103051", "103051007", "story_v_out_103051.awb"))
			--- END OF BLOCK #27 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #29


			--- BLOCK #28 254-262, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051007", "story_v_out_103051.awb")
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 263-269, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 270-291, warpins: 3 ---
			slot11 = string.split(slot9, ".")

			--- END OF BLOCK #30 ---

			if 4 > #string.split(slot9, "\n")

			 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 292-295, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if 4 <= #slot11 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 296-296, warpins: 2 ---
			slot7 = slot7*3
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 297-300, warpins: 2 ---
			--- END OF BLOCK #33 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 301-305, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 306-317, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot6)/slot7

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 318-322, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 323-328, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 329-342, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 343-343, warpins: 3 ---
			return 
			--- END OF BLOCK #39 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play103051008 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051008
		slot1.duration_ = 2.366
		--- END OF BLOCK #0 ---

		if ({
			zh = 1.999999999999,
			ja = 2.366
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
			slot0:Play103051009(slot0.Play103051009)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.1011ui_story == nil then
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
			slot2 = slot0.actors_.1011ui_story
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

			if slot0.var_.characterEffect1011ui_story == nil then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 113-121, warpins: 1 ---
			slot0.var_.characterEffect1011ui_story = slot2.GetComponentInChildren(slot2, typeof(CharacterEffect))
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

			slot6 = if slot0.var_.characterEffect1011ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 141-145, warpins: 1 ---
			slot0.var_.characterEffect1011ui_story.fillFlat = false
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

			slot5 = if slot0.var_.characterEffect1011ui_story then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 162-166, warpins: 1 ---
			slot0.var_.characterEffect1011ui_story.fillFlat = false
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 167-174, warpins: 4 ---
			slot5 = slot0.actors_.1019ui_story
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

			if slot0.var_.characterEffect1019ui_story == nil then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 185-193, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story = slot5.GetComponentInChildren(slot5, typeof(CharacterEffect))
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

			slot9 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 213-227, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = true
			slot0.var_.characterEffect1019ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot8)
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

			slot8 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 244-253, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = true
			slot0.var_.characterEffect1019ui_story.fillRatio = 0.5
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 254-262, warpins: 4 ---
			slot8 = slot0.actors_.1084ui_story.transform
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
			slot0.var_.moveOldPos1084ui_story = slot8.localPosition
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
			slot8.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1084ui_story, slot12, slot11)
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
			slot8.localPosition = Vector3.New(0, 100, 0)
			slot8.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot8.position.x, manager.ui.mainCamera.transform.position - slot8.position.y, manager.ui.mainCamera.transform.position - slot8.position.z)
			slot8.localEulerAngles.z = 0
			slot8.localEulerAngles.x = 0
			slot8.localEulerAngles = slot8.localEulerAngles

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 359-363, warpins: 3 ---
			--- END OF BLOCK #37 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 364-368, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 369-374, warpins: 1 ---
			slot0:PlayTimeline("1011ui_story", "StoryTimeline/CharAction/1011/1011action/1011action6_1")

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 375-383, warpins: 3 ---
			slot12 = slot0.actors_.1011ui_story.transform
			--- END OF BLOCK #40 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 384-388, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 389-392, warpins: 1 ---
			slot0.var_.moveOldPos1011ui_story = slot12.localPosition
			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 393-397, warpins: 3 ---
			slot14 = 0.001
			--- END OF BLOCK #43 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 398-402, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 403-441, warpins: 1 ---
			slot12.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1011ui_story, slot16, slot15)
			slot12.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot12.position.x, manager.ui.mainCamera.transform.position - slot12.position.y, manager.ui.mainCamera.transform.position - slot12.position.z)
			slot12.localEulerAngles.z = 0
			slot12.localEulerAngles.x = 0
			slot12.localEulerAngles = slot12.localEulerAngles
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 442-446, warpins: 3 ---
			--- END OF BLOCK #46 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 447-452, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 453-479, warpins: 1 ---
			slot12.localPosition = Vector3.New(0.7, -0.71, -6)
			slot12.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot12.position.x, manager.ui.mainCamera.transform.position - slot12.position.y, manager.ui.mainCamera.transform.position - slot12.position.z)
			slot12.localEulerAngles.z = 0
			slot12.localEulerAngles.x = 0
			slot12.localEulerAngles = slot12.localEulerAngles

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
			slot0:PlayTimeline("1011ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2102cva")

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 496-501, warpins: 3 ---
			slot17 = 0.15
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[37].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #54 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051008", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #55 595-606, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051008", "story_v_out_103051.awb")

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
			slot0:RecordAudio("103051008", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot19.prefab_name].transform, "story_v_out_103051", "103051008", "story_v_out_103051.awb"))
			--- END OF BLOCK #61 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #63


			--- BLOCK #62 645-653, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051008", "story_v_out_103051.awb")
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
	Play103051009 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051009
		slot1.duration_ = 4.033
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.033,
			ja = 3.866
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
			slot0:Play103051010(slot0.Play103051010)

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
			slot0:AudioAction("play", "effect", "se_story_3", "se_story_3_verified", "")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-30, warpins: 3 ---
			slot3 = slot0.actors_.1011ui_story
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

			if slot0.var_.characterEffect1011ui_story == nil then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 41-49, warpins: 1 ---
			slot0.var_.characterEffect1011ui_story = slot3.GetComponentInChildren(slot3, typeof(CharacterEffect))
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

			slot7 = if slot0.var_.characterEffect1011ui_story then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 69-83, warpins: 1 ---
			slot0.var_.characterEffect1011ui_story.fillFlat = true
			slot0.var_.characterEffect1011ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot6)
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

			slot6 = if slot0.var_.characterEffect1011ui_story then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 100-109, warpins: 1 ---
			slot0.var_.characterEffect1011ui_story.fillFlat = true
			slot0.var_.characterEffect1011ui_story.fillRatio = 0.5
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 110-118, warpins: 4 ---
			slot6 = slot0.actors_.1011ui_story.transform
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
			slot0.var_.moveOldPos1011ui_story = slot6.localPosition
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
			slot6.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1011ui_story, slot10, slot9)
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


			--- BLOCK #24 215-223, warpins: 3 ---
			slot9 = slot0.actors_.1019ui_story.transform
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 224-228, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 229-232, warpins: 1 ---
			slot0.var_.moveOldPos1019ui_story = slot9.localPosition
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 233-237, warpins: 3 ---
			slot11 = 0.001
			--- END OF BLOCK #27 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 238-242, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 243-281, warpins: 1 ---
			slot9.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1019ui_story, slot13, slot12)
			slot9.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot9.position.x, manager.ui.mainCamera.transform.position - slot9.position.y, manager.ui.mainCamera.transform.position - slot9.position.z)
			slot9.localEulerAngles.z = 0
			slot9.localEulerAngles.x = 0
			slot9.localEulerAngles = slot9.localEulerAngles
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 282-286, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 287-292, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 293-319, warpins: 1 ---
			slot9.localPosition = Vector3.New(0, 100, 0)
			slot9.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot9.position.x, manager.ui.mainCamera.transform.position - slot9.position.y, manager.ui.mainCamera.transform.position - slot9.position.z)
			slot9.localEulerAngles.z = 0
			slot9.localEulerAngles.x = 0
			slot9.localEulerAngles = slot9.localEulerAngles
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 320-325, warpins: 3 ---
			slot13 = 0.35
			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #34 326-330, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #35 331-418, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[51].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051009].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #35 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051009", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #36 419-430, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051009", "story_v_out_103051.awb")

			/1000 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #37 431-432, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot13 < slot17 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 433-437, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.duration_ < slot17 + slot12 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 438-441, warpins: 1 ---
			slot13 = slot17
			slot0.duration_ = slot17 + slot12

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 442-444, warpins: 4 ---
			--- END OF BLOCK #40 ---

			if slot15.prefab_name ~= "" then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 445-450, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.actors_[slot15.prefab_name] ~= nil then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 451-468, warpins: 1 ---
			slot0:RecordAudio("103051009", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot15.prefab_name].transform, "story_v_out_103051", "103051009", "story_v_out_103051.awb"))
			--- END OF BLOCK #42 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #44


			--- BLOCK #43 469-477, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051009", "story_v_out_103051.awb")
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 478-484, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 485-506, warpins: 3 ---
			slot17 = string.split(slot15, ".")

			--- END OF BLOCK #45 ---

			if 4 > #string.split(slot15, "\n")

			 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 507-510, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if 4 <= #slot17 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 511-511, warpins: 2 ---
			slot13 = slot13*3
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 512-515, warpins: 2 ---
			--- END OF BLOCK #48 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 516-520, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 521-532, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot12)/slot13

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 533-537, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 538-543, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 544-557, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 558-558, warpins: 3 ---
			return 
			--- END OF BLOCK #54 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play103051010 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051010
		slot1.duration_ = 2.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.3,
			ja = 2.233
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
			slot0:Play103051011(slot0.Play103051011)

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

			slot5 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1084ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1084ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-81, warpins: 4 ---
			slot4 = slot0.actors_.1084ui_story.transform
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
			slot0.var_.moveOldPos1084ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1084ui_story, slot8, slot7)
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
			slot4.localPosition = Vector3.New(0, -1.11, -5.6)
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
			slot0:PlayTimeline("1084ui_story", "StoryTimeline/CharAction/1084/1084action/1084action6_1")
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
			slot0:PlayTimeline("1084ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3202cva")

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
			slot10 = 0.175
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[6].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051010", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 309-320, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051010", "story_v_out_103051.awb")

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
			slot0:RecordAudio("103051010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_103051", "103051010", "story_v_out_103051.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 359-367, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051010", "story_v_out_103051.awb")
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
	Play103051011 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051011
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
			slot0:Play103051012(slot0.Play103051012)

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


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.35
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051011].content)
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
	Play103051012 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051012
		slot1.duration_ = 3.566
		--- END OF BLOCK #0 ---

		if ({
			zh = 1.3,
			ja = 3.566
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
			slot0:Play103051013(slot0.Play103051013)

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[10].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_mmr")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051012].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051012", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 114-125, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051012", "story_v_out_103051.awb")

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
			slot0:RecordAudio("103051012", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_103051", "103051012", "story_v_out_103051.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 164-172, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051012", "story_v_out_103051.awb")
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
	Play103051013 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051013
		slot1.duration_ = 3.666
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.066,
			ja = 3.666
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
			slot0:Play103051014(slot0.Play103051014)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.1036ui_story == nil then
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
			slot2 = slot0.actors_.1036ui_story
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

			if slot0.var_.characterEffect1036ui_story == nil then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 113-121, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story = slot2.GetComponentInChildren(slot2, typeof(CharacterEffect))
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

			slot6 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 141-145, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = false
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

			slot5 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 162-166, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = false
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 167-175, warpins: 4 ---
			slot5 = slot0.actors_.1084ui_story.transform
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
			slot0.var_.moveOldPos1084ui_story = slot5.localPosition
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
			slot5.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1084ui_story, slot9, slot8)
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
			slot5.localPosition = Vector3.New(0, 100, 0)
			slot5.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot5.position.x, manager.ui.mainCamera.transform.position - slot5.position.y, manager.ui.mainCamera.transform.position - slot5.position.z)
			slot5.localEulerAngles.z = 0
			slot5.localEulerAngles.x = 0
			slot5.localEulerAngles = slot5.localEulerAngles
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 272-277, warpins: 3 ---
			slot9 = 0.225
			--- END OF BLOCK #25 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #26 278-282, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #37
			end


			--- BLOCK #27 283-384, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[5].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1036")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051013].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #27 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051013", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #28 385-396, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051013", "story_v_out_103051.awb")

			/1000 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 397-398, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot9 < slot13 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 399-403, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.duration_ < slot13 + slot8 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 404-407, warpins: 1 ---
			slot9 = slot13
			slot0.duration_ = slot13 + slot8

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 408-410, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot11.prefab_name ~= "" then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 411-416, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.actors_[slot11.prefab_name] ~= nil then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 417-434, warpins: 1 ---
			slot0:RecordAudio("103051013", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot11.prefab_name].transform, "story_v_out_103051", "103051013", "story_v_out_103051.awb"))
			--- END OF BLOCK #34 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #36


			--- BLOCK #35 435-443, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051013", "story_v_out_103051.awb")
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 444-450, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 451-472, warpins: 3 ---
			slot13 = string.split(slot11, ".")

			--- END OF BLOCK #37 ---

			if 4 > #string.split(slot11, "\n")

			 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 473-476, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if 4 <= #slot13 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 477-477, warpins: 2 ---
			slot9 = slot9*3
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 478-481, warpins: 2 ---
			--- END OF BLOCK #40 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 482-486, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 487-498, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot8)/slot9

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 499-503, warpins: 3 ---
			--- END OF BLOCK #43 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 504-509, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 510-523, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 524-524, warpins: 3 ---
			return 
			--- END OF BLOCK #46 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play103051014 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051014
		slot1.duration_ = 1.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 1.3,
			ja = 1.2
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
			slot0:Play103051015(slot0.Play103051015)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1019ui_story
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

			if slot0.var_.characterEffect1019ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1019ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1019ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-80, warpins: 4 ---
			slot4 = slot0.actors_.1036ui_story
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

			if slot0.var_.characterEffect1036ui_story == nil then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 91-99, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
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

			slot8 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 119-133, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = true
			slot0.var_.characterEffect1036ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot7)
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

			slot7 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 150-159, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = true
			slot0.var_.characterEffect1036ui_story.fillRatio = 0.5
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


			--- BLOCK #26 171-272, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[13].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1019")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051014].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051014", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 273-284, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051014", "story_v_out_103051.awb")

			/1000 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 285-286, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot8 < slot12 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 287-291, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.duration_ < slot12 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 292-295, warpins: 1 ---
			slot8 = slot12
			slot0.duration_ = slot12 + slot7

			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 296-298, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot10.prefab_name ~= "" then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 299-304, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.actors_[slot10.prefab_name] ~= nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 305-322, warpins: 1 ---
			slot0:RecordAudio("103051014", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_103051", "103051014", "story_v_out_103051.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 323-331, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051014", "story_v_out_103051.awb")
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 332-338, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 339-360, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #36 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 361-364, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 365-365, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 366-369, warpins: 2 ---
			--- END OF BLOCK #39 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 370-374, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 375-386, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 387-391, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 392-397, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 398-411, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 412-412, warpins: 3 ---
			return 
			--- END OF BLOCK #45 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play103051015 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051015
		slot1.duration_ = 7.733
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.933,
			ja = 7.733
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
			slot0:Play103051016(slot0.Play103051016)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1036ui_story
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

			if slot0.var_.characterEffect1036ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-78, warpins: 4 ---
			slot5 = 0.85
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


			--- BLOCK #14 84-185, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[5].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1036")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051015].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051015", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 186-197, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051015", "story_v_out_103051.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 198-199, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 200-204, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 205-208, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 209-211, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 212-217, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 218-235, warpins: 1 ---
			slot0:RecordAudio("103051015", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_103051", "103051015", "story_v_out_103051.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 236-244, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051015", "story_v_out_103051.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 245-251, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 252-273, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 274-277, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 278-278, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 279-282, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 283-287, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 288-299, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 300-304, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 305-310, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 311-324, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 325-325, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play103051016 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051016
		slot1.duration_ = 0.100000001489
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

			if slot3 > 2 then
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


			--- BLOCK #6 32-56, warpins: 1 ---
			slot0.choices_[1].txt.text = slot0:FormatText(StoryChoiceCfg[18].name)
			slot0.choices_[1].txt.choices_[2].txt.text = slot0:FormatText(StoryChoiceCfg[19].name)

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
			slot0:Play103051017(slot0.Play103051017)
			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-9, warpins: 2 ---
			--- END OF BLOCK #2 ---

			if slot0 == 2 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 10-14, warpins: 1 ---
			slot0:Play103051018(slot0.Play103051018)

			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 15-15, warpins: 2 ---
			return 
			--- END OF BLOCK #4 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1036ui_story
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

			if slot0.var_.characterEffect1036ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = true
			slot0.var_.characterEffect1036ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = true
			slot0.var_.characterEffect1036ui_story.fillRatio = 0.5

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-88, warpins: 4 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play103051017 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051017
		slot1.duration_ = 7.9
		--- END OF BLOCK #0 ---

		if ({
			zh = 5.466,
			ja = 7.9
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
			slot0:Play103051019(slot0.Play103051019)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1036ui_story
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

			if slot0.var_.characterEffect1036ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-78, warpins: 4 ---
			slot5 = 0.775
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


			--- BLOCK #14 84-185, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[5].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1036")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051017].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051017", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 186-197, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051017", "story_v_out_103051.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 198-199, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 200-204, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 205-208, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 209-211, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 212-217, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 218-235, warpins: 1 ---
			slot0:RecordAudio("103051017", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_103051", "103051017", "story_v_out_103051.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 236-244, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051017", "story_v_out_103051.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 245-251, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 252-273, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 274-277, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 278-278, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 279-282, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 283-287, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 288-299, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 300-304, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 305-310, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 311-324, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 325-325, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play103051019 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051019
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
			slot0:Play103051020(slot0.Play103051020)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1036ui_story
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

			if slot0.var_.characterEffect1036ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = true
			slot0.var_.characterEffect1036ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = true
			slot0.var_.characterEffect1036ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.35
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051019].content)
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
	Play103051020 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051020
		slot1.duration_ = 6.133
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.133,
			ja = 5.5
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
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1036ui_story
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

			if slot0.var_.characterEffect1036ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1036ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1036ui_story.fillFlat = false
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 73-78, warpins: 4 ---
			slot5 = 0.825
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


			--- BLOCK #14 84-185, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[5].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1036")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051020].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051020", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 186-197, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051020", "story_v_out_103051.awb")

			/1000 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 198-199, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot5 < slot9 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 200-204, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.duration_ < slot9 + slot4 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 205-208, warpins: 1 ---
			slot5 = slot9
			slot0.duration_ = slot9 + slot4

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 209-211, warpins: 4 ---
			--- END OF BLOCK #19 ---

			if slot7.prefab_name ~= "" then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 212-217, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.actors_[slot7.prefab_name] ~= nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 218-235, warpins: 1 ---
			slot0:RecordAudio("103051020", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_103051", "103051020", "story_v_out_103051.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 236-244, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051020", "story_v_out_103051.awb")
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 245-251, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 252-273, warpins: 3 ---
			slot9 = string.split(slot7, ".")

			--- END OF BLOCK #24 ---

			if 4 > #string.split(slot7, "\n")

			 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 274-277, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if 4 <= #slot9 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 278-278, warpins: 2 ---
			slot5 = slot5*3
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 279-282, warpins: 2 ---
			--- END OF BLOCK #27 ---

			if slot4 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 283-287, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot4 + slot5 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 288-299, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot4)/slot5

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 300-304, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if slot4 + slot5 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 305-310, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot4 + slot5 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 311-324, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 325-325, warpins: 3 ---
			return 
			--- END OF BLOCK #33 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play103051018 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 103051018
		slot1.duration_ = 7.233
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.7,
			ja = 7.233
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
			slot0:Play103051019(slot0.Play103051019)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.675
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[5].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1036")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[103051018].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_103051", "103051018", "story_v_out_103051.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 114-125, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_103051", "103051018", "story_v_out_103051.awb")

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
			slot0:RecordAudio("103051018", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_103051", "103051018", "story_v_out_103051.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 164-172, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_103051", "103051018", "story_v_out_103051.awb")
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
	assets = {
		"Textures/Story/Background/B07b"
	},
	voices = {
		"story_v_out_103051.awb"
	}
}
--- END OF BLOCK #0 ---



