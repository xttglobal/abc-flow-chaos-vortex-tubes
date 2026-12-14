/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State190
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box190 : Fin 2 → JetChecker.Box := ![![⟨(-11417923551917 : ℚ) / 576460752303423488, (5708961777141 : ℚ) / 288230376151711744⟩, ⟨(-1302522755881 : ℚ) / 576460752303423488, (1302522755885 : ℚ) / 576460752303423488⟩, ⟨(-1536877492597 : ℚ) / 1152921504606846976, (1536877492615 : ℚ) / 1152921504606846976⟩], ![⟨(-124569764950981 : ℚ) / 1152921504606846976, (124569764946209 : ℚ) / 1152921504606846976⟩, ⟨(-6475439954835 : ℚ) / 576460752303423488, (12950879909673 : ℚ) / 1152921504606846976⟩, ⟨(-7521925335637 : ℚ) / 1152921504606846976, (3760962667809 : ℚ) / 576460752303423488⟩]]

def state190 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state190, box190⟩

end ABCFlow.Leg6Tangent.Q1
