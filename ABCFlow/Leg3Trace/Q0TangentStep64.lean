/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState65
import ABCFlow.Leg3Data.Q0TangentState64
import ABCFlow.Leg3Trace.Q0Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(540984760111161 : ℚ) / 1152921504606846976, (145154529595135 : ℚ) / 288230376151711744⟩, ⟨(-137620102186135 : ℚ) / 288230376151711744, (-516546734298305 : ℚ) / 1152921504606846976⟩, ⟨(389511196233809 : ℚ) / 1152921504606846976, (431140740404195 : ℚ) / 1152921504606846976⟩], ![⟨(102450697237295 : ℚ) / 36028797018963968, (3554932903240903 : ℚ) / 1152921504606846976⟩, ⟨(-235577879907327 : ℚ) / 72057594037927936, (-219813605410429 : ℚ) / 72057594037927936⟩, ⟨(338149715612869 : ℚ) / 144115188075855872, (2943580689045689 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg3Trace.Q0.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
