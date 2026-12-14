/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState45
import ABCFlow.Leg7Data.Q3TangentState44
import ABCFlow.Leg7Trace.Q3Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(67175404026651 : ℚ) / 1152921504606846976, (39284109877067 : ℚ) / 576460752303423488⟩, ⟨(-50917016423411 : ℚ) / 1152921504606846976, (-21126209567341 : ℚ) / 576460752303423488⟩, ⟨(45800662939691 : ℚ) / 1152921504606846976, (53887071197821 : ℚ) / 1152921504606846976⟩], ![⟨(331947373145313 : ℚ) / 1152921504606846976, (196941884341025 : ℚ) / 576460752303423488⟩, ⟨(-945757201535531 : ℚ) / 1152921504606846976, (-921726159422235 : ℚ) / 1152921504606846976⟩, ⟨(-52811286916127 : ℚ) / 144115188075855872, (-173838647273685 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg7Trace.Q3.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
