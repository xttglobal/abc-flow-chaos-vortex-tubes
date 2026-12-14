/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-151708917121 : ℚ) / 576460752303423488, (75854459077 : ℚ) / 288230376151711744⟩, ⟨(-105944449511 : ℚ) / 1152921504606846976, (26486112379 : ℚ) / 288230376151711744⟩, ⟨(-83765630795 : ℚ) / 1152921504606846976, (83765630795 : ℚ) / 1152921504606846976⟩], ![⟨(-2418699490891 : ℚ) / 1152921504606846976, (1209349746537 : ℚ) / 576460752303423488⟩, ⟨(-809164705197 : ℚ) / 1152921504606846976, (809164705177 : ℚ) / 1152921504606846976⟩, ⟨(-159780084347 : ℚ) / 288230376151711744, (639120337413 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state86, box86⟩

end ABCFlow.Leg7Tangent.Q2
