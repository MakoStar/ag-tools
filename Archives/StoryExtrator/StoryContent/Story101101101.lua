--- BLOCK #0 1-43, warpins: 1 ---
return {
	Play110111001 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111001
		slot1.duration_ = 3.855999999999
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
			slot0:Play110111002(slot0.Play110111002)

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


			--- BLOCK #2 11-59, warpins: 1 ---
			slot0.fswbg_:SetActive(true)
			slot0.dialog_:SetActive(false)

			slot0.fswtw_.percent = 0
			slot0.fswt_.text = slot0:FormatText(StoryWordCfg[110111001].content)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 60-64, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if 0.0166666666666667 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 65-69, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 70-80, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 81-85, warpins: 3 ---
			slot3 = 1.13333333333333
			--- END OF BLOCK #6 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 86-90, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 91-122, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.129770994186401, slot4)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 123-127, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 128-133, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 134-147, warpins: 1 ---
			slot0.fswtw_.percent = 0.129770994186401

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 148-161, warpins: 3 ---
			slot4 = 0
			slot5 = 3.856

			--- END OF BLOCK #12 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110101", "110101001", "story_v_out_110101.awb")

			/1000 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 162-163, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot5 < slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 164-168, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.duration_ < slot6 + slot4 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 169-172, warpins: 1 ---
			slot5 = slot6
			slot0.duration_ = slot6 + slot4

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 173-176, warpins: 4 ---
			--- END OF BLOCK #16 ---

			if slot4 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 177-181, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 182-192, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110101", "110101001", "story_v_out_110101.awb")

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 193-206, warpins: 3 ---
			slot7 = 0
			slot8 = 2.466

			--- END OF BLOCK #19 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111001", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #20
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #20 207-208, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot8 < slot9 then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #21 209-213, warpins: 1 ---
			--- END OF BLOCK #21 ---

			if slot0.duration_ < slot9 + slot7 then
			JUMP TO BLOCK #22
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #22 214-217, warpins: 1 ---
			slot8 = slot9
			slot0.duration_ = slot9 + slot7

			--- END OF BLOCK #22 ---

			FLOW; TARGET BLOCK #23


			--- BLOCK #23 218-221, warpins: 4 ---
			--- END OF BLOCK #23 ---

			if slot7 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #24 222-226, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot7 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #26
			end


			--- BLOCK #25 227-237, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111001", "story_v_out_110111.awb")

			--- END OF BLOCK #25 ---

			FLOW; TARGET BLOCK #26


			--- BLOCK #26 238-243, warpins: 3 ---
			slot11 = 0.6

			--- END OF BLOCK #26 ---

			if 0 < slot0.time_ then
			JUMP TO BLOCK #27
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #27 244-248, warpins: 1 ---
			--- END OF BLOCK #27 ---

			if slot0.time_ <= slot10 + slot0 then
			JUMP TO BLOCK #28
			else
			JUMP TO BLOCK #29
			end


			--- BLOCK #28 249-259, warpins: 1 ---
			slot0:AudioAction("play", "music", "ui_battle", "ui_battle_stopbgm", "")

			--- END OF BLOCK #28 ---

			FLOW; TARGET BLOCK #29


			--- BLOCK #29 260-265, warpins: 3 ---
			slot13 = 1

			--- END OF BLOCK #29 ---

			if 0.738461699336767 < slot0.time_ then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 266-270, warpins: 1 ---
			--- END OF BLOCK #30 ---

			if slot0.time_ <= slot12 + slot0 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 271-281, warpins: 1 ---
			slot0:AudioAction("play", "music", "bgm_activity_1_0_1_osiris_ui", "bgm_activity_1_0_1_osiris_ui", "bgm_activity_1_0_1_osiris_ui.awb")

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 282-282, warpins: 3 ---
			return 
			--- END OF BLOCK #32 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111002 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111002
		slot1.duration_ = 3.353999999999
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
			slot0:Play110111003(slot0.Play110111003)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 1.46666666666667
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.297709912061691, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.297709912061691

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 3.354

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111002", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111002", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111003 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111003
		slot1.duration_ = 5.243999999999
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
			slot0:Play110111004(slot0.Play110111004)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 2.06666666666667
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.534351170063019, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.534351170063019

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 5.244

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111003", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111003", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111004 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111004
		slot1.duration_ = 0.799999999999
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
			slot0:Play110111005(slot0.Play110111005)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 0.6
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.603053450584412, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.603053450584412

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-89, warpins: 3 ---
			return 
			--- END OF BLOCK #9 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111005 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111005
		slot1.duration_ = 3.905999999999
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
			slot0:Play110111006(slot0.Play110111006)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 1.2
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.740458011627197, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.740458011627197

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 3.906

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111005", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111005", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111006 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111006
		slot1.duration_ = 5.465999999999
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
			slot0:Play110111007(slot0.Play110111007)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 2.26666666666667
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 1, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 1

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 5.466

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111006", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111006", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111007 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111007
		slot1.duration_ = 1.242999999999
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
			slot0:Play110111008(slot0.Play110111008)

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


			--- BLOCK #2 11-59, warpins: 1 ---
			slot0.fswbg_:SetActive(true)
			slot0.dialog_:SetActive(false)

			slot0.fswtw_.percent = 0
			slot0.fswt_.text = slot0:FormatText(StoryWordCfg[110111007].content)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 60-64, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if 0.0166666666666667 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 65-69, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 70-80, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 81-85, warpins: 3 ---
			slot3 = 0.933333333333333
			--- END OF BLOCK #6 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 86-90, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 91-122, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.0765027329325676, slot4)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 123-127, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 128-133, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 134-147, warpins: 1 ---
			slot0.fswtw_.percent = 0.0765027329325676

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 148-161, warpins: 3 ---
			slot4 = 0
			slot5 = 1.243

			--- END OF BLOCK #12 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111007", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #13 162-163, warpins: 1 ---
			--- END OF BLOCK #13 ---

			if slot5 < slot6 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 164-168, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.duration_ < slot6 + slot4 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 169-172, warpins: 1 ---
			slot5 = slot6
			slot0.duration_ = slot6 + slot4

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 173-176, warpins: 4 ---
			--- END OF BLOCK #16 ---

			if slot4 < slot0.time_ then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #17 177-181, warpins: 1 ---
			--- END OF BLOCK #17 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #18
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #18 182-192, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111007", "story_v_out_110111.awb")

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 193-193, warpins: 3 ---
			return 
			--- END OF BLOCK #19 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111008 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111008
		slot1.duration_ = 8.665999999999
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
			slot0:Play110111009(slot0.Play110111009)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 3
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.322404384613037, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.322404384613037

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 8.666

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111008", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111008", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111009 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111009
		slot1.duration_ = 5.122999999999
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
			slot0:Play110111010(slot0.Play110111010)

			--- END OF BLOCK #1 ---

			FLOW; TARGET BLOCK #2


			--- BLOCK #2 8-8, warpins: 2 ---
			return 
			--- END OF BLOCK #2 ---



		end
		slot1.onSingleLineUpdate_ = function (slot0)
			--- BLOCK #0 1-5, warpins: 1 ---
			--- END OF BLOCK #0 ---

			if 2.5 < slot0.time_ then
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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 1.26666666666667
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.426229506731033, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.426229506731033

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-94, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot0.bgs_.OS0106 == nil then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #11
			end


			--- BLOCK #10 95-126, warpins: 1 ---
			slot4 = Object.Instantiate(slot0.paintGo_)
			slot4.GetComponent(slot4, "SpriteRenderer").sprite = getSpriteWithoutAtlas("Textures/Story/Background/" .. slot3)
			slot4.name = slot3
			slot4.transform.parent = slot0.stage_.transform
			slot4.transform.localPosition = Vector3.New(0, 100, 0)
			slot0.bgs_[slot3] = slot4
			--- END OF BLOCK #10 ---

			FLOW; TARGET BLOCK #11


			--- BLOCK #11 127-131, warpins: 2 ---
			--- END OF BLOCK #11 ---

			if 0.5 < slot0.time_ then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #12 132-136, warpins: 1 ---
			--- END OF BLOCK #12 ---

			if slot0.time_ <= slot4 + slot0 then
			JUMP TO BLOCK #13
			else
			JUMP TO BLOCK #23
			end


			--- BLOCK #13 137-172, warpins: 1 ---
			slot0.bgs_.OS0106.transform.localPosition = Vector3.New(0, 0, 10) + Vector3.New(manager.ui.mainCamera.transform.localPosition.x, manager.ui.mainCamera.transform.localPosition.y, 0)
			slot0.bgs_.OS0106.transform.localEulerAngles = Vector3(0, 0, 0)

			--- END OF BLOCK #13 ---

			slot8 = if slot0.bgs_.OS0106:GetComponent("SpriteRenderer")
			 then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #14 173-175, warpins: 1 ---
			--- END OF BLOCK #14 ---

			slot9 = if slot8.sprite then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #19
			end


			--- BLOCK #15 176-206, warpins: 1 ---
			--- END OF BLOCK #15 ---

			if (slot7.transform.localPosition - slot5.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)
			)/slot8.sprite.bounds.size.y < (slot7.transform.localPosition - slot5.z*2*Mathf.Tan(manager.ui.mainCameraCom_.fieldOfView*0.5*Mathf.Deg2Rad)

			*manager.ui.mainCameraCom_.aspect)/slot8.sprite.bounds.size.x then
			JUMP TO BLOCK #16
			else
			JUMP TO BLOCK #17
			end


			--- BLOCK #16 207-208, warpins: 1 ---
			--- END OF BLOCK #16 ---

			slot18 = if not slot16 then
			JUMP TO BLOCK #17
			else
			JUMP TO BLOCK #18
			end


			--- BLOCK #17 209-209, warpins: 2 ---
			slot18 = slot17
			--- END OF BLOCK #17 ---

			FLOW; TARGET BLOCK #18


			--- BLOCK #18 210-217, warpins: 2 ---
			slot7.transform.localScale = Vector3.New(slot18, slot18, 0)

			--- END OF BLOCK #18 ---

			FLOW; TARGET BLOCK #19


			--- BLOCK #19 218-222, warpins: 3 ---
			--- END OF BLOCK #19 ---

			for slot12, slot13 in pairs(slot0.bgs_)


			LOOP BLOCK #20
			GO OUT TO BLOCK #23


			--- BLOCK #20 223-224, warpins: 1 ---
			--- END OF BLOCK #20 ---

			if slot12 ~= "OS0106" then
			JUMP TO BLOCK #21
			else
			JUMP TO BLOCK #22
			end


			--- BLOCK #21 225-232, warpins: 1 ---
			slot13.transform.localPosition = Vector3.New(0, 100, 0)
			--- END OF BLOCK #21 ---

			FLOW; TARGET BLOCK #22


			--- BLOCK #22 233-234, warpins: 3 ---
			--- END OF BLOCK #22 ---

			UNCONDITIONAL JUMP; TARGET BLOCK #19


			--- BLOCK #23 235-242, warpins: 3 ---
			slot5 = slot0.bgs_.OS0106

			--- END OF BLOCK #23 ---

			if 0.5 < slot0.time_ then
			JUMP TO BLOCK #24
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #24 243-247, warpins: 1 ---
			--- END OF BLOCK #24 ---

			if slot0.time_ <= slot6 + slot0 then
			JUMP TO BLOCK #25
			else
			JUMP TO BLOCK #28
			end


			--- BLOCK #25 248-253, warpins: 1 ---
			--- END OF BLOCK #25 ---

			slot7 = if slot5.GetComponent(slot5, "SpriteRenderer")

			 then
			JUMP TO BLOCK #26
			else
			JUMP TO BLOCK #27
			end


			--- BLOCK #26 254-273, warpins: 1 ---
			slot7.material = slot0.transpaintGo_:GetComponent("SpriteRenderer").material
			slot0.var_.alphaOldValueOS0106 = slot7.material.GetColor(slot8, "_Color").a
			slot0.var_.alphaMatValueOS0106 = slot7.material
			--- END OF BLOCK #26 ---

			FLOW; TARGET BLOCK #27


			--- BLOCK #27 274-277, warpins: 2 ---
			slot0.var_.alphaOldValueOS0106 = 0
			--- END OF BLOCK #27 ---

			FLOW; TARGET BLOCK #28


			--- BLOCK #28 278-282, warpins: 3 ---
			slot7 = 1.5
			--- END OF BLOCK #28 ---

			if slot6 <= slot0.time_ then
			JUMP TO BLOCK #29
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #29 283-287, warpins: 1 ---
			--- END OF BLOCK #29 ---

			if slot0.time_ < slot6 + slot7 then
			JUMP TO BLOCK #30
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #30 288-304, warpins: 1 ---
			slot9 = Mathf.Lerp(slot0.var_.alphaOldValueOS0106, 1, (slot0.time_ - slot6)/slot7)
			--- END OF BLOCK #30 ---

			slot10 = if slot0.var_.alphaMatValueOS0106 then
			JUMP TO BLOCK #31
			else
			JUMP TO BLOCK #32
			end


			--- BLOCK #31 305-317, warpins: 1 ---
			slot0.var_.alphaMatValueOS0106.GetColor(slot10, "_Color").a = slot9

			slot0.var_.alphaMatValueOS0106:SetColor("_Color", slot0.var_.alphaMatValueOS0106.GetColor(slot10, "_Color"))

			--- END OF BLOCK #31 ---

			FLOW; TARGET BLOCK #32


			--- BLOCK #32 318-322, warpins: 4 ---
			--- END OF BLOCK #32 ---

			if slot6 + slot7 <= slot0.time_ then
			JUMP TO BLOCK #33
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #33 323-328, warpins: 1 ---
			--- END OF BLOCK #33 ---

			if slot0.time_ < slot6 + slot7 + slot0 then
			JUMP TO BLOCK #34
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #34 329-333, warpins: 1 ---
			--- END OF BLOCK #34 ---

			slot8 = if slot0.var_.alphaMatValueOS0106 then
			JUMP TO BLOCK #35
			else
			JUMP TO BLOCK #36
			end


			--- BLOCK #35 334-347, warpins: 1 ---
			slot0.var_.alphaMatValueOS0106.GetColor(slot8, "_Color").a = 1

			slot0.var_.alphaMatValueOS0106:SetColor("_Color", slot0.var_.alphaMatValueOS0106.GetColor(slot8, "_Color"))

			--- END OF BLOCK #35 ---

			FLOW; TARGET BLOCK #36


			--- BLOCK #36 348-361, warpins: 4 ---
			slot8 = 2.5
			slot9 = 2.623

			--- END OF BLOCK #36 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111009", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #37
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #37 362-363, warpins: 1 ---
			--- END OF BLOCK #37 ---

			if slot9 < slot10 then
			JUMP TO BLOCK #38
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #38 364-368, warpins: 1 ---
			--- END OF BLOCK #38 ---

			if slot0.duration_ < slot10 + slot8 then
			JUMP TO BLOCK #39
			else
			JUMP TO BLOCK #40
			end


			--- BLOCK #39 369-372, warpins: 1 ---
			slot9 = slot10
			slot0.duration_ = slot10 + slot8

			--- END OF BLOCK #39 ---

			FLOW; TARGET BLOCK #40


			--- BLOCK #40 373-376, warpins: 4 ---
			--- END OF BLOCK #40 ---

			if slot8 < slot0.time_ then
			JUMP TO BLOCK #41
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #41 377-381, warpins: 1 ---
			--- END OF BLOCK #41 ---

			if slot0.time_ <= slot8 + slot0 then
			JUMP TO BLOCK #42
			else
			JUMP TO BLOCK #43
			end


			--- BLOCK #42 382-392, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111009", "story_v_out_110111.awb")

			--- END OF BLOCK #42 ---

			FLOW; TARGET BLOCK #43


			--- BLOCK #43 393-393, warpins: 3 ---
			return 
			--- END OF BLOCK #43 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111010 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111010
		slot1.duration_ = 10.236999999999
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
			slot0:Play110111011(slot0.Play110111011)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 2.6
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.639344274997711, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.639344274997711

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 10.237

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111010", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111010", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111011 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111011
		slot1.duration_ = 4.455999999999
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
			slot0:Play110111012(slot0.Play110111012)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 1.66666666666667
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.775956273078918, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.775956273078918

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 4.456

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111011", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111011", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111012 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111012
		slot1.duration_ = 8.325999999999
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
			slot0:Play110111013(slot0.Play110111013)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 2.73333333333333
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 1, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 1

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 8.326

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111012", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111012", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111013 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111013
		slot1.duration_ = 0.799999999999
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
			slot0:Play110111014(slot0.Play110111014)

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


			--- BLOCK #2 11-59, warpins: 1 ---
			slot0.fswbg_:SetActive(true)
			slot0.dialog_:SetActive(false)

			slot0.fswtw_.percent = 0
			slot0.fswt_.text = slot0:FormatText(StoryWordCfg[110111013].content)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 60-64, warpins: 3 ---
			--- END OF BLOCK #3 ---

			if 0.0166666666666667 < slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 65-69, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ <= slot2 + slot0 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 70-80, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 81-85, warpins: 3 ---
			slot3 = 0.6
			--- END OF BLOCK #6 ---

			if slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 86-90, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot2 + slot3 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 91-122, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.0450000017881393, slot4)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 123-127, warpins: 3 ---
			--- END OF BLOCK #9 ---

			if slot2 + slot3 <= slot0.time_ then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #10 128-133, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot0.time_ < slot2 + slot3 + slot0 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #12
			end


			--- BLOCK #11 134-147, warpins: 1 ---
			slot0.fswtw_.percent = 0.0450000017881393

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #11 ---

			FLOW; TARGET BLOCK #12


			--- BLOCK #12 148-148, warpins: 3 ---
			return 
			--- END OF BLOCK #12 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111014 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111014
		slot1.duration_ = 9.963999999999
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
			slot0:Play110111015(slot0.Play110111015)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 3.46666666666667
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.305000007152557, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.305000007152557

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 9.964

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111014", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111014", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111015 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111015
		slot1.duration_ = 8.857999999999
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
			slot0:Play110111016(slot0.Play110111016)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 2.6
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.5, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.5

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 8.858

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111015", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111015", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111016 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111016
		slot1.duration_ = 14.132999999999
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
			slot0:Play110111017(slot0.Play110111017)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 3.93333333333333
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.795000016689301, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.795000016689301

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 14.133

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111016", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111016", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111017 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111017
		slot1.duration_ = 2.811999999999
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
			slot0:Play110111018(slot0.Play110111018)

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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 1.26666666666667
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 0.889999985694885, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 0.889999985694885

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 2.812

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111017", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111017", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	Play110111018 = function (slot0, slot1)
		--- BLOCK #0 1-18, warpins: 1 ---
		slot1.time_ = 0
		slot1.frameCnt_ = 0
		slot1.state_ = "playing"
		slot1.curTalkId_ = 110111018
		slot1.duration_ = 5.983999999999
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


			--- BLOCK #2 11-21, warpins: 1 ---
			slot0.var_.oldValueTypewriter = slot0.fswtw_.percent

			slot0:ShowNextGo(false)

			--- END OF BLOCK #2 ---

			FLOW; TARGET BLOCK #3


			--- BLOCK #3 22-26, warpins: 3 ---
			slot2 = 1.46666666666667
			--- END OF BLOCK #3 ---

			if slot1 <= slot0.time_ then
			JUMP TO BLOCK #4
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #4 27-31, warpins: 1 ---
			--- END OF BLOCK #4 ---

			if slot0.time_ < slot1 + slot2 then
			JUMP TO BLOCK #5
			else
			JUMP TO BLOCK #6
			end


			--- BLOCK #5 32-63, warpins: 1 ---
			slot0.fswtw_.percent = Mathf.Lerp(slot0.var_.oldValueTypewriter, 1, slot3)
			slot0.fswt_:GetComponent("Text").color = Color(1, 1, 1)

			slot0.fswtw_:SetDirty()

			--- END OF BLOCK #5 ---

			FLOW; TARGET BLOCK #6


			--- BLOCK #6 64-68, warpins: 3 ---
			--- END OF BLOCK #6 ---

			if slot1 + slot2 <= slot0.time_ then
			JUMP TO BLOCK #7
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #7 69-74, warpins: 1 ---
			--- END OF BLOCK #7 ---

			if slot0.time_ < slot1 + slot2 + slot0 then
			JUMP TO BLOCK #8
			else
			JUMP TO BLOCK #9
			end


			--- BLOCK #8 75-88, warpins: 1 ---
			slot0.fswtw_.percent = 1

			slot0.fswtw_:SetDirty()
			slot0:ShowNextGo(true)

			--- END OF BLOCK #8 ---

			FLOW; TARGET BLOCK #9


			--- BLOCK #9 89-102, warpins: 3 ---
			slot3 = 0
			slot4 = 5.984

			--- END OF BLOCK #9 ---

			if 0 < manager.audio:GetVoiceLength("story_v_out_110111", "110111018", "story_v_out_110111.awb")

			/1000 then
			JUMP TO BLOCK #10
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #10 103-104, warpins: 1 ---
			--- END OF BLOCK #10 ---

			if slot4 < slot5 then
			JUMP TO BLOCK #11
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #11 105-109, warpins: 1 ---
			--- END OF BLOCK #11 ---

			if slot0.duration_ < slot5 + slot3 then
			JUMP TO BLOCK #12
			else
			JUMP TO BLOCK #13
			end


			--- BLOCK #12 110-113, warpins: 1 ---
			slot4 = slot5
			slot0.duration_ = slot5 + slot3

			--- END OF BLOCK #12 ---

			FLOW; TARGET BLOCK #13


			--- BLOCK #13 114-117, warpins: 4 ---
			--- END OF BLOCK #13 ---

			if slot3 < slot0.time_ then
			JUMP TO BLOCK #14
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #14 118-122, warpins: 1 ---
			--- END OF BLOCK #14 ---

			if slot0.time_ <= slot3 + slot0 then
			JUMP TO BLOCK #15
			else
			JUMP TO BLOCK #16
			end


			--- BLOCK #15 123-133, warpins: 1 ---
			slot0:AudioAction("play", "voice", "story_v_out_110111", "110111018", "story_v_out_110111.awb")

			--- END OF BLOCK #15 ---

			FLOW; TARGET BLOCK #16


			--- BLOCK #16 134-134, warpins: 3 ---
			return 
			--- END OF BLOCK #16 ---



		end

		return 
		--- END OF BLOCK #0 ---



	end,
	assets = {
		"Textures/Story/Background/OS0106"
	},
	voices = {
		"story_v_out_110101.awb",
		"story_v_out_110111.awb"
	}
}
--- END OF BLOCK #0 ---



