/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState113
import ABCFlow.Leg4Data.Q2TangentState112
import ABCFlow.Leg4Trace.Q2Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(11683339042321 : ℚ) / 576460752303423488, (43173098340361 : ℚ) / 1152921504606846976⟩, ⟨(-39996450495293 : ℚ) / 144115188075855872, (-268602794261925 : ℚ) / 1152921504606846976⟩, ⟨(-196162013786921 : ℚ) / 576460752303423488, (-174214476642929 : ℚ) / 576460752303423488⟩], ![⟨(22111569845537 : ℚ) / 144115188075855872, (248183195804433 : ℚ) / 1152921504606846976⟩, ⟨(-1112513529735509 : ℚ) / 1152921504606846976, (-918749036343209 : ℚ) / 1152921504606846976⟩, ⟨(-1357722191535939 : ℚ) / 1152921504606846976, (-150476892921777 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg4Trace.Q2.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
