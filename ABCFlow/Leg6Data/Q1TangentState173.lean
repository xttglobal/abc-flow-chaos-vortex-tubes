/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State173
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box173 : Fin 2 → JetChecker.Box := ![![⟨(-1717326283187 : ℚ) / 1152921504606846976, (1717326285503 : ℚ) / 1152921504606846976⟩, ⟨(-176916421063 : ℚ) / 144115188075855872, (176916421073 : ℚ) / 144115188075855872⟩, ⟨(-210843156351 : ℚ) / 144115188075855872, (1686745250833 : ℚ) / 1152921504606846976⟩], ![⟨(-13917080555051 : ℚ) / 1152921504606846976, (3479270138165 : ℚ) / 288230376151711744⟩, ⟨(-3690606102787 : ℚ) / 576460752303423488, (3690606102763 : ℚ) / 576460752303423488⟩, ⟨(-1036761639297 : ℚ) / 144115188075855872, (8294093114351 : ℚ) / 1152921504606846976⟩]]

def state173 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state173, box173⟩

end ABCFlow.Leg6Tangent.Q1
