/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State158
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box158 : Fin 2 → JetChecker.Box := ![![⟨(-4326273888609 : ℚ) / 1152921504606846976, (2163136949147 : ℚ) / 576460752303423488⟩, ⟨(-373193089817 : ℚ) / 1152921504606846976, (373193089871 : ℚ) / 1152921504606846976⟩, ⟨(-123670305915 : ℚ) / 576460752303423488, (123670305919 : ℚ) / 576460752303423488⟩], ![⟨(-44056813532029 : ℚ) / 1152921504606846976, (11014203380499 : ℚ) / 288230376151711744⟩, ⟨(-2212142219565 : ℚ) / 1152921504606846976, (553035554883 : ℚ) / 288230376151711744⟩, ⟨(-1368655225213 : ℚ) / 1152921504606846976, (684327612605 : ℚ) / 576460752303423488⟩]]

def state158 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state158, box158⟩

end ABCFlow.Leg6Tangent.Q1
