/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-2077720838663 : ℚ) / 576460752303423488, (4155441677763 : ℚ) / 1152921504606846976⟩, ⟨(-435697097935 : ℚ) / 576460752303423488, (871394195869 : ℚ) / 1152921504606846976⟩, ⟨(-273026947851 : ℚ) / 1152921504606846976, (273026947845 : ℚ) / 1152921504606846976⟩], ![⟨(-27046843494669 : ℚ) / 1152921504606846976, (13523421746665 : ℚ) / 576460752303423488⟩, ⟨(-2781810510147 : ℚ) / 576460752303423488, (2781810510143 : ℚ) / 576460752303423488⟩, ⟨(-858014348303 : ℚ) / 576460752303423488, (429007174151 : ℚ) / 288230376151711744⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state124, box124⟩

end ABCFlow.N0ReturnTangent.Q3
