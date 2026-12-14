/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState36
import ABCFlow.Leg4Data.Q2TangentState35
import ABCFlow.Leg4Trace.Q2Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(14738602253381 : ℚ) / 1152921504606846976, (2131408417013 : ℚ) / 144115188075855872⟩, ⟨(-7960664358979 : ℚ) / 1152921504606846976, (-6481378079275 : ℚ) / 1152921504606846976⟩, ⟨(5285192285853 : ℚ) / 576460752303423488, (12052053370871 : ℚ) / 1152921504606846976⟩], ![⟨(52432842982249 : ℚ) / 1152921504606846976, (16507047048567 : ℚ) / 288230376151711744⟩, ⟨(-787393443410097 : ℚ) / 1152921504606846976, (-783181785094341 : ℚ) / 1152921504606846976⟩, ⟨(-683191482883609 : ℚ) / 1152921504606846976, (-668409502488757 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg4Trace.Q2.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
