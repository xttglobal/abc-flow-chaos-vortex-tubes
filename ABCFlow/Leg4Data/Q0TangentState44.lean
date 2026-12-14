/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-92291993 : ℚ) / 1152921504606846976, (92291829 : ℚ) / 1152921504606846976⟩, ⟨(-9688497 : ℚ) / 576460752303423488, (19376975 : ℚ) / 1152921504606846976⟩, ⟨(-6948877 : ℚ) / 576460752303423488, (1737219 : ℚ) / 144115188075855872⟩], ![⟨(-6424681595 : ℚ) / 576460752303423488, (6424681557 : ℚ) / 576460752303423488⟩, ⟨(-321499605 : ℚ) / 288230376151711744, (1285998413 : ℚ) / 1152921504606846976⟩, ⟨(-268624641 : ℚ) / 576460752303423488, (537249281 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state44, box44⟩

end ABCFlow.Leg4Tangent.Q0
