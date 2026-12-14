/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-1379385 : ℚ) / 1152921504606846976, (1379383 : ℚ) / 1152921504606846976⟩, ⟨(-1090067 : ℚ) / 1152921504606846976, (545027 : ℚ) / 576460752303423488⟩, ⟨(-105481 : ℚ) / 576460752303423488, (13185 : ℚ) / 72057594037927936⟩], ![⟨(-375720259 : ℚ) / 1152921504606846976, (375720257 : ℚ) / 1152921504606846976⟩, ⟨(-73919617 : ℚ) / 288230376151711744, (295678463 : ℚ) / 1152921504606846976⟩, ⟨(-50984839 : ℚ) / 1152921504606846976, (50984839 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state25, box25⟩

end ABCFlow.Leg4Tangent.Q0
