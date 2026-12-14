/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-10666425021 : ℚ) / 1152921504606846976, (5333212747 : ℚ) / 576460752303423488⟩, ⟨(-7664822879 : ℚ) / 1152921504606846976, (1916205721 : ℚ) / 288230376151711744⟩, ⟨(-4067554553 : ℚ) / 576460752303423488, (8135109105 : ℚ) / 1152921504606846976⟩], ![⟨(-26371107693 : ℚ) / 144115188075855872, (210968862285 : ℚ) / 1152921504606846976⟩, ⟨(-30328710531 : ℚ) / 576460752303423488, (60657421067 : ℚ) / 1152921504606846976⟩, ⟨(-63749679293 : ℚ) / 1152921504606846976, (63749679295 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state63, box63⟩

end ABCFlow.Leg8Tangent.Q3
