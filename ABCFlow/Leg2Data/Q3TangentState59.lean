/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-476763935 : ℚ) / 144115188075855872, (1907055735 : ℚ) / 576460752303423488⟩, ⟨(-232706091 : ℚ) / 144115188075855872, (930824365 : ℚ) / 576460752303423488⟩, ⟨(-437791397 : ℚ) / 288230376151711744, (1751165587 : ℚ) / 1152921504606846976⟩], ![⟨(-146485690025 : ℚ) / 1152921504606846976, (2288838885 : ℚ) / 18014398509481984⟩, ⟨(-19696153999 : ℚ) / 1152921504606846976, (9848076997 : ℚ) / 576460752303423488⟩, ⟨(-18097298993 : ℚ) / 1152921504606846976, (18097298993 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state59, box59⟩

end ABCFlow.Leg2Tangent.Q3
