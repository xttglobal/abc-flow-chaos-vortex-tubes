/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-966875 : ℚ) / 36028797018963968, (7735005 : ℚ) / 288230376151711744⟩, ⟨(-9989455 : ℚ) / 1152921504606846976, (9989477 : ℚ) / 1152921504606846976⟩, ⟨(-4675319 : ℚ) / 1152921504606846976, (4675319 : ℚ) / 1152921504606846976⟩], ![⟨(-4572826603 : ℚ) / 1152921504606846976, (4572826531 : ℚ) / 1152921504606846976⟩, ⟨(-542187077 : ℚ) / 576460752303423488, (135546767 : ℚ) / 144115188075855872⟩, ⟨(-154118711 : ℚ) / 576460752303423488, (308237423 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state38, box38⟩

end ABCFlow.N0ReturnTangent.Q3
