/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-26654305 : ℚ) / 1152921504606846976, (6663571 : ℚ) / 288230376151711744⟩, ⟨(-4279377 : ℚ) / 576460752303423488, (8558741 : ℚ) / 1152921504606846976⟩, ⟨(-4002649 : ℚ) / 1152921504606846976, (2001325 : ℚ) / 576460752303423488⟩], ![⟨(-4553206025 : ℚ) / 1152921504606846976, (2276603051 : ℚ) / 576460752303423488⟩, ⟨(-1072905067 : ℚ) / 1152921504606846976, (1072905085 : ℚ) / 1152921504606846976⟩, ⟨(-151953941 : ℚ) / 576460752303423488, (303907883 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state38, box38⟩

end ABCFlow.Leg3Tangent.Q0
