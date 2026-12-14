/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState61
import ABCFlow.N0ReturnData.Q0TangentState60
import ABCFlow.N0ReturnTrace.Q0Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(161504496128249 : ℚ) / 288230376151711744, (345768485997415 : ℚ) / 576460752303423488⟩, ⟨(-317689737629221 : ℚ) / 576460752303423488, (-146434329927645 : ℚ) / 288230376151711744⟩, ⟨(497702644579397 : ℚ) / 1152921504606846976, (266503458541205 : ℚ) / 576460752303423488⟩], ![⟨(3531834683570615 : ℚ) / 1152921504606846976, (3789263913966955 : ℚ) / 1152921504606846976⟩, ⟨(-976812743710721 : ℚ) / 288230376151711744, (-3630738168621189 : ℚ) / 1152921504606846976⟩, ⟨(2831894323580295 : ℚ) / 1152921504606846976, (3084525662501685 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.N0ReturnTrace.Q0.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
