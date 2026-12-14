/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState98
import ABCFlow.Leg4Data.Q3TangentState97
import ABCFlow.Leg4Trace.Q3Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-119217886135991 : ℚ) / 576460752303423488, (-105691760685627 : ℚ) / 576460752303423488⟩, ⟨(-1237372050981969 : ℚ) / 1152921504606846976, (-1163024991826593 : ℚ) / 1152921504606846976⟩, ⟨(-1276542768901657 : ℚ) / 1152921504606846976, (-599397100429729 : ℚ) / 576460752303423488⟩], ![⟨(-402587460900727 : ℚ) / 576460752303423488, (-179900257215493 : ℚ) / 288230376151711744⟩, ⟨(-1080982159666453 : ℚ) / 288230376151711744, (-7892776222947 : ℚ) / 2251799813685248⟩, ⟨(-4341445417051749 : ℚ) / 1152921504606846976, (-4039413666418911 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg4Trace.Q3.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
