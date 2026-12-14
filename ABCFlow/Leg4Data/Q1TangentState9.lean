/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-9669 : ℚ) / 144115188075855872, (38675 : ℚ) / 576460752303423488⟩, ⟨(-71735 : ℚ) / 1152921504606846976, (71737 : ℚ) / 1152921504606846976⟩, ⟨(-26317 : ℚ) / 576460752303423488, (52637 : ℚ) / 1152921504606846976⟩], ![⟨(-5520037 : ℚ) / 288230376151711744, (22080149 : ℚ) / 1152921504606846976⟩, ⟨(-5144221 : ℚ) / 288230376151711744, (20576881 : ℚ) / 1152921504606846976⟩, ⟨(-7566903 : ℚ) / 576460752303423488, (15133803 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state9, box9⟩

end ABCFlow.Leg4Tangent.Q1
