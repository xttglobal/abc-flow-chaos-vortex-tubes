/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-3841221921277 : ℚ) / 1152921504606846976, (3841221923013 : ℚ) / 1152921504606846976⟩, ⟨(-22288166507 : ℚ) / 18014398509481984, (1426442656443 : ℚ) / 1152921504606846976⟩, ⟨(-67477275901 : ℚ) / 144115188075855872, (539818207205 : ℚ) / 1152921504606846976⟩], ![⟨(-12302068489009 : ℚ) / 576460752303423488, (24604136979703 : ℚ) / 1152921504606846976⟩, ⟨(-8961609412301 : ℚ) / 1152921504606846976, (1120201176545 : ℚ) / 144115188075855872⟩, ⟨(-1669811764495 : ℚ) / 576460752303423488, (1669811764519 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state122, box122⟩

end ABCFlow.Leg7Tangent.Q2
