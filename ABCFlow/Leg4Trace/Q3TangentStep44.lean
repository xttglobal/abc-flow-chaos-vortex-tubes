/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState45
import ABCFlow.Leg4Data.Q3TangentState44
import ABCFlow.Leg4Trace.Q3Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(57477568656127 : ℚ) / 1152921504606846976, (8413554773923 : ℚ) / 144115188075855872⟩, ⟨(-22341720402333 : ℚ) / 576460752303423488, (-18540581939561 : ℚ) / 576460752303423488⟩, ⟨(19913715758833 : ℚ) / 576460752303423488, (46973779088609 : ℚ) / 1152921504606846976⟩], ![⟨(143600605180027 : ℚ) / 576460752303423488, (341510635808225 : ℚ) / 1152921504606846976⟩, ⟨(-826045752322097 : ℚ) / 1152921504606846976, (-806442126548325 : ℚ) / 1152921504606846976⟩, ⟨(-361600793397729 : ℚ) / 1152921504606846976, (-146654764505735 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg4Trace.Q3.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
