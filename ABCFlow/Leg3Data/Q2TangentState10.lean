/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-108985 : ℚ) / 1152921504606846976, (54493 : ℚ) / 576460752303423488⟩, ⟨(-46579 : ℚ) / 576460752303423488, (23289 : ℚ) / 288230376151711744⟩, ⟨(-17367 : ℚ) / 288230376151711744, (34733 : ℚ) / 576460752303423488⟩], ![⟨(-29390221 : ℚ) / 1152921504606846976, (14695111 : ℚ) / 576460752303423488⟩, ⟨(-25233399 : ℚ) / 1152921504606846976, (6308349 : ℚ) / 288230376151711744⟩, ⟨(-18869231 : ℚ) / 1152921504606846976, (9434615 : ℚ) / 576460752303423488⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state10, box10⟩

end ABCFlow.Leg3Tangent.Q2
