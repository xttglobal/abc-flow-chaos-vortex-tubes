/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-90908015253 : ℚ) / 144115188075855872, (727264121783 : ℚ) / 1152921504606846976⟩, ⟨(-44486467703 : ℚ) / 576460752303423488, (22243233853 : ℚ) / 288230376151711744⟩, ⟨(-16093746751 : ℚ) / 288230376151711744, (16093746749 : ℚ) / 288230376151711744⟩], ![⟨(-5818212144285 : ℚ) / 1152921504606846976, (2909106072637 : ℚ) / 576460752303423488⟩, ⟨(-326305259415 : ℚ) / 576460752303423488, (40788157427 : ℚ) / 72057594037927936⟩, ⟨(-230317256429 : ℚ) / 576460752303423488, (230317256431 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state97, box97⟩

end ABCFlow.N0ReturnTangent.Q0
