/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState62
import ABCFlow.Leg2Data.Q1TangentState61
import ABCFlow.Leg2Trace.Q1Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(626494391656297 : ℚ) / 1152921504606846976, (40932332934231 : ℚ) / 72057594037927936⟩, ⟨(-609360192099093 : ℚ) / 1152921504606846976, (-575427827631395 : ℚ) / 1152921504606846976⟩, ⟨(480925498212309 : ℚ) / 1152921504606846976, (250791447492817 : ℚ) / 576460752303423488⟩], ![⟨(1838966586587031 : ℚ) / 576460752303423488, (1924800108969461 : ℚ) / 576460752303423488⟩, ⟨(-4001734805715973 : ℚ) / 1152921504606846976, (-950433861632453 : ℚ) / 288230376151711744⟩, ⟨(186629870593629 : ℚ) / 72057594037927936, (3163995180809539 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg2Trace.Q1.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
