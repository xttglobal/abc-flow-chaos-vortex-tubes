/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1040456327 : ℚ) / 576460752303423488, (2080914517 : ℚ) / 1152921504606846976⟩, ⟨(-186849641 : ℚ) / 288230376151711744, (186849645 : ℚ) / 288230376151711744⟩, ⟨(-305396399 : ℚ) / 576460752303423488, (610792797 : ℚ) / 1152921504606846976⟩], ![⟨(-6569193131 : ℚ) / 72057594037927936, (26276773007 : ℚ) / 288230376151711744⟩, ⟨(-4408157771 : ℚ) / 576460752303423488, (8816315553 : ℚ) / 1152921504606846976⟩, ⟨(-6588627559 : ℚ) / 1152921504606846976, (823578445 : ℚ) / 144115188075855872⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state56, box56⟩

end ABCFlow.Leg7Tangent.Q2
