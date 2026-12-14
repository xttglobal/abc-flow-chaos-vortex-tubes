/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-1277277873 : ℚ) / 1152921504606846976, (159659693 : ℚ) / 144115188075855872⟩, ⟨(-205939821 : ℚ) / 576460752303423488, (411879637 : ℚ) / 1152921504606846976⟩, ⟨(-347339071 : ℚ) / 1152921504606846976, (347339071 : ℚ) / 1152921504606846976⟩], ![⟨(-554830375 : ℚ) / 9007199254740992, (71018289879 : ℚ) / 1152921504606846976⟩, ⟨(-5046284013 : ℚ) / 1152921504606846976, (5046284021 : ℚ) / 1152921504606846976⟩, ⟨(-3740713059 : ℚ) / 1152921504606846976, (3740713061 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state54, box54⟩

end ABCFlow.Leg8Tangent.Q0
