/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-2340530971 : ℚ) / 1152921504606846976, (1170265249 : ℚ) / 576460752303423488⟩, ⟨(-249973863 : ℚ) / 288230376151711744, (999895447 : ℚ) / 1152921504606846976⟩, ⟨(-52471131 : ℚ) / 72057594037927936, (839538097 : ℚ) / 1152921504606846976⟩], ![⟨(-111856906397 : ℚ) / 1152921504606846976, (111856906739 : ℚ) / 1152921504606846976⟩, ⟨(-5640400399 : ℚ) / 576460752303423488, (5640400397 : ℚ) / 576460752303423488⟩, ⟨(-9031428329 : ℚ) / 1152921504606846976, (1128928541 : ℚ) / 144115188075855872⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state57, box57⟩

end ABCFlow.Leg2Tangent.Q0
