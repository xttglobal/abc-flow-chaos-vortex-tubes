/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState50
import ABCFlow.Leg4Data.Q3TangentState49
import ABCFlow.Leg4Trace.Q3Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(63522408508263 : ℚ) / 576460752303423488, (37279268885489 : ℚ) / 288230376151711744⟩, ⟨(-13972950894463 : ℚ) / 144115188075855872, (-93139045632561 : ℚ) / 1152921504606846976⟩, ⟨(92036028687097 : ℚ) / 1152921504606846976, (109171930120189 : ℚ) / 1152921504606846976⟩], ![⟨(665402128662819 : ℚ) / 1152921504606846976, (98519003417459 : ℚ) / 144115188075855872⟩, ⟨(-1085643540627069 : ℚ) / 1152921504606846976, (-1001033680643675 : ℚ) / 1152921504606846976⟩, ⟨(40742765612713 : ℚ) / 576460752303423488, (210960311740137 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg4Trace.Q3.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
