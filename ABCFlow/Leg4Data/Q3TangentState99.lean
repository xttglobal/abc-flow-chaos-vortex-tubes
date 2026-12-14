/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-798616439675 : ℚ) / 1152921504606846976, (399308216615 : ℚ) / 576460752303423488⟩, ⟨(-95000784463 : ℚ) / 1152921504606846976, (95000784467 : ℚ) / 1152921504606846976⟩, ⟨(-34942695937 : ℚ) / 576460752303423488, (68247453 : ℚ) / 1125899906842624⟩], ![⟨(-6781363555957 : ℚ) / 1152921504606846976, (1695340890023 : ℚ) / 288230376151711744⟩, ⟨(-367370094421 : ℚ) / 576460752303423488, (45921261803 : ℚ) / 72057594037927936⟩, ⟨(-527100983437 : ℚ) / 1152921504606846976, (527100983433 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state99, box99⟩

end ABCFlow.Leg4Tangent.Q3
