module -- Revised for ShortFLT6, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Cone.Costs
import OAI.NumberTheory.Beal.Cone.Slide

namespace OAI.NumberTheory.Beal.Cone

/-- Laws of cone prices. -/
public theorem costs : Costs where
  ord_eq := Proof.ord_eq
  ord_mono := Proof.ord_mono
  ord_slide h ht _ _ _ := Proof.slide_ord h ht
  wire hg v hv s hs _ _ hne := Proof.wire hg v hv s hs hne
  leg_discount := Proof.leg_discount

end OAI.NumberTheory.Beal.Cone
