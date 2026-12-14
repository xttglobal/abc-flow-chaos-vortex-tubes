/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-127399552793 : ℚ) / 288230376151711744, (509598213493 : ℚ) / 1152921504606846976⟩, ⟨(-205866103911 : ℚ) / 576460752303423488, (205866103911 : ℚ) / 576460752303423488⟩, ⟨(-307400304355 : ℚ) / 1152921504606846976, (307400304355 : ℚ) / 1152921504606846976⟩], ![⟨(-14892971113 : ℚ) / 4503599627370496, (3812600607393 : ℚ) / 1152921504606846976⟩, ⟨(-1351043963321 : ℚ) / 576460752303423488, (1351043963303 : ℚ) / 576460752303423488⟩, ⟨(-1908588974539 : ℚ) / 1152921504606846976, (1908588974567 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state109, box109⟩

end ABCFlow.Leg7Tangent.Q2
