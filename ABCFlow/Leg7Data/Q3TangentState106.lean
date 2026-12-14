/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-646174292191 : ℚ) / 1152921504606846976, (161543572885 : ℚ) / 288230376151711744⟩, ⟨(-369661651985 : ℚ) / 1152921504606846976, (46207706499 : ℚ) / 144115188075855872⟩, ⟨(-174331371123 : ℚ) / 1152921504606846976, (174331371125 : ℚ) / 1152921504606846976⟩], ![⟨(-4946031051017 : ℚ) / 1152921504606846976, (2473015526673 : ℚ) / 576460752303423488⟩, ⟨(-2450531327537 : ℚ) / 1152921504606846976, (2450531327509 : ℚ) / 1152921504606846976⟩, ⟨(-1090846071787 : ℚ) / 1152921504606846976, (1090846071803 : ℚ) / 1152921504606846976⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state106, box106⟩

end ABCFlow.Leg7Tangent.Q3
