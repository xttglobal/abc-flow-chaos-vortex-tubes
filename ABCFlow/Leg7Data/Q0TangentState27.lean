/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2575157 : ℚ) / 1152921504606846976, (160947 : ℚ) / 72057594037927936⟩, ⟨(-248227 : ℚ) / 144115188075855872, (992893 : ℚ) / 576460752303423488⟩, ⟨(-210797 : ℚ) / 576460752303423488, (210797 : ℚ) / 576460752303423488⟩], ![⟨(-545351173 : ℚ) / 1152921504606846976, (545351169 : ℚ) / 1152921504606846976⟩, ⟨(-207972951 : ℚ) / 576460752303423488, (415945909 : ℚ) / 1152921504606846976⟩, ⟨(-76458655 : ℚ) / 1152921504606846976, (76458655 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state27, box27⟩

end ABCFlow.Leg7Tangent.Q0
