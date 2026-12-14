/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State28
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-20317501 : ℚ) / 576460752303423488, (20317497 : ℚ) / 576460752303423488⟩, ⟨(-30076211 : ℚ) / 1152921504606846976, (3759525 : ℚ) / 144115188075855872⟩, ⟨(-6709465 : ℚ) / 1152921504606846976, (838683 : ℚ) / 144115188075855872⟩], ![⟨(-9948734287 : ℚ) / 1152921504606846976, (4974367133 : ℚ) / 576460752303423488⟩, ⟨(-7182255325 : ℚ) / 1152921504606846976, (3591127659 : ℚ) / 576460752303423488⟩, ⟨(-651570807 : ℚ) / 576460752303423488, (1303141613 : ℚ) / 1152921504606846976⟩]]

def state28 : QuadraticTangentState := ⟨M0QuadraticTrace.state28, box28⟩

end ABCFlow.M0QuadraticTangentTrace
