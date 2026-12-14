/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-269924397 : ℚ) / 288230376151711744, (1079696979 : ℚ) / 1152921504606846976⟩, ⟨(-85376325 : ℚ) / 288230376151711744, (170752647 : ℚ) / 576460752303423488⟩, ⟨(-286590711 : ℚ) / 1152921504606846976, (35823839 : ℚ) / 144115188075855872⟩], ![⟨(-69908433639 : ℚ) / 1152921504606846976, (34954216603 : ℚ) / 576460752303423488⟩, ⟨(-4766532747 : ℚ) / 1152921504606846976, (595816593 : ℚ) / 144115188075855872⟩, ⟨(-3505984309 : ℚ) / 1152921504606846976, (1752992155 : ℚ) / 576460752303423488⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state54, box54⟩

end ABCFlow.Leg2Tangent.Q1
