/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState93
import ABCFlow.Leg7Data.Q1TangentState92
import ABCFlow.Leg7Trace.Q1Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-35287761769797 : ℚ) / 288230376151711744, (-100099492723091 : ℚ) / 1152921504606846976⟩, ⟨(-255265439236773 : ℚ) / 288230376151711744, (-56820066889511 : ℚ) / 72057594037927936⟩, ⟨(-264906446770193 : ℚ) / 288230376151711744, (-951684974083867 : ℚ) / 1152921504606846976⟩], ![⟨(-544338995367897 : ℚ) / 1152921504606846976, (-205636146943541 : ℚ) / 576460752303423488⟩, ⟨(-1829484734204439 : ℚ) / 576460752303423488, (-203097894684391 : ℚ) / 72057594037927936⟩, ⟨(-1800711965659309 : ℚ) / 576460752303423488, (-1597316422950239 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg7Trace.Q1.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
