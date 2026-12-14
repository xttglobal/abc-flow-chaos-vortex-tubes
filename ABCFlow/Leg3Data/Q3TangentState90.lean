/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-168468064923 : ℚ) / 576460752303423488, (336936130817 : ℚ) / 1152921504606846976⟩, ⟨(-31435202301 : ℚ) / 576460752303423488, (62870404615 : ℚ) / 1152921504606846976⟩, ⟨(-9345247315 : ℚ) / 288230376151711744, (37380989249 : ℚ) / 1152921504606846976⟩], ![⟨(-3159538681433 : ℚ) / 1152921504606846976, (3159538678941 : ℚ) / 1152921504606846976⟩, ⟨(-561909833483 : ℚ) / 1152921504606846976, (140477458375 : ℚ) / 288230376151711744⟩, ⟨(-2602341367 : ℚ) / 9007199254740992, (83274923739 : ℚ) / 288230376151711744⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state90, box90⟩

end ABCFlow.Leg3Tangent.Q3
