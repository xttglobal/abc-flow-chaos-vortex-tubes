/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-105854728583 : ℚ) / 1152921504606846976, (26463682187 : ℚ) / 288230376151711744⟩, ⟨(-11788604251 : ℚ) / 288230376151711744, (11788604253 : ℚ) / 288230376151711744⟩, ⟨(-73591762187 : ℚ) / 1152921504606846976, (18397940545 : ℚ) / 288230376151711744⟩], ![⟨(-812002971725 : ℚ) / 1152921504606846976, (812002971985 : ℚ) / 1152921504606846976⟩, ⟨(-342526807527 : ℚ) / 1152921504606846976, (42815850941 : ℚ) / 144115188075855872⟩, ⟨(-133320858245 : ℚ) / 288230376151711744, (533283432989 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state80, box80⟩

end ABCFlow.Leg8Tangent.Q3
