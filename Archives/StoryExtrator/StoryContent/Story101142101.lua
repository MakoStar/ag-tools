--- BLOCK #0 1-51, warpins: 1 ---
return {
	Play114211001 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211001
		slot1.duration_ = 6.165999999999
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211002(slot0.Play114211002)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.F04 == nil then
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
			slot0.bgs_.F04.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.F04.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.F04:GetComponent("SpriteRenderer")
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

			if slot10 ~= "F04" then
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
			slot0.mask_.raycastTarget = false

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

			if slot0.actors_.10015_split_5 == nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 232-271, warpins: 1 ---
			slot6 = Object.Instantiate(slot0.imageGo_, slot0.canvasGo_.transform)

			slot6.transform:SetSiblingIndex(1)

			slot6.name = slot5
			slot7 = slot6.GetComponent(slot6, typeof(Image))
			slot7.sprite = getSpriteWithoutAtlas("Textures/Character/Portrait/" .. slot5)

			slot7.SetNativeSize(slot7)

			slot6.transform.localPosition = Vector3.New(0, 100000, 0)
			slot0.actors_[slot5] = slot6
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 272-280, warpins: 2 ---
			slot6 = slot0.actors_.10015_split_5.transform
			--- END OF BLOCK #25 ---

			if 1.8 < slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 281-285, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 286-302, warpins: 1 ---
			slot0.var_.moveOldPos10015_split_5 = slot6.localPosition
			slot6.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10015_split_5", 4)

			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 303-307, warpins: 3 ---
			slot8 = 0.001
			--- END OF BLOCK #28 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 308-312, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 313-331, warpins: 1 ---
			slot6.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10015_split_5, Vector3.New(390, -350, -180), (slot0.time_ - slot7)/slot8)
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 332-336, warpins: 3 ---
			--- END OF BLOCK #31 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 337-342, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 343-349, warpins: 1 ---
			slot6.localPosition = Vector3.New(390, -350, -180)
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 350-357, warpins: 3 ---
			slot9 = slot0.actors_.10015_split_5

			--- END OF BLOCK #34 ---

			if 1.8 < slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #35 358-362, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 363-368, warpins: 1 ---
			--- END OF BLOCK #36 ---

			slot11 = if slot9.GetComponent(slot9, "Image")

			 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 369-371, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_5 = slot11
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 372-376, warpins: 4 ---
			slot11 = 0.034
			--- END OF BLOCK #38 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #39 377-381, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 382-390, warpins: 1 ---
			slot12 = (slot0.time_ - slot10)/slot11
			--- END OF BLOCK #40 ---

			slot13 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 391-404, warpins: 1 ---
			slot13 = Mathf.Lerp(0.5, 1, slot12)
			slot0.var_.highlightMatValue10015_split_5.color.r = slot13
			slot0.var_.highlightMatValue10015_split_5.color.g = slot13
			slot0.var_.highlightMatValue10015_split_5.color.b = slot13
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 405-409, warpins: 4 ---
			--- END OF BLOCK #42 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #43 410-415, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 416-420, warpins: 1 ---
			--- END OF BLOCK #44 ---

			slot12 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 421-434, warpins: 1 ---
			slot9.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_5.color.r = 1
			slot0.var_.highlightMatValue10015_split_5.color.g = 1
			slot0.var_.highlightMatValue10015_split_5.color.b = 1
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 435-442, warpins: 4 ---
			slot12 = slot0.actors_.10015_split_5

			--- END OF BLOCK #46 ---

			if 1.8 < slot0.time_ then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #47 443-447, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #48 448-453, warpins: 1 ---
			--- END OF BLOCK #48 ---

			slot14 = if slot12.GetComponent(slot12, "Image")

			 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 454-461, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_5 = slot14
			slot0.var_.alphaOldValue10015_split_5 = slot14.color.a
			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 462-465, warpins: 2 ---
			slot0.var_.alphaOldValue10015_split_5 = 0
			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 466-470, warpins: 3 ---
			slot14 = 0.5
			--- END OF BLOCK #51 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #52 471-475, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 476-492, warpins: 1 ---
			slot16 = Mathf.Lerp(slot0.var_.alphaOldValue10015_split_5, 1, (slot0.time_ - slot13)/slot14)
			--- END OF BLOCK #53 ---

			slot17 = if slot0.var_.alphaMatValue10015_split_5 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 493-501, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_5.color.a = slot16
			slot0.var_.alphaMatValue10015_split_5.color = slot0.var_.alphaMatValue10015_split_5.color
			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 502-506, warpins: 4 ---
			--- END OF BLOCK #55 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #56 507-512, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #57 513-517, warpins: 1 ---
			--- END OF BLOCK #57 ---

			slot15 = if slot0.var_.alphaMatValue10015_split_5 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #58 518-524, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_5.color.a = 1
			slot0.var_.alphaMatValue10015_split_5.color = slot0.var_.alphaMatValue10015_split_5.color
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 525-530, warpins: 4 ---
			slot16 = 1

			--- END OF BLOCK #59 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #60 531-535, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 536-546, warpins: 1 ---
			slot0:AudioAction("play", "music", "ui_battle", "ui_battle_stopbgm", "")

			--- END OF BLOCK #61 ---

			FLOW; TARGET BLOCK #62


			--- BLOCK #62 547-552, warpins: 3 ---
			slot18 = 0.966666666666667

			--- END OF BLOCK #62 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #63 553-557, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #64 558-568, warpins: 1 ---
			slot0:AudioAction("play", "music", "bgm_activity_1_3_story_outdoor", "bgm_activity_1_3_story_outdoor", "bgm_activity_1_3_story_outdoor.awb")
			--- END OF BLOCK #64 ---

			FLOW; TARGET BLOCK #65


			--- BLOCK #65 569-573, warpins: 3 ---
			--- END OF BLOCK #65 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #67
			end


			--- BLOCK #66 574-579, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #66 ---

			FLOW; TARGET BLOCK #67


			--- BLOCK #67 580-585, warpins: 2 ---
			slot20 = 0.575

			--- END OF BLOCK #67 ---

			if 1.999999999999 < slot0.time_ then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #68 586-590, warpins: 1 ---
			--- END OF BLOCK #68 ---

			if slot0.time_ <= slot19 + slot0 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #69 591-724, warpins: 1 ---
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #69 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211001", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #70 725-736, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211001", "story_v_out_114211.awb")

			/1000 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #74
			end


			--- BLOCK #71 737-738, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot20 < slot25 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #74
			end


			--- BLOCK #72 739-743, warpins: 1 ---
			--- END OF BLOCK #72 ---

			if slot0.duration_ < slot25 + slot19 then
			JUMP TO BLOCK #73
			else
			JUMP TO BLOCK #74
			end


			--- BLOCK #73 744-747, warpins: 1 ---
			slot20 = slot25
			slot0.duration_ = slot25 + slot19

			--- END OF BLOCK #73 ---

			FLOW; TARGET BLOCK #74


			--- BLOCK #74 748-750, warpins: 4 ---
			--- END OF BLOCK #74 ---

			if slot23.prefab_name ~= "" then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #77
			end


			--- BLOCK #75 751-756, warpins: 1 ---
			--- END OF BLOCK #75 ---

			if slot0.actors_[slot23.prefab_name] ~= nil then
			JUMP TO BLOCK #76
			else
			JUMP TO BLOCK #77
			end


			--- BLOCK #76 757-774, warpins: 1 ---
			slot0:RecordAudio("114211001", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot23.prefab_name].transform, "story_v_out_114211", "114211001", "story_v_out_114211.awb"))
			--- END OF BLOCK #76 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #78


			--- BLOCK #77 775-783, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211001", "story_v_out_114211.awb")
			--- END OF BLOCK #77 ---

			FLOW; TARGET BLOCK #78


			--- BLOCK #78 784-791, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #78 ---

			FLOW; TARGET BLOCK #79


			--- BLOCK #79 792-814, warpins: 3 ---
			slot19 = slot19 + 0.3
			slot24 = string.split(slot22, ".")

			--- END OF BLOCK #79 ---

			if 4 > #string.split(slot22, "\n")

			 then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #81
			end


			--- BLOCK #80 815-818, warpins: 1 ---
			--- END OF BLOCK #80 ---

			if 4 <= #slot24 then
			JUMP TO BLOCK #81
			else
			JUMP TO BLOCK #82
			end


			--- BLOCK #81 819-819, warpins: 2 ---
			slot20 = slot20*3
			--- END OF BLOCK #81 ---

			FLOW; TARGET BLOCK #82


			--- BLOCK #82 820-823, warpins: 2 ---
			--- END OF BLOCK #82 ---

			if slot19 <= slot0.time_ then
			JUMP TO BLOCK #83
			else
			JUMP TO BLOCK #85
			end


			--- BLOCK #83 824-828, warpins: 1 ---
			--- END OF BLOCK #83 ---

			if slot0.time_ < slot19 + slot20 then
			JUMP TO BLOCK #84
			else
			JUMP TO BLOCK #85
			end


			--- BLOCK #84 829-840, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot19)/slot20

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #84 ---

			FLOW; TARGET BLOCK #85


			--- BLOCK #85 841-845, warpins: 3 ---
			--- END OF BLOCK #85 ---

			if slot19 + slot20 <= slot0.time_ then
			JUMP TO BLOCK #86
			else
			JUMP TO BLOCK #88
			end


			--- BLOCK #86 846-851, warpins: 1 ---
			--- END OF BLOCK #86 ---

			if slot0.time_ < slot19 + slot20 + slot0 then
			JUMP TO BLOCK #87
			else
			JUMP TO BLOCK #88
			end


			--- BLOCK #87 852-865, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #87 ---

			FLOW; TARGET BLOCK #88


			--- BLOCK #88 866-866, warpins: 3 ---
			return 
			--- END OF BLOCK #88 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114211002 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211002
		slot1.duration_ = 6.1
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211003(slot0.Play114211003)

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
			slot8 = slot0.actors_.10015_split_5

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 218-222, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 223-228, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot10 = if slot8.GetComponent(slot8, "Image")

			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 229-231, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_5 = slot10
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 232-236, warpins: 4 ---
			slot10 = 0.034
			--- END OF BLOCK #27 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #28 237-241, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #29 242-250, warpins: 1 ---
			slot11 = (slot0.time_ - slot9)/slot10
			--- END OF BLOCK #29 ---

			slot12 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 251-264, warpins: 1 ---
			slot12 = Mathf.Lerp(1, 0.5, slot11)
			slot0.var_.highlightMatValue10015_split_5.color.r = slot12
			slot0.var_.highlightMatValue10015_split_5.color.g = slot12
			slot0.var_.highlightMatValue10015_split_5.color.b = slot12
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color
			--- END OF BLOCK #30 ---

			FLOW; TARGET BLOCK #31


			--- BLOCK #31 265-269, warpins: 4 ---
			--- END OF BLOCK #31 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #32 270-275, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 276-280, warpins: 1 ---
			--- END OF BLOCK #33 ---

			slot11 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 281-289, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_5.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_5.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_5.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 290-297, warpins: 4 ---
			slot11 = slot0.actors_.10017

			--- END OF BLOCK #35 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #36 298-302, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #37 303-308, warpins: 1 ---
			--- END OF BLOCK #37 ---

			slot13 = if slot11.GetComponent(slot11, "Image")

			 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 309-316, warpins: 1 ---
			slot0.var_.alphaMatValue10017 = slot13
			slot0.var_.alphaOldValue10017 = slot13.color.a
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 317-320, warpins: 2 ---
			slot0.var_.alphaOldValue10017 = 0
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 321-325, warpins: 3 ---
			slot13 = 0.5
			--- END OF BLOCK #40 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #41 326-330, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 331-347, warpins: 1 ---
			slot15 = Mathf.Lerp(slot0.var_.alphaOldValue10017, 1, (slot0.time_ - slot12)/slot13)
			--- END OF BLOCK #42 ---

			slot16 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 348-356, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = slot15
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 357-361, warpins: 4 ---
			--- END OF BLOCK #44 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #45 362-367, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 368-372, warpins: 1 ---
			--- END OF BLOCK #46 ---

			slot14 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 373-379, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = 1
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 380-385, warpins: 4 ---
			slot15 = 0.625
			--- END OF BLOCK #48 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #49 386-390, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #50 391-478, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #50 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211002", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #51 479-490, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211002", "story_v_out_114211.awb")

			/1000 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #52 491-492, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot15 < slot19 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 493-497, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.duration_ < slot19 + slot14 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 498-501, warpins: 1 ---
			slot15 = slot19
			slot0.duration_ = slot19 + slot14

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 502-504, warpins: 4 ---
			--- END OF BLOCK #55 ---

			if slot17.prefab_name ~= "" then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 505-510, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.actors_[slot17.prefab_name] ~= nil then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 511-528, warpins: 1 ---
			slot0:RecordAudio("114211002", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot17.prefab_name].transform, "story_v_out_114211", "114211002", "story_v_out_114211.awb"))
			--- END OF BLOCK #57 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #59


			--- BLOCK #58 529-537, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211002", "story_v_out_114211.awb")
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 538-544, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 545-566, warpins: 3 ---
			slot19 = string.split(slot17, ".")

			--- END OF BLOCK #60 ---

			if 4 > #string.split(slot17, "\n")

			 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 567-570, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if 4 <= #slot19 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #62 571-571, warpins: 2 ---
			slot15 = slot15*3
			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 572-575, warpins: 2 ---
			--- END OF BLOCK #63 ---

			if slot14 <= slot0.time_ then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #64 576-580, warpins: 1 ---
			--- END OF BLOCK #64 ---

			if slot0.time_ < slot14 + slot15 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 581-592, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot14)/slot15

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 593-597, warpins: 3 ---
			--- END OF BLOCK #66 ---

			if slot14 + slot15 <= slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #67 598-603, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 604-617, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 618-618, warpins: 3 ---
			return 
			--- END OF BLOCK #69 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114211003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211003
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
			slot0:Play114211004(slot0.Play114211004)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211003].content)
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
	Play114211004 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211004
		slot1.duration_ = 1.666
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211005(slot0.Play114211005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_5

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
			slot0.var_.highlightMatValue10015_split_5 = slot3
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

			slot5 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10015_split_5.color.r = slot5
			slot0.var_.highlightMatValue10015_split_5.color.g = slot5
			slot0.var_.highlightMatValue10015_split_5.color.b = slot5
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color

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

			slot4 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_5.color.r = 1
			slot0.var_.highlightMatValue10015_split_5.color.g = 1
			slot0.var_.highlightMatValue10015_split_5.color.b = 1
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-91, warpins: 4 ---
			slot5 = 0.05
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211004].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211004", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211004", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211004", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_114211", "114211004", "story_v_out_114211.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211004", "story_v_out_114211.awb")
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
	Play114211005 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211005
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
			slot0:Play114211006(slot0.Play114211006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_5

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
			slot0.var_.highlightMatValue10015_split_5 = slot3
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

			slot5 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10015_split_5.color.r = slot5
			slot0.var_.highlightMatValue10015_split_5.color.g = slot5
			slot0.var_.highlightMatValue10015_split_5.color.b = slot5
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color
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

			slot4 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_5.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_5.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_5.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-86, warpins: 4 ---
			slot5 = 0.975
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211005].content)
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
	Play114211006 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211006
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
			slot0:Play114211007(slot0.Play114211007)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_5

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
			slot0.var_.highlightMatValue10015_split_5 = slot3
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

			slot5 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10015_split_5.color.r = slot5
			slot0.var_.highlightMatValue10015_split_5.color.g = slot5
			slot0.var_.highlightMatValue10015_split_5.color.b = slot5
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color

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

			slot4 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_5.color.r = 1
			slot0.var_.highlightMatValue10015_split_5.color.g = 1
			slot0.var_.highlightMatValue10015_split_5.color.b = 1
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-91, warpins: 4 ---
			slot5 = 1.2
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211006].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211006", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211006", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211006", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_114211", "114211006", "story_v_out_114211.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211006", "story_v_out_114211.awb")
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
	Play114211007 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211007
		slot1.duration_ = 7.766
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211008(slot0.Play114211008)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10015_split_5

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
			slot0.var_.highlightMatValue10015_split_5 = slot3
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

			slot5 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10015_split_5.color.r = slot5
			slot0.var_.highlightMatValue10015_split_5.color.g = slot5
			slot0.var_.highlightMatValue10015_split_5.color.b = slot5
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color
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

			slot4 = if slot0.var_.highlightMatValue10015_split_5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10015_split_5.color.r = 0.5
			slot0.var_.highlightMatValue10015_split_5.color.g = 0.5
			slot0.var_.highlightMatValue10015_split_5.color.b = 0.5
			slot0.var_.highlightMatValue10015_split_5.color = slot0.var_.highlightMatValue10015_split_5.color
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[210].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_2050")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211007].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211007", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 194-205, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211007", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211007", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_114211", "114211007", "story_v_out_114211.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 244-252, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211007", "story_v_out_114211.awb")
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
	Play114211008 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211008
		slot1.duration_ = 4.366
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211009(slot0.Play114211009)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 0.575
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[213].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_2050")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211008", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 114-125, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211008", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211008", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_114211", "114211008", "story_v_out_114211.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 164-172, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211008", "story_v_out_114211.awb")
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
	Play114211009 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211009
		slot1.duration_ = 7.666
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211010(slot0.Play114211010)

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
			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211009].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211009", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 114-125, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211009", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211009", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_114211", "114211009", "story_v_out_114211.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 164-172, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211009", "story_v_out_114211.awb")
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
	Play114211010 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211010
		slot1.duration_ = 1.8
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211011(slot0.Play114211011)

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
			slot5 = 0.05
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211010", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211010", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_114211", "114211010", "story_v_out_114211.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211010", "story_v_out_114211.awb")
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
	Play114211011 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211011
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
			slot0:Play114211012(slot0.Play114211012)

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
			slot0.var_.alphaOldValue10017 = 1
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
			slot5 = Mathf.Lerp(slot0.var_.alphaOldValue10017, 0, (slot0.time_ - slot2)/slot3)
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
			slot0.var_.alphaMatValue10017.color.a = 0
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 91-98, warpins: 4 ---
			slot4 = slot0.actors_.10015_split_5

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
			slot0.var_.alphaMatValue10015_split_5 = slot6
			slot0.var_.alphaOldValue10015_split_5 = slot6.color.a
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 118-121, warpins: 2 ---
			slot0.var_.alphaOldValue10015_split_5 = 1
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
			slot8 = Mathf.Lerp(slot0.var_.alphaOldValue10015_split_5, 0, (slot0.time_ - slot5)/slot6)
			--- END OF BLOCK #20 ---

			slot9 = if slot0.var_.alphaMatValue10015_split_5 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 149-157, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_5.color.a = slot8
			slot0.var_.alphaMatValue10015_split_5.color = slot0.var_.alphaMatValue10015_split_5.color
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

			slot7 = if slot0.var_.alphaMatValue10015_split_5 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 174-180, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_5.color.a = 0
			slot0.var_.alphaMatValue10015_split_5.color = slot0.var_.alphaMatValue10015_split_5.color
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 181-186, warpins: 4 ---
			slot8 = 0.55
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211011].content)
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
	Play114211012 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211012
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
			slot0:Play114211013(slot0.Play114211013)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211012].content)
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
	Play114211013 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211013
		slot1.duration_ = 4.6
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211014(slot0.Play114211014)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.10022_split_3 == nil then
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
			slot2 = slot0.actors_.10022_split_3.transform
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
			slot0.var_.moveOldPos10022_split_3 = slot2.localPosition
			slot2.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10022_split_3", 2)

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
			slot2.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10022_split_3, Vector3.New(-390, -350, -180), (slot0.time_ - slot3)/slot4)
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
			slot5 = slot0.actors_.10022_split_3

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
			slot0.var_.highlightMatValue10022_split_3 = slot7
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

			slot9 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 166-179, warpins: 1 ---
			slot9 = Mathf.Lerp(0.5, 1, slot8)
			slot0.var_.highlightMatValue10022_split_3.color.r = slot9
			slot0.var_.highlightMatValue10022_split_3.color.g = slot9
			slot0.var_.highlightMatValue10022_split_3.color.b = slot9
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color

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

			slot8 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 196-209, warpins: 1 ---
			slot5.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10022_split_3.color.r = 1
			slot0.var_.highlightMatValue10022_split_3.color.g = 1
			slot0.var_.highlightMatValue10022_split_3.color.b = 1
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 210-217, warpins: 4 ---
			slot8 = slot0.actors_.10022_split_3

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
			slot0.var_.alphaMatValue10022_split_3 = slot10
			slot0.var_.alphaOldValue10022_split_3 = slot10.color.a
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 237-240, warpins: 2 ---
			slot0.var_.alphaOldValue10022_split_3 = 0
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
			slot12 = Mathf.Lerp(slot0.var_.alphaOldValue10022_split_3, 1, (slot0.time_ - slot9)/slot10)
			--- END OF BLOCK #30 ---

			slot13 = if slot0.var_.alphaMatValue10022_split_3 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 268-276, warpins: 1 ---
			slot0.var_.alphaMatValue10022_split_3.color.a = slot12
			slot0.var_.alphaMatValue10022_split_3.color = slot0.var_.alphaMatValue10022_split_3.color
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

			slot11 = if slot0.var_.alphaMatValue10022_split_3 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 293-299, warpins: 1 ---
			slot0.var_.alphaMatValue10022_split_3.color.a = 1
			slot0.var_.alphaMatValue10022_split_3.color = slot0.var_.alphaMatValue10022_split_3.color
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 300-305, warpins: 4 ---
			slot12 = 0.475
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[235].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211013].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #38 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211013", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #39 399-410, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211013", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211013", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot14.prefab_name].transform, "story_v_out_114211", "114211013", "story_v_out_114211.awb"))
			--- END OF BLOCK #45 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #47


			--- BLOCK #46 449-457, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211013", "story_v_out_114211.awb")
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
	Play114211014 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211014
		slot1.duration_ = 8.833
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211015(slot0.Play114211015)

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

			slot0:CheckSpriteTmpPos("10017", 4)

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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10017, Vector3.New(390, -350, -180), (slot0.time_ - slot2)/slot3)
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
			slot4 = slot0.actors_.10022_split_3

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
			slot0.var_.highlightMatValue10022_split_3 = slot6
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

			slot8 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 120-133, warpins: 1 ---
			slot8 = Mathf.Lerp(1, 0.5, slot7)
			slot0.var_.highlightMatValue10022_split_3.color.r = slot8
			slot0.var_.highlightMatValue10022_split_3.color.g = slot8
			slot0.var_.highlightMatValue10022_split_3.color.b = slot8
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color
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

			slot7 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 150-158, warpins: 1 ---
			slot0.var_.highlightMatValue10022_split_3.color.r = 0.5
			slot0.var_.highlightMatValue10022_split_3.color.g = 0.5
			slot0.var_.highlightMatValue10022_split_3.color.b = 0.5
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 159-166, warpins: 4 ---
			slot7 = slot0.actors_.10017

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
			slot0.var_.highlightMatValue10017 = slot9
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

			slot11 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 200-213, warpins: 1 ---
			slot11 = Mathf.Lerp(0.5, 1, slot10)
			slot0.var_.highlightMatValue10017.color.r = slot11
			slot0.var_.highlightMatValue10017.color.g = slot11
			slot0.var_.highlightMatValue10017.color.b = slot11
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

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

			slot10 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 230-243, warpins: 1 ---
			slot7.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 244-251, warpins: 4 ---
			slot10 = slot0.actors_.10017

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
			slot0.var_.alphaMatValue10017 = slot12
			slot0.var_.alphaOldValue10017 = slot12.color.a
			--- END OF BLOCK #36 ---

			FLOW; TARGET BLOCK #37


			--- BLOCK #37 271-274, warpins: 2 ---
			slot0.var_.alphaOldValue10017 = 0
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
			slot14 = Mathf.Lerp(slot0.var_.alphaOldValue10017, 1, (slot0.time_ - slot11)/slot12)
			--- END OF BLOCK #40 ---

			slot15 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 302-310, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = slot14
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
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

			slot13 = if slot0.var_.alphaMatValue10017 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 327-333, warpins: 1 ---
			slot0.var_.alphaMatValue10017.color.a = 1
			slot0.var_.alphaMatValue10017.color = slot0.var_.alphaMatValue10017.color
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 334-339, warpins: 4 ---
			slot14 = 0.95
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[255].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211014].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #48 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211014", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #49 433-444, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211014", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211014", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot16.prefab_name].transform, "story_v_out_114211", "114211014", "story_v_out_114211.awb"))
			--- END OF BLOCK #55 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #57


			--- BLOCK #56 483-491, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211014", "story_v_out_114211.awb")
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
	Play114211015 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211015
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
			slot0:Play114211016(slot0.Play114211016)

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
			slot5 = 0.7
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211015].content)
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
	Play114211016 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211016
		slot1.duration_ = 2.5
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211017(slot0.Play114211017)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10022_split_3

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
			slot0.var_.highlightMatValue10022_split_3 = slot3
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

			slot5 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10022_split_3.color.r = slot5
			slot0.var_.highlightMatValue10022_split_3.color.g = slot5
			slot0.var_.highlightMatValue10022_split_3.color.b = slot5
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color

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

			slot4 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10022_split_3.color.r = 1
			slot0.var_.highlightMatValue10022_split_3.color.g = 1
			slot0.var_.highlightMatValue10022_split_3.color.b = 1
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[235].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211016].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211016", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 185-196, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211016", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211016", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_114211", "114211016", "story_v_out_114211.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 235-243, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211016", "story_v_out_114211.awb")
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
	Play114211017 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211017
		slot1.duration_ = 7.066
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211018(slot0.Play114211018)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10022_split_3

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
			slot0.var_.highlightMatValue10022_split_3 = slot3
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

			slot5 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10022_split_3.color.r = slot5
			slot0.var_.highlightMatValue10022_split_3.color.g = slot5
			slot0.var_.highlightMatValue10022_split_3.color.b = slot5
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color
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

			slot4 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10022_split_3.color.r = 0.5
			slot0.var_.highlightMatValue10022_split_3.color.g = 0.5
			slot0.var_.highlightMatValue10022_split_3.color.b = 0.5
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 81-88, warpins: 4 ---
			slot4 = slot0.actors_.10017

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
			slot0.var_.highlightMatValue10017 = slot6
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

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 122-135, warpins: 1 ---
			slot8 = Mathf.Lerp(0.5, 1, slot7)
			slot0.var_.highlightMatValue10017.color.r = slot8
			slot0.var_.highlightMatValue10017.color.g = slot8
			slot0.var_.highlightMatValue10017.color.b = slot8
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color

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

			slot7 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 152-165, warpins: 1 ---
			slot4.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10017.color.r = 1
			slot0.var_.highlightMatValue10017.color.g = 1
			slot0.var_.highlightMatValue10017.color.b = 1
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 166-171, warpins: 4 ---
			slot8 = 0.725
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211017].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211017", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 265-276, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211017", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211017", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_114211", "114211017", "story_v_out_114211.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 315-323, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211017", "story_v_out_114211.awb")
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
	Play114211018 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211018
		slot1.duration_ = 2.966
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211019(slot0.Play114211019)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10022_split_3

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
			slot0.var_.highlightMatValue10022_split_3 = slot3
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

			slot5 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10022_split_3.color.r = slot5
			slot0.var_.highlightMatValue10022_split_3.color.g = slot5
			slot0.var_.highlightMatValue10022_split_3.color.b = slot5
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color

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

			slot4 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10022_split_3.color.r = 1
			slot0.var_.highlightMatValue10022_split_3.color.g = 1
			slot0.var_.highlightMatValue10022_split_3.color.b = 1
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 86-93, warpins: 4 ---
			slot4 = slot0.actors_.10017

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
			slot0.var_.highlightMatValue10017 = slot6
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

			slot8 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #20
			end


			--- BLOCK #19 127-140, warpins: 1 ---
			slot8 = Mathf.Lerp(1, 0.5, slot7)
			slot0.var_.highlightMatValue10017.color.r = slot8
			slot0.var_.highlightMatValue10017.color.g = slot8
			slot0.var_.highlightMatValue10017.color.b = slot8
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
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

			slot7 = if slot0.var_.highlightMatValue10017 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 157-165, warpins: 1 ---
			slot0.var_.highlightMatValue10017.color.r = 0.5
			slot0.var_.highlightMatValue10017.color.g = 0.5
			slot0.var_.highlightMatValue10017.color.b = 0.5
			slot0.var_.highlightMatValue10017.color = slot0.var_.highlightMatValue10017.color
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 166-171, warpins: 4 ---
			slot8 = 0.375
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[235].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211018].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211018", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 265-276, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211018", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211018", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_114211", "114211018", "story_v_out_114211.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 315-323, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211018", "story_v_out_114211.awb")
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
	Play114211019 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211019
		slot1.duration_ = 3.6
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211020(slot0.Play114211020)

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
			slot5 = slot0.actors_.10022_split_3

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
			slot0.var_.highlightMatValue10022_split_3 = slot7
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

			slot9 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 166-179, warpins: 1 ---
			slot9 = Mathf.Lerp(1, 0.5, slot8)
			slot0.var_.highlightMatValue10022_split_3.color.r = slot9
			slot0.var_.highlightMatValue10022_split_3.color.g = slot9
			slot0.var_.highlightMatValue10022_split_3.color.b = slot9
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color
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

			slot8 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 196-204, warpins: 1 ---
			slot0.var_.highlightMatValue10022_split_3.color.r = 0.5
			slot0.var_.highlightMatValue10022_split_3.color.g = 0.5
			slot0.var_.highlightMatValue10022_split_3.color.b = 0.5
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 205-212, warpins: 4 ---
			slot8 = slot0.actors_.10015_split_1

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
			slot0.var_.highlightMatValue10015_split_1 = slot10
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

			slot12 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #31
			end


			--- BLOCK #30 246-259, warpins: 1 ---
			slot12 = Mathf.Lerp(0.5, 1, slot11)
			slot0.var_.highlightMatValue10015_split_1.color.r = slot12
			slot0.var_.highlightMatValue10015_split_1.color.g = slot12
			slot0.var_.highlightMatValue10015_split_1.color.b = slot12
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color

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

			slot11 = if slot0.var_.highlightMatValue10015_split_1 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 276-289, warpins: 1 ---
			slot8.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10015_split_1.color.r = 1
			slot0.var_.highlightMatValue10015_split_1.color.g = 1
			slot0.var_.highlightMatValue10015_split_1.color.b = 1
			slot0.var_.highlightMatValue10015_split_1.color = slot0.var_.highlightMatValue10015_split_1.color
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 290-297, warpins: 4 ---
			slot11 = slot0.actors_.10015_split_1

			--- END OF BLOCK #35 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #36 298-302, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #37 303-308, warpins: 1 ---
			--- END OF BLOCK #37 ---

			slot13 = if slot11.GetComponent(slot11, "Image")

			 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 309-316, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1 = slot13
			slot0.var_.alphaOldValue10015_split_1 = slot13.color.a
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 317-320, warpins: 2 ---
			slot0.var_.alphaOldValue10015_split_1 = 0
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 321-325, warpins: 3 ---
			slot13 = 0.5
			--- END OF BLOCK #40 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #41 326-330, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 331-347, warpins: 1 ---
			slot15 = Mathf.Lerp(slot0.var_.alphaOldValue10015_split_1, 1, (slot0.time_ - slot12)/slot13)
			--- END OF BLOCK #42 ---

			slot16 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 348-356, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = slot15
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 357-361, warpins: 4 ---
			--- END OF BLOCK #44 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #45 362-367, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 368-372, warpins: 1 ---
			--- END OF BLOCK #46 ---

			slot14 = if slot0.var_.alphaMatValue10015_split_1 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 373-379, warpins: 1 ---
			slot0.var_.alphaMatValue10015_split_1.color.a = 1
			slot0.var_.alphaMatValue10015_split_1.color = slot0.var_.alphaMatValue10015_split_1.color
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 380-385, warpins: 4 ---
			slot15 = 0.4
			--- END OF BLOCK #48 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #49 386-390, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #50 391-478, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[208].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211019].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #50 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211019", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #51 479-490, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211019", "story_v_out_114211.awb")

			/1000 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #52 491-492, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot15 < slot19 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 493-497, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.duration_ < slot19 + slot14 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 498-501, warpins: 1 ---
			slot15 = slot19
			slot0.duration_ = slot19 + slot14

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 502-504, warpins: 4 ---
			--- END OF BLOCK #55 ---

			if slot17.prefab_name ~= "" then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 505-510, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.actors_[slot17.prefab_name] ~= nil then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 511-528, warpins: 1 ---
			slot0:RecordAudio("114211019", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot17.prefab_name].transform, "story_v_out_114211", "114211019", "story_v_out_114211.awb"))
			--- END OF BLOCK #57 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #59


			--- BLOCK #58 529-537, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211019", "story_v_out_114211.awb")
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 538-544, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 545-566, warpins: 3 ---
			slot19 = string.split(slot17, ".")

			--- END OF BLOCK #60 ---

			if 4 > #string.split(slot17, "\n")

			 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 567-570, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if 4 <= #slot19 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #62 571-571, warpins: 2 ---
			slot15 = slot15*3
			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 572-575, warpins: 2 ---
			--- END OF BLOCK #63 ---

			if slot14 <= slot0.time_ then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #64 576-580, warpins: 1 ---
			--- END OF BLOCK #64 ---

			if slot0.time_ < slot14 + slot15 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 581-592, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot14)/slot15

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 593-597, warpins: 3 ---
			--- END OF BLOCK #66 ---

			if slot14 + slot15 <= slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #67 598-603, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 604-617, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 618-618, warpins: 3 ---
			return 
			--- END OF BLOCK #69 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114211020 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211020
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
			slot0:Play114211021(slot0.Play114211021)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10022_split_3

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
			slot0.var_.highlightMatValue10022_split_3 = slot3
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

			slot5 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(0.5, 1, slot4)
			slot0.var_.highlightMatValue10022_split_3.color.r = slot5
			slot0.var_.highlightMatValue10022_split_3.color.g = slot5
			slot0.var_.highlightMatValue10022_split_3.color.b = slot5
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color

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

			slot4 = if slot0.var_.highlightMatValue10022_split_3 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-85, warpins: 1 ---
			slot1.transform:SetSiblingIndex(1)

			slot0.var_.highlightMatValue10022_split_3.color.r = 1
			slot0.var_.highlightMatValue10022_split_3.color.g = 1
			slot0.var_.highlightMatValue10022_split_3.color.b = 1
			slot0.var_.highlightMatValue10022_split_3.color = slot0.var_.highlightMatValue10022_split_3.color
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
			--- END OF BLOCK #24 ---

			if slot0.actors_.10022_split_6 == nil then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 172-211, warpins: 1 ---
			slot8 = Object.Instantiate(slot0.imageGo_, slot0.canvasGo_.transform)

			slot8.transform:SetSiblingIndex(1)

			slot8.name = slot7
			slot9 = slot8.GetComponent(slot8, typeof(Image))
			slot9.sprite = getSpriteWithoutAtlas("Textures/Character/Portrait/" .. slot7)

			slot9.SetNativeSize(slot9)

			slot8.transform.localPosition = Vector3.New(0, 100000, 0)
			slot0.actors_[slot7] = slot8
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 212-220, warpins: 2 ---
			slot8 = slot0.actors_.10022_split_6.transform
			--- END OF BLOCK #26 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 221-225, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 226-242, warpins: 1 ---
			slot0.var_.moveOldPos10022_split_6 = slot8.localPosition
			slot8.localScale = Vector3.New(1, 1, 1)

			slot0:CheckSpriteTmpPos("10022_split_6", 2)

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 243-247, warpins: 3 ---
			slot10 = 0.001
			--- END OF BLOCK #29 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 248-252, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 253-271, warpins: 1 ---
			slot8.localPosition = Vector3.Lerp(slot0.var_.moveOldPos10022_split_6, Vector3.New(-390, -350, -180), (slot0.time_ - slot9)/slot10)
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 272-276, warpins: 3 ---
			--- END OF BLOCK #32 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 277-282, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 283-289, warpins: 1 ---
			slot8.localPosition = Vector3.New(-390, -350, -180)
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 290-295, warpins: 3 ---
			slot12 = 0.1
			--- END OF BLOCK #35 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #36 296-300, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #37 301-388, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[235].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211020].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #37 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211020", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #38 389-400, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211020", "story_v_out_114211.awb")

			/1000 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #39 401-402, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot12 < slot16 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 403-407, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.duration_ < slot16 + slot11 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 408-411, warpins: 1 ---
			slot12 = slot16
			slot0.duration_ = slot16 + slot11

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 412-414, warpins: 4 ---
			--- END OF BLOCK #42 ---

			if slot14.prefab_name ~= "" then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 415-420, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.actors_[slot14.prefab_name] ~= nil then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 421-438, warpins: 1 ---
			slot0:RecordAudio("114211020", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot14.prefab_name].transform, "story_v_out_114211", "114211020", "story_v_out_114211.awb"))
			--- END OF BLOCK #44 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #46


			--- BLOCK #45 439-447, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211020", "story_v_out_114211.awb")
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 448-454, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 455-476, warpins: 3 ---
			slot16 = string.split(slot14, ".")

			--- END OF BLOCK #47 ---

			if 4 > #string.split(slot14, "\n")

			 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 477-480, warpins: 1 ---
			--- END OF BLOCK #48 ---

			if 4 <= #slot16 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 481-481, warpins: 2 ---
			slot12 = slot12*3
			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 482-485, warpins: 2 ---
			--- END OF BLOCK #50 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 486-490, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 491-502, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot11)/slot12

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 503-507, warpins: 3 ---
			--- END OF BLOCK #53 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 508-513, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 514-527, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 528-528, warpins: 3 ---
			return 
			--- END OF BLOCK #56 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play114211021 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211021
		slot1.duration_ = 4.366
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play114211022(slot0.Play114211022)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.10022_split_6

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
			slot0.var_.highlightMatValue10022_split_6 = slot3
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

			slot5 = if slot0.var_.highlightMatValue10022_split_6 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 42-55, warpins: 1 ---
			slot5 = Mathf.Lerp(1, 0.5, slot4)
			slot0.var_.highlightMatValue10022_split_6.color.r = slot5
			slot0.var_.highlightMatValue10022_split_6.color.g = slot5
			slot0.var_.highlightMatValue10022_split_6.color.b = slot5
			slot0.var_.highlightMatValue10022_split_6.color = slot0.var_.highlightMatValue10022_split_6.color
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

			slot4 = if slot0.var_.highlightMatValue10022_split_6 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 72-80, warpins: 1 ---
			slot0.var_.highlightMatValue10022_split_6.color.r = 0.5
			slot0.var_.highlightMatValue10022_split_6.color.g = 0.5
			slot0.var_.highlightMatValue10022_split_6.color.b = 0.5
			slot0.var_.highlightMatValue10022_split_6.color = slot0.var_.highlightMatValue10022_split_6.color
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
			slot8 = 0.575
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211021].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #26 ---

			if manager.audio:GetVoiceLength("story_v_out_114211", "114211021", "story_v_out_114211.awb")
			 ~= 0 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #27 265-276, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_114211", "114211021", "story_v_out_114211.awb")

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
			slot0:RecordAudio("114211021", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot10.prefab_name].transform, "story_v_out_114211", "114211021", "story_v_out_114211.awb"))
			--- END OF BLOCK #33 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #35


			--- BLOCK #34 315-323, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_114211", "114211021", "story_v_out_114211.awb")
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
	Play114211022 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 114211022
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
			slot1 = slot0.actors_.10022_split_3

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
			slot0.var_.alphaMatValue10022_split_3 = slot3
			slot0.var_.alphaOldValue10022_split_3 = slot3.color.a
			--- END OF BLOCK #3 ---

			FLOW; TARGET BLOCK #4


			--- BLOCK #4 28-31, warpins: 2 ---
			slot0.var_.alphaOldValue10022_split_3 = 1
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
			slot5 = Mathf.Lerp(slot0.var_.alphaOldValue10022_split_3, 0, (slot0.time_ - slot2)/slot3)
			--- END OF BLOCK #7 ---

			slot6 = if slot0.var_.alphaMatValue10022_split_3 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 59-67, warpins: 1 ---
			slot0.var_.alphaMatValue10022_split_3.color.a = slot5
			slot0.var_.alphaMatValue10022_split_3.color = slot0.var_.alphaMatValue10022_split_3.color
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

			slot4 = if slot0.var_.alphaMatValue10022_split_3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 84-90, warpins: 1 ---
			slot0.var_.alphaMatValue10022_split_3.color.a = 0
			slot0.var_.alphaMatValue10022_split_3.color = slot0.var_.alphaMatValue10022_split_3.color
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 91-96, warpins: 4 ---
			slot5 = 1.325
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[114211022].content)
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
	assets = {
		"Textures/Story/Background/F04"
	},
	voices = {
		"story_v_out_114211.awb"
	}
}
--- END OF BLOCK #0 ---



