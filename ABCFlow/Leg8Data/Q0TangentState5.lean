/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-2813 : ℚ) / 72057594037927936, (22503 : ℚ) / 576460752303423488⟩, ⟨(-17525 : ℚ) / 576460752303423488, (35049 : ℚ) / 1152921504606846976⟩, ⟨(-36907 : ℚ) / 1152921504606846976, (9227 : ℚ) / 288230376151711744⟩], ![⟨(-9610045 : ℚ) / 1152921504606846976, (4805023 : ℚ) / 576460752303423488⟩, ⟨(-3762017 : ℚ) / 576460752303423488, (3762017 : ℚ) / 576460752303423488⟩, ⟨(-1982563 : ℚ) / 288230376151711744, (7930253 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state5, box5⟩

end ABCFlow.Leg8Tangent.Q0
