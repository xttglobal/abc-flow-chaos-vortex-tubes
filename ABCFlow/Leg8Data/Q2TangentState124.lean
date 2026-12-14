/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-2366589600857 : ℚ) / 576460752303423488, (1183294800143 : ℚ) / 288230376151711744⟩, ⟨(-1010262871211 : ℚ) / 1152921504606846976, (1010262871207 : ℚ) / 1152921504606846976⟩, ⟨(-40146480063 : ℚ) / 144115188075855872, (321171840499 : ℚ) / 1152921504606846976⟩], ![⟨(-14344714252021 : ℚ) / 576460752303423488, (28689428503625 : ℚ) / 1152921504606846976⟩, ⟨(-3004148373131 : ℚ) / 576460752303423488, (6008296746257 : ℚ) / 1152921504606846976⟩, ⟨(-1880545470595 : ℚ) / 1152921504606846976, (470136367647 : ℚ) / 288230376151711744⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state124, box124⟩

end ABCFlow.Leg8Tangent.Q2
