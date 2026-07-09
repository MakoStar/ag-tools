--- BLOCK #0 1-35, warpins: 1 ---
return {
	Play116402001 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402001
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
			slot0:Play116402002(slot0.Play116402002)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.I05f == nil then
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
			slot0.bgs_.I05f.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.I05f.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.I05f:GetComponent("SpriteRenderer")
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

			if slot10 ~= "I05f" then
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
			slot4 = 1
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
			slot0:AudioAction("play", "effect", "se_story_16", "se_story_16_hit02", "")

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 248-256, warpins: 3 ---
			slot7 = manager.ui.mainCamera.transform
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


			--- BLOCK #28 262-265, warpins: 1 ---
			slot0.var_.shakeOldPos = slot7.localPosition
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 266-270, warpins: 3 ---
			slot9 = 2
			--- END OF BLOCK #29 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 271-275, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 276-294, warpins: 1 ---
			slot11, slot12 = math.modf(slot10)
			slot7.localPosition = Vector3.New(slot12*0.13, slot12*0.13, slot12*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 295-299, warpins: 3 ---
			--- END OF BLOCK #32 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 300-305, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 306-309, warpins: 1 ---
			slot7.localPosition = slot0.var_.shakeOldPos
			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 310-315, warpins: 3 ---
			slot11 = 0.666666666666667

			--- END OF BLOCK #35 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 316-320, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 321-331, warpins: 1 ---
			slot0:AudioAction("play", "music", "ui_battle", "ui_battle_stopbgm", "")

			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 332-337, warpins: 3 ---
			slot13 = 1.13333333333333

			--- END OF BLOCK #38 ---

			if 0.866666666666667 < slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 338-342, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 343-353, warpins: 1 ---
			slot0:AudioAction("play", "music", "bgm_story_scheme", "bgm_story_scheme", "bgm_story_scheme.awb")

			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 354-358, warpins: 3 ---
			--- END OF BLOCK #41 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 359-363, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 364-367, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 368-373, warpins: 3 ---
			--- END OF BLOCK #44 ---

			if slot14 + 1 <= slot0.time_ then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #45 374-379, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 380-383, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 384-388, warpins: 3 ---
			--- END OF BLOCK #47 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 389-394, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 395-400, warpins: 2 ---
			slot17 = 1.2

			--- END OF BLOCK #49 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 401-405, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 406-523, warpins: 1 ---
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402001].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 524-546, warpins: 3 ---
			slot16 = slot16 + 0.3
			slot21 = string.split(slot19, ".")

			--- END OF BLOCK #52 ---

			if 4 > #string.split(slot19, "\n")

			 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 547-550, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if 4 <= #slot21 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 551-551, warpins: 2 ---
			slot17 = slot17*3
			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 552-555, warpins: 2 ---
			--- END OF BLOCK #55 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 556-560, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 561-572, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot16)/slot17

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 573-577, warpins: 3 ---
			--- END OF BLOCK #58 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 578-583, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 584-597, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 598-598, warpins: 3 ---
			return 
			--- END OF BLOCK #61 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116402002 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402002
		slot1.duration_ = 9.233
		--- END OF BLOCK #0 ---

		if ({
			zh = 9.233,
			ja = 4.9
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
			slot0:Play116402003(slot0.Play116402003)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.actors_.1028ui_story == nil then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #1 7-37, warpins: 1 ---
			slot2 = Object.Instantiate(Asset.Load("Char/" .. slot1), slot0.stage_.transform)
			slot2.name = slot1
			slot2.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.actors_[slot1] = slot2

			--- END OF BLOCK #1 ---

			slot3 = if slot2.transform:Find("Directional Light")
			 then
			JUMP TO BLOCK #2
			else
			JUMP TO BLOCK #3
			end


			--- BLOCK #2 38-41, warpins: 1 ---
			SetActive(slot3.gameObject, false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 42-58, warpins: 2 ---
			slot2.GetComponentInChildren(slot2, typeof(CharacterEffect)).enabled = true

			--- END OF BLOCK #3 ---

			slot5 = if GameObjectTools.GetOrAddComponent(slot2, typeof(DynamicBoneHelper))
			 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 59-62, warpins: 1 ---
			slot5.EnableDynamicBone(slot5, false)
			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 63-105, warpins: 2 ---
			slot0:ShowWeapon(slot4.transform, false)

			slot0.var_[slot1 .. "Animator"] = slot4.gameObject:GetComponent(typeof(UnityEngine.Animator))
			slot0.var_[slot1 .. "Animator"].applyRootMotion = true
			slot0.var_[slot1 .. "LipSync"] = slot4.gameObject:GetComponentInChildren(typeof(RogoDigital.Lipsync.LipSync))
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 106-114, warpins: 2 ---
			slot2 = slot0.actors_.1028ui_story.transform
			--- END OF BLOCK #6 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 115-119, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 120-136, warpins: 1 ---
			slot0.var_.moveOldPos1028ui_story = slot2.localPosition

			slot0:ShowWeapon(slot0.var_[slot4 .. "Animator"].transform, true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 137-141, warpins: 3 ---
			slot4 = 0.001
			--- END OF BLOCK #9 ---

			if slot3 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 142-146, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot3 + slot4 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 147-185, warpins: 1 ---
			slot2.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1028ui_story, slot6, slot5)
			slot2.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot2.position.x, manager.ui.mainCamera.transform.position - slot2.position.y, manager.ui.mainCamera.transform.position - slot2.position.z)
			slot2.localEulerAngles.z = 0
			slot2.localEulerAngles.x = 0
			slot2.localEulerAngles = slot2.localEulerAngles
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 186-190, warpins: 3 ---
			--- END OF BLOCK #12 ---

			if slot3 + slot4 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 191-196, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot3 + slot4 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 197-223, warpins: 1 ---
			slot2.localPosition = Vector3.New(0, -0.9, -5.9)
			slot2.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot2.position.x, manager.ui.mainCamera.transform.position - slot2.position.y, manager.ui.mainCamera.transform.position - slot2.position.z)
			slot2.localEulerAngles.z = 0
			slot2.localEulerAngles.x = 0
			slot2.localEulerAngles = slot2.localEulerAngles
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 224-231, warpins: 3 ---
			slot5 = slot0.actors_.1028ui_story
			--- END OF BLOCK #15 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #16 232-236, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 237-241, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.var_.characterEffect1028ui_story == nil then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 242-250, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story = slot5.GetComponentInChildren(slot5, typeof(CharacterEffect))
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 251-255, warpins: 4 ---
			slot7 = 0.2
			--- END OF BLOCK #19 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 256-260, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 261-269, warpins: 1 ---
			slot8 = (slot0.time_ - slot6)/slot7
			--- END OF BLOCK #21 ---

			slot9 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 270-274, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = false
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 275-279, warpins: 4 ---
			--- END OF BLOCK #23 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #24 280-285, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 286-290, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot8 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 291-295, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = false

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 296-300, warpins: 4 ---
			--- END OF BLOCK #27 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 301-305, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 306-311, warpins: 1 ---
			slot0:PlayTimeline("1028ui_story", "StoryTimeline/CharAction/1028/1028action/1028action2_1")
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 312-316, warpins: 3 ---
			--- END OF BLOCK #30 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 317-321, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 322-327, warpins: 1 ---
			slot0:PlayTimeline("1028ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3104cva")

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 328-333, warpins: 3 ---
			slot11 = 0.725
			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #34 334-338, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #35 339-427, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[327].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #35 ---

			if manager.audio:GetVoiceLength("story_v_out_116402", "116402002", "story_v_out_116402.awb")
			 ~= 0 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #36 428-439, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116402", "116402002", "story_v_out_116402.awb")

			/1000 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #37 440-441, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot11 < slot15 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 442-446, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.duration_ < slot15 + slot10 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 447-450, warpins: 1 ---
			slot11 = slot15
			slot0.duration_ = slot15 + slot10

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 451-453, warpins: 4 ---
			--- END OF BLOCK #40 ---

			if slot13.prefab_name ~= "" then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 454-459, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.actors_[slot13.prefab_name] ~= nil then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 460-477, warpins: 1 ---
			slot0:RecordAudio("116402002", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot13.prefab_name].transform, "story_v_out_116402", "116402002", "story_v_out_116402.awb"))
			--- END OF BLOCK #42 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #44


			--- BLOCK #43 478-486, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116402", "116402002", "story_v_out_116402.awb")
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 487-493, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 494-515, warpins: 3 ---
			slot15 = string.split(slot13, ".")

			--- END OF BLOCK #45 ---

			if 4 > #string.split(slot13, "\n")

			 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 516-519, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if 4 <= #slot15 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 520-520, warpins: 2 ---
			slot11 = slot11*3
			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 521-524, warpins: 2 ---
			--- END OF BLOCK #48 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 525-529, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 530-541, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot10)/slot11

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 542-546, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 547-552, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 553-566, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 567-567, warpins: 3 ---
			return 
			--- END OF BLOCK #54 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116402003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402003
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
			slot0:Play116402004(slot0.Play116402004)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1028ui_story.transform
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
			slot0.var_.moveOldPos1028ui_story = slot1.localPosition

			slot0:ShowWeapon(slot0.var_[slot3 .. "Animator"].transform, true)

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


			--- BLOCK #5 42-80, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1028ui_story, slot5, slot4)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 81-85, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 86-91, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 92-118, warpins: 1 ---
			slot1.localPosition = Vector3.New(0, 100, 0)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 119-124, warpins: 3 ---
			slot5 = 0.3

			--- END OF BLOCK #9 ---

			if 0.533333333333333 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 125-129, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 130-140, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_16", "se_story_16_metal02", "")

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 141-146, warpins: 3 ---
			slot7 = 0.266666666666667

			--- END OF BLOCK #12 ---

			if 0.566666666666667 < slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 147-151, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 152-162, warpins: 1 ---
			slot0:AudioAction("play", "effect", "se_story_16", "se_story_16_energy02", "")

			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 163-171, warpins: 3 ---
			slot8 = manager.ui.mainCamera.transform
			--- END OF BLOCK #15 ---

			if 0.533333333333333 < slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 172-176, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 177-180, warpins: 1 ---
			slot0.var_.shakeOldPos = slot8.localPosition
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 181-185, warpins: 3 ---
			slot10 = 0.866666666666667
			--- END OF BLOCK #18 ---

			if slot9 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 186-190, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot9 + slot10 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 191-209, warpins: 1 ---
			slot12, slot13 = math.modf(slot11)
			slot8.localPosition = Vector3.New(slot13*0.13, slot13*0.13, slot13*0.13) + slot0.var_.shakeOldPos
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 210-214, warpins: 3 ---
			--- END OF BLOCK #21 ---

			if slot9 + slot10 <= slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #22 215-220, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ < slot9 + slot10 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #23 221-224, warpins: 1 ---
			slot8.localPosition = slot0.var_.shakeOldPos
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 225-230, warpins: 3 ---
			slot12 = 1.4
			--- END OF BLOCK #24 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #25 231-235, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 236-306, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402003].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 307-328, warpins: 3 ---
			slot16 = string.split(slot14, ".")

			--- END OF BLOCK #27 ---

			if 4 > #string.split(slot14, "\n")

			 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 329-332, warpins: 1 ---
			--- END OF BLOCK #28 ---

			if 4 <= #slot16 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 333-333, warpins: 2 ---
			slot12 = slot12*3
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 334-337, warpins: 2 ---
			--- END OF BLOCK #30 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 338-342, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 343-354, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot11)/slot12

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 355-359, warpins: 3 ---
			--- END OF BLOCK #33 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 360-365, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 366-379, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 380-380, warpins: 3 ---
			return 
			--- END OF BLOCK #36 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play116402004 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402004
		slot1.duration_ = 5.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.333,
			ja = 5.3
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
			slot0:Play116402005(slot0.Play116402005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1028ui_story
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

			if slot0.var_.characterEffect1028ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-51, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = false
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

			slot4 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 68-72, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = false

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
			slot0:PlayTimeline("1028ui_story", "StoryTimeline/CharAction/1028/1028action/1028action1_1")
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
			slot0:PlayTimeline("1028ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3203cva")

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 105-113, warpins: 3 ---
			slot6 = slot0.actors_.1028ui_story.transform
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
			slot0.var_.moveOldPos1028ui_story = slot6.localPosition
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
			slot6.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1028ui_story, slot10, slot9)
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
			slot6.localPosition = Vector3.New(-0.7, -0.9, -5.9)
			slot6.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot6.position.x, manager.ui.mainCamera.transform.position - slot6.position.y, manager.ui.mainCamera.transform.position - slot6.position.z)
			slot6.localEulerAngles.z = 0
			slot6.localEulerAngles.x = 0
			slot6.localEulerAngles = slot6.localEulerAngles
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 210-215, warpins: 3 ---
			--- END OF BLOCK #27 ---

			if slot0.actors_.1029ui_story == nil then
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
			slot10 = slot0.actors_.1029ui_story.transform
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
			slot0.var_.moveOldPos1029ui_story = slot10.localPosition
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
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1029ui_story, slot14, slot13)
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
			slot10.localPosition = Vector3.New(0.7, -1.09, -6.2)
			slot10.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot10.position.x, manager.ui.mainCamera.transform.position - slot10.position.y, manager.ui.mainCamera.transform.position - slot10.position.z)
			slot10.localEulerAngles.z = 0
			slot10.localEulerAngles.x = 0
			slot10.localEulerAngles = slot10.localEulerAngles
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 420-427, warpins: 3 ---
			slot13 = slot0.actors_.1029ui_story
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

			if slot0.var_.characterEffect1029ui_story == nil then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 438-446, warpins: 1 ---
			slot0.var_.characterEffect1029ui_story = slot13.GetComponentInChildren(slot13, typeof(CharacterEffect))
			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 447-451, warpins: 4 ---
			slot15 = 0.2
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

			slot17 = if slot0.var_.characterEffect1029ui_story then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 466-480, warpins: 1 ---
			slot0.var_.characterEffect1029ui_story.fillFlat = true
			slot0.var_.characterEffect1029ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot16)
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

			slot16 = if slot0.var_.characterEffect1029ui_story then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 497-506, warpins: 1 ---
			slot0.var_.characterEffect1029ui_story.fillFlat = true
			slot0.var_.characterEffect1029ui_story.fillRatio = 0.5
			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 507-512, warpins: 4 ---
			slot17 = 0.35
			--- END OF BLOCK #54 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #55 513-517, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #56 518-606, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[327].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402004].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #56 ---

			if manager.audio:GetVoiceLength("story_v_out_116402", "116402004", "story_v_out_116402.awb")
			 ~= 0 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #57 607-618, warpins: 1 ---
			--- END OF BLOCK #57 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116402", "116402004", "story_v_out_116402.awb")

			/1000 then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #58 619-620, warpins: 1 ---
			--- END OF BLOCK #58 ---

			if slot17 < slot21 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 621-625, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.duration_ < slot21 + slot16 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 626-629, warpins: 1 ---
			slot17 = slot21
			slot0.duration_ = slot21 + slot16

			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 630-632, warpins: 4 ---
			--- END OF BLOCK #61 ---

			if slot19.prefab_name ~= "" then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 633-638, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.actors_[slot19.prefab_name] ~= nil then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 639-656, warpins: 1 ---
			slot0:RecordAudio("116402004", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot19.prefab_name].transform, "story_v_out_116402", "116402004", "story_v_out_116402.awb"))
			--- END OF BLOCK #63 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #65


			--- BLOCK #64 657-665, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116402", "116402004", "story_v_out_116402.awb")
			--- END OF BLOCK #64 ---

			FLOW; TARGET BLOCK #65


			--- BLOCK #65 666-672, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 673-694, warpins: 3 ---
			slot21 = string.split(slot19, ".")

			--- END OF BLOCK #66 ---

			if 4 > #string.split(slot19, "\n")

			 then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #67 695-698, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if 4 <= #slot21 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 699-699, warpins: 2 ---
			slot17 = slot17*3
			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 700-703, warpins: 2 ---
			--- END OF BLOCK #69 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #70 704-708, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #71 709-720, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot16)/slot17

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #71 ---

			FLOW; TARGET BLOCK #72


			--- BLOCK #72 721-725, warpins: 3 ---
			--- END OF BLOCK #72 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #73
			else
			JUMP TO BLOCK #75
			end


			--- BLOCK #73 726-731, warpins: 1 ---
			--- END OF BLOCK #73 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #75
			end


			--- BLOCK #74 732-745, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #74 ---

			FLOW; TARGET BLOCK #75


			--- BLOCK #75 746-746, warpins: 3 ---
			return 
			--- END OF BLOCK #75 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116402005 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402005
		slot1.duration_ = 4.6
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.6,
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
			slot0:Play116402006(slot0.Play116402006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1028ui_story.transform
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
			slot0.var_.moveOldPos1028ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1028ui_story, slot5, slot4)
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
			slot1.localPosition = Vector3.New(-0.7, -0.9, -5.9)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 106-114, warpins: 3 ---
			slot4 = slot0.actors_.1029ui_story.transform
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
			slot0.var_.moveOldPos1029ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1029ui_story, slot8, slot7)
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
			slot4.localPosition = Vector3.New(0.7, -1.09, -6.2)
			slot4.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot4.position.x, manager.ui.mainCamera.transform.position - slot4.position.y, manager.ui.mainCamera.transform.position - slot4.position.z)
			slot4.localEulerAngles.z = 0
			slot4.localEulerAngles.x = 0
			slot4.localEulerAngles = slot4.localEulerAngles
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 211-218, warpins: 3 ---
			slot7 = slot0.actors_.1028ui_story
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 219-223, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #20 224-228, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.var_.characterEffect1028ui_story == nil then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 229-237, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story = slot7.GetComponentInChildren(slot7, typeof(CharacterEffect))
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 238-242, warpins: 4 ---
			slot9 = 0.2
			--- END OF BLOCK #22 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 243-247, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 248-256, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #24 ---

			slot11 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 257-271, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = true
			slot0.var_.characterEffect1028ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot10)
			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 272-276, warpins: 4 ---
			--- END OF BLOCK #26 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 277-282, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 283-287, warpins: 1 ---
			--- END OF BLOCK #28 ---

			slot10 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 288-297, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = true
			slot0.var_.characterEffect1028ui_story.fillRatio = 0.5
			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 298-305, warpins: 4 ---
			slot10 = slot0.actors_.1029ui_story
			--- END OF BLOCK #30 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #31 306-310, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #32 311-315, warpins: 1 ---
			--- END OF BLOCK #32 ---

			if slot0.var_.characterEffect1029ui_story == nil then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #34
			end


			--- BLOCK #33 316-324, warpins: 1 ---
			slot0.var_.characterEffect1029ui_story = slot10.GetComponentInChildren(slot10, typeof(CharacterEffect))
			--- END OF BLOCK #33 ---

			FLOW; TARGET BLOCK #34


			--- BLOCK #34 325-329, warpins: 4 ---
			slot12 = 0.2
			--- END OF BLOCK #34 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #35 330-334, warpins: 1 ---
			--- END OF BLOCK #35 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 335-343, warpins: 1 ---
			slot13 = (slot0.time_ - slot11)/slot12
			--- END OF BLOCK #36 ---

			slot14 = if slot0.var_.characterEffect1029ui_story then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 344-348, warpins: 1 ---
			slot0.var_.characterEffect1029ui_story.fillFlat = false
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 349-353, warpins: 4 ---
			--- END OF BLOCK #38 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #39 354-359, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 360-364, warpins: 1 ---
			--- END OF BLOCK #40 ---

			slot13 = if slot0.var_.characterEffect1029ui_story then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 365-369, warpins: 1 ---
			slot0.var_.characterEffect1029ui_story.fillFlat = false

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 370-374, warpins: 4 ---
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
			slot0:PlayTimeline("1029ui_story", "StoryTimeline/CharAction/story1029/1029action/1029action5_1")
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
			slot0:PlayTimeline("1029ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface1103cva")

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 402-407, warpins: 3 ---
			slot16 = 0.35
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


			--- BLOCK #50 413-501, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[319].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402005].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #50 ---

			if manager.audio:GetVoiceLength("story_v_out_116402", "116402005", "story_v_out_116402.awb")
			 ~= 0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #51 502-513, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116402", "116402005", "story_v_out_116402.awb")

			/1000 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #52 514-515, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot16 < slot20 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 516-520, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.duration_ < slot20 + slot15 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 521-524, warpins: 1 ---
			slot16 = slot20
			slot0.duration_ = slot20 + slot15

			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 525-527, warpins: 4 ---
			--- END OF BLOCK #55 ---

			if slot18.prefab_name ~= "" then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 528-533, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.actors_[slot18.prefab_name] ~= nil then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 534-551, warpins: 1 ---
			slot0:RecordAudio("116402005", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot18.prefab_name].transform, "story_v_out_116402", "116402005", "story_v_out_116402.awb"))
			--- END OF BLOCK #57 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #59


			--- BLOCK #58 552-560, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116402", "116402005", "story_v_out_116402.awb")
			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 561-567, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 568-589, warpins: 3 ---
			slot20 = string.split(slot18, ".")

			--- END OF BLOCK #60 ---

			if 4 > #string.split(slot18, "\n")

			 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 590-593, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if 4 <= #slot20 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #62 594-594, warpins: 2 ---
			slot16 = slot16*3
			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 595-598, warpins: 2 ---
			--- END OF BLOCK #63 ---

			if slot15 <= slot0.time_ then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #64 599-603, warpins: 1 ---
			--- END OF BLOCK #64 ---

			if slot0.time_ < slot15 + slot16 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 604-615, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot15)/slot16

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 616-620, warpins: 3 ---
			--- END OF BLOCK #66 ---

			if slot15 + slot16 <= slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #67 621-626, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #68 627-640, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 641-641, warpins: 3 ---
			return 
			--- END OF BLOCK #69 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116402006 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402006
		slot1.duration_ = 18.5
		--- END OF BLOCK #0 ---

		if ({
			zh = 9.5,
			ja = 18.5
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
			slot0:Play116402007(slot0.Play116402007)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1028ui_story.transform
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
			slot0.var_.moveOldPos1028ui_story = slot1.localPosition

			slot0:ShowWeapon(slot0.var_[slot3 .. "Animator"].transform, false)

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


			--- BLOCK #5 42-80, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1028ui_story, slot5, slot4)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 81-85, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 86-91, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 92-118, warpins: 1 ---
			slot1.localPosition = Vector3.New(-0.7, -0.9, -5.9)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 119-126, warpins: 3 ---
			slot4 = slot0.actors_.1028ui_story
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 127-131, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 132-136, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.var_.characterEffect1028ui_story == nil then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 137-145, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 146-150, warpins: 4 ---
			slot6 = 0.2
			--- END OF BLOCK #13 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #14 151-155, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #15 156-164, warpins: 1 ---
			slot7 = (slot0.time_ - slot5)/slot6
			--- END OF BLOCK #15 ---

			slot8 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 165-169, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = false
			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 170-174, warpins: 4 ---
			--- END OF BLOCK #17 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #18 175-180, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 181-185, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot7 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 186-190, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = false
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 191-198, warpins: 4 ---
			slot7 = slot0.actors_.1029ui_story
			--- END OF BLOCK #21 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 199-203, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 204-208, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.var_.characterEffect1029ui_story == nil then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 209-217, warpins: 1 ---
			slot0.var_.characterEffect1029ui_story = slot7.GetComponentInChildren(slot7, typeof(CharacterEffect))
			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 218-222, warpins: 4 ---
			slot9 = 0.2
			--- END OF BLOCK #25 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #26 223-227, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 228-236, warpins: 1 ---
			slot10 = (slot0.time_ - slot8)/slot9
			--- END OF BLOCK #27 ---

			slot11 = if slot0.var_.characterEffect1029ui_story then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 237-251, warpins: 1 ---
			slot0.var_.characterEffect1029ui_story.fillFlat = true
			slot0.var_.characterEffect1029ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot10)
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 252-256, warpins: 4 ---
			--- END OF BLOCK #29 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #30 257-262, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 263-267, warpins: 1 ---
			--- END OF BLOCK #31 ---

			slot10 = if slot0.var_.characterEffect1029ui_story then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 268-277, warpins: 1 ---
			slot0.var_.characterEffect1029ui_story.fillFlat = true
			slot0.var_.characterEffect1029ui_story.fillRatio = 0.5

			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 278-282, warpins: 4 ---
			--- END OF BLOCK #33 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 283-287, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 288-293, warpins: 1 ---
			slot0:PlayTimeline("1028ui_story", "StoryTimeline/CharAction/1028/1028action/1028action6_1")
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 294-298, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 299-303, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 304-309, warpins: 1 ---
			slot0:PlayTimeline("1028ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface0104cva")

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 310-315, warpins: 3 ---
			slot13 = 1.175
			--- END OF BLOCK #39 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #40 316-320, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #41 321-409, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[327].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402006].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #41 ---

			if manager.audio:GetVoiceLength("story_v_out_116402", "116402006", "story_v_out_116402.awb")
			 ~= 0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #42 410-421, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116402", "116402006", "story_v_out_116402.awb")

			/1000 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #43 422-423, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot13 < slot17 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #44 424-428, warpins: 1 ---
			--- END OF BLOCK #44 ---

			if slot0.duration_ < slot17 + slot12 then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #46
			end


			--- BLOCK #45 429-432, warpins: 1 ---
			slot13 = slot17
			slot0.duration_ = slot17 + slot12

			--- END OF BLOCK #45 ---

			FLOW; TARGET BLOCK #46


			--- BLOCK #46 433-435, warpins: 4 ---
			--- END OF BLOCK #46 ---

			if slot15.prefab_name ~= "" then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 436-441, warpins: 1 ---
			--- END OF BLOCK #47 ---

			if slot0.actors_[slot15.prefab_name] ~= nil then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 442-459, warpins: 1 ---
			slot0:RecordAudio("116402006", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot15.prefab_name].transform, "story_v_out_116402", "116402006", "story_v_out_116402.awb"))
			--- END OF BLOCK #48 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #50


			--- BLOCK #49 460-468, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116402", "116402006", "story_v_out_116402.awb")
			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 469-475, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 476-497, warpins: 3 ---
			slot17 = string.split(slot15, ".")

			--- END OF BLOCK #51 ---

			if 4 > #string.split(slot15, "\n")

			 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 498-501, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if 4 <= #slot17 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 502-502, warpins: 2 ---
			slot13 = slot13*3
			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 503-506, warpins: 2 ---
			--- END OF BLOCK #54 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 507-511, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 512-523, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot12)/slot13

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 524-528, warpins: 3 ---
			--- END OF BLOCK #57 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #58 529-534, warpins: 1 ---
			--- END OF BLOCK #58 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 535-548, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 549-549, warpins: 3 ---
			return 
			--- END OF BLOCK #60 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play116402007 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402007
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
			slot0:Play116402008(slot0.Play116402008)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1028ui_story.transform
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
			slot0.var_.moveOldPos1028ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1028ui_story, slot5, slot4)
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
			slot4 = slot0.actors_.1029ui_story.transform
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
			slot0.var_.moveOldPos1029ui_story = slot4.localPosition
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
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1029ui_story, slot8, slot7)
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
			slot8 = 0.925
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402007].content)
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
	Play116402008 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402008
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
			slot0:Play116402009(slot0.Play116402009)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402008].content)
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
	Play116402009 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402009
		slot1.duration_ = 3.166
		--- END OF BLOCK #0 ---

		if ({
			zh = 2.466,
			ja = 3.166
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
			slot0:Play116402010(slot0.Play116402010)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1028ui_story.transform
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
			slot0.var_.moveOldPos1028ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1028ui_story, slot5, slot4)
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
			slot1.localPosition = Vector3.New(0, -0.9, -5.9)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 106-113, warpins: 3 ---
			slot4 = slot0.actors_.1028ui_story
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

			if slot0.var_.characterEffect1028ui_story == nil then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 124-132, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 133-137, warpins: 4 ---
			slot6 = 0.2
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

			slot8 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 152-156, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = false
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

			slot7 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 173-177, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = false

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
			slot0:PlayTimeline("1028ui_story", "StoryTimeline/CharAction/1028/1028action/1028action1_1")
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
			slot0:PlayTimeline("1028ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface3202cva")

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


			--- BLOCK #29 221-309, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[327].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402009].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_116402", "116402009", "story_v_out_116402.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 310-321, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116402", "116402009", "story_v_out_116402.awb")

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
			slot0:RecordAudio("116402009", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_116402", "116402009", "story_v_out_116402.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 360-368, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116402", "116402009", "story_v_out_116402.awb")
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
	Play116402010 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402010
		slot1.duration_ = 2
		slot1.onSingleLineFinish_ = function ()
			--- BLOCK #0 1-10, warpins: 1 ---
			slot0.onSingleLineUpdate_ = nil
			slot0.onSingleLineFinish_ = nil
			slot0.state_ = "waiting"

			return 
			--- END OF BLOCK #0 ---



		end
		slot1.playNext_ = function (slot0)
			--- BLOCK #0 1-2, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0 == 1 then
			JUMP TO BLOCK #1
			else
			JUMP TO BLOCK #2
			end


			--- BLOCK #1 3-7, warpins: 1 ---
			slot0:Play116402011(slot0.Play116402011)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-8, warpins: 1 ---
			slot1 = slot0.actors_.1028ui_story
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

			if slot0.var_.characterEffect1028ui_story == nil then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #4
			end


			--- BLOCK #3 19-27, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story = slot1.GetComponentInChildren(slot1, typeof(CharacterEffect))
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

			slot5 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #8
			end


			--- BLOCK #7 47-61, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = true
			slot0.var_.characterEffect1028ui_story.fillRatio = Mathf.Lerp(0, 0.5, slot4)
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

			slot4 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 78-87, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = true
			slot0.var_.characterEffect1028ui_story.fillRatio = 0.5
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 88-93, warpins: 4 ---
			slot5 = 0.2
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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[319].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1029")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #14 ---

			if manager.audio:GetVoiceLength("story_v_out_116402", "116402010", "story_v_out_116402.awb")
			 ~= 0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #15 202-213, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116402", "116402010", "story_v_out_116402.awb")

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
			slot0:RecordAudio("116402010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot7.prefab_name].transform, "story_v_out_116402", "116402010", "story_v_out_116402.awb"))
			--- END OF BLOCK #21 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #23


			--- BLOCK #22 252-260, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116402", "116402010", "story_v_out_116402.awb")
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
	Play116402011 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402011
		slot1.duration_ = 6.5
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.066,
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
			slot0:Play116402012(slot0.Play116402012)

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


			--- BLOCK #2 12-114, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, true)

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[319].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, true)
			slot0.iconController_:SetSelectedState("hero")

			slot0.icon_.sprite = getSpriteWithoutAtlas("Textures/Story/Character/" .. "story_1029")
			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402011].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_116402", "116402011", "story_v_out_116402.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 115-126, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116402", "116402011", "story_v_out_116402.awb")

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
			slot0:RecordAudio("116402011", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_116402", "116402011", "story_v_out_116402.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 165-173, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116402", "116402011", "story_v_out_116402.awb")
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
	Play116402012 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402012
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
			slot0:Play116402013(slot0.Play116402013)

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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402012].content)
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
	Play116402013 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402013
		slot1.duration_ = 4.433
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.233,
			ja = 4.433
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
			slot0:Play116402014(slot0.Play116402014)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.actors_.1028ui_story.transform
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
			slot0.var_.moveOldPos1028ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1028ui_story, slot5, slot4)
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
			slot1.localPosition = Vector3.New(0, -0.9, -5.9)
			slot1.forward = Vector3.New(manager.ui.mainCamera.transform.position - slot1.position.x, manager.ui.mainCamera.transform.position - slot1.position.y, manager.ui.mainCamera.transform.position - slot1.position.z)
			slot1.localEulerAngles.z = 0
			slot1.localEulerAngles.x = 0
			slot1.localEulerAngles = slot1.localEulerAngles
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 106-113, warpins: 3 ---
			slot4 = slot0.actors_.1028ui_story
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

			if slot0.var_.characterEffect1028ui_story == nil then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 124-132, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story = slot4.GetComponentInChildren(slot4, typeof(CharacterEffect))
			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 133-137, warpins: 4 ---
			slot6 = 0.2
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

			slot8 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 152-156, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = false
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

			slot7 = if slot0.var_.characterEffect1028ui_story then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 173-177, warpins: 1 ---
			slot0.var_.characterEffect1028ui_story.fillFlat = false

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
			slot0:PlayTimeline("1028ui_story", "StoryTimeline/CharAction/1028/1028action/1028action5_1")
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
			slot0:PlayTimeline("1028ui_story", "StoryTimeline/CharAction/public_expression/public_lipsync/publicface2103cva")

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

			slot0.leftNameTxt_.text = slot0:FormatText(StoryNameCfg[327].name)

			UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(slot0.leftNameTxt_.transform)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_black")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0.leftNameTxt_.text)
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402013].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #29 ---

			if manager.audio:GetVoiceLength("story_v_out_116402", "116402013", "story_v_out_116402.awb")
			 ~= 0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #30 310-321, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_116402", "116402013", "story_v_out_116402.awb")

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
			slot0:RecordAudio("116402013", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot12.prefab_name].transform, "story_v_out_116402", "116402013", "story_v_out_116402.awb"))
			--- END OF BLOCK #36 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #38


			--- BLOCK #37 360-368, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_116402", "116402013", "story_v_out_116402.awb")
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
	Play116402014 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 116402014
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
			slot1 = slot0.actors_.1028ui_story.transform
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
			slot0.var_.moveOldPos1028ui_story = slot1.localPosition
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPos1028ui_story, slot5, slot4)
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
			slot5 = 1.225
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[116402014].content)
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
		"Textures/Story/Background/I05f"
	},
	voices = {
		"story_v_out_116402.awb"
	}
}
--- END OF BLOCK #0 ---



