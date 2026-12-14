/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState150
import ABCFlow.Leg6Data.Q3TangentState149
import ABCFlow.Leg6Trace.Q3Step149

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step149 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step149
  inputBox := box149
  outputBox := box150
  tubeBox := ![![⟨(3531368355209 : ℚ) / 1152921504606846976, (52393456635723 : ℚ) / 1152921504606846976⟩, ⟨(935176954100979 : ℚ) / 1152921504606846976, (535873960815843 : ℚ) / 576460752303423488⟩, ⟨(1024015652947171 : ℚ) / 1152921504606846976, (288526000127891 : ℚ) / 288230376151711744⟩], ![⟨(-143691469227993 : ℚ) / 576460752303423488, (-86759352428783 : ℚ) / 576460752303423488⟩, ⟨(-2804850769190725 : ℚ) / 1152921504606846976, (-2436834501527925 : ℚ) / 1152921504606846976⟩, ⟨(-328476787788079 : ℚ) / 144115188075855872, (-2255268355704949 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step149_accepted : step149.check = true := by
  apply step149.check_of_parts ABCFlow.Leg6Trace.Q3.step149_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
