/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-974058355545 : ℚ) / 1152921504606846976, (974058346555 : ℚ) / 1152921504606846976⟩, ⟨(-56727087349 : ℚ) / 576460752303423488, (56727087351 : ℚ) / 576460752303423488⟩, ⟨(-82306189459 : ℚ) / 1152921504606846976, (82306189453 : ℚ) / 1152921504606846976⟩], ![⟨(-7686818736439 : ℚ) / 1152921504606846976, (1921704684353 : ℚ) / 288230376151711744⟩, ⟨(-422705555259 : ℚ) / 576460752303423488, (52838194407 : ℚ) / 72057594037927936⟩, ⟨(-302108020005 : ℚ) / 576460752303423488, (604216040013 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state96, box96⟩

end ABCFlow.Leg7Tangent.Q1
