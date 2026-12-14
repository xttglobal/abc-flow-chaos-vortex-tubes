/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIScaledAffineBlock12

import ABCFlow.KAMCoreIAffineEvent

import ABCFlow.KAMExactTwistOrientation

set_option autoImplicit false

set_option maxRecDepth 65536

set_option maxHeartbeats 6000000

set_option linter.unusedSimpArgs false

set_option linter.unusedTactic false

set_option linter.unreachableTactic false

noncomputable section

namespace ABCFlow.KAM.CoreIAffineNormalized

open CoreIAffine CoreIAffineScaled CoreIAffineEvent ExactCanonicalTwist

def G (x : Fin dimension → ℝ) : Fin 6 → ℝ := ![v4984 x, v4995 x, v4986 x, v5588 x, v93 x, v5590 x]

def J (x : Fin dimension → ℝ) : Packet := ⟨![![v5548 x, v5603 x], ![v5604 x, v5551 x]], ![![v5630 x, v5607 x], ![v5636 x, v5638 x], ![v5639 x, v5563 x]], ![![v5734 x, v5736 x], ![v5746 x, v5748 x], ![v5762 x, v5764 x], ![v5767 x, v5587 x]]⟩

def Z (x : Fin dimension → ℝ) : ℂ := ⟨v5593 x, v5597 x⟩

