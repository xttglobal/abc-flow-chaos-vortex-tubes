/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-25372741 : ℚ) / 576460752303423488, (50745453 : ℚ) / 1152921504606846976⟩, ⟨(-1927363 : ℚ) / 144115188075855872, (15418897 : ℚ) / 1152921504606846976⟩, ⟨(-988075 : ℚ) / 144115188075855872, (988075 : ℚ) / 144115188075855872⟩], ![⟨(-6807248689 : ℚ) / 1152921504606846976, (1701812199 : ℚ) / 288230376151711744⟩, ⟨(-719606657 : ℚ) / 576460752303423488, (1439213329 : ℚ) / 1152921504606846976⟩, ⟨(-453175423 : ℚ) / 1152921504606846976, (453175425 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state40, box40⟩

end ABCFlow.Leg7Tangent.Q3
