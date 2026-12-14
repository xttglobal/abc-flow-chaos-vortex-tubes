/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState96
import ABCFlow.Leg4Data.Q0TangentState95
import ABCFlow.Leg4Trace.Q0Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-192330724657395 : ℚ) / 1152921504606846976, (-157759530247971 : ℚ) / 1152921504606846976⟩, ⟨(-1117974214498713 : ℚ) / 1152921504606846976, (-63624425226763 : ℚ) / 72057594037927936⟩, ⟨(-574166964259485 : ℚ) / 576460752303423488, (-1049840173757273 : ℚ) / 1152921504606846976⟩], ![⟨(-663837970504507 : ℚ) / 1152921504606846976, (-276926539297353 : ℚ) / 576460752303423488⟩, ⟨(-482218664396153 : ℚ) / 144115188075855872, (-873916480127965 : ℚ) / 288230376151711744⟩, ⟨(-1915512537803923 : ℚ) / 576460752303423488, (-3465525806392923 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg4Trace.Q0.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
