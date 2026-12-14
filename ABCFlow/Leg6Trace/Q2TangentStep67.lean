/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState68
import ABCFlow.Leg6Data.Q2TangentState67
import ABCFlow.Leg6Trace.Q2Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(-125539049949545 : ℚ) / 1152921504606846976, (-29760549984709 : ℚ) / 288230376151711744⟩, ⟨(-38344374223617 : ℚ) / 288230376151711744, (-18224233632743 : ℚ) / 144115188075855872⟩, ⟨(99349737913713 : ℚ) / 1152921504606846976, (6833749425043 : ℚ) / 72057594037927936⟩], ![⟨(-8655019092893 : ℚ) / 9007199254740992, (-1047372500831013 : ℚ) / 1152921504606846976⟩, ⟨(-1562848792860409 : ℚ) / 1152921504606846976, (-749089668169273 : ℚ) / 576460752303423488⟩, ⟨(943016613496071 : ℚ) / 1152921504606846976, (1058455256428441 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg6Trace.Q2.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
