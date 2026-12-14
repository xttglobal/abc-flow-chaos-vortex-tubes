/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-2792907976309 : ℚ) / 1152921504606846976, (1396453987941 : ℚ) / 576460752303423488⟩, ⟨(-722686579595 : ℚ) / 1152921504606846976, (722686579617 : ℚ) / 1152921504606846976⟩, ⟨(-235090867719 : ℚ) / 1152921504606846976, (58772716935 : ℚ) / 288230376151711744⟩], ![⟨(-20928942429669 : ℚ) / 1152921504606846976, (327014725485 : ℚ) / 18014398509481984⟩, ⟨(-1326892612361 : ℚ) / 288230376151711744, (5307570449427 : ℚ) / 1152921504606846976⟩, ⟨(-424758070297 : ℚ) / 288230376151711744, (1699032281175 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state123, box123⟩

end ABCFlow.Leg3Tangent.Q0
