/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-1473643435161 : ℚ) / 576460752303423488, (1473643436073 : ℚ) / 576460752303423488⟩, ⟨(-1004079052197 : ℚ) / 1152921504606846976, (251019763055 : ℚ) / 288230376151711744⟩, ⟨(-86835372217 : ℚ) / 288230376151711744, (347341488877 : ℚ) / 1152921504606846976⟩], ![⟨(-10040126507271 : ℚ) / 576460752303423488, (20080253012179 : ℚ) / 1152921504606846976⟩, ⟨(-6690150704057 : ℚ) / 1152921504606846976, (3345075352029 : ℚ) / 576460752303423488⟩, ⟨(-1137791536555 : ℚ) / 576460752303423488, (568895768279 : ℚ) / 288230376151711744⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state123, box123⟩

end ABCFlow.Leg4Tangent.Q1
