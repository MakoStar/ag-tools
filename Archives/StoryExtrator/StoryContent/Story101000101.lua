--- BLOCK #0 1-31, warpins: 1 ---
return {
	Play100011001 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011001
		slot1.duration_ = 4.949999999999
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
			slot0:Play100011002(slot0.Play100011002)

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
			slot0:AudioAction("play", "music", "bgm_story_v0_prologue", "bgm_story_v0_prologue", "bgm_story_v0_prologue")

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 23-28, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if slot0.bgs_.STblack == nil then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #5
			end


			--- BLOCK #4 29-60, warpins: 1 ---
			slot4 = Object.Instantiate(slot0.paintGo_)
			slot4.GetComponent(slot4, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot3)
			slot4.name = slot3
			slot4.transform.parent = slot0.stage_.transform
			slot4.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot3] = slot4
			--- END OF BLOCK #4 ---

			FLOW; TARGET BLOCK #5


			--- BLOCK #5 61-65, warpins: 2 ---
			--- END OF BLOCK #5 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #6 66-70, warpins: 1 ---
			--- END OF BLOCK #6 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #7 71-106, warpins: 1 ---
			slot0.bgs_.STblack.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.STblack.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #7 ---

			slot8 = if slot0.bgs_.STblack:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #8 107-109, warpins: 1 ---
			--- END OF BLOCK #8 ---

			slot9 = if slot8.sprite then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #9 110-140, warpins: 1 ---
			--- END OF BLOCK #9 ---

			if (slot7.transform.localPosition - slot5.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot8.sprite.bounds.size.y < (slot7.transform.localPosition - slot5.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot8.sprite.bounds.size.x then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 141-142, warpins: 1 ---
			--- END OF BLOCK #10 ---

			slot18 = if not slot16 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 143-143, warpins: 2 ---
			slot18 = slot17
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 144-151, warpins: 2 ---
			slot7.transform.localScale = Vector3.New(slot18, slot18, 0)

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 152-156, warpins: 3 ---
			--- END OF BLOCK #13 ---

			for slot12, slot13 in pairs(slot0.bgs_)


			LOOP BLOCK #14
			GO OUT TO BLOCK #17


			--- BLOCK #14 157-158, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot12 ~= "STblack" then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 159-166, warpins: 1 ---
			slot13.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 167-168, warpins: 3 ---
			--- END OF BLOCK #16 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #13


			--- BLOCK #17 169-174, warpins: 3 ---
			--- END OF BLOCK #17 ---

			if slot0.bgs_.S0018 == nil then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 175-206, warpins: 1 ---
			slot6 = Object.Instantiate(slot0.paintGo_)
			slot6.GetComponent(slot6, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot5)
			slot6.name = slot5
			slot6.transform.parent = slot0.stage_.transform
			slot6.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot5] = slot6
			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 207-214, warpins: 2 ---
			slot6 = slot0.bgs_.S0018

			--- END OF BLOCK #19 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #20 215-219, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #24
			end


			--- BLOCK #21 220-225, warpins: 1 ---
			--- END OF BLOCK #21 ---

			slot8 = if slot6.GetComponent(slot6, "SpriteRenderer")

			 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 226-245, warpins: 1 ---
			slot8.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0018 = slot8.material.GetColor(slot9, "_Color").a
			slot0.var_.alphaMatValueS0018 = slot8.material
			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 246-249, warpins: 2 ---
			slot0.var_.alphaOldValueS0018 = 0
			--- END OF BLOCK #23 ---

			FLOW; TARGET BLOCK #24


			--- BLOCK #24 250-254, warpins: 3 ---
			slot8 = 1.5
			--- END OF BLOCK #24 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 255-259, warpins: 1 ---
			--- END OF BLOCK #25 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 260-276, warpins: 1 ---
			slot10 = Mathf.Lerp(slot0.var_.alphaOldValueS0018, 1, (slot0.time_ - slot7)/slot8)
			--- END OF BLOCK #26 ---

			slot11 = if slot0.var_.alphaMatValueS0018 then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 277-289, warpins: 1 ---
			slot0.var_.alphaMatValueS0018.GetColor(slot11, "_Color").a = slot10

			slot0.var_.alphaMatValueS0018:SetColor("_Color", slot0.var_.alphaMatValueS0018.GetColor(slot11, "_Color"))

			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 290-294, warpins: 4 ---
			--- END OF BLOCK #28 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 295-300, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 301-305, warpins: 1 ---
			--- END OF BLOCK #30 ---

			slot9 = if slot0.var_.alphaMatValueS0018 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 306-319, warpins: 1 ---
			slot0.var_.alphaMatValueS0018.GetColor(slot9, "_Color").a = 1

			slot0.var_.alphaMatValueS0018:SetColor("_Color", slot0.var_.alphaMatValueS0018.GetColor(slot9, "_Color"))

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 320-333, warpins: 4 ---
			slot9 = 0
			slot10 = 4.95

			--- END OF BLOCK #32 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011001", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #33 334-335, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot10 < slot11 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 336-340, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.duration_ < slot11 + slot9 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 341-344, warpins: 1 ---
			slot10 = slot11
			slot0.duration_ = slot11 + slot9

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 345-348, warpins: 4 ---
			--- END OF BLOCK #36 ---

			if slot9 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 349-353, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot9 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 354-364, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011001", "story_v_out_100011.awb")

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 365-369, warpins: 3 ---
			--- END OF BLOCK #39 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 370-374, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 375-405, warpins: 1 ---
			slot13 = slot0.fswbg_.transform:Find("textbox/content")
			slot13.GetComponent(slot13, "Text").alignment = UnityEngine.TextAnchor.MiddleLeft
			slot13.GetComponent(slot13, "RectTransform").offsetMin = Vector2.New(400, 105)
			slot13.GetComponent(slot13, "RectTransform").offsetMax = Vector2.New(-400, -200)

			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 406-410, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 411-415, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 416-476, warpins: 1 ---
			slot0.fswbg_:SetActive(true)
			slot0.dialog_:SetActive(false)

			slot0.fswtw_.percent = 0
			slot0.fswt_.text = slot0:FormatText(StoryWordCfg[100011001].content)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()
			SetActive(slot0.fswtw_.transform.parent:Find("bg/line").gameObject, false)
			slot0:ShowNextGo(false)

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 477-481, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if 0.100000001490116 < slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #46 482-486, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ <= slot14 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #48
			end


			--- BLOCK #47 487-497, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #47 ---

			FLOW; TARGET BLOCK #48


			--- BLOCK #48 498-502, warpins: 3 ---
			slot15 = 0
			--- END OF BLOCK #48 ---

			if slot14 <= slot0.time_ then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #49 503-507, warpins: 1 ---
			--- END OF BLOCK #49 ---

			if slot0.time_ < slot14 + slot15 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #51
			end


			--- BLOCK #50 508-539, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 1, slot16)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #50 ---

			FLOW; TARGET BLOCK #51


			--- BLOCK #51 540-544, warpins: 3 ---
			--- END OF BLOCK #51 ---

			if slot14 + slot15 <= slot0.time_ then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 545-550, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.time_ < slot14 + slot15 + slot0 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 551-564, warpins: 1 ---
			slot0.fswtw_.percent = 1

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 565-569, warpins: 3 ---
			--- END OF BLOCK #54 ---

			if 0.100000001490116 < slot0.time_ then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 570-574, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.time_ <= slot16 + slot0 then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 575-585, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #56 ---

			FLOW; TARGET BLOCK #57


			--- BLOCK #57 586-590, warpins: 3 ---
			slot17 = 1.86666666666667
			--- END OF BLOCK #57 ---

			if slot16 <= slot0.time_ then
			JUMP TO BLOCK #58
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #58 591-595, warpins: 1 ---
			--- END OF BLOCK #58 ---

			if slot0.time_ < slot16 + slot17 then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #60
			end


			--- BLOCK #59 596-627, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 1, slot18)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #59 ---

			FLOW; TARGET BLOCK #60


			--- BLOCK #60 628-632, warpins: 3 ---
			--- END OF BLOCK #60 ---

			if slot16 + slot17 <= slot0.time_ then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #61 633-638, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if slot0.time_ < slot16 + slot17 + slot0 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #63
			end


			--- BLOCK #62 639-652, warpins: 1 ---
			slot0.fswtw_.percent = 1

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #62 ---

			FLOW; TARGET BLOCK #63


			--- BLOCK #63 653-653, warpins: 3 ---
			return 
			--- END OF BLOCK #63 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play100011002 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011002
		slot1.duration_ = 21.166
		--- END OF BLOCK #0 ---

		if ({
			zh = 15.966,
			ja = 21.166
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
			slot0:Play100011003(slot0.Play100011003)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if slot0.bgs_.S0015 == nil then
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
			slot0.bgs_.S0015.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.S0015.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #4 ---

			slot6 = if slot0.bgs_.S0015:GetComponent("SpriteRenderer")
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

			if slot10 ~= "S0015" then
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


			--- BLOCK #16 157-173, warpins: 1 ---
			slot0.fswbg_:SetActive(false)
			slot0.dialog_:SetActive(true)
			slot0:ShowNextGo(false)

			--- END OF BLOCK #16 ---

			FLOW; TARGET BLOCK #17


			--- BLOCK #17 174-181, warpins: 3 ---
			slot4 = slot0.bgs_.S0015

			--- END OF BLOCK #17 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #18 182-186, warpins: 1 ---
			--- END OF BLOCK #18 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #19 187-192, warpins: 1 ---
			--- END OF BLOCK #19 ---

			slot6 = if slot4.GetComponent(slot4, "SpriteRenderer")

			 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 193-212, warpins: 1 ---
			slot6.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0015 = slot6.material.GetColor(slot7, "_Color").a
			slot0.var_.alphaMatValueS0015 = slot6.material
			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 213-216, warpins: 2 ---
			slot0.var_.alphaOldValueS0015 = 0
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 217-221, warpins: 3 ---
			slot6 = 1.5
			--- END OF BLOCK #22 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #23 222-226, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 227-243, warpins: 1 ---
			slot8 = Mathf.Lerp(slot0.var_.alphaOldValueS0015, 1, (slot0.time_ - slot5)/slot6)
			--- END OF BLOCK #24 ---

			slot9 = if slot0.var_.alphaMatValueS0015 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 244-256, warpins: 1 ---
			slot0.var_.alphaMatValueS0015.GetColor(slot9, "_Color").a = slot8

			slot0.var_.alphaMatValueS0015:SetColor("_Color", slot0.var_.alphaMatValueS0015.GetColor(slot9, "_Color"))

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 257-261, warpins: 4 ---
			--- END OF BLOCK #26 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #27 262-267, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #28 268-272, warpins: 1 ---
			--- END OF BLOCK #28 ---

			slot7 = if slot0.var_.alphaMatValueS0015 then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #29 273-286, warpins: 1 ---
			slot0.var_.alphaMatValueS0015.GetColor(slot7, "_Color").a = 1

			slot0.var_.alphaMatValueS0015:SetColor("_Color", slot0.var_.alphaMatValueS0015.GetColor(slot7, "_Color"))

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 287-295, warpins: 4 ---
			slot7 = slot0.bgs_.S0015.transform
			--- END OF BLOCK #30 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #31 296-300, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 301-304, warpins: 1 ---
			slot0.var_.moveOldPosS0015 = slot7.localPosition
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 305-309, warpins: 3 ---
			slot9 = 3
			--- END OF BLOCK #33 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 310-314, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 315-333, warpins: 1 ---
			slot7.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0015, Vector3.New(0, 1, 8), (slot0.time_ - slot8)/slot9)
			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 334-338, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 339-344, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 345-351, warpins: 1 ---
			slot7.localPosition = Vector3.New(0, 1, 8)
			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 352-356, warpins: 3 ---
			--- END OF BLOCK #39 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #40 357-361, warpins: 1 ---
			--- END OF BLOCK #40 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #42
			end


			--- BLOCK #41 362-365, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #41 ---

			FLOW; TARGET BLOCK #42


			--- BLOCK #42 366-371, warpins: 3 ---
			--- END OF BLOCK #42 ---

			if slot10 + 1.5 <= slot0.time_ then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 372-377, warpins: 1 ---
			--- END OF BLOCK #43 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 378-381, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 382-386, warpins: 3 ---
			--- END OF BLOCK #45 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 387-392, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 393-398, warpins: 2 ---
			slot13 = 1.5

			--- END OF BLOCK #47 ---

			if 1.5 < slot0.time_ then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #48 399-403, warpins: 1 ---
			--- END OF BLOCK #48 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #59
			end


			--- BLOCK #49 404-523, warpins: 1 ---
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011002].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #49 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011002", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #50 524-535, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011002", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #51 536-537, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot13 < slot17 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #52 538-542, warpins: 1 ---
			--- END OF BLOCK #52 ---

			if slot0.duration_ < slot17 + slot12 then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #54
			end


			--- BLOCK #53 543-546, warpins: 1 ---
			slot13 = slot17
			slot0.duration_ = slot17 + slot12

			--- END OF BLOCK #53 ---

			FLOW; TARGET BLOCK #54


			--- BLOCK #54 547-549, warpins: 4 ---
			--- END OF BLOCK #54 ---

			if slot15.prefab_name ~= "" then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #55 550-555, warpins: 1 ---
			--- END OF BLOCK #55 ---

			if slot0.actors_[slot15.prefab_name] ~= nil then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #57
			end


			--- BLOCK #56 556-573, warpins: 1 ---
			slot0:RecordAudio("100011002", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot15.prefab_name].transform, "story_v_out_100011", "100011002", "story_v_out_100011.awb"))
			--- END OF BLOCK #56 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #58


			--- BLOCK #57 574-582, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011002", "story_v_out_100011.awb")
			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 583-595, warpins: 3 ---
			slot0:RecordContent(string.gsub(slot16, "「盖亚」", "「盖亚」(Geyser宇宙)"))

			--- END OF BLOCK #58 ---

			FLOW; TARGET BLOCK #59


			--- BLOCK #59 596-618, warpins: 3 ---
			slot12 = slot12 + 0.3
			slot17 = string.split(slot15, ".")

			--- END OF BLOCK #59 ---

			if 4 > #string.split(slot15, "\n")

			 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 619-622, warpins: 1 ---
			--- END OF BLOCK #60 ---

			if 4 <= #slot17 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #62
			end


			--- BLOCK #61 623-623, warpins: 2 ---
			slot13 = slot13*3
			--- END OF BLOCK #61 ---

			FLOW; TARGET BLOCK #62


			--- BLOCK #62 624-627, warpins: 2 ---
			--- END OF BLOCK #62 ---

			if slot12 <= slot0.time_ then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #63 628-632, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if slot0.time_ < slot12 + slot13 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #64 633-644, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot12)/slot13

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #64 ---

			FLOW; TARGET BLOCK #65


			--- BLOCK #65 645-649, warpins: 3 ---
			--- END OF BLOCK #65 ---

			if slot12 + slot13 <= slot0.time_ then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #66 650-655, warpins: 1 ---
			--- END OF BLOCK #66 ---

			if slot0.time_ < slot12 + slot13 + slot0 then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #67 656-669, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #67 ---

			FLOW; TARGET BLOCK #68


			--- BLOCK #68 670-670, warpins: 3 ---
			return 
			--- END OF BLOCK #68 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play100011003 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011003
		slot1.duration_ = 23.333
		--- END OF BLOCK #0 ---

		if ({
			zh = 15.033,
			ja = 23.333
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
			slot0:Play100011004(slot0.Play100011004)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.bgs_.S0015.transform
			--- END OF BLOCK #0 ---

			if 0.967 < slot0.time_ then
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
			slot0.var_.moveOldPosS0015 = slot1.localPosition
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


			--- BLOCK #5 29-47, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0015, Vector3.New(0, -100, 10), (slot0.time_ - slot2)/slot3)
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
			slot1.localPosition = Vector3.New(0, -100, 10)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 66-71, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot0.bgs_.S0011 == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 72-103, warpins: 1 ---
			slot5 = Object.Instantiate(slot0.paintGo_)
			slot5.GetComponent(slot5, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot4)
			slot5.name = slot4
			slot5.transform.parent = slot0.stage_.transform
			slot5.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot4] = slot5
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 104-108, warpins: 2 ---
			--- END OF BLOCK #11 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #12 109-113, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #13 114-149, warpins: 1 ---
			slot0.bgs_.S0011.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.S0011.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #13 ---

			slot9 = if slot0.bgs_.S0011:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #14 150-152, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot10 = if slot9.sprite then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #15 153-183, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot9.sprite.bounds.size.y < (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot9.sprite.bounds.size.x then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 184-185, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot19 = if not slot17 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 186-186, warpins: 2 ---
			slot19 = slot18
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 187-194, warpins: 2 ---
			slot8.transform.localScale = Vector3.New(slot19, slot19, 0)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 195-199, warpins: 3 ---
			--- END OF BLOCK #19 ---

			for slot13, slot14 in pairs(slot0.bgs_)


			LOOP BLOCK #20
			GO OUT TO BLOCK #23


			--- BLOCK #20 200-201, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot13 ~= "S0011" then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 202-209, warpins: 1 ---
			slot14.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 210-211, warpins: 3 ---
			--- END OF BLOCK #22 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #19


			--- BLOCK #23 212-219, warpins: 3 ---
			slot6 = slot0.bgs_.S0015

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #24 220-224, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 225-230, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot8 = if slot6.GetComponent(slot6, "SpriteRenderer")

			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 231-250, warpins: 1 ---
			slot8.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0015 = slot8.material.GetColor(slot9, "_Color").a
			slot0.var_.alphaMatValueS0015 = slot8.material
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 251-254, warpins: 2 ---
			slot0.var_.alphaOldValueS0015 = 1
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 255-259, warpins: 3 ---
			slot8 = 1
			--- END OF BLOCK #28 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 260-264, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 265-281, warpins: 1 ---
			slot10 = Mathf.Lerp(slot0.var_.alphaOldValueS0015, 0, (slot0.time_ - slot7)/slot8)
			--- END OF BLOCK #30 ---

			slot11 = if slot0.var_.alphaMatValueS0015 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 282-294, warpins: 1 ---
			slot0.var_.alphaMatValueS0015.GetColor(slot11, "_Color").a = slot10

			slot0.var_.alphaMatValueS0015:SetColor("_Color", slot0.var_.alphaMatValueS0015.GetColor(slot11, "_Color"))

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 295-299, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #33 300-305, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 306-310, warpins: 1 ---
			--- END OF BLOCK #34 ---

			slot9 = if slot0.var_.alphaMatValueS0015 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 311-324, warpins: 1 ---
			slot0.var_.alphaMatValueS0015.GetColor(slot9, "_Color").a = 0

			slot0.var_.alphaMatValueS0015:SetColor("_Color", slot0.var_.alphaMatValueS0015.GetColor(slot9, "_Color"))

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-332, warpins: 4 ---
			slot9 = slot0.bgs_.S0011

			--- END OF BLOCK #36 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #37 333-337, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #38 338-343, warpins: 1 ---
			--- END OF BLOCK #38 ---

			slot11 = if slot9.GetComponent(slot9, "SpriteRenderer")

			 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 344-363, warpins: 1 ---
			slot11.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0011 = slot11.material.GetColor(slot12, "_Color").a
			slot0.var_.alphaMatValueS0011 = slot11.material
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 364-367, warpins: 2 ---
			slot0.var_.alphaOldValueS0011 = 0
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 368-372, warpins: 3 ---
			slot11 = 1.5
			--- END OF BLOCK #41 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #42 373-377, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-394, warpins: 1 ---
			slot13 = Mathf.Lerp(slot0.var_.alphaOldValueS0011, 1, (slot0.time_ - slot10)/slot11)
			--- END OF BLOCK #43 ---

			slot14 = if slot0.var_.alphaMatValueS0011 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 395-407, warpins: 1 ---
			slot0.var_.alphaMatValueS0011.GetColor(slot14, "_Color").a = slot13

			slot0.var_.alphaMatValueS0011:SetColor("_Color", slot0.var_.alphaMatValueS0011.GetColor(slot14, "_Color"))

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 408-412, warpins: 4 ---
			--- END OF BLOCK #45 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #46 413-418, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 419-423, warpins: 1 ---
			--- END OF BLOCK #47 ---

			slot12 = if slot0.var_.alphaMatValueS0011 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 424-437, warpins: 1 ---
			slot0.var_.alphaMatValueS0011.GetColor(slot12, "_Color").a = 1

			slot0.var_.alphaMatValueS0011:SetColor("_Color", slot0.var_.alphaMatValueS0011.GetColor(slot12, "_Color"))

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 438-446, warpins: 4 ---
			slot12 = slot0.bgs_.S0011.transform
			--- END OF BLOCK #49 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 447-451, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 452-455, warpins: 1 ---
			slot0.var_.moveOldPosS0011 = slot12.localPosition
			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 456-460, warpins: 3 ---
			slot14 = 3.075
			--- END OF BLOCK #52 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 461-465, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 466-484, warpins: 1 ---
			slot12.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0011, Vector3.New(0, 1, 9), (slot0.time_ - slot13)/slot14)
			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 485-489, warpins: 3 ---
			--- END OF BLOCK #55 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 490-495, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 496-502, warpins: 1 ---
			slot12.localPosition = Vector3.New(0, 1, 9)
			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 503-507, warpins: 3 ---
			--- END OF BLOCK #58 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 508-512, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 513-516, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 517-522, warpins: 3 ---
			--- END OF BLOCK #61 ---

			if slot15 + 2.5 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 523-528, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 529-532, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 533-537, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 538-543, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 544-549, warpins: 2 ---
			slot18 = 1.575

			--- END OF BLOCK #66 ---

			if 2.5 < slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #67 550-554, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #68 555-674, warpins: 1 ---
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

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011003].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #68 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011003", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #77
			end


			--- BLOCK #69 675-686, warpins: 1 ---
			--- END OF BLOCK #69 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011003", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #70 687-688, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if slot18 < slot22 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 689-693, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.duration_ < slot22 + slot17 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 694-697, warpins: 1 ---
			slot18 = slot22
			slot0.duration_ = slot22 + slot17

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 698-700, warpins: 4 ---
			--- END OF BLOCK #73 ---

			if slot20.prefab_name ~= "" then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #74 701-706, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if slot0.actors_[slot20.prefab_name] ~= nil then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 707-724, warpins: 1 ---
			slot0:RecordAudio("100011003", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot20.prefab_name].transform, "story_v_out_100011", "100011003", "story_v_out_100011.awb"))
			--- END OF BLOCK #75 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #77


			--- BLOCK #76 725-733, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011003", "story_v_out_100011.awb")
			--- END OF BLOCK #76 ---

			FLOW; TARGET BLOCK #77


			--- BLOCK #77 734-741, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #77 ---

			FLOW; TARGET BLOCK #78


			--- BLOCK #78 742-764, warpins: 3 ---
			slot17 = slot17 + 0.3
			slot22 = string.split(slot20, ".")

			--- END OF BLOCK #78 ---

			if 4 > #string.split(slot20, "\n")

			 then
			JUMP TO BLOCK #79
			else
			JUMP TO BLOCK #80
			end


			--- BLOCK #79 765-768, warpins: 1 ---
			--- END OF BLOCK #79 ---

			if 4 <= #slot22 then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #81
			end


			--- BLOCK #80 769-769, warpins: 2 ---
			slot18 = slot18*3
			--- END OF BLOCK #80 ---

			FLOW; TARGET BLOCK #81


			--- BLOCK #81 770-773, warpins: 2 ---
			--- END OF BLOCK #81 ---

			if slot17 <= slot0.time_ then
			JUMP TO BLOCK #82
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #82 774-778, warpins: 1 ---
			--- END OF BLOCK #82 ---

			if slot0.time_ < slot17 + slot18 then
			JUMP TO BLOCK #83
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #83 779-790, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot17)/slot18

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #83 ---

			FLOW; TARGET BLOCK #84


			--- BLOCK #84 791-795, warpins: 3 ---
			--- END OF BLOCK #84 ---

			if slot17 + slot18 <= slot0.time_ then
			JUMP TO BLOCK #85
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #85 796-801, warpins: 1 ---
			--- END OF BLOCK #85 ---

			if slot0.time_ < slot17 + slot18 + slot0 then
			JUMP TO BLOCK #86
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #86 802-815, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #86 ---

			FLOW; TARGET BLOCK #87


			--- BLOCK #87 816-816, warpins: 3 ---
			return 
			--- END OF BLOCK #87 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play100011004 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011004
		slot1.duration_ = 21.1
		--- END OF BLOCK #0 ---

		if ({
			zh = 16.266,
			ja = 21.1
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
			slot0:Play100011005(slot0.Play100011005)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.bgs_.S0011.transform
			--- END OF BLOCK #0 ---

			if 1 < slot0.time_ then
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
			slot0.var_.moveOldPosS0011 = slot1.localPosition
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


			--- BLOCK #5 29-47, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0011, Vector3.New(0, -100, 10), (slot0.time_ - slot2)/slot3)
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
			slot1.localPosition = Vector3.New(0, -100, 10)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 66-71, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot0.bgs_.S0012 == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 72-103, warpins: 1 ---
			slot5 = Object.Instantiate(slot0.paintGo_)
			slot5.GetComponent(slot5, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot4)
			slot5.name = slot4
			slot5.transform.parent = slot0.stage_.transform
			slot5.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot4] = slot5
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 104-108, warpins: 2 ---
			--- END OF BLOCK #11 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #12 109-113, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #13 114-149, warpins: 1 ---
			slot0.bgs_.S0012.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.S0012.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #13 ---

			slot9 = if slot0.bgs_.S0012:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #14 150-152, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot10 = if slot9.sprite then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #15 153-183, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot9.sprite.bounds.size.y < (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot9.sprite.bounds.size.x then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 184-185, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot19 = if not slot17 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 186-186, warpins: 2 ---
			slot19 = slot18
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 187-194, warpins: 2 ---
			slot8.transform.localScale = Vector3.New(slot19, slot19, 0)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 195-199, warpins: 3 ---
			--- END OF BLOCK #19 ---

			for slot13, slot14 in pairs(slot0.bgs_)


			LOOP BLOCK #20
			GO OUT TO BLOCK #23


			--- BLOCK #20 200-201, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot13 ~= "S0012" then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 202-209, warpins: 1 ---
			slot14.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 210-211, warpins: 3 ---
			--- END OF BLOCK #22 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #19


			--- BLOCK #23 212-219, warpins: 3 ---
			slot6 = slot0.bgs_.S0011

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #24 220-224, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 225-230, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot8 = if slot6.GetComponent(slot6, "SpriteRenderer")

			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 231-250, warpins: 1 ---
			slot8.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0011 = slot8.material.GetColor(slot9, "_Color").a
			slot0.var_.alphaMatValueS0011 = slot8.material
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 251-254, warpins: 2 ---
			slot0.var_.alphaOldValueS0011 = 1
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 255-259, warpins: 3 ---
			slot8 = 1
			--- END OF BLOCK #28 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 260-264, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 265-281, warpins: 1 ---
			slot10 = Mathf.Lerp(slot0.var_.alphaOldValueS0011, 0, (slot0.time_ - slot7)/slot8)
			--- END OF BLOCK #30 ---

			slot11 = if slot0.var_.alphaMatValueS0011 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 282-294, warpins: 1 ---
			slot0.var_.alphaMatValueS0011.GetColor(slot11, "_Color").a = slot10

			slot0.var_.alphaMatValueS0011:SetColor("_Color", slot0.var_.alphaMatValueS0011.GetColor(slot11, "_Color"))

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 295-299, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #33 300-305, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 306-310, warpins: 1 ---
			--- END OF BLOCK #34 ---

			slot9 = if slot0.var_.alphaMatValueS0011 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 311-324, warpins: 1 ---
			slot0.var_.alphaMatValueS0011.GetColor(slot9, "_Color").a = 0

			slot0.var_.alphaMatValueS0011:SetColor("_Color", slot0.var_.alphaMatValueS0011.GetColor(slot9, "_Color"))

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-332, warpins: 4 ---
			slot9 = slot0.bgs_.S0012

			--- END OF BLOCK #36 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #37 333-337, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #38 338-343, warpins: 1 ---
			--- END OF BLOCK #38 ---

			slot11 = if slot9.GetComponent(slot9, "SpriteRenderer")

			 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 344-363, warpins: 1 ---
			slot11.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0012 = slot11.material.GetColor(slot12, "_Color").a
			slot0.var_.alphaMatValueS0012 = slot11.material
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 364-367, warpins: 2 ---
			slot0.var_.alphaOldValueS0012 = 0
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 368-372, warpins: 3 ---
			slot11 = 1.5
			--- END OF BLOCK #41 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #42 373-377, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-394, warpins: 1 ---
			slot13 = Mathf.Lerp(slot0.var_.alphaOldValueS0012, 1, (slot0.time_ - slot10)/slot11)
			--- END OF BLOCK #43 ---

			slot14 = if slot0.var_.alphaMatValueS0012 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 395-407, warpins: 1 ---
			slot0.var_.alphaMatValueS0012.GetColor(slot14, "_Color").a = slot13

			slot0.var_.alphaMatValueS0012:SetColor("_Color", slot0.var_.alphaMatValueS0012.GetColor(slot14, "_Color"))

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 408-412, warpins: 4 ---
			--- END OF BLOCK #45 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #46 413-418, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 419-423, warpins: 1 ---
			--- END OF BLOCK #47 ---

			slot12 = if slot0.var_.alphaMatValueS0012 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 424-437, warpins: 1 ---
			slot0.var_.alphaMatValueS0012.GetColor(slot12, "_Color").a = 1

			slot0.var_.alphaMatValueS0012:SetColor("_Color", slot0.var_.alphaMatValueS0012.GetColor(slot12, "_Color"))

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 438-446, warpins: 4 ---
			slot12 = slot0.bgs_.S0012.transform
			--- END OF BLOCK #49 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 447-451, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 452-455, warpins: 1 ---
			slot0.var_.moveOldPosS0012 = slot12.localPosition
			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 456-460, warpins: 3 ---
			slot14 = 3.65
			--- END OF BLOCK #52 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 461-465, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 466-484, warpins: 1 ---
			slot12.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0012, Vector3.New(0, 1, 8), (slot0.time_ - slot13)/slot14)
			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 485-489, warpins: 3 ---
			--- END OF BLOCK #55 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 490-495, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 496-502, warpins: 1 ---
			slot12.localPosition = Vector3.New(0, 1, 8)
			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 503-507, warpins: 3 ---
			--- END OF BLOCK #58 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 508-512, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 513-516, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 517-522, warpins: 3 ---
			--- END OF BLOCK #61 ---

			if slot15 + 2.5 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 523-528, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 529-532, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 533-537, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 538-543, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 544-549, warpins: 2 ---
			slot18 = 2.15

			--- END OF BLOCK #66 ---

			if 2.5 < slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #67 550-554, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #68 555-674, warpins: 1 ---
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

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011004].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #68 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011004", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #77
			end


			--- BLOCK #69 675-686, warpins: 1 ---
			--- END OF BLOCK #69 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011004", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #70 687-688, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if slot18 < slot22 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 689-693, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.duration_ < slot22 + slot17 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 694-697, warpins: 1 ---
			slot18 = slot22
			slot0.duration_ = slot22 + slot17

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 698-700, warpins: 4 ---
			--- END OF BLOCK #73 ---

			if slot20.prefab_name ~= "" then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #74 701-706, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if slot0.actors_[slot20.prefab_name] ~= nil then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 707-724, warpins: 1 ---
			slot0:RecordAudio("100011004", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot20.prefab_name].transform, "story_v_out_100011", "100011004", "story_v_out_100011.awb"))
			--- END OF BLOCK #75 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #77


			--- BLOCK #76 725-733, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011004", "story_v_out_100011.awb")
			--- END OF BLOCK #76 ---

			FLOW; TARGET BLOCK #77


			--- BLOCK #77 734-741, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #77 ---

			FLOW; TARGET BLOCK #78


			--- BLOCK #78 742-764, warpins: 3 ---
			slot17 = slot17 + 0.3
			slot22 = string.split(slot20, ".")

			--- END OF BLOCK #78 ---

			if 4 > #string.split(slot20, "\n")

			 then
			JUMP TO BLOCK #79
			else
			JUMP TO BLOCK #80
			end


			--- BLOCK #79 765-768, warpins: 1 ---
			--- END OF BLOCK #79 ---

			if 4 <= #slot22 then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #81
			end


			--- BLOCK #80 769-769, warpins: 2 ---
			slot18 = slot18*3
			--- END OF BLOCK #80 ---

			FLOW; TARGET BLOCK #81


			--- BLOCK #81 770-773, warpins: 2 ---
			--- END OF BLOCK #81 ---

			if slot17 <= slot0.time_ then
			JUMP TO BLOCK #82
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #82 774-778, warpins: 1 ---
			--- END OF BLOCK #82 ---

			if slot0.time_ < slot17 + slot18 then
			JUMP TO BLOCK #83
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #83 779-790, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot17)/slot18

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #83 ---

			FLOW; TARGET BLOCK #84


			--- BLOCK #84 791-795, warpins: 3 ---
			--- END OF BLOCK #84 ---

			if slot17 + slot18 <= slot0.time_ then
			JUMP TO BLOCK #85
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #85 796-801, warpins: 1 ---
			--- END OF BLOCK #85 ---

			if slot0.time_ < slot17 + slot18 + slot0 then
			JUMP TO BLOCK #86
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #86 802-815, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #86 ---

			FLOW; TARGET BLOCK #87


			--- BLOCK #87 816-816, warpins: 3 ---
			return 
			--- END OF BLOCK #87 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play100011005 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011005
		slot1.duration_ = 6.433
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.433,
			ja = 6.433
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
			slot0:Play100011006(slot0.Play100011006)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.075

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


			--- BLOCK #2 12-131, warpins: 1 ---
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011005].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011005", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 132-143, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011005", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 144-145, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot6 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 146-150, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot6 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 151-154, warpins: 1 ---
			slot2 = slot6
			slot0.duration_ = slot6 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 155-157, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot4.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 158-163, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot4.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 164-181, warpins: 1 ---
			slot0:RecordAudio("100011005", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot4.prefab_name].transform, "story_v_out_100011", "100011005", "story_v_out_100011.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 182-190, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011005", "story_v_out_100011.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 191-203, warpins: 3 ---
			slot0:RecordContent(string.gsub(slot5, "「视骸」", "「视骸」(BUG)"))

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 204-226, warpins: 3 ---
			slot1 = slot1 + 0.3
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 227-230, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 231-231, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 232-235, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 236-240, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 241-252, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 253-257, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 258-263, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 264-277, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 278-278, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play100011006 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011006
		slot1.duration_ = 16.466
		--- END OF BLOCK #0 ---

		if ({
			zh = 10.733,
			ja = 16.466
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
			slot0:Play100011007(slot0.Play100011007)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.bgs_.S0012.transform
			--- END OF BLOCK #0 ---

			if 1 < slot0.time_ then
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
			slot0.var_.moveOldPosS0012 = slot1.localPosition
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


			--- BLOCK #5 29-47, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0012, Vector3.New(0, -100, 10), (slot0.time_ - slot2)/slot3)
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
			slot1.localPosition = Vector3.New(0, -100, 10)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 66-71, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot0.bgs_.S0016 == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 72-103, warpins: 1 ---
			slot5 = Object.Instantiate(slot0.paintGo_)
			slot5.GetComponent(slot5, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot4)
			slot5.name = slot4
			slot5.transform.parent = slot0.stage_.transform
			slot5.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot4] = slot5
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 104-108, warpins: 2 ---
			--- END OF BLOCK #11 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #12 109-113, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #13 114-149, warpins: 1 ---
			slot0.bgs_.S0016.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.S0016.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #13 ---

			slot9 = if slot0.bgs_.S0016:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #14 150-152, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot10 = if slot9.sprite then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #15 153-183, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot9.sprite.bounds.size.y < (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot9.sprite.bounds.size.x then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 184-185, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot19 = if not slot17 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 186-186, warpins: 2 ---
			slot19 = slot18
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 187-194, warpins: 2 ---
			slot8.transform.localScale = Vector3.New(slot19, slot19, 0)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 195-199, warpins: 3 ---
			--- END OF BLOCK #19 ---

			for slot13, slot14 in pairs(slot0.bgs_)


			LOOP BLOCK #20
			GO OUT TO BLOCK #23


			--- BLOCK #20 200-201, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot13 ~= "S0016" then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 202-209, warpins: 1 ---
			slot14.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 210-211, warpins: 3 ---
			--- END OF BLOCK #22 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #19


			--- BLOCK #23 212-219, warpins: 3 ---
			slot6 = slot0.bgs_.S0012

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #24 220-224, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 225-230, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot8 = if slot6.GetComponent(slot6, "SpriteRenderer")

			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 231-250, warpins: 1 ---
			slot8.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0012 = slot8.material.GetColor(slot9, "_Color").a
			slot0.var_.alphaMatValueS0012 = slot8.material
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 251-254, warpins: 2 ---
			slot0.var_.alphaOldValueS0012 = 1
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 255-259, warpins: 3 ---
			slot8 = 1
			--- END OF BLOCK #28 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 260-264, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 265-281, warpins: 1 ---
			slot10 = Mathf.Lerp(slot0.var_.alphaOldValueS0012, 0, (slot0.time_ - slot7)/slot8)
			--- END OF BLOCK #30 ---

			slot11 = if slot0.var_.alphaMatValueS0012 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 282-294, warpins: 1 ---
			slot0.var_.alphaMatValueS0012.GetColor(slot11, "_Color").a = slot10

			slot0.var_.alphaMatValueS0012:SetColor("_Color", slot0.var_.alphaMatValueS0012.GetColor(slot11, "_Color"))

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 295-299, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #33 300-305, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 306-310, warpins: 1 ---
			--- END OF BLOCK #34 ---

			slot9 = if slot0.var_.alphaMatValueS0012 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 311-324, warpins: 1 ---
			slot0.var_.alphaMatValueS0012.GetColor(slot9, "_Color").a = 0

			slot0.var_.alphaMatValueS0012:SetColor("_Color", slot0.var_.alphaMatValueS0012.GetColor(slot9, "_Color"))

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-332, warpins: 4 ---
			slot9 = slot0.bgs_.S0016

			--- END OF BLOCK #36 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #37 333-337, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #38 338-343, warpins: 1 ---
			--- END OF BLOCK #38 ---

			slot11 = if slot9.GetComponent(slot9, "SpriteRenderer")

			 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 344-363, warpins: 1 ---
			slot11.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0016 = slot11.material.GetColor(slot12, "_Color").a
			slot0.var_.alphaMatValueS0016 = slot11.material
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 364-367, warpins: 2 ---
			slot0.var_.alphaOldValueS0016 = 0
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 368-372, warpins: 3 ---
			slot11 = 1.5
			--- END OF BLOCK #41 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #42 373-377, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-394, warpins: 1 ---
			slot13 = Mathf.Lerp(slot0.var_.alphaOldValueS0016, 1, (slot0.time_ - slot10)/slot11)
			--- END OF BLOCK #43 ---

			slot14 = if slot0.var_.alphaMatValueS0016 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 395-407, warpins: 1 ---
			slot0.var_.alphaMatValueS0016.GetColor(slot14, "_Color").a = slot13

			slot0.var_.alphaMatValueS0016:SetColor("_Color", slot0.var_.alphaMatValueS0016.GetColor(slot14, "_Color"))

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 408-412, warpins: 4 ---
			--- END OF BLOCK #45 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #46 413-418, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 419-423, warpins: 1 ---
			--- END OF BLOCK #47 ---

			slot12 = if slot0.var_.alphaMatValueS0016 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 424-437, warpins: 1 ---
			slot0.var_.alphaMatValueS0016.GetColor(slot12, "_Color").a = 1

			slot0.var_.alphaMatValueS0016:SetColor("_Color", slot0.var_.alphaMatValueS0016.GetColor(slot12, "_Color"))

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 438-446, warpins: 4 ---
			slot12 = slot0.bgs_.S0016.transform
			--- END OF BLOCK #49 ---

			if 1.73333333333333 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 447-451, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 452-455, warpins: 1 ---
			slot0.var_.moveOldPosS0016 = slot12.localPosition
			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 456-460, warpins: 3 ---
			slot14 = 3.3
			--- END OF BLOCK #52 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 461-465, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 466-484, warpins: 1 ---
			slot12.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0016, Vector3.New(0, 1, 9), (slot0.time_ - slot13)/slot14)
			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 485-489, warpins: 3 ---
			--- END OF BLOCK #55 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 490-495, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 496-502, warpins: 1 ---
			slot12.localPosition = Vector3.New(0, 1, 9)
			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 503-507, warpins: 3 ---
			--- END OF BLOCK #58 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 508-512, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 513-516, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 517-522, warpins: 3 ---
			--- END OF BLOCK #61 ---

			if slot15 + 2.5 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 523-528, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 529-532, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 533-537, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 538-543, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 544-549, warpins: 2 ---
			slot18 = 0.975

			--- END OF BLOCK #66 ---

			if 2.5 < slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #67 550-554, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #68 555-674, warpins: 1 ---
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

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011006].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #68 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011006", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #77
			end


			--- BLOCK #69 675-686, warpins: 1 ---
			--- END OF BLOCK #69 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011006", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #70 687-688, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if slot18 < slot22 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 689-693, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.duration_ < slot22 + slot17 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 694-697, warpins: 1 ---
			slot18 = slot22
			slot0.duration_ = slot22 + slot17

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 698-700, warpins: 4 ---
			--- END OF BLOCK #73 ---

			if slot20.prefab_name ~= "" then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #74 701-706, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if slot0.actors_[slot20.prefab_name] ~= nil then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 707-724, warpins: 1 ---
			slot0:RecordAudio("100011006", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot20.prefab_name].transform, "story_v_out_100011", "100011006", "story_v_out_100011.awb"))
			--- END OF BLOCK #75 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #77


			--- BLOCK #76 725-733, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011006", "story_v_out_100011.awb")
			--- END OF BLOCK #76 ---

			FLOW; TARGET BLOCK #77


			--- BLOCK #77 734-741, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #77 ---

			FLOW; TARGET BLOCK #78


			--- BLOCK #78 742-764, warpins: 3 ---
			slot17 = slot17 + 0.3
			slot22 = string.split(slot20, ".")

			--- END OF BLOCK #78 ---

			if 4 > #string.split(slot20, "\n")

			 then
			JUMP TO BLOCK #79
			else
			JUMP TO BLOCK #80
			end


			--- BLOCK #79 765-768, warpins: 1 ---
			--- END OF BLOCK #79 ---

			if 4 <= #slot22 then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #81
			end


			--- BLOCK #80 769-769, warpins: 2 ---
			slot18 = slot18*3
			--- END OF BLOCK #80 ---

			FLOW; TARGET BLOCK #81


			--- BLOCK #81 770-773, warpins: 2 ---
			--- END OF BLOCK #81 ---

			if slot17 <= slot0.time_ then
			JUMP TO BLOCK #82
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #82 774-778, warpins: 1 ---
			--- END OF BLOCK #82 ---

			if slot0.time_ < slot17 + slot18 then
			JUMP TO BLOCK #83
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #83 779-790, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot17)/slot18

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #83 ---

			FLOW; TARGET BLOCK #84


			--- BLOCK #84 791-795, warpins: 3 ---
			--- END OF BLOCK #84 ---

			if slot17 + slot18 <= slot0.time_ then
			JUMP TO BLOCK #85
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #85 796-801, warpins: 1 ---
			--- END OF BLOCK #85 ---

			if slot0.time_ < slot17 + slot18 + slot0 then
			JUMP TO BLOCK #86
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #86 802-815, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #86 ---

			FLOW; TARGET BLOCK #87


			--- BLOCK #87 816-816, warpins: 3 ---
			return 
			--- END OF BLOCK #87 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play100011007 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011007
		slot1.duration_ = 13.966
		--- END OF BLOCK #0 ---

		if ({
			zh = 10.666,
			ja = 13.966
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
			slot0:Play100011008(slot0.Play100011008)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.bgs_.S0016.transform
			--- END OF BLOCK #0 ---

			if 1 < slot0.time_ then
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
			slot0.var_.moveOldPosS0016 = slot1.localPosition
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


			--- BLOCK #5 29-47, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0016, Vector3.New(0, -100, 10), (slot0.time_ - slot2)/slot3)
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
			slot1.localPosition = Vector3.New(0, -100, 10)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 66-71, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot0.bgs_.S0017 == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 72-103, warpins: 1 ---
			slot5 = Object.Instantiate(slot0.paintGo_)
			slot5.GetComponent(slot5, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot4)
			slot5.name = slot4
			slot5.transform.parent = slot0.stage_.transform
			slot5.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot4] = slot5
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 104-108, warpins: 2 ---
			--- END OF BLOCK #11 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #12 109-113, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #13 114-149, warpins: 1 ---
			slot0.bgs_.S0017.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.S0017.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #13 ---

			slot9 = if slot0.bgs_.S0017:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #14 150-152, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot10 = if slot9.sprite then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #15 153-183, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot9.sprite.bounds.size.y < (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot9.sprite.bounds.size.x then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 184-185, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot19 = if not slot17 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 186-186, warpins: 2 ---
			slot19 = slot18
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 187-194, warpins: 2 ---
			slot8.transform.localScale = Vector3.New(slot19, slot19, 0)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 195-199, warpins: 3 ---
			--- END OF BLOCK #19 ---

			for slot13, slot14 in pairs(slot0.bgs_)


			LOOP BLOCK #20
			GO OUT TO BLOCK #23


			--- BLOCK #20 200-201, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot13 ~= "S0017" then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 202-209, warpins: 1 ---
			slot14.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 210-211, warpins: 3 ---
			--- END OF BLOCK #22 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #19


			--- BLOCK #23 212-219, warpins: 3 ---
			slot6 = slot0.bgs_.S0017

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #24 220-224, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 225-230, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot8 = if slot6.GetComponent(slot6, "SpriteRenderer")

			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 231-250, warpins: 1 ---
			slot8.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0017 = slot8.material.GetColor(slot9, "_Color").a
			slot0.var_.alphaMatValueS0017 = slot8.material
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 251-254, warpins: 2 ---
			slot0.var_.alphaOldValueS0017 = 1
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 255-259, warpins: 3 ---
			slot8 = 1
			--- END OF BLOCK #28 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 260-264, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 265-281, warpins: 1 ---
			slot10 = Mathf.Lerp(slot0.var_.alphaOldValueS0017, 0, (slot0.time_ - slot7)/slot8)
			--- END OF BLOCK #30 ---

			slot11 = if slot0.var_.alphaMatValueS0017 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 282-294, warpins: 1 ---
			slot0.var_.alphaMatValueS0017.GetColor(slot11, "_Color").a = slot10

			slot0.var_.alphaMatValueS0017:SetColor("_Color", slot0.var_.alphaMatValueS0017.GetColor(slot11, "_Color"))

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 295-299, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #33 300-305, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 306-310, warpins: 1 ---
			--- END OF BLOCK #34 ---

			slot9 = if slot0.var_.alphaMatValueS0017 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 311-324, warpins: 1 ---
			slot0.var_.alphaMatValueS0017.GetColor(slot9, "_Color").a = 0

			slot0.var_.alphaMatValueS0017:SetColor("_Color", slot0.var_.alphaMatValueS0017.GetColor(slot9, "_Color"))

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-332, warpins: 4 ---
			slot9 = slot0.bgs_.S0017

			--- END OF BLOCK #36 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #37 333-337, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #38 338-343, warpins: 1 ---
			--- END OF BLOCK #38 ---

			slot11 = if slot9.GetComponent(slot9, "SpriteRenderer")

			 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 344-363, warpins: 1 ---
			slot11.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0017 = slot11.material.GetColor(slot12, "_Color").a
			slot0.var_.alphaMatValueS0017 = slot11.material
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 364-367, warpins: 2 ---
			slot0.var_.alphaOldValueS0017 = 0
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 368-372, warpins: 3 ---
			slot11 = 1
			--- END OF BLOCK #41 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #42 373-377, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-394, warpins: 1 ---
			slot13 = Mathf.Lerp(slot0.var_.alphaOldValueS0017, 1, (slot0.time_ - slot10)/slot11)
			--- END OF BLOCK #43 ---

			slot14 = if slot0.var_.alphaMatValueS0017 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 395-407, warpins: 1 ---
			slot0.var_.alphaMatValueS0017.GetColor(slot14, "_Color").a = slot13

			slot0.var_.alphaMatValueS0017:SetColor("_Color", slot0.var_.alphaMatValueS0017.GetColor(slot14, "_Color"))

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 408-412, warpins: 4 ---
			--- END OF BLOCK #45 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #46 413-418, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 419-423, warpins: 1 ---
			--- END OF BLOCK #47 ---

			slot12 = if slot0.var_.alphaMatValueS0017 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 424-437, warpins: 1 ---
			slot0.var_.alphaMatValueS0017.GetColor(slot12, "_Color").a = 1

			slot0.var_.alphaMatValueS0017:SetColor("_Color", slot0.var_.alphaMatValueS0017.GetColor(slot12, "_Color"))

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 438-446, warpins: 4 ---
			slot12 = slot0.bgs_.S0017.transform
			--- END OF BLOCK #49 ---

			if 1.5 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 447-451, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 452-455, warpins: 1 ---
			slot0.var_.moveOldPosS0017 = slot12.localPosition
			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 456-460, warpins: 3 ---
			slot14 = 1.8
			--- END OF BLOCK #52 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 461-465, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 466-484, warpins: 1 ---
			slot12.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0017, Vector3.New(0, 1, 9), (slot0.time_ - slot13)/slot14)
			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 485-489, warpins: 3 ---
			--- END OF BLOCK #55 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 490-495, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 496-502, warpins: 1 ---
			slot12.localPosition = Vector3.New(0, 1, 9)
			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 503-507, warpins: 3 ---
			--- END OF BLOCK #58 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 508-512, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 513-516, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 517-522, warpins: 3 ---
			--- END OF BLOCK #61 ---

			if slot15 + 2 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 523-528, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 529-532, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 533-537, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 538-543, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 544-549, warpins: 2 ---
			slot18 = 1.65

			--- END OF BLOCK #66 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #67 550-554, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #68 555-674, warpins: 1 ---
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

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011007].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #68 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011007", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #77
			end


			--- BLOCK #69 675-686, warpins: 1 ---
			--- END OF BLOCK #69 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011007", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #70 687-688, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if slot18 < slot22 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 689-693, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.duration_ < slot22 + slot17 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 694-697, warpins: 1 ---
			slot18 = slot22
			slot0.duration_ = slot22 + slot17

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 698-700, warpins: 4 ---
			--- END OF BLOCK #73 ---

			if slot20.prefab_name ~= "" then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #74 701-706, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if slot0.actors_[slot20.prefab_name] ~= nil then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 707-724, warpins: 1 ---
			slot0:RecordAudio("100011007", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot20.prefab_name].transform, "story_v_out_100011", "100011007", "story_v_out_100011.awb"))
			--- END OF BLOCK #75 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #77


			--- BLOCK #76 725-733, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011007", "story_v_out_100011.awb")
			--- END OF BLOCK #76 ---

			FLOW; TARGET BLOCK #77


			--- BLOCK #77 734-741, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #77 ---

			FLOW; TARGET BLOCK #78


			--- BLOCK #78 742-764, warpins: 3 ---
			slot17 = slot17 + 0.3
			slot22 = string.split(slot20, ".")

			--- END OF BLOCK #78 ---

			if 4 > #string.split(slot20, "\n")

			 then
			JUMP TO BLOCK #79
			else
			JUMP TO BLOCK #80
			end


			--- BLOCK #79 765-768, warpins: 1 ---
			--- END OF BLOCK #79 ---

			if 4 <= #slot22 then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #81
			end


			--- BLOCK #80 769-769, warpins: 2 ---
			slot18 = slot18*3
			--- END OF BLOCK #80 ---

			FLOW; TARGET BLOCK #81


			--- BLOCK #81 770-773, warpins: 2 ---
			--- END OF BLOCK #81 ---

			if slot17 <= slot0.time_ then
			JUMP TO BLOCK #82
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #82 774-778, warpins: 1 ---
			--- END OF BLOCK #82 ---

			if slot0.time_ < slot17 + slot18 then
			JUMP TO BLOCK #83
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #83 779-790, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot17)/slot18

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #83 ---

			FLOW; TARGET BLOCK #84


			--- BLOCK #84 791-795, warpins: 3 ---
			--- END OF BLOCK #84 ---

			if slot17 + slot18 <= slot0.time_ then
			JUMP TO BLOCK #85
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #85 796-801, warpins: 1 ---
			--- END OF BLOCK #85 ---

			if slot0.time_ < slot17 + slot18 + slot0 then
			JUMP TO BLOCK #86
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #86 802-815, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #86 ---

			FLOW; TARGET BLOCK #87


			--- BLOCK #87 816-816, warpins: 3 ---
			return 
			--- END OF BLOCK #87 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play100011008 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011008
		slot1.duration_ = 14.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 10.166,
			ja = 14.3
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
			slot0:Play100011009(slot0.Play100011009)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.bgs_.S0017.transform
			--- END OF BLOCK #0 ---

			if 1 < slot0.time_ then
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
			slot0.var_.moveOldPosS0017 = slot1.localPosition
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


			--- BLOCK #5 29-47, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0017, Vector3.New(0, -100, 10), (slot0.time_ - slot2)/slot3)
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
			slot1.localPosition = Vector3.New(0, -100, 10)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 66-71, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot0.bgs_.S0013 == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 72-103, warpins: 1 ---
			slot5 = Object.Instantiate(slot0.paintGo_)
			slot5.GetComponent(slot5, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot4)
			slot5.name = slot4
			slot5.transform.parent = slot0.stage_.transform
			slot5.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot4] = slot5
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 104-108, warpins: 2 ---
			--- END OF BLOCK #11 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #12 109-113, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #13 114-149, warpins: 1 ---
			slot0.bgs_.S0013.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.S0013.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #13 ---

			slot9 = if slot0.bgs_.S0013:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #14 150-152, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot10 = if slot9.sprite then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #15 153-183, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot9.sprite.bounds.size.y < (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot9.sprite.bounds.size.x then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 184-185, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot19 = if not slot17 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 186-186, warpins: 2 ---
			slot19 = slot18
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 187-194, warpins: 2 ---
			slot8.transform.localScale = Vector3.New(slot19, slot19, 0)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 195-199, warpins: 3 ---
			--- END OF BLOCK #19 ---

			for slot13, slot14 in pairs(slot0.bgs_)


			LOOP BLOCK #20
			GO OUT TO BLOCK #23


			--- BLOCK #20 200-201, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot13 ~= "S0013" then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 202-209, warpins: 1 ---
			slot14.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 210-211, warpins: 3 ---
			--- END OF BLOCK #22 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #19


			--- BLOCK #23 212-219, warpins: 3 ---
			slot6 = slot0.bgs_.S0017

			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #24 220-224, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 225-230, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot8 = if slot6.GetComponent(slot6, "SpriteRenderer")

			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 231-250, warpins: 1 ---
			slot8.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0017 = slot8.material.GetColor(slot9, "_Color").a
			slot0.var_.alphaMatValueS0017 = slot8.material
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 251-254, warpins: 2 ---
			slot0.var_.alphaOldValueS0017 = 1
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 255-259, warpins: 3 ---
			slot8 = 1
			--- END OF BLOCK #28 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 260-264, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 265-281, warpins: 1 ---
			slot10 = Mathf.Lerp(slot0.var_.alphaOldValueS0017, 0, (slot0.time_ - slot7)/slot8)
			--- END OF BLOCK #30 ---

			slot11 = if slot0.var_.alphaMatValueS0017 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 282-294, warpins: 1 ---
			slot0.var_.alphaMatValueS0017.GetColor(slot11, "_Color").a = slot10

			slot0.var_.alphaMatValueS0017:SetColor("_Color", slot0.var_.alphaMatValueS0017.GetColor(slot11, "_Color"))

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 295-299, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #33 300-305, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 306-310, warpins: 1 ---
			--- END OF BLOCK #34 ---

			slot9 = if slot0.var_.alphaMatValueS0017 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 311-324, warpins: 1 ---
			slot0.var_.alphaMatValueS0017.GetColor(slot9, "_Color").a = 0

			slot0.var_.alphaMatValueS0017:SetColor("_Color", slot0.var_.alphaMatValueS0017.GetColor(slot9, "_Color"))

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 325-332, warpins: 4 ---
			slot9 = slot0.bgs_.S0013

			--- END OF BLOCK #36 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #37 333-337, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #38 338-343, warpins: 1 ---
			--- END OF BLOCK #38 ---

			slot11 = if slot9.GetComponent(slot9, "SpriteRenderer")

			 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 344-363, warpins: 1 ---
			slot11.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueS0013 = slot11.material.GetColor(slot12, "_Color").a
			slot0.var_.alphaMatValueS0013 = slot11.material
			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 364-367, warpins: 2 ---
			slot0.var_.alphaOldValueS0013 = 0
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 368-372, warpins: 3 ---
			slot11 = 1
			--- END OF BLOCK #41 ---

			if slot10 <= slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #42 373-377, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ < slot10 + slot11 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #43 378-394, warpins: 1 ---
			slot13 = Mathf.Lerp(slot0.var_.alphaOldValueS0013, 1, (slot0.time_ - slot10)/slot11)
			--- END OF BLOCK #43 ---

			slot14 = if slot0.var_.alphaMatValueS0013 then
			JUMP TO BLOCK #44
			else
			JUMP TO BLOCK #45
			end


			--- BLOCK #44 395-407, warpins: 1 ---
			slot0.var_.alphaMatValueS0013.GetColor(slot14, "_Color").a = slot13

			slot0.var_.alphaMatValueS0013:SetColor("_Color", slot0.var_.alphaMatValueS0013.GetColor(slot14, "_Color"))

			--- END OF BLOCK #44 ---

			FLOW; TARGET BLOCK #45


			--- BLOCK #45 408-412, warpins: 4 ---
			--- END OF BLOCK #45 ---

			if slot10 + slot11 <= slot0.time_ then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #46 413-418, warpins: 1 ---
			--- END OF BLOCK #46 ---

			if slot0.time_ < slot10 + slot11 + slot0 then
			JUMP TO BLOCK #47
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #47 419-423, warpins: 1 ---
			--- END OF BLOCK #47 ---

			slot12 = if slot0.var_.alphaMatValueS0013 then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #49
			end


			--- BLOCK #48 424-437, warpins: 1 ---
			slot0.var_.alphaMatValueS0013.GetColor(slot12, "_Color").a = 1

			slot0.var_.alphaMatValueS0013:SetColor("_Color", slot0.var_.alphaMatValueS0013.GetColor(slot12, "_Color"))

			--- END OF BLOCK #48 ---

			FLOW; TARGET BLOCK #49


			--- BLOCK #49 438-446, warpins: 4 ---
			slot12 = slot0.bgs_.S0013.transform
			--- END OF BLOCK #49 ---

			if 1.76666666666667 < slot0.time_ then
			JUMP TO BLOCK #50
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #50 447-451, warpins: 1 ---
			--- END OF BLOCK #50 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #52
			end


			--- BLOCK #51 452-455, warpins: 1 ---
			slot0.var_.moveOldPosS0013 = slot12.localPosition
			--- END OF BLOCK #51 ---

			FLOW; TARGET BLOCK #52


			--- BLOCK #52 456-460, warpins: 3 ---
			slot14 = 1.7
			--- END OF BLOCK #52 ---

			if slot13 <= slot0.time_ then
			JUMP TO BLOCK #53
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #53 461-465, warpins: 1 ---
			--- END OF BLOCK #53 ---

			if slot0.time_ < slot13 + slot14 then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #55
			end


			--- BLOCK #54 466-484, warpins: 1 ---
			slot12.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0013, Vector3.New(0, 1, 9), (slot0.time_ - slot13)/slot14)
			--- END OF BLOCK #54 ---

			FLOW; TARGET BLOCK #55


			--- BLOCK #55 485-489, warpins: 3 ---
			--- END OF BLOCK #55 ---

			if slot13 + slot14 <= slot0.time_ then
			JUMP TO BLOCK #56
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #56 490-495, warpins: 1 ---
			--- END OF BLOCK #56 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 496-502, warpins: 1 ---
			slot12.localPosition = Vector3.New(0, 1, 9)
			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 503-507, warpins: 3 ---
			--- END OF BLOCK #58 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #59 508-512, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #61
			end


			--- BLOCK #60 513-516, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #60 ---

			FLOW; TARGET BLOCK #61


			--- BLOCK #61 517-522, warpins: 3 ---
			--- END OF BLOCK #61 ---

			if slot15 + 2 <= slot0.time_ then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #62 523-528, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #64
			end


			--- BLOCK #63 529-532, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #63 ---

			FLOW; TARGET BLOCK #64


			--- BLOCK #64 533-537, warpins: 3 ---
			--- END OF BLOCK #64 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #65
			else
			JUMP TO BLOCK #66
			end


			--- BLOCK #65 538-543, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #65 ---

			FLOW; TARGET BLOCK #66


			--- BLOCK #66 544-549, warpins: 2 ---
			slot18 = 1.025

			--- END OF BLOCK #66 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #67 550-554, warpins: 1 ---
			--- END OF BLOCK #67 ---

			if slot0.time_ <= slot17 + slot0 then
			JUMP TO BLOCK #68
			else
			JUMP TO BLOCK #78
			end


			--- BLOCK #68 555-674, warpins: 1 ---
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

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011008].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #68 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011008", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #69
			else
			JUMP TO BLOCK #77
			end


			--- BLOCK #69 675-686, warpins: 1 ---
			--- END OF BLOCK #69 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011008", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #70
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #70 687-688, warpins: 1 ---
			--- END OF BLOCK #70 ---

			if slot18 < slot22 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #71 689-693, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if slot0.duration_ < slot22 + slot17 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 694-697, warpins: 1 ---
			slot18 = slot22
			slot0.duration_ = slot22 + slot17

			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 698-700, warpins: 4 ---
			--- END OF BLOCK #73 ---

			if slot20.prefab_name ~= "" then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #74 701-706, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if slot0.actors_[slot20.prefab_name] ~= nil then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 707-724, warpins: 1 ---
			slot0:RecordAudio("100011008", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot20.prefab_name].transform, "story_v_out_100011", "100011008", "story_v_out_100011.awb"))
			--- END OF BLOCK #75 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #77


			--- BLOCK #76 725-733, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011008", "story_v_out_100011.awb")
			--- END OF BLOCK #76 ---

			FLOW; TARGET BLOCK #77


			--- BLOCK #77 734-741, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #77 ---

			FLOW; TARGET BLOCK #78


			--- BLOCK #78 742-764, warpins: 3 ---
			slot17 = slot17 + 0.3
			slot22 = string.split(slot20, ".")

			--- END OF BLOCK #78 ---

			if 4 > #string.split(slot20, "\n")

			 then
			JUMP TO BLOCK #79
			else
			JUMP TO BLOCK #80
			end


			--- BLOCK #79 765-768, warpins: 1 ---
			--- END OF BLOCK #79 ---

			if 4 <= #slot22 then
			JUMP TO BLOCK #80
			else
			JUMP TO BLOCK #81
			end


			--- BLOCK #80 769-769, warpins: 2 ---
			slot18 = slot18*3
			--- END OF BLOCK #80 ---

			FLOW; TARGET BLOCK #81


			--- BLOCK #81 770-773, warpins: 2 ---
			--- END OF BLOCK #81 ---

			if slot17 <= slot0.time_ then
			JUMP TO BLOCK #82
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #82 774-778, warpins: 1 ---
			--- END OF BLOCK #82 ---

			if slot0.time_ < slot17 + slot18 then
			JUMP TO BLOCK #83
			else
			JUMP TO BLOCK #84
			end


			--- BLOCK #83 779-790, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot17)/slot18

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #83 ---

			FLOW; TARGET BLOCK #84


			--- BLOCK #84 791-795, warpins: 3 ---
			--- END OF BLOCK #84 ---

			if slot17 + slot18 <= slot0.time_ then
			JUMP TO BLOCK #85
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #85 796-801, warpins: 1 ---
			--- END OF BLOCK #85 ---

			if slot0.time_ < slot17 + slot18 + slot0 then
			JUMP TO BLOCK #86
			else
			JUMP TO BLOCK #87
			end


			--- BLOCK #86 802-815, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #86 ---

			FLOW; TARGET BLOCK #87


			--- BLOCK #87 816-816, warpins: 3 ---
			return 
			--- END OF BLOCK #87 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play100011009 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011009
		slot1.duration_ = 5.8
		--- END OF BLOCK #0 ---

		if ({
			zh = 4.966,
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
			slot0:Play100011010(slot0.Play100011010)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.bgs_.S0013.transform
			--- END OF BLOCK #0 ---

			if 0.0166666666666667 < slot0.time_ then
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
			slot0.var_.moveOldPosS0013 = slot1.localPosition
			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 19-23, warpins: 3 ---
			slot3 = 1.7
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0013, Vector3.New(0.32, 0.72, 8), (slot0.time_ - slot2)/slot3)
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
			slot1.localPosition = Vector3.New(0.32, 0.72, 8)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 66-74, warpins: 3 ---
			slot4 = slot0.bgs_.S0013.transform
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 75-79, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 80-83, warpins: 1 ---
			slot0.var_.moveOldPosS0013 = slot4.localPosition
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 84-88, warpins: 3 ---
			slot6 = 0.001
			--- END OF BLOCK #12 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 89-93, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 94-112, warpins: 1 ---
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0013, Vector3.New(0, 1, 9), (slot0.time_ - slot5)/slot6)
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 113-117, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 118-123, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 124-130, warpins: 1 ---
			slot4.localPosition = Vector3.New(0, 1, 9)
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 131-136, warpins: 3 ---
			slot8 = 0.8
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #19 137-141, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #20 142-215, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011009].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #20 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011009", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #21 216-227, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011009", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 228-229, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot8 < slot11 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 230-234, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.duration_ < slot11 + slot7 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 235-238, warpins: 1 ---
			slot8 = slot11
			slot0.duration_ = slot11 + slot7

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 239-241, warpins: 4 ---
			--- END OF BLOCK #25 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 242-247, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 248-265, warpins: 1 ---
			slot0:RecordAudio("100011009", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_100011", "100011009", "story_v_out_100011.awb"))
			--- END OF BLOCK #27 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #29


			--- BLOCK #28 266-274, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011009", "story_v_out_100011.awb")
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 275-281, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 282-303, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #30 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 304-307, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 308-308, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 309-312, warpins: 2 ---
			--- END OF BLOCK #33 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 313-317, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 318-329, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 330-334, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 335-340, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 341-354, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 355-355, warpins: 3 ---
			return 
			--- END OF BLOCK #39 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play100011010 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011010
		slot1.duration_ = 13.3
		--- END OF BLOCK #0 ---

		if ({
			zh = 9.9,
			ja = 13.3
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
			slot0:Play100011011(slot0.Play100011011)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.bgs_.S0013.transform
			--- END OF BLOCK #0 ---

			if 1 < slot0.time_ then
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
			slot0.var_.moveOldPosS0013 = slot1.localPosition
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


			--- BLOCK #5 29-47, warpins: 1 ---
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0013, Vector3.New(0, -100, 10), (slot0.time_ - slot2)/slot3)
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
			slot1.localPosition = Vector3.New(0, -100, 10)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 66-71, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot0.bgs_.S0014 == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 72-103, warpins: 1 ---
			slot5 = Object.Instantiate(slot0.paintGo_)
			slot5.GetComponent(slot5, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot4)
			slot5.name = slot4
			slot5.transform.parent = slot0.stage_.transform
			slot5.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot4] = slot5
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 104-108, warpins: 2 ---
			--- END OF BLOCK #11 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #12 109-113, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #13 114-149, warpins: 1 ---
			slot0.bgs_.S0014.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.S0014.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #13 ---

			slot9 = if slot0.bgs_.S0014:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #14 150-152, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot10 = if slot9.sprite then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #15 153-183, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot9.sprite.bounds.size.y < (slot8.transform.localPosition - slot6.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot9.sprite.bounds.size.x then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 184-185, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot19 = if not slot17 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 186-186, warpins: 2 ---
			slot19 = slot18
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 187-194, warpins: 2 ---
			slot8.transform.localScale = Vector3.New(slot19, slot19, 0)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 195-199, warpins: 3 ---
			--- END OF BLOCK #19 ---

			for slot13, slot14 in pairs(slot0.bgs_)


			LOOP BLOCK #20
			GO OUT TO BLOCK #23


			--- BLOCK #20 200-201, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot13 ~= "S0014" then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 202-209, warpins: 1 ---
			slot14.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 210-211, warpins: 3 ---
			--- END OF BLOCK #22 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #19


			--- BLOCK #23 212-216, warpins: 3 ---
			--- END OF BLOCK #23 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 217-221, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 222-234, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 235-239, warpins: 3 ---
			slot7 = 1
			--- END OF BLOCK #26 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 240-244, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 245-264, warpins: 1 ---
			Color.New(1, 1, 1).a = Mathf.Lerp(0, 1, (slot0.time_ - slot6)/slot7)
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 265-269, warpins: 3 ---
			--- END OF BLOCK #29 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 270-275, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 276-286, warpins: 1 ---
			Color.New(1, 1, 1).a = 1
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 287-291, warpins: 3 ---
			--- END OF BLOCK #32 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #33 292-296, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #35
			end


			--- BLOCK #34 297-309, warpins: 1 ---
			slot0.mask_.enabled = true
			slot0.mask_.raycastTarget = true

			slot0:SetGaussion(false)

			--- END OF BLOCK #34 ---

			FLOW; TARGET BLOCK #35


			--- BLOCK #35 310-314, warpins: 3 ---
			slot9 = 1
			--- END OF BLOCK #35 ---

			if slot8 <= slot0.time_ then
			JUMP TO BLOCK #36
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #36 315-319, warpins: 1 ---
			--- END OF BLOCK #36 ---

			if slot0.time_ < slot8 + slot9 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #38
			end


			--- BLOCK #37 320-339, warpins: 1 ---
			Color.New(1, 1, 1).a = Mathf.Lerp(1, 0, (slot0.time_ - slot8)/slot9)
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #37 ---

			FLOW; TARGET BLOCK #38


			--- BLOCK #38 340-344, warpins: 3 ---
			--- END OF BLOCK #38 ---

			if slot8 + slot9 <= slot0.time_ then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #39 345-350, warpins: 1 ---
			--- END OF BLOCK #39 ---

			if slot0.time_ < slot8 + slot9 + slot0 then
			JUMP TO BLOCK #40
			else
			JUMP TO BLOCK #41
			end


			--- BLOCK #40 351-365, warpins: 1 ---
			slot0.mask_.enabled = false
			Color.New(1, 1, 1).a = 0
			slot0.mask_.color = Color.New(1, 1, 1)
			--- END OF BLOCK #40 ---

			FLOW; TARGET BLOCK #41


			--- BLOCK #41 366-374, warpins: 3 ---
			slot10 = slot0.bgs_.S0014.transform
			--- END OF BLOCK #41 ---

			if 1 < slot0.time_ then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #42 375-379, warpins: 1 ---
			--- END OF BLOCK #42 ---

			if slot0.time_ <= slot11 + slot0 then
			JUMP TO BLOCK #43
			else
			JUMP TO BLOCK #44
			end


			--- BLOCK #43 380-383, warpins: 1 ---
			slot0.var_.moveOldPosS0014 = slot10.localPosition
			--- END OF BLOCK #43 ---

			FLOW; TARGET BLOCK #44


			--- BLOCK #44 384-388, warpins: 3 ---
			slot12 = 0.001
			--- END OF BLOCK #44 ---

			if slot11 <= slot0.time_ then
			JUMP TO BLOCK #45
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #45 389-393, warpins: 1 ---
			--- END OF BLOCK #45 ---

			if slot0.time_ < slot11 + slot12 then
			JUMP TO BLOCK #46
			else
			JUMP TO BLOCK #47
			end


			--- BLOCK #46 394-412, warpins: 1 ---
			slot10.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0014, Vector3.New(0, 1, 7), (slot0.time_ - slot11)/slot12)
			--- END OF BLOCK #46 ---

			FLOW; TARGET BLOCK #47


			--- BLOCK #47 413-417, warpins: 3 ---
			--- END OF BLOCK #47 ---

			if slot11 + slot12 <= slot0.time_ then
			JUMP TO BLOCK #48
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #48 418-423, warpins: 1 ---
			--- END OF BLOCK #48 ---

			if slot0.time_ < slot11 + slot12 + slot0 then
			JUMP TO BLOCK #49
			else
			JUMP TO BLOCK #50
			end


			--- BLOCK #49 424-430, warpins: 1 ---
			slot10.localPosition = Vector3.New(0, 1, 7)
			--- END OF BLOCK #49 ---

			FLOW; TARGET BLOCK #50


			--- BLOCK #50 431-435, warpins: 3 ---
			--- END OF BLOCK #50 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #51
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #51 436-440, warpins: 1 ---
			--- END OF BLOCK #51 ---

			if slot0.time_ <= slot13 + slot0 then
			JUMP TO BLOCK #52
			else
			JUMP TO BLOCK #53
			end


			--- BLOCK #52 441-444, warpins: 1 ---
			slot0.allBtn_.enabled = false
			--- END OF BLOCK #52 ---

			FLOW; TARGET BLOCK #53


			--- BLOCK #53 445-450, warpins: 3 ---
			--- END OF BLOCK #53 ---

			if slot13 + 2 <= slot0.time_ then
			JUMP TO BLOCK #54
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #54 451-456, warpins: 1 ---
			--- END OF BLOCK #54 ---

			if slot0.time_ < slot13 + slot14 + slot0 then
			JUMP TO BLOCK #55
			else
			JUMP TO BLOCK #56
			end


			--- BLOCK #55 457-460, warpins: 1 ---
			slot0.allBtn_.enabled = true

			--- END OF BLOCK #55 ---

			FLOW; TARGET BLOCK #56


			--- BLOCK #56 461-465, warpins: 3 ---
			--- END OF BLOCK #56 ---

			if slot0.frameCnt_ <= 1 then
			JUMP TO BLOCK #57
			else
			JUMP TO BLOCK #58
			end


			--- BLOCK #57 466-471, warpins: 1 ---
			slot0.dialog_:SetActive(false)

			--- END OF BLOCK #57 ---

			FLOW; TARGET BLOCK #58


			--- BLOCK #58 472-477, warpins: 2 ---
			slot16 = 1.025

			--- END OF BLOCK #58 ---

			if 2 < slot0.time_ then
			JUMP TO BLOCK #59
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #59 478-482, warpins: 1 ---
			--- END OF BLOCK #59 ---

			if slot0.time_ <= slot15 + slot0 then
			JUMP TO BLOCK #60
			else
			JUMP TO BLOCK #70
			end


			--- BLOCK #60 483-602, warpins: 1 ---
			slot0.dialog_:SetActive(true)

			slot0.dialog_.transform.localScale = Vector3(0.8, 0.95, 1)

			LeanTween.scale(slot0.dialog_, Vector3.one, 0.2)

			slot17 = LeanTween.value(slot0.dialog_, 0, 1, 0.3)

			slot17.setOnUpdate(slot17, LuaHelper.FloatAction(function (slot0)
				--- BLOCK #0 1-4, warpins: 1 ---
				slot0.dialogCg_.alpha = slot0

				return 
				--- END OF BLOCK #0 ---



			end))
			slot17.setOnComplete(slot17, System.Action(function ()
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

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011010].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #60 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011010", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #61
			else
			JUMP TO BLOCK #69
			end


			--- BLOCK #61 603-614, warpins: 1 ---
			--- END OF BLOCK #61 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011010", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #62
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #62 615-616, warpins: 1 ---
			--- END OF BLOCK #62 ---

			if slot16 < slot20 then
			JUMP TO BLOCK #63
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #63 617-621, warpins: 1 ---
			--- END OF BLOCK #63 ---

			if slot0.duration_ < slot20 + slot15 then
			JUMP TO BLOCK #64
			else
			JUMP TO BLOCK #65
			end


			--- BLOCK #64 622-625, warpins: 1 ---
			slot16 = slot20
			slot0.duration_ = slot20 + slot15

			--- END OF BLOCK #64 ---

			FLOW; TARGET BLOCK #65


			--- BLOCK #65 626-628, warpins: 4 ---
			--- END OF BLOCK #65 ---

			if slot18.prefab_name ~= "" then
			JUMP TO BLOCK #66
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #66 629-634, warpins: 1 ---
			--- END OF BLOCK #66 ---

			if slot0.actors_[slot18.prefab_name] ~= nil then
			JUMP TO BLOCK #67
			else
			JUMP TO BLOCK #68
			end


			--- BLOCK #67 635-652, warpins: 1 ---
			slot0:RecordAudio("100011010", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot18.prefab_name].transform, "story_v_out_100011", "100011010", "story_v_out_100011.awb"))
			--- END OF BLOCK #67 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #69


			--- BLOCK #68 653-661, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011010", "story_v_out_100011.awb")
			--- END OF BLOCK #68 ---

			FLOW; TARGET BLOCK #69


			--- BLOCK #69 662-669, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #69 ---

			FLOW; TARGET BLOCK #70


			--- BLOCK #70 670-692, warpins: 3 ---
			slot15 = slot15 + 0.3
			slot20 = string.split(slot18, ".")

			--- END OF BLOCK #70 ---

			if 4 > #string.split(slot18, "\n")

			 then
			JUMP TO BLOCK #71
			else
			JUMP TO BLOCK #72
			end


			--- BLOCK #71 693-696, warpins: 1 ---
			--- END OF BLOCK #71 ---

			if 4 <= #slot20 then
			JUMP TO BLOCK #72
			else
			JUMP TO BLOCK #73
			end


			--- BLOCK #72 697-697, warpins: 2 ---
			slot16 = slot16*3
			--- END OF BLOCK #72 ---

			FLOW; TARGET BLOCK #73


			--- BLOCK #73 698-701, warpins: 2 ---
			--- END OF BLOCK #73 ---

			if slot15 <= slot0.time_ then
			JUMP TO BLOCK #74
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #74 702-706, warpins: 1 ---
			--- END OF BLOCK #74 ---

			if slot0.time_ < slot15 + slot16 then
			JUMP TO BLOCK #75
			else
			JUMP TO BLOCK #76
			end


			--- BLOCK #75 707-718, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot15)/slot16

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #75 ---

			FLOW; TARGET BLOCK #76


			--- BLOCK #76 719-723, warpins: 3 ---
			--- END OF BLOCK #76 ---

			if slot15 + slot16 <= slot0.time_ then
			JUMP TO BLOCK #77
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #77 724-729, warpins: 1 ---
			--- END OF BLOCK #77 ---

			if slot0.time_ < slot15 + slot16 + slot0 then
			JUMP TO BLOCK #78
			else
			JUMP TO BLOCK #79
			end


			--- BLOCK #78 730-743, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #78 ---

			FLOW; TARGET BLOCK #79


			--- BLOCK #79 744-744, warpins: 3 ---
			return 
			--- END OF BLOCK #79 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play100011011 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011011
		slot1.duration_ = 10.366
		--- END OF BLOCK #0 ---

		if ({
			zh = 6.833,
			ja = 10.366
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
			slot0:Play100011012(slot0.Play100011012)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-9, warpins: 1 ---
			slot1 = slot0.bgs_.S0014.transform
			--- END OF BLOCK #0 ---

			if 0.0166666666666667 < slot0.time_ then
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
			slot0.var_.moveOldPosS0014 = slot1.localPosition
			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 19-23, warpins: 3 ---
			slot3 = 3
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
			slot1.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0014, Vector3.New(0, 1, 10), (slot0.time_ - slot2)/slot3)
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
			slot1.localPosition = Vector3.New(0, 1, 10)
			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 66-74, warpins: 3 ---
			slot4 = slot0.bgs_.S0014.transform
			--- END OF BLOCK #9 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 75-79, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ <= slot5 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 80-83, warpins: 1 ---
			slot0.var_.moveOldPosS0014 = slot4.localPosition
			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 84-88, warpins: 3 ---
			slot6 = 0.001
			--- END OF BLOCK #12 ---

			if slot5 <= slot0.time_ then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #13 89-93, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot0.time_ < slot5 + slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 94-112, warpins: 1 ---
			slot4.localPosition = Vector3.Lerp(slot0.var_.moveOldPosS0014, Vector3.New(0, 1, 7), (slot0.time_ - slot5)/slot6)
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 113-117, warpins: 3 ---
			--- END OF BLOCK #15 ---

			if slot5 + slot6 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 118-123, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot5 + slot6 + slot0 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 124-130, warpins: 1 ---
			slot4.localPosition = Vector3.New(0, 1, 7)
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 131-136, warpins: 3 ---
			slot8 = 0.8
			--- END OF BLOCK #18 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #19 137-141, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #30
			end


			--- BLOCK #20 142-215, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011011].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #20 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011011", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #21 216-227, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011011", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #22 228-229, warpins: 1 ---
			--- END OF BLOCK #22 ---

			if slot8 < slot11 then
			JUMP TO BLOCK #23
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #23 230-234, warpins: 1 ---
			--- END OF BLOCK #23 ---

			if slot0.duration_ < slot11 + slot7 then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #25
			end


			--- BLOCK #24 235-238, warpins: 1 ---
			slot8 = slot11
			slot0.duration_ = slot11 + slot7

			--- END OF BLOCK #24 ---

			FLOW; TARGET BLOCK #25


			--- BLOCK #25 239-241, warpins: 4 ---
			--- END OF BLOCK #25 ---

			if slot9.prefab_name ~= "" then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #26 242-247, warpins: 1 ---
			--- END OF BLOCK #26 ---

			if slot0.actors_[slot9.prefab_name] ~= nil then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #27 248-265, warpins: 1 ---
			slot0:RecordAudio("100011011", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot9.prefab_name].transform, "story_v_out_100011", "100011011", "story_v_out_100011.awb"))
			--- END OF BLOCK #27 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #29


			--- BLOCK #28 266-274, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011011", "story_v_out_100011.awb")
			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 275-281, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #29 ---

			FLOW; TARGET BLOCK #30


			--- BLOCK #30 282-303, warpins: 3 ---
			slot12 = string.split(slot10, ".")

			--- END OF BLOCK #30 ---

			if 4 > #string.split(slot10, "\n")

			 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 304-307, warpins: 1 ---
			--- END OF BLOCK #31 ---

			if 4 <= #slot12 then
			JUMP TO BLOCK #32
			else
			JUMP TO BLOCK #33
			end


			--- BLOCK #32 308-308, warpins: 2 ---
			slot8 = slot8*3
			--- END OF BLOCK #32 ---

			FLOW; TARGET BLOCK #33


			--- BLOCK #33 309-312, warpins: 2 ---
			--- END OF BLOCK #33 ---

			if slot7 <= slot0.time_ then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 313-317, warpins: 1 ---
			--- END OF BLOCK #34 ---

			if slot0.time_ < slot7 + slot8 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 318-329, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot7)/slot8

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 330-334, warpins: 3 ---
			--- END OF BLOCK #36 ---

			if slot7 + slot8 <= slot0.time_ then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #37 335-340, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot0.time_ < slot7 + slot8 + slot0 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #39
			end


			--- BLOCK #38 341-354, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #38 ---

			FLOW; TARGET BLOCK #39


			--- BLOCK #39 355-355, warpins: 3 ---
			return 
			--- END OF BLOCK #39 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	Play100011012 = function (slot0, slot1)
		--- BLOCK #0 1-19, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 100011012
		slot1.duration_ = 15.066
		--- END OF BLOCK #0 ---

		if ({
			zh = 8.733,
			ja = 15.066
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
			--- BLOCK #0 1-6, warpins: 1 ---
			slot2 = 1.075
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


			--- BLOCK #2 12-85, warpins: 1 ---
			slot0.dialogCg_.alpha = 1

			SetActive(slot0.leftNameGo_, false)

			slot0.contentImage_.sprite = getSpriteWithoutAtlas("Textures/Common/board_dialogue_narrator")
			slot0.contentRectCom_.sizeDelta = Vector2(1644, 265)

			slot0:RecordName(slot0:FormatText(GetTips("TIP_NARRATOR")))
			SetActive(slot0.iconTrs_.gameObject, false)

			slot0.text_.text = slot0:FormatText(StoryWordCfg[100011012].content)
			slot0.typewritter.percent = 0

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(false)
			--- END OF BLOCK #2 ---

			if manager.audio:GetVoiceLength("story_v_out_100011", "100011012", "story_v_out_100011.awb")
			 ~= 0 then
			JUMP TO BLOCK #3
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #3 86-97, warpins: 1 ---
			--- END OF BLOCK #3 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_100011", "100011012", "story_v_out_100011.awb")

			/1000 then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #4 98-99, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot2 < slot5 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #5 100-104, warpins: 1 ---
			--- END OF BLOCK #5 ---

			if slot0.duration_ < slot5 + slot1 then
			JUMP TO BLOCK #6
			else
			JUMP TO BLOCK #7
			end


			--- BLOCK #6 105-108, warpins: 1 ---
			slot2 = slot5
			slot0.duration_ = slot5 + slot1

			--- END OF BLOCK #6 ---

			FLOW; TARGET BLOCK #7


			--- BLOCK #7 109-111, warpins: 4 ---
			--- END OF BLOCK #7 ---

			if slot3.prefab_name ~= "" then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #8 112-117, warpins: 1 ---
			--- END OF BLOCK #8 ---

			if slot0.actors_[slot3.prefab_name] ~= nil then
			JUMP TO BLOCK #9
			else
			JUMP TO BLOCK #10
			end


			--- BLOCK #9 118-135, warpins: 1 ---
			slot0:RecordAudio("100011012", LuaForUtil.PlayVoiceWithCriLipsync(slot0.actors_[slot3.prefab_name].transform, "story_v_out_100011", "100011012", "story_v_out_100011.awb"))
			--- END OF BLOCK #9 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #11


			--- BLOCK #10 136-144, warpins: 2 ---
			slot0:AudioAction("play", "voice", "story_v_out_100011", "100011012", "story_v_out_100011.awb")
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 145-151, warpins: 3 ---
			slot0:RecordContent(slot0.text_.text)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 152-173, warpins: 3 ---
			slot6 = string.split(slot4, ".")

			--- END OF BLOCK #12 ---

			if 4 > #string.split(slot4, "\n")

			 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #14
			end


			--- BLOCK #13 174-177, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if 4 <= #slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #15
			end


			--- BLOCK #14 178-178, warpins: 2 ---
			slot2 = slot2*3
			--- END OF BLOCK #14 ---

			FLOW; TARGET BLOCK #15


			--- BLOCK #15 179-182, warpins: 2 ---
			--- END OF BLOCK #15 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #16 183-187, warpins: 1 ---
			--- END OF BLOCK #16 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 188-199, warpins: 1 ---
			slot0.typewritter.percent = (slot0.time_ - slot1)/slot2

			slot0.typewritter:SetDirty()

			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 200-204, warpins: 3 ---
			--- END OF BLOCK #18 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #19
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #19 205-210, warpins: 1 ---
			--- END OF BLOCK #19 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #21
			end


			--- BLOCK #20 211-224, warpins: 1 ---
			slot0.typewritter.percent = 1

			slot0.typewritter:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #20 ---

			FLOW; TARGET BLOCK #21


			--- BLOCK #21 225-225, warpins: 3 ---
			return 
			--- END OF BLOCK #21 ---



		end

		return 
		--- END OF BLOCK #2 ---



	end,
	assets = {
		"Textures/Story/Background/STblack",
		"Textures/Story/Background/S0015",
		"Textures/Story/Background/S0011",
		"Textures/Story/Background/S0012",
		"Textures/Story/Background/S0016",
		"Textures/Story/Background/S0017",
		"Textures/Story/Background/S0013",
		"Textures/Story/Background/S0014"
	},
	voices = {
		"bgm_story_v0_prologue.acb",
		"bgm_story_v0_prologue.awb",
		"story_v_out_100011.acb",
		"story_v_out_100011.awb"
	}
}
--- END OF BLOCK #0 ---



