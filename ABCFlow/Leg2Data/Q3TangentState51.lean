/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-257062281 : ℚ) / 576460752303423488, (257062279 : ℚ) / 576460752303423488⟩, ⟨(-124977843 : ℚ) / 1152921504606846976, (124977847 : ℚ) / 1152921504606846976⟩, ⟨(-109099199 : ℚ) / 1152921504606846976, (27274799 : ℚ) / 288230376151711744⟩], ![⟨(-42345305823 : ℚ) / 1152921504606846976, (42345305341 : ℚ) / 1152921504606846976⟩, ⟨(-625272179 : ℚ) / 288230376151711744, (2501088709 : ℚ) / 1152921504606846976⟩, ⟨(-828332247 : ℚ) / 576460752303423488, (828332247 : ℚ) / 576460752303423488⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state51, box51⟩

end ABCFlow.Leg2Tangent.Q3
