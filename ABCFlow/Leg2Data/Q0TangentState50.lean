/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-405234591 : ℚ) / 1152921504606846976, (405234421 : ℚ) / 1152921504606846976⟩, ⟨(-23102449 : ℚ) / 288230376151711744, (46204893 : ℚ) / 576460752303423488⟩, ⟨(-40078331 : ℚ) / 576460752303423488, (80156663 : ℚ) / 1152921504606846976⟩], ![⟨(-17849920437 : ℚ) / 576460752303423488, (35699840999 : ℚ) / 1152921504606846976⟩, ⟨(-1068345309 : ℚ) / 576460752303423488, (267086327 : ℚ) / 144115188075855872⟩, ⟨(-1334247035 : ℚ) / 1152921504606846976, (1334247033 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state50, box50⟩

end ABCFlow.Leg2Tangent.Q0
