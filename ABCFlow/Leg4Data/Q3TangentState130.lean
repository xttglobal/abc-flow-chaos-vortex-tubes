/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State130
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box130 : Fin 2 → JetChecker.Box := ![![⟨(-374568065145 : ℚ) / 72057594037927936, (749136129831 : ℚ) / 144115188075855872⟩, ⟨(-768064805603 : ℚ) / 1152921504606846976, (768064805605 : ℚ) / 1152921504606846976⟩, ⟨(-215014570353 : ℚ) / 1152921504606846976, (107507285175 : ℚ) / 576460752303423488⟩], ![⟨(-40891787787951 : ℚ) / 1152921504606846976, (40891787790283 : ℚ) / 1152921504606846976⟩, ⟨(-2562150497277 : ℚ) / 576460752303423488, (5124300994553 : ℚ) / 1152921504606846976⟩, ⟨(-176172727817 : ℚ) / 144115188075855872, (704690911267 : ℚ) / 576460752303423488⟩]]

def state130 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state130, box130⟩

end ABCFlow.Leg4Tangent.Q3
