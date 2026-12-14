/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-154544592483 : ℚ) / 576460752303423488, (309089183375 : ℚ) / 1152921504606846976⟩, ⟨(-79757712735 : ℚ) / 1152921504606846976, (79757712719 : ℚ) / 1152921504606846976⟩, ⟨(-3373192883 : ℚ) / 72057594037927936, (26985543069 : ℚ) / 576460752303423488⟩], ![⟨(-2644252687475 : ℚ) / 1152921504606846976, (165265792917 : ℚ) / 72057594037927936⟩, ⟨(-649366794097 : ℚ) / 1152921504606846976, (324683397067 : ℚ) / 576460752303423488⟩, ⟨(-219489480573 : ℚ) / 576460752303423488, (438978961113 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state89, box89⟩

end ABCFlow.Leg4Tangent.Q0
