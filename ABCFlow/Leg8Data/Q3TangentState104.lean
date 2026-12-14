/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-284002276909 : ℚ) / 576460752303423488, (568004554353 : ℚ) / 1152921504606846976⟩, ⟨(-67519705359 : ℚ) / 288230376151711744, (270078821451 : ℚ) / 1152921504606846976⟩, ⟨(-60184093475 : ℚ) / 576460752303423488, (120368186941 : ℚ) / 1152921504606846976⟩], ![⟨(-4146660193537 : ℚ) / 1152921504606846976, (4146660194415 : ℚ) / 1152921504606846976⟩, ⟨(-212925772439 : ℚ) / 144115188075855872, (851703089753 : ℚ) / 576460752303423488⟩, ⟨(-716444240545 : ℚ) / 1152921504606846976, (358222120275 : ℚ) / 576460752303423488⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state104, box104⟩

end ABCFlow.Leg8Tangent.Q3
