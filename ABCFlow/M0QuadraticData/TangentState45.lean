/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State45
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-1901970385 : ℚ) / 1152921504606846976, (237746279 : ℚ) / 144115188075855872⟩, ⟨(-11704777 : ℚ) / 36028797018963968, (187276425 : ℚ) / 576460752303423488⟩, ⟨(-289471413 : ℚ) / 1152921504606846976, (289471411 : ℚ) / 1152921504606846976⟩], ![⟨(-120578717015 : ℚ) / 576460752303423488, (120578716891 : ℚ) / 576460752303423488⟩, ⟨(-21604704427 : ℚ) / 1152921504606846976, (21604704423 : ℚ) / 1152921504606846976⟩, ⟨(-5091752417 : ℚ) / 576460752303423488, (10183504835 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨M0QuadraticTrace.state45, box45⟩

end ABCFlow.M0QuadraticTangentTrace
