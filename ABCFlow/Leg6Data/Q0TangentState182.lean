/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State182
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box182 : Fin 2 → JetChecker.Box := ![![⟨(-9991483890661 : ℚ) / 1152921504606846976, (9991483893265 : ℚ) / 1152921504606846976⟩, ⟨(-1446964581021 : ℚ) / 576460752303423488, (2893929162065 : ℚ) / 1152921504606846976⟩, ⟨(-1982876898667 : ℚ) / 1152921504606846976, (1982876898699 : ℚ) / 1152921504606846976⟩], ![⟨(-6896227441555 : ℚ) / 144115188075855872, (13792454882997 : ℚ) / 288230376151711744⟩, ⟨(-225603163243 : ℚ) / 18014398509481984, (7219301223775 : ℚ) / 576460752303423488⟩, ⟨(-4861244344667 : ℚ) / 576460752303423488, (2430622172333 : ℚ) / 288230376151711744⟩]]

def state182 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state182, box182⟩

end ABCFlow.Leg6Tangent.Q0
