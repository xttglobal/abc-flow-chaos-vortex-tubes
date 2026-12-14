/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-5091349913579 : ℚ) / 1152921504606846976, (318209369397 : ℚ) / 72057594037927936⟩, ⟨(-1299814102805 : ℚ) / 1152921504606846976, (1299814102777 : ℚ) / 1152921504606846976⟩, ⟨(-235458353133 : ℚ) / 576460752303423488, (117729176563 : ℚ) / 288230376151711744⟩], ![⟨(-8126157811941 : ℚ) / 288230376151711744, (32504631248051 : ℚ) / 1152921504606846976⟩, ⟨(-8143989590997 : ℚ) / 1152921504606846976, (4071994795509 : ℚ) / 576460752303423488⟩, ⟨(-2905994079333 : ℚ) / 1152921504606846976, (2905994079349 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state124, box124⟩

end ABCFlow.Leg7Tangent.Q1
