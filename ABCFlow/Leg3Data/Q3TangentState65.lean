/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-9590753443 : ℚ) / 1152921504606846976, (4795377133 : ℚ) / 576460752303423488⟩, ⟨(-4494654939 : ℚ) / 576460752303423488, (4494654941 : ℚ) / 576460752303423488⟩, ⟨(-7917286407 : ℚ) / 1152921504606846976, (1979321601 : ℚ) / 288230376151711744⟩], ![⟨(-203184991639 : ℚ) / 1152921504606846976, (50796247417 : ℚ) / 288230376151711744⟩, ⟨(-84511364873 : ℚ) / 1152921504606846976, (21127841215 : ℚ) / 288230376151711744⟩, ⟨(-74043660331 : ℚ) / 1152921504606846976, (74043660327 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state65, box65⟩

end ABCFlow.Leg3Tangent.Q3
