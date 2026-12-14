/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-15703321 : ℚ) / 1152921504606846976, (7851631 : ℚ) / 576460752303423488⟩, ⟨(-3781067 : ℚ) / 576460752303423488, (1890523 : ℚ) / 288230376151711744⟩, ⟨(-329369 : ℚ) / 144115188075855872, (2634953 : ℚ) / 1152921504606846976⟩], ![⟨(-654402663 : ℚ) / 288230376151711744, (654402663 : ℚ) / 288230376151711744⟩, ⟨(-33918487 : ℚ) / 36028797018963968, (135673949 : ℚ) / 144115188075855872⟩, ⟨(-256791493 : ℚ) / 1152921504606846976, (128395747 : ℚ) / 576460752303423488⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state35, box35⟩

end ABCFlow.Leg7Tangent.Q0
