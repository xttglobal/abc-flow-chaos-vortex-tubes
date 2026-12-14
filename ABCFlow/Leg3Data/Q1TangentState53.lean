/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-769217591 : ℚ) / 1152921504606846976, (769218225 : ℚ) / 1152921504606846976⟩, ⟨(-216607725 : ℚ) / 1152921504606846976, (216607725 : ℚ) / 1152921504606846976⟩, ⟨(-186514607 : ℚ) / 1152921504606846976, (11657163 : ℚ) / 72057594037927936⟩], ![⟨(-29493358841 : ℚ) / 576460752303423488, (58986718335 : ℚ) / 1152921504606846976⟩, ⟨(-1800181151 : ℚ) / 576460752303423488, (1800181153 : ℚ) / 576460752303423488⟩, ⟨(-2590147087 : ℚ) / 1152921504606846976, (1295073543 : ℚ) / 576460752303423488⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state53, box53⟩

end ABCFlow.Leg3Tangent.Q1
