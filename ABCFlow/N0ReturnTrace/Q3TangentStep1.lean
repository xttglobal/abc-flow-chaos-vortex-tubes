/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnTrace.Q3TangentStep0
import ABCFlow.N0ReturnTrace.Q3Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-3165 : ℚ) / 288230376151711744, (3165 : ℚ) / 288230376151711744⟩, ⟨(-1565 : ℚ) / 144115188075855872, (1565 : ℚ) / 144115188075855872⟩, ⟨(-5539 : ℚ) / 576460752303423488, (11077 : ℚ) / 1152921504606846976⟩], ![⟨(-347821 : ℚ) / 144115188075855872, (347821 : ℚ) / 144115188075855872⟩, ⟨(-2756185 : ℚ) / 1152921504606846976, (2756185 : ℚ) / 1152921504606846976⟩, ⟨(-2438267 : ℚ) / 1152921504606846976, (2438267 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-805540720317 : ℚ) / 1152921504606846976, (-780533646417 : ℚ) / 1152921504606846976⟩, ⟨(-960085857931 : ℚ) / 576460752303423488, (-1816943402301 : ℚ) / 1152921504606846976⟩, ⟨(113911373487 : ℚ) / 576460752303423488, (231634639935 : ℚ) / 576460752303423488⟩], ![⟨(-378950997613303 : ℚ) / 1152921504606846976, (-375951853427303 : ℚ) / 1152921504606846976⟩, ⟨(85805636822219 : ℚ) / 1152921504606846976, (133697520273039 : ℚ) / 1152921504606846976⟩, ⟨(-25242530190765 : ℚ) / 1152921504606846976, (-12420818372763 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.N0ReturnTrace.Q3.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
