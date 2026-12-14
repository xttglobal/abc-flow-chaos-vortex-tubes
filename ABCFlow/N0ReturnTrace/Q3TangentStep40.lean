/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState41
import ABCFlow.N0ReturnData.Q3TangentState40
import ABCFlow.N0ReturnTrace.Q3Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(37920799393645 : ℚ) / 1152921504606846976, (44203839371173 : ℚ) / 1152921504606846976⟩, ⟨(-25911349469487 : ℚ) / 1152921504606846976, (-10696583237423 : ℚ) / 576460752303423488⟩, ⟨(3243483541439 : ℚ) / 144115188075855872, (15107844948351 : ℚ) / 576460752303423488⟩], ![⟨(22625453604319 : ℚ) / 144115188075855872, (108051162196267 : ℚ) / 576460752303423488⟩, ⟨(-408342132809465 : ℚ) / 576460752303423488, (-202418041970931 : ℚ) / 288230376151711744⟩, ⟨(-267781431470787 : ℚ) / 576460752303423488, (-489757518291319 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.N0ReturnTrace.Q3.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
