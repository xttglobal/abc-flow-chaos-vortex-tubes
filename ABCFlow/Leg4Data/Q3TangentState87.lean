/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-118687713445 : ℚ) / 576460752303423488, (237375424677 : ℚ) / 1152921504606846976⟩, ⟨(-77330182037 : ℚ) / 1152921504606846976, (77330182039 : ℚ) / 1152921504606846976⟩, ⟨(-31444796367 : ℚ) / 576460752303423488, (7861199091 : ℚ) / 144115188075855872⟩], ![⟨(-2043089494795 : ℚ) / 1152921504606846976, (255386187027 : ℚ) / 144115188075855872⟩, ⟨(-158186764019 : ℚ) / 288230376151711744, (39546691005 : ℚ) / 72057594037927936⟩, ⟨(-514143478021 : ℚ) / 1152921504606846976, (2008372961 : ℚ) / 4503599627370496⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state87, box87⟩

end ABCFlow.Leg4Tangent.Q3
