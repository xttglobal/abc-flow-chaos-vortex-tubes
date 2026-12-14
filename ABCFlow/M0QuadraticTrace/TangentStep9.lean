/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep8
import ABCFlow.M0QuadraticTrace.Step9

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-1622883 : ℚ) / 1152921504606846976, (1622883 : ℚ) / 1152921504606846976⟩, ⟨(-1383471 : ℚ) / 1152921504606846976, (86467 : ℚ) / 72057594037927936⟩, ⟨(-1033683 : ℚ) / 1152921504606846976, (516841 : ℚ) / 576460752303423488⟩], ![⟨(-444571997 : ℚ) / 1152921504606846976, (111142999 : ℚ) / 288230376151711744⟩, ⟨(-95107501 : ℚ) / 288230376151711744, (380430007 : ℚ) / 1152921504606846976⟩, ⟨(-35614415 : ℚ) / 144115188075855872, (284915317 : ℚ) / 1152921504606846976⟩]]

def state10 : QuadraticTangentState := ⟨M0QuadraticTrace.state10, box10⟩

def step9 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-135501449713 : ℚ) / 1152921504606846976, (17914683105 : ℚ) / 576460752303423488⟩, ⟨(1206433573369 : ℚ) / 1152921504606846976, (674460521041 : ℚ) / 576460752303423488⟩, ⟨(-1127784476227 : ℚ) / 1152921504606846976, (-545151966963 : ℚ) / 576460752303423488⟩], ![⟨(261584889477705 : ℚ) / 1152921504606846976, (286665957601063 : ℚ) / 1152921504606846976⟩, ⟨(49872869051921 : ℚ) / 288230376151711744, (58509887460533 : ℚ) / 288230376151711744⟩, ⟨(11422886836737 : ℚ) / 72057594037927936, (106028037418781 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts M0QuadraticTrace.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