theorem G_context (x : Fin dimension → ℝ) :
    G x = ![(E x).F 0,-(E x).S 1,(E x).C 2,-(E x).pi*(E x).C 1,0,-(E x).pi*(E x).S 2] := by
  ext i
  fin_cases i <;> simp [G,E,v4995, v5588, v5589, v5590, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

theorem G_actual (b t : ℝ) :
    G (actualInput b t) = FluxDensityBounds.values .i ![0,b] := by
  rw [G_context,E_actual]
  ext j
  fin_cases j <;> simp [CoreIExactEvent.actual,FluxDensityBounds.values,density_eq_normal,
    orientation,normal,densityA,densityB,densityAA,densityAB,densityBB]

theorem canonical_A (x : Fin dimension → ℝ) :
    (canonical (G x) (P x)).A = (J x).A := by
  ext j i
  fin_cases j <;> fin_cases i <;>
    simp [canonical,ExactCanonicalTwist.second,ExactCanonicalTwist.third,G,P,J,
      v4992, v5603, v5604, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951,div_eq_mul_inv] <;> ring <;> simp

theorem canonical_H (x : Fin dimension → ℝ) :
    (canonical (G x) (P x)).H = (J x).H := by
  ext j i
  fin_cases j <;> fin_cases i <;>
    simp [canonical,ExactCanonicalTwist.second,ExactCanonicalTwist.third,G,P,J,
      v4992, v5598, v5600, v5603, v5605, v5607, v5609, v5610, v5611, v5618, v5619, v5620, v5621, v5622, v5623, v5624, v5625, v5626, v5627, v5628, v5629, v5630, v5632, v5633, v5634, v5635, v5636, v5637, v5638, v5639, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951,div_eq_mul_inv] <;> ring <;> simp

theorem canonical_K (x : Fin dimension → ℝ) :
    (canonical (G x) (P x)).K = (J x).K := by
  ext j i
  fin_cases j <;> fin_cases i <;>
    simp [canonical,ExactCanonicalTwist.second,ExactCanonicalTwist.third,G,P,J,
      v4992, v5598, v5599, v5600, v5601, v5602, v5603, v5605, v5606, v5607, v5608, v5609, v5610, v5612, v5613, v5614, v5615, v5616, v5617, v5618, v5619, v5620, v5621, v5622, v5623, v5624, v5625, v5626, v5627, v5630, v5632, v5633, v5634, v5635, v5636, v5637, v5638, v5640, v5641, v5642, v5643, v5644, v5645, v5646, v5647, v5648, v5649, v5650, v5651, v5652, v5653, v5654, v5655, v5656, v5657, v5658, v5659, v5660, v5661, v5662, v5663, v5664, v5665, v5666, v5673, v5674, v5675, v5676, v5677, v5678, v5679, v5680, v5681, v5687, v5688, v5689, v5690, v5691, v5692, v5693, v5694, v5695, v5702, v5703, v5704, v5705, v5706, v5707, v5708, v5709, v5710, v5711, v5712, v5719, v5720, v5721, v5722, v5723, v5724, v5725, v5726, v5727, v5728, v5729, v5730, v5731, v5732, v5733, v5734, v5735, v5736, v5737, v5738, v5739, v5740, v5741, v5742, v5743, v5744, v5745, v5746, v5747, v5748, v5749, v5750, v5751, v5752, v5753, v5754, v5755, v5756, v5757, v5758, v5759, v5760, v5761, v5762, v5763, v5764, v5765, v5766, v5767, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951,div_eq_mul_inv] <;> ring <;> simp

theorem canonical_eq (x : Fin dimension → ℝ) : canonical (G x) (P x) = J x := by
  cases h : canonical (G x) (P x)
  cases k : J x
  have hA := canonical_A x
  have hH := canonical_H x
  have hK := canonical_K x
  simp only [h,k] at hA hH hK
  cases hA; cases hH; cases hK
  rfl

theorem Z_eq (x : Fin dimension → ℝ) : Z x = upperMultiplier (scalarTrace (J x)) := by
  apply Complex.ext
  · simp [Z,upperMultiplier,scalarTrace,J,v94, v5591, v5592, v5593, v5594, v5595, v5596, v5597, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951,div_eq_mul_inv] <;> ring <;> simp
  · simp [Z,upperMultiplier,scalarTrace,J,v94, v5591, v5592, v5593, v5594, v5595, v5596, v5597, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951,div_eq_mul_inv] <;>
      congr 1 <;> ring <;> simp

def U (x : Fin dimension → ℝ) : Plane := ![v93 x, v5768 x]

def V (x : Fin dimension → ℝ) : Plane := ![v5769 x, v5771 x]

theorem U_eq (x : Fin dimension → ℝ) : p (Z x) = U x := by
  ext i
  fin_cases i <;> simp [U,p,q,J,Z,v93, v5768, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

theorem V_eq (x : Fin dimension → ℝ) : q ((J x).A 1 0) ((J x).A 1 1) (Z x) = V x := by
  ext i
  fin_cases i <;> simp [V,p,q,J,Z,v5769, v5770, v5771, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def hv0 (x : Fin dimension → ℝ) : Plane := ![v5773 x, v5774 x]

theorem hv0_eq (x : Fin dimension → ℝ) : hessianEval (J x).H (U x) (U x) = hv0 x := by
  ext i
  fin_cases i <;> simp [hv0,hessianEval,J,U,V,v5772, v5773, v5774, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def h0 (x : Fin dimension → ℝ) : ℂ := ⟨v5777 x, v5778 x⟩

theorem h0_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (hv0 x) = h0 x := by
  apply Complex.ext <;> simp [coord,J,Z,hv0,h0,v5770, v5771, v5775, v5776, v5777, v5778, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def hv1 (x : Fin dimension → ℝ) : Plane := ![v5785 x, v5786 x]

theorem hv1_eq (x : Fin dimension → ℝ) : hessianEval (J x).H (U x) (V x) = hv1 x := by
  ext i
  fin_cases i <;> simp [hv1,hessianEval,J,U,V,v5779, v5780, v5781, v5782, v5783, v5784, v5785, v5786, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def h1 (x : Fin dimension → ℝ) : ℂ := ⟨v5789 x, v5790 x⟩

theorem h1_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (hv1 x) = h1 x := by
  apply Complex.ext <;> simp [coord,J,Z,hv1,h1,v5770, v5771, v5787, v5788, v5789, v5790, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def hv2 (x : Fin dimension → ℝ) : Plane := ![v5804 x, v5805 x]

theorem hv2_eq (x : Fin dimension → ℝ) : hessianEval (J x).H (V x) (V x) = hv2 x := by
  ext i
  fin_cases i <;> simp [hv2,hessianEval,J,U,V,v5791, v5792, v5793, v5794, v5795, v5796, v5797, v5798, v5799, v5800, v5801, v5802, v5803, v5804, v5805, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def h2 (x : Fin dimension → ℝ) : ℂ := ⟨v5808 x, v5809 x⟩

theorem h2_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (hv2 x) = h2 x := by
  apply Complex.ext <;> simp [coord,J,Z,hv2,h2,v5770, v5771, v5806, v5807, v5808, v5809, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def kv0 (x : Fin dimension → ℝ) : Plane := ![v5811 x, v5812 x]

theorem kv0_eq (x : Fin dimension → ℝ) : cubicEval (J x).K (U x) (U x) (U x) = kv0 x := by
  ext i
  fin_cases i <;> simp [kv0,cubicEval,J,U,V,v5772, v5810, v5811, v5812, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def k0 (x : Fin dimension → ℝ) : ℂ := ⟨v5815 x, v5816 x⟩

theorem k0_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (kv0 x) = k0 x := by
  apply Complex.ext <;> simp [coord,J,Z,kv0,k0,v5770, v5771, v5813, v5814, v5815, v5816, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def kv1 (x : Fin dimension → ℝ) : Plane := ![v5823 x, v5824 x]

theorem kv1_eq (x : Fin dimension → ℝ) : cubicEval (J x).K (U x) (U x) (V x) = kv1 x := by
  ext i
  fin_cases i <;> simp [kv1,cubicEval,J,U,V,v5772, v5817, v5818, v5819, v5820, v5821, v5822, v5823, v5824, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def k1 (x : Fin dimension → ℝ) : ℂ := ⟨v5827 x, v5828 x⟩

theorem k1_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (kv1 x) = k1 x := by
  apply Complex.ext <;> simp [coord,J,Z,kv1,k1,v5770, v5771, v5825, v5826, v5827, v5828, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def kv2 (x : Fin dimension → ℝ) : Plane := ![v5842 x, v5843 x]

theorem kv2_eq (x : Fin dimension → ℝ) : cubicEval (J x).K (U x) (V x) (V x) = kv2 x := by
  ext i
  fin_cases i <;> simp [kv2,cubicEval,J,U,V,v5779, v5782, v5829, v5830, v5831, v5832, v5833, v5834, v5835, v5836, v5837, v5838, v5839, v5840, v5841, v5842, v5843, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def k2 (x : Fin dimension → ℝ) : ℂ := ⟨v5846 x, v5847 x⟩

theorem k2_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (kv2 x) = k2 x := by
  apply Complex.ext <;> simp [coord,J,Z,kv2,k2,v5770, v5771, v5844, v5845, v5846, v5847, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def kv3 (x : Fin dimension → ℝ) : Plane := ![v5872 x, v5873 x]

theorem kv3_eq (x : Fin dimension → ℝ) : cubicEval (J x).K (V x) (V x) (V x) = kv3 x := by
  ext i
  fin_cases i <;> simp [kv3,cubicEval,J,U,V,v5791, v5794, v5795, v5801, v5848, v5849, v5850, v5851, v5852, v5853, v5854, v5855, v5856, v5857, v5858, v5859, v5860, v5861, v5862, v5863, v5864, v5865, v5866, v5867, v5868, v5869, v5870, v5871, v5872, v5873, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def k3 (x : Fin dimension → ℝ) : ℂ := ⟨v5876 x, v5877 x⟩

theorem k3_eq (x : Fin dimension → ℝ) :
    coord ((J x).A 1 0) ((J x).A 1 1) (Z x) (kv3 x) = k3 x := by
  apply Complex.ext <;> simp [coord,J,Z,kv3,k3,v5770, v5771, v5874, v5875, v5876, v5877, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

def Inputs (x : Fin dimension → ℝ) : Fin 3 → ℂ := ![⟨v5890 x, v5891 x⟩, ⟨v5896 x, v5897 x⟩, ⟨v5911 x, v5912 x⟩]

theorem inputs_eq (x : Fin dimension → ℝ) :
    assemble ![h0 x,h1 x,h2 x] ![k0 x,k1 x,k2 x,k3 x] = Inputs x := by
  ext j
  fin_cases j <;> apply Complex.ext <;>
    simp [assemble,Inputs,h0,h1,h2,k0,k1,k2,k3,v5738, v5878, v5879, v5880, v5881, v5882, v5883, v5884, v5885, v5886, v5887, v5888, v5889, v5890, v5891, v5892, v5893, v5894, v5895, v5896, v5897, v5898, v5899, v5900, v5901, v5902, v5903, v5904, v5905, v5906, v5907, v5908, v5909, v5910, v5911, v5912, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951,Complex.ext_iff] <;> ring <;> simp

theorem finish_inputs_eq (x : Fin dimension → ℝ) : (finish (J x) (Z x)).inputs = Inputs x := by
  simp only [finish,U_eq,V_eq,hv0_eq,hv1_eq,hv2_eq,kv0_eq,kv1_eq,kv2_eq,kv3_eq,h0_eq,h1_eq,h2_eq,k0_eq,k1_eq,k2_eq,k3_eq,inputs_eq]

theorem sig_eq (x : Fin dimension → ℝ) : (finish (J x) (Z x)).sigma = v5913 x := by
  simp [finish,J,Z,Complex.normSq_apply,pow_succ,v5769,v5913,v93,v94,v4995,v5591,v5631,v5727,v5738,v5878,v5898,v5927,v5951] <;> ring <;> simp

theorem g1_eq (x : Fin dimension → ℝ) : Complex.normSq (Z x-1) = v5930 x := by
  simp [J,Z,Complex.normSq_apply,pow_succ,v5914,v5927,v5928,v5929,v5930,v93,v94,v4995,v5591,v5631,v5727,v5738,v5878,v5898,v5927,v5951] <;> ring <;> simp

theorem g3_eq (x : Fin dimension → ℝ) : Complex.normSq ((Z x)^3-1) = v5934 x := by
  simp [J,Z,Complex.normSq_apply,pow_succ,v5594,v5914,v5915,v5916,v5917,v5918,v5919,v5920,v5921,v5922,v5923,v5924,v5925,v5926,v5927,v5931,v5932,v5933,v5934,v93,v94,v4995,v5591,v5631,v5727,v5738,v5878,v5898,v5927,v5951] <;> ring <;> simp

theorem numerator_eq (x : Fin dimension → ℝ) :
    (finish (J x) (Z x)).numerator = v5961 x := by
  change NormalForm.scaledTwistNumerator (finish (J x) (Z x)).sigma (Z x)
    ((finish (J x) (Z x)).inputs 0) ((finish (J x) (Z x)).inputs 1)
    ((finish (J x) (Z x)).inputs 2) = _
  rw [finish_inputs_eq,sig_eq]
  simp only [NormalForm.scaledTwistNumerator]
  simp only [g1_eq,g3_eq]
  simp [Inputs,Z,Complex.normSq_apply,pow_succ,v5594, v5738, v5768, v5914, v5915, v5916, v5917, v5918, v5919, v5924, v5925, v5926, v5935, v5936, v5937, v5938, v5939, v5940, v5945, v5946, v5947, v5948, v5949, v5950, v5951, v5952, v5953, v5954, v5955, v5956, v5957, v5958, v5959, v5960, v5961, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951] <;> ring <;> simp

theorem ratio_eq (x : Fin dimension → ℝ) :
    (evaluate (G x) (P x) (upperMultiplier (scalarTrace (canonical (G x) (P x))))).ratio =
      v5967 x := by
  rw [canonical_eq,← Z_eq]
  change (finish (canonical (G x) (P x)) (Z x)).ratio = _
  rw [canonical_eq]
  change (finish (J x) (Z x)).numerator /
    ((finish (J x) (Z x)).sigma^3*(Complex.normSq (Z x-1)*Complex.normSq ((Z x)^3-1))) = _
  rw [numerator_eq,sig_eq,g1_eq,g3_eq]
  simp [v5962, v5963, v5964, v5965, v5966, v5967, v93, v94, v4995, v5591, v5631, v5727, v5738, v5878, v5898, v5927, v5951,div_eq_mul_inv,pow_succ] <;> ring <;> simp

end ABCFlow.KAM.CoreIAffineNormalized


