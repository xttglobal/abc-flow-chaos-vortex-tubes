/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState53
import ABCFlow.N0ReturnData.Q0TangentState52
import ABCFlow.N0ReturnTrace.Q0Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(62155488464475 : ℚ) / 288230376151711744, (289847102024509 : ℚ) / 1152921504606846976⟩, ⟨(-116306689683993 : ℚ) / 576460752303423488, (-195506713100865 : ℚ) / 1152921504606846976⟩, ⟨(23018228664769 : ℚ) / 144115188075855872, (108309763530263 : ℚ) / 576460752303423488⟩], ![⟨(1336001285918959 : ℚ) / 1152921504606846976, (783706797966725 : ℚ) / 576460752303423488⟩, ⟨(-862164636109019 : ℚ) / 576460752303423488, (-1528329706753855 : ℚ) / 1152921504606846976⟩, ⟨(717957836073931 : ℚ) / 1152921504606846976, (235178923069307 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.N0ReturnTrace.Q0.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
