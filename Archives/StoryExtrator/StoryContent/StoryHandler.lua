--- BLOCK #0 1-24, warpins: 1 ---
slot0 = class("StoryHandler")
slot1 = Vector3(0, 1, -10)
slot2 = 25
slot3 = Vector3(0, -2000, 0)
slot0.Ctor = function (slot0)
	--- BLOCK #0 1-4, warpins: 1 ---
	slot0.fovChangeTime_ = 0

	return 
	--- END OF BLOCK #0 ---



end
slot0.OnCameraEnter = function (slot0)
	--- BLOCK #0 1-68, warpins: 1 ---
	manager.ui:SetMainCameraCom("CinemachineBrain", false)

	manager.ui.mainCamera.transform.parent = slot0.transform
	manager.ui.mainCamera.transform.localPosition = slot0

	manager.ui:SetMainCameraRot(Vector3.zero)

	manager.ui.SetMainCameraRot.orignalFov = manager.ui.mainCameraCom_.fieldOfView
	manager.ui.mainCameraCom_.fieldOfView = manager.ui.mainCameraCom_.fieldOfView
	slot1 = LeanTween.value(slot1.orignalFov, slot2, slot1.fovChangeTime_)

	slot1.setOnUpdate(slot1, LuaHelper.FloatAction(function (slot0)
		--- BLOCK #0 1-5, warpins: 1 ---
		manager.ui.mainCameraCom_.fieldOfView = slot0

		return 
		--- END OF BLOCK #0 ---



	end))
	slot1.setOnComplete(slot1, System.Action(function ()
		--- BLOCK #0 1-10, warpins: 1 ---
		slot0:setOnUpdate(nil):setOnComplete(nil)

		return 
		--- END OF BLOCK #0 ---



	end))
	--- END OF BLOCK #0 ---

	slot2 = if manager.ui.mainCamera:GetComponent("CameraExtension")

	 then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 69-73, warpins: 1 ---
	slot1.originShadowRotationImmediately = slot2.shadowRotationImmediately
	slot2.shadowRotationImmediately = true

	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 74-75, warpins: 2 ---
	return 
	--- END OF BLOCK #2 ---



end
slot0.OnCameraExit = function ()
	--- BLOCK #0 1-14, warpins: 1 ---
	manager.ui:SetMainCameraCom("CinemachineBrain", true)

	--- END OF BLOCK #0 ---

	slot1 = if not slot0.orignalFov then
	JUMP TO BLOCK #1
	else
	JUMP TO BLOCK #2
	end


	--- BLOCK #1 15-15, warpins: 1 ---
	slot1 = 35
	--- END OF BLOCK #1 ---

	FLOW; TARGET BLOCK #2


	--- BLOCK #2 16-47, warpins: 2 ---
	slot0.fieldOfView = slot1

	SetActive(manager.ui.uiMain, true)

	manager.ui.mainCamera.transform.parent = nil

	manager.ui:SetMainCameraRot()
	manager.ui:SetMainCameraPos()
	--- END OF BLOCK #2 ---

	slot0 = if manager.ui.mainCamera:GetComponent("CameraExtension")

	 then
	JUMP TO BLOCK #3
	else
	JUMP TO BLOCK #4
	end


	--- BLOCK #3 48-50, warpins: 1 ---
	slot0.shadowRotationImmediately = slot0.originShadowRotationImmediately

	--- END OF BLOCK #3 ---

	FLOW; TARGET BLOCK #4


	--- BLOCK #4 51-51, warpins: 2 ---
	return 
	--- END OF BLOCK #4 ---



end
slot0.OnStageEnter = function (slot0)
	--- BLOCK #0 1-11, warpins: 1 ---
	slot0.transform.position = slot0
	slot0.transform.localEulerAngles = Vector3(0, 0, 0)

	return 
	--- END OF BLOCK #0 ---



end

return slot0
--- END OF BLOCK #0 ---



