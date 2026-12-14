/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-1469917 : ℚ) / 1152921504606846976, (1469909 : ℚ) / 1152921504606846976⟩, ⟨(-1160951 : ℚ) / 1152921504606846976, (1160937 : ℚ) / 1152921504606846976⟩, ⟨(-224467 : ℚ) / 1152921504606846976, (56117 : ℚ) / 288230376151711744⟩], ![⟨(-377201909 : ℚ) / 1152921504606846976, (377201919 : ℚ) / 1152921504606846976⟩, ⟨(-296690697 : ℚ) / 1152921504606846976, (74172673 : ℚ) / 288230376151711744⟩, ⟨(-25565697 : ℚ) / 576460752303423488, (51131395 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state25, box25⟩

end ABCFlow.Leg3Tangent.Q2
