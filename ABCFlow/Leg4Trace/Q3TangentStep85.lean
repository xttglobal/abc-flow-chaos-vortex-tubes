/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState86
import ABCFlow.Leg4Data.Q3TangentState85
import ABCFlow.Leg4Trace.Q3Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(76923728676041 : ℚ) / 1152921504606846976, (91405296365141 : ℚ) / 1152921504606846976⟩, ⟨(-344459269463149 : ℚ) / 1152921504606846976, (-306571220928987 : ℚ) / 1152921504606846976⟩, ⟨(-196037051987931 : ℚ) / 576460752303423488, (-348488178814515 : ℚ) / 1152921504606846976⟩], ![⟨(102635252181945 : ℚ) / 576460752303423488, (66258448831123 : ℚ) / 288230376151711744⟩, ⟨(-651482724141139 : ℚ) / 576460752303423488, (-1175583271834385 : ℚ) / 1152921504606846976⟩, ⟨(-610073615866083 : ℚ) / 576460752303423488, (-262737258037093 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg4Trace.Q3.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
