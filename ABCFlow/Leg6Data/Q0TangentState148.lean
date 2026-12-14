/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State148
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box148 : Fin 2 → JetChecker.Box := ![![⟨(-225299404783 : ℚ) / 144115188075855872, (901197621481 : ℚ) / 576460752303423488⟩, ⟨(-70550567801 : ℚ) / 288230376151711744, (141101135645 : ℚ) / 576460752303423488⟩, ⟨(-143767257907 : ℚ) / 1152921504606846976, (71883628957 : ℚ) / 576460752303423488⟩], ![⟨(-18924080275769 : ℚ) / 1152921504606846976, (4731020068735 : ℚ) / 288230376151711744⟩, ⟨(-916685101769 : ℚ) / 576460752303423488, (1833370203535 : ℚ) / 1152921504606846976⟩, ⟨(-894990799749 : ℚ) / 1152921504606846976, (223747699937 : ℚ) / 288230376151711744⟩]]

def state148 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state148, box148⟩

end ABCFlow.Leg6Tangent.Q0
