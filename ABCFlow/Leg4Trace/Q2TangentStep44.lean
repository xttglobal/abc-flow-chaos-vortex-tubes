/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState45
import ABCFlow.Leg4Data.Q2TangentState44
import ABCFlow.Leg4Trace.Q2Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(57505488174543 : ℚ) / 1152921504606846976, (67341617505459 : ℚ) / 1152921504606846976⟩, ⟨(-44714548988975 : ℚ) / 1152921504606846976, (-18553504140455 : ℚ) / 576460752303423488⟩, ⟨(19925248750971 : ℚ) / 576460752303423488, (11750399136841 : ℚ) / 288230376151711744⟩], ![⟨(286378204798629 : ℚ) / 1152921504606846976, (170275601937351 : ℚ) / 576460752303423488⟩, ⟨(-824855497147883 : ℚ) / 1152921504606846976, (-805338023849889 : ℚ) / 1152921504606846976⟩, ⟨(-22593491852397 : ℚ) / 72057594037927936, (-293308941993627 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg4Trace.Q2.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
