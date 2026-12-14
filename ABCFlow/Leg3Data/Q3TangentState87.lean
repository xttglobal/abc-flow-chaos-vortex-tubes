/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-28381067463 : ℚ) / 144115188075855872, (113524270197 : ℚ) / 576460752303423488⟩, ⟨(-15754620795 : ℚ) / 288230376151711744, (31509241597 : ℚ) / 576460752303423488⟩, ⟨(-42821423185 : ℚ) / 1152921504606846976, (21410711587 : ℚ) / 576460752303423488⟩], ![⟨(-533776485963 : ℚ) / 288230376151711744, (266888242761 : ℚ) / 144115188075855872⟩, ⟨(-282321709399 : ℚ) / 576460752303423488, (564643418815 : ℚ) / 1152921504606846976⟩, ⟨(-383260636573 : ℚ) / 1152921504606846976, (383260636551 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state87, box87⟩

end ABCFlow.Leg3Tangent.Q3
