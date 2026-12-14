/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-8693274703 : ℚ) / 1152921504606846976, (4346637325 : ℚ) / 576460752303423488⟩, ⟨(-10969727263 : ℚ) / 1152921504606846976, (10969727379 : ℚ) / 1152921504606846976⟩, ⟨(-395607039 : ℚ) / 1152921504606846976, (197803517 : ℚ) / 576460752303423488⟩], ![⟨(-78853944925 : ℚ) / 576460752303423488, (1232092889 : ℚ) / 9007199254740992⟩, ⟨(-175378708589 : ℚ) / 1152921504606846976, (43844677147 : ℚ) / 288230376151711744⟩, ⟨(-1588142331 : ℚ) / 288230376151711744, (3176284661 : ℚ) / 576460752303423488⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state93, box93⟩

end ABCFlow.Leg6Tangent.Q0
