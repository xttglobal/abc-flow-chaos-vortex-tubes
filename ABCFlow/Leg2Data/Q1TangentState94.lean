/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-281827756445 : ℚ) / 576460752303423488, (140913877715 : ℚ) / 288230376151711744⟩, ⟨(-68216472461 : ℚ) / 1152921504606846976, (34108236227 : ℚ) / 576460752303423488⟩, ⟨(-47768903823 : ℚ) / 1152921504606846976, (23884451913 : ℚ) / 576460752303423488⟩], ![⟨(-4920866017569 : ℚ) / 1152921504606846976, (615108252019 : ℚ) / 144115188075855872⟩, ⟨(-562750384301 : ℚ) / 1152921504606846976, (281375192145 : ℚ) / 576460752303423488⟩, ⟨(-194956800077 : ℚ) / 576460752303423488, (389913600157 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state94, box94⟩

end ABCFlow.Leg2Tangent.Q1
