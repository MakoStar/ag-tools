--- BLOCK #0 1-18, warpins: 1 ---
SectionInfoBaseView = import("game.views.sectionInfo.SectionInfoBaseView")
slot0 = class("SotryStageInfoActivityView", SectionInfoBaseView)
slot0.InitUI = function (slot0)
	--- BLOCK #0 1-21, warpins: 1 ---
	slot0.super.InitUI(slot0)
	SetActive(slot0.tipsPanel_, true)

	slot0.controller_ = ControllerUtil.GetController(slot0.transform_, "name")

	slot0.controller_:SetSelectedState("activity")

	return 
	--- END OF BLOCK #0 ---



end
slot0.OnClickBtn = function (slot0)
	--- BLOCK #0 1-17, warpins: 1 ---
	slot1 = slot0.stageID_
	slot3 = ActivityStoryChapterCfg[slot0.params_.chapterID].activity_id

	--- END OF BLOCK #0 ---

	if BattleConst.BATTLE_TAG.STORY == BattleStageTools.GetStageCfg(slot0.stageType_, slot0.stageID_)
	.tag then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 18-27, warpins: 1 ---
	BattleController.GetInstance():LaunchStoryBattle(slot0.stageType_, slot0.stageID_, slot3)
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #2 28-36, warpins: 1 ---
	slot0.Go(slot0, "/sectionSelectHero", {
		section = slot1,
		sectionType = slot0.stageType_,
		activityID = slot3
	})

	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 37-37, warpins: 2 ---
	return 
	--- END OF BLOCK #3 ---



end
slot0.RefreshData = function (slot0)
	--- BLOCK #0 1-18, warpins: 1 ---
	slot0.super.RefreshData(slot0)
	--- END OF BLOCK #0 ---

	if PlayerData:GetPlayerInfo()
	.userLevel >= BattleStageTools.GetStageCfg(slot0.stageType_, slot0.stageID_)

	.level then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 19-20, warpins: 1 ---
	slot2 = false
	--- END OF BLOCK #1 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #3


	--- BLOCK #2 21-21, warpins: 1 ---
	slot2 = true
	--- END OF BLOCK #2 ---

	FLOW; TARGET BLOCK #3


	--- BLOCK #3 22-45, warpins: 2 ---
	slot0.lock_ = slot2
	slot0.lockTips_ = string.format(GetTips("PLAYER_LEVEL_UNLOCK"), slot1.level)
	slot0.drop_lib_id = slot1.drop_lib_id_list[1]

	--- END OF BLOCK #3 ---

	if StoryStageActivityData:GetStageData(slot0.params_.chapterID)

	[slot0.stageID_].clear_times > 0 then
	JUMP TO BLOCK #4
	else
	JUMP TO BLOCK #5
	end


	--- BLOCK #4 46-47, warpins: 1 ---
	slot3 = false
	--- END OF BLOCK #4 ---

	UNCONDITIONAL JUMP; TARGET BLOCK #6


	--- BLOCK #5 48-48, warpins: 1 ---
	slot3 = true
	--- END OF BLOCK #5 ---

	FLOW; TARGET BLOCK #6


	--- BLOCK #6 49-52, warpins: 2 ---
	slot0.isFirstClear_ = slot3
	--- END OF BLOCK #6 ---

	slot3 = if not slot1.cost then
	JUMP TO BLOCK #7
	else
	JUMP TO BLOCK #8
	end


	--- BLOCK #7 53-53, warpins: 1 ---
	slot3 = 0
	--- END OF BLOCK #7 ---

	FLOW; TARGET BLOCK #8


	--- BLOCK #8 54-55, warpins: 2 ---
	slot0.cost = slot3

	return 
	--- END OF BLOCK #8 ---



end
slot0.RefreshStageInfo = function (slot0)
	--- BLOCK #0 1-9, warpins: 1 ---
	--- END OF BLOCK #0 ---

	if slot0.oldCfgID_ ~= BattleStageTools.GetStageCfg(slot0.stageType_, slot0.stageID_)

	.id then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 10-29, warpins: 1 ---
	slot0.sectionName_.text = slot1.name
	slot0.sectionImage_.sprite = getSpriteWithoutAtlas(string.format("%s%s", SpritePathCfg.Stage.path, slot1.background_1))
	slot0.textStory_.text = slot1.tips
	slot0.oldCfgID_ = slot1.id

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 30-30, warpins: 2 ---
	return 
	--- END OF BLOCK #2 ---



end

return slot0
--- END OF BLOCK #0 ---



