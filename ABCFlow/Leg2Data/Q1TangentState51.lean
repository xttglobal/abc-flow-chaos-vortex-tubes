/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-513690277 : ℚ) / 1152921504606846976, (513689891 : ℚ) / 1152921504606846976⟩, ⟨(-124927311 : ℚ) / 1152921504606846976, (124927305 : ℚ) / 1152921504606846976⟩, ⟨(-54520273 : ℚ) / 576460752303423488, (27260137 : ℚ) / 288230376151711744⟩], ![⟨(-42302288117 : ℚ) / 1152921504606846976, (42302287843 : ℚ) / 1152921504606846976⟩, ⟨(-2494519161 : ℚ) / 1152921504606846976, (623629789 : ℚ) / 288230376151711744⟩, ⟨(-826298783 : ℚ) / 576460752303423488, (1652597567 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state51, box51⟩

end ABCFlow.Leg2Tangent.Q1
