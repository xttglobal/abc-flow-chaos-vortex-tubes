/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-59078356863 : ℚ) / 288230376151711744, (236313427547 : ℚ) / 1152921504606846976⟩, ⟨(-9613902815 : ℚ) / 144115188075855872, (76911222519 : ℚ) / 1152921504606846976⟩, ⟨(-62506503113 : ℚ) / 1152921504606846976, (31253251559 : ℚ) / 576460752303423488⟩], ![⟨(-1015753214227 : ℚ) / 576460752303423488, (2031506428673 : ℚ) / 1152921504606846976⟩, ⟨(-314203275871 : ℚ) / 576460752303423488, (628406551751 : ℚ) / 1152921504606846976⟩, ⟨(-255134745745 : ℚ) / 576460752303423488, (255134745741 : ℚ) / 576460752303423488⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state87, box87⟩

end ABCFlow.Leg4Tangent.Q2
