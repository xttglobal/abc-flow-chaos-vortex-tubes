/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-22483087271 : ℚ) / 288230376151711744, (89932348859 : ℚ) / 1152921504606846976⟩, ⟨(-43828575213 : ℚ) / 1152921504606846976, (43828575209 : ℚ) / 1152921504606846976⟩, ⟨(-33744472711 : ℚ) / 576460752303423488, (67488945417 : ℚ) / 1152921504606846976⟩], ![⟨(-691689460183 : ℚ) / 1152921504606846976, (172922365357 : ℚ) / 288230376151711744⟩, ⟨(-158690451211 : ℚ) / 576460752303423488, (317380902429 : ℚ) / 1152921504606846976⟩, ⟨(-60903323983 : ℚ) / 144115188075855872, (60903323983 : ℚ) / 144115188075855872⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state79, box79⟩

end ABCFlow.Leg8Tangent.Q0
