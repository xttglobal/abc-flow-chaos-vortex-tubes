/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-2724140490865 : ℚ) / 1152921504606846976, (2724140490481 : ℚ) / 1152921504606846976⟩, ⟨(-52018941391 : ℚ) / 72057594037927936, (832303062259 : ℚ) / 1152921504606846976⟩, ⟨(-138514873993 : ℚ) / 576460752303423488, (277029747995 : ℚ) / 1152921504606846976⟩], ![⟨(-19138381004463 : ℚ) / 1152921504606846976, (19138381004701 : ℚ) / 1152921504606846976⟩, ⟨(-2865981277531 : ℚ) / 576460752303423488, (716495319385 : ℚ) / 144115188075855872⟩, ⟨(-1877543360913 : ℚ) / 1152921504606846976, (938771680467 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state122, box122⟩

end ABCFlow.Leg2Tangent.Q0
