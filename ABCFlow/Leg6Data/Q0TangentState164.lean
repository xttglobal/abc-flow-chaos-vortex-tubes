/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State164
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box164 : Fin 2 → JetChecker.Box := ![![⟨(-2953820094675 : ℚ) / 1152921504606846976, (369227512693 : ℚ) / 144115188075855872⟩, ⟨(-102798169763 : ℚ) / 144115188075855872, (822385358191 : ℚ) / 1152921504606846976⟩, ⟨(-336937037421 : ℚ) / 1152921504606846976, (336937037425 : ℚ) / 1152921504606846976⟩], ![⟨(-14635169731175 : ℚ) / 576460752303423488, (14635169730571 : ℚ) / 576460752303423488⟩, ⟨(-1118960013257 : ℚ) / 288230376151711744, (4475840053021 : ℚ) / 1152921504606846976⟩, ⟨(-1680910412989 : ℚ) / 1152921504606846976, (1680910412987 : ℚ) / 1152921504606846976⟩]]

def state164 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state164, box164⟩

end ABCFlow.Leg6Tangent.Q0
