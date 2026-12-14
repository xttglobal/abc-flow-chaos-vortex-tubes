/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State21
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-5250689 : ℚ) / 576460752303423488, (10501377 : ℚ) / 1152921504606846976⟩, ⟨(-8562015 : ℚ) / 1152921504606846976, (8562011 : ℚ) / 1152921504606846976⟩, ⟨(-1770417 : ℚ) / 1152921504606846976, (1770417 : ℚ) / 1152921504606846976⟩], ![⟨(-2805106663 : ℚ) / 1152921504606846976, (1402553325 : ℚ) / 576460752303423488⟩, ⟨(-2288437445 : ℚ) / 1152921504606846976, (2288437443 : ℚ) / 1152921504606846976⟩, ⟨(-443191419 : ℚ) / 1152921504606846976, (221595709 : ℚ) / 576460752303423488⟩]]

def state21 : QuadraticTangentState := ⟨M0QuadraticTrace.state21, box21⟩

end ABCFlow.M0QuadraticTangentTrace
