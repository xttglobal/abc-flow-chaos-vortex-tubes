/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Trace.Q3TangentStep0
import ABCFlow.Leg4Trace.Q3Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-10235 : ℚ) / 1152921504606846976, (10237 : ℚ) / 1152921504606846976⟩, ⟨(-10125 : ℚ) / 1152921504606846976, (10125 : ℚ) / 1152921504606846976⟩, ⟨(-4479 : ℚ) / 576460752303423488, (8957 : ℚ) / 1152921504606846976⟩], ![⟨(-690589 : ℚ) / 288230376151711744, (690589 : ℚ) / 288230376151711744⟩, ⟨(-2736345 : ℚ) / 1152921504606846976, (342043 : ℚ) / 144115188075855872⟩, ⟨(-1210375 : ℚ) / 576460752303423488, (2420751 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-660190699707 : ℚ) / 1152921504606846976, (-19991648223 : ℚ) / 36028797018963968⟩, ⟨(-1562382278479 : ℚ) / 1152921504606846976, (-1477791024969 : ℚ) / 1152921504606846976⟩, ⟨(185311212317 : ℚ) / 1152921504606846976, (376843860463 : ℚ) / 1152921504606846976⟩], ![⟨(-94609954099105 : ℚ) / 288230376151711744, (-187707154513245 : ℚ) / 576460752303423488⟩, ⟨(43550125042583 : ℚ) / 576460752303423488, (134931317661517 : ℚ) / 1152921504606846976⟩, ⟨(-25555354611589 : ℚ) / 1152921504606846976, (-12580616546799 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg4Trace.Q3.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
