Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499524;
	b=Xc8Tk3p/zdPmQPWWXMKmiwGLQVy1NqmJsa9TJceVO7u8qPxAk0iFEbIAddmy5RwCE6pN
	 EchU/SAl8GhJ2VOOqJP3KK7TMIYMBSeSLJ0BQqEqr/QtSGbW6oVvHM0QVcUHDWqCjBYEM
	 nj/U7vXWEqeGwHnN17IK4HGgpdpdG9avDzlVE+KEwGKjYDOZEGuUHG2GAiR9bkgzcPrSK
	 cPP2rN1m8vYup+2Xnan+hysYKYVGiePqFpfGCSazs5vspWNtY8XryysFpTeMMeYihEnrq
	 cBJ4i1/nilgkgpBqzhMvfi2etXlWjT8EsA068lvTbtQbLoMlTBikrY3r/lDN8DDZ88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xkdzLTnhuEbwUWQIlsjME2otYJBgMozyIE9P73HFwNk=;
	b=jaTzQj6u/De5BZWnR8XcE1DG3selufZ5A1sTmVcxZRtU0KNCEj7OFTMdtgVn6LiNVEVF
	 aZ4W1TizSSfYuIgmfQ2G7Y6PTyydw7qRdh4VFpWv8Y09pEmTXZyUTCTyuQBuovTan5MCK
	 mlU8wBW1iGPINjYE7BAE8XuKyexZ8uJAJZ0m2agCjJavgBQhMV4hJK+WZvpDOj5eIlOuP
	 mfcUDuaktHh4rJT3J/g6gNysEK/0gCnb78FXVwhUX4jxYqYwz2/w6cm2Gds/B7hAK0b2I
	 s+FWVLnpqPzjQuw/qy1CaZM16JnbZie98+Fuwpwt9vGY1eT9Eco89/wvEbnR/sFxfHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q0L/iSZv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835E2606A33D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 09:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0L/iSZv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8EFC1F01564;
	Thu, 17 Dec 2026 09:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499524;
	bh=xkdzLTnhuEbwUWQIlsjME2otYJBgMozyIE9P73HFwNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q0L/iSZvE7qgrGojqrtx/oU+Jiu53mHmC4faowNuJGAgk/fOj0x7tH4nG4X4+o19j
	 wN4AQEulkWda227oN1y+Wb2s7fc6N3X85ESNc9K7INx7and0yheIZ0RP2lRl8MhGRx
	 5QKzs2S/uOWsrgUAS1jfS0G7iNmBeWgv7aaqW/aOH9tBeDKko3AfoIGGeZVlYNA3De
	 QE9encsAsnYTwxLN1PocMO6kFqjMcTg3W/XHRaWp9hnOGurTaea2CpQzamP5+5396b
	 N1V7CR7QqWICsLG9wOnPl9C/J1d/9hEbmCJFWFODTFNm4RokQ2tsMFMAGcRliOMNca
	 GeFCT8fdbZUmg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 3/3] lib/crypto: x86/aes-gcm: Clean up comments and names in VAES+AVX512 code
Date: Thu, 17 Dec 2026 01:24:53 -0800
Message-ID: <20261217092453.208122-4-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217092453.208122-1-ebiggers@kernel.org>
References: <20261217092453.208122-1-ebiggers@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The AES-GCM assembly files were written at slightly different times and
a while before their integration into lib/crypto/ and the addition of a
new gf128hash file paired with each one.  As a result there are some
minor inconsistencies in the code, naming, and comments (between
aes-gcm-*.S and gf128hash-*.S, and also within aes-gcm-*.S themselves).

Without making any change to the generated object code, do a pass to
correct inaccurate, outdated, or inconsistent comments and names in
aes-gcm-vaes-avx512.S and its declarations in aes.h:

- Replace the long GHASH math comment in _ghash_mul_step with references
  to gf128hash-pclmul.S, and adopt the POLYVAL notation and terminology
  from gf128hash-*.S (dot(), M_0..M_15, .Lgfpoly, and MI_a/MI_b).

- Drop the outdated optimization note from _ghash_mul_step, and briefly
  explain in _ghash_step_4x why schoolbook multiplication is used rather
  than Karatsuba.

- Align the _ghash_step_4x product-part names and _horizontal_xor
  comment with gf128hash-vpclmul-avx512.S, and document operand
  requirements and clobbers for the GHASH macros.

- Standardize the struct offset macros and load H_POW[4-1] relative to
  OFFSETOF_H_POWERS, matching the other files.

- Standardize parameter names (len, ad_len, data_len, including in
  aes.h), terminology, and formatting, and fix typos.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/x86/aes-gcm-vaes-avx512.S | 352 ++++++++++-----------------
 lib/crypto/x86/aes.h                 |   6 +-
 2 files changed, 137 insertions(+), 221 deletions(-)

diff --git a/lib/crypto/x86/aes-gcm-vaes-avx512.S b/lib/crypto/x86/aes-gcm-vaes-avx512.S
index 70b9adc02b41c..7d9a8348e881c 100644
--- a/lib/crypto/x86/aes-gcm-vaes-avx512.S
+++ b/lib/crypto/x86/aes-gcm-vaes-avx512.S
@@ -52,17 +52,13 @@
 .section .rodata
 .p2align 6
 
-	// A shuffle mask that reflects the bytes of 16-byte blocks
+	// vpshufb mask that reverses the order of the bytes in a 16-byte block
 .Lbswap_mask:
 	.octa	0x000102030405060708090a0b0c0d0e0f
 
-	// This is the GHASH reducing polynomial without its constant term, i.e.
-	// x^128 + x^7 + x^2 + x, represented using the backwards mapping
-	// between bits and polynomial coefficients.
-	//
-	// Alternatively, it can be interpreted as the naturally-ordered
-	// representation of the polynomial x^127 + x^126 + x^121 + 1, i.e. the
-	// "reversed" GHASH reducing polynomial without its x^128 term.
+	// G(x) - x^128 = x^127 + x^126 + x^121 + 1 in POLYVAL format.  Only the
+	// high qword ((G(x) - x^128 - 1) / x^64 = x^63 + x^62 + x^57) is used,
+	// via vpclmulqdq $0x01, to multiply by x^-64 mod G(x).
 .Lgfpoly:
 	.octa	0xc2000000000000000000000000000001
 
@@ -81,145 +77,43 @@
 .Lbe_one:
 	.long	0x01000000
 
-// Number of powers of the hash key stored in the key struct.  The powers are
-// stored from highest (H^NUM_H_POWERS) to lowest (H^1).
-#define NUM_H_POWERS		16
-
-// Offset to AES key length (in bytes) in the key struct
+// Offsets in struct aes_gcm_key, using the 16-power layout of key->ghash.k:
+// h_powers16[0..15] holds H^16..H^1, followed by three zeroized padding blocks
+// at OFFSETOFEND_H_POWERS so that partial vectors can be handled more easily.
+// E.g. if two blocks remain, we load [H^2, H^1, 0, 0]; the most padding blocks
+// needed is 3, which occurs if [H^1, 0, 0, 0] is loaded.
 #define OFFSETOF_AESKEYLEN	0
-
-// Offset to AES round keys in the key struct
 #define OFFSETOF_AESROUNDKEYS	16
-
-// Offset to start of hash key powers array in the key struct
-#define OFFSETOF_H_POWERS	256
-
-// Offset to end of hash key powers array in the key struct.
-//
-// This is immediately followed by three zeroized padding blocks, which are
-// included so that partial vectors can be handled more easily.  E.g. if two
-// blocks remain, we load the 4 values [H^2, H^1, 0, 0].  The most padding
-// blocks needed is 3, which occurs if [H^1, 0, 0, 0] is loaded.
-#define OFFSETOFEND_H_POWERS	(OFFSETOF_H_POWERS + (NUM_H_POWERS * 16))
-#define OFFSETOF_AUTHTAG_LEN	(OFFSETOF_H_POWERS + 320)
+#define OFFSETOF_H_POWERS	(256 + 0)
+#define OFFSETOFEND_H_POWERS	(256 + 256)
+#define OFFSETOF_AUTHTAG_LEN	(256 + 320)
 
 .text
 
-// The _ghash_mul_step macro does one step of GHASH multiplication of the
-// 128-bit lanes of \a by the corresponding 128-bit lanes of \b and storing the
-// reduced products in \dst.  \t0, \t1, and \t2 are temporary registers of the
-// same size as \a and \b.  To complete all steps, this must invoked with \i=0
+// Do one step of setting each 128-bit lane of \dst to dot(lane of \a, lane of
+// \b), where dot(a, b) = a * b * x^-128 mod G(x) is POLYVAL multiplication (see
+// gf128hash-pclmul.S for how it is used to compute GHASH).  This uses
+// schoolbook multiplication and the 2-step reduction: fold LO into MI, then MI
+// into HI.  \dst may alias \a or \b.  \gfpoly must contain .Lgfpoly in each
+// lane, and \t0, \t1, and \t2 are temporary registers of the same size as \a
+// and \b; \gfpoly and \t0-\t2 must be distinct from each other and from the
+// other operands.  To complete all steps, this must be invoked with \i=0
 // through \i=9.  The division into steps allows users of this macro to
 // optionally interleave the computation with other instructions.  Users of this
-// macro must preserve the parameter registers across steps.
-//
-// The multiplications are done in GHASH's representation of the finite field
-// GF(2^128).  Elements of GF(2^128) are represented as binary polynomials
-// (i.e. polynomials whose coefficients are bits) modulo a reducing polynomial
-// G.  The GCM specification uses G = x^128 + x^7 + x^2 + x + 1.  Addition is
-// just XOR, while multiplication is more complex and has two parts: (a) do
-// carryless multiplication of two 128-bit input polynomials to get a 256-bit
-// intermediate product polynomial, and (b) reduce the intermediate product to
-// 128 bits by adding multiples of G that cancel out terms in it.  (Adding
-// multiples of G doesn't change which field element the polynomial represents.)
-//
-// Unfortunately, the GCM specification maps bits to/from polynomial
-// coefficients backwards from the natural order.  In each byte it specifies the
-// highest bit to be the lowest order polynomial coefficient, *not* the highest!
-// This makes it nontrivial to work with the GHASH polynomials.  We could
-// reflect the bits, but x86 doesn't have an instruction that does that.
-//
-// Instead, we operate on the values without bit-reflecting them.  This *mostly*
-// just works, since XOR and carryless multiplication are symmetric with respect
-// to bit order, but it has some consequences.  First, due to GHASH's byte
-// order, by skipping bit reflection, *byte* reflection becomes necessary to
-// give the polynomial terms a consistent order.  E.g., considering an N-bit
-// value interpreted using the G = x^128 + x^7 + x^2 + x + 1 convention, bits 0
-// through N-1 of the byte-reflected value represent the coefficients of x^(N-1)
-// through x^0, whereas bits 0 through N-1 of the non-byte-reflected value
-// represent x^7...x^0, x^15...x^8, ..., x^(N-1)...x^(N-8) which can't be worked
-// with.  Fortunately, x86's vpshufb instruction can do byte reflection.
-//
-// Second, forgoing the bit reflection causes an extra multiple of x (still
-// using the G = x^128 + x^7 + x^2 + x + 1 convention) to be introduced by each
-// multiplication.  This is because an M-bit by N-bit carryless multiplication
-// really produces a (M+N-1)-bit product, but in practice it's zero-extended to
-// M+N bits.  In the G = x^128 + x^7 + x^2 + x + 1 convention, which maps bits
-// to polynomial coefficients backwards, this zero-extension actually changes
-// the product by introducing an extra factor of x.  Therefore, users of this
-// macro must ensure that one of the inputs has an extra factor of x^-1, i.e.
-// the multiplicative inverse of x, to cancel out the extra x.
-//
-// Third, the backwards coefficients convention is just confusing to work with,
-// since it makes "low" and "high" in the polynomial math mean the opposite of
-// their normal meaning in computer programming.  This can be solved by using an
-// alternative interpretation: the polynomial coefficients are understood to be
-// in the natural order, and the multiplication is actually \a * \b * x^-128 mod
-// x^128 + x^127 + x^126 + x^121 + 1.  This doesn't change the inputs, outputs,
-// or the implementation at all; it just changes the mathematical interpretation
-// of what each instruction is doing.  Starting from here, we'll use this
-// alternative interpretation, as it's easier to understand the code that way.
-//
-// Moving onto the implementation, the vpclmulqdq instruction does 64 x 64 =>
-// 128-bit carryless multiplication, so we break the 128 x 128 multiplication
-// into parts as follows (the _L and _H suffixes denote low and high 64 bits):
-//
-//     LO = a_L * b_L
-//     MI = (a_L * b_H) + (a_H * b_L)
-//     HI = a_H * b_H
-//
-// The 256-bit product is x^128*HI + x^64*MI + LO.  LO, MI, and HI are 128-bit.
-// Note that MI "overlaps" with LO and HI.  We don't consolidate MI into LO and
-// HI right away, since the way the reduction works makes that unnecessary.
-//
-// For the reduction, we cancel out the low 128 bits by adding multiples of G =
-// x^128 + x^127 + x^126 + x^121 + 1.  This is done by two iterations, each of
-// which cancels out the next lowest 64 bits.  Consider a value x^64*A + B,
-// where A and B are 128-bit.  Adding B_L*G to that value gives:
-//
-//       x^64*A + B + B_L*G
-//     = x^64*A + x^64*B_H + B_L + B_L*(x^128 + x^127 + x^126 + x^121 + 1)
-//     = x^64*A + x^64*B_H + B_L + x^128*B_L + x^64*B_L*(x^63 + x^62 + x^57) + B_L
-//     = x^64*A + x^64*B_H + x^128*B_L + x^64*B_L*(x^63 + x^62 + x^57) + B_L + B_L
-//     = x^64*(A + B_H + x^64*B_L + B_L*(x^63 + x^62 + x^57))
-//
-// So: if we sum A, B with its halves swapped, and the low half of B times x^63
-// + x^62 + x^57, we get a 128-bit value C where x^64*C is congruent to the
-// original value x^64*A + B.  I.e., the low 64 bits got canceled out.
-//
-// We just need to apply this twice: first to fold LO into MI, and second to
-// fold the updated MI into HI.
-//
-// The needed three-argument XORs are done using the vpternlogd instruction with
-// immediate 0x96, since this is faster than two vpxord instructions.
-//
-// A potential optimization, assuming that b is fixed per-key (if a is fixed
-// per-key it would work the other way around), is to use one iteration of the
-// reduction described above to precompute a value c such that x^64*c = b mod G,
-// and then multiply a_L by c (and implicitly by x^64) instead of by b:
-//
-//     MI = (a_L * c_L) + (a_H * b_L)
-//     HI = (a_L * c_H) + (a_H * b_H)
-//
-// This would eliminate the LO part of the intermediate product, which would
-// eliminate the need to fold LO into MI.  This would save two instructions,
-// including a vpclmulqdq.  However, we currently don't use this optimization
-// because it would require twice as many per-key precomputed values.
-//
-// Using Karatsuba multiplication instead of "schoolbook" multiplication
-// similarly would save a vpclmulqdq but does not seem to be worth it.
+// macro must preserve the parameter registers across steps.  Three-input XORs
+// are done with vpternlogd $0x96.
 .macro	_ghash_mul_step	i, a, b, dst, gfpoly, t0, t1, t2
 .if \i == 0
 	vpclmulqdq	$0x00, \a, \b, \t0	  // LO = a_L * b_L
-	vpclmulqdq	$0x01, \a, \b, \t1	  // MI_0 = a_L * b_H
+	vpclmulqdq	$0x01, \a, \b, \t1	  // MI_a = a_L * b_H
 .elseif \i == 1
-	vpclmulqdq	$0x10, \a, \b, \t2	  // MI_1 = a_H * b_L
+	vpclmulqdq	$0x10, \a, \b, \t2	  // MI_b = a_H * b_L
 .elseif \i == 2
-	vpxord		\t2, \t1, \t1		  // MI = MI_0 + MI_1
+	vpxord		\t2, \t1, \t1		  // MI = MI_a + MI_b
 .elseif \i == 3
 	vpclmulqdq	$0x01, \t0, \gfpoly, \t2  // LO_L*(x^63 + x^62 + x^57)
 .elseif \i == 4
-	vpshufd		$0x4e, \t0, \t0		  // Swap halves of LO
+	vpshufd		$0x4e, \t0, \t0		  // LO_H + LO_L * x^64
 .elseif \i == 5
 	vpternlogd	$0x96, \t2, \t0, \t1	  // Fold LO into MI
 .elseif \i == 6
@@ -227,14 +121,15 @@
 .elseif \i == 7
 	vpclmulqdq	$0x01, \t1, \gfpoly, \t0  // MI_L*(x^63 + x^62 + x^57)
 .elseif \i == 8
-	vpshufd		$0x4e, \t1, \t1		  // Swap halves of MI
+	vpshufd		$0x4e, \t1, \t1		  // MI_H + MI_L * x^64
 .elseif \i == 9
 	vpternlogd	$0x96, \t0, \t1, \dst	  // Fold MI into HI
 .endif
 .endm
 
-// GHASH-multiply the 128-bit lanes of \a by the 128-bit lanes of \b and add the
-// *unreduced* products to \lo, \mi, and \hi.
+// Carryless-multiply the 128-bit lanes of \a by the 128-bit lanes of \b and add
+// the *unreduced* products to \lo, \mi, and \hi.  Clobbers \t0-\t3.  All
+// operands must be distinct registers.
 .macro	_ghash_mul_noreduce	a, b, lo, mi, hi, t0, t1, t2, t3
 	vpclmulqdq	$0x00, \a, \b, \t0	// a_L * b_L
 	vpclmulqdq	$0x01, \a, \b, \t1	// a_L * b_H
@@ -246,7 +141,9 @@
 .endm
 
 // Reduce the unreduced products from \lo, \mi, and \hi and store the 128-bit
-// reduced products in \hi.  See _ghash_mul_step for explanation of reduction.
+// reduced products in \hi.  \gfpoly must contain .Lgfpoly in each lane.
+// Clobbers \lo, \mi, and \t0.  All operands must be distinct registers.  See
+// gf128hash-pclmul.S for the explanation of the reduction.
 .macro	_ghash_reduce	lo, mi, hi, gfpoly, t0
 	vpclmulqdq	$0x01, \lo, \gfpoly, \t0
 	vpshufd		$0x4e, \lo, \lo
@@ -256,8 +153,11 @@
 	vpternlogd	$0x96, \t0, \mi, \hi
 .endm
 
-// XOR together the 128-bit lanes of \src (whose low lane is \src_xmm) and store
-// the result in \dst_xmm.  This implicitly zeroizes the other lanes of dst.
+// XOR together the four 128-bit lanes of \src (whose low lane is \src_xmm), and
+// store the result in \dst_xmm.  Writing \dst_xmm zeroes the upper lanes of the
+// corresponding zmm register.  \dst_xmm may alias \src_xmm; \t0_xmm, \t1_xmm,
+// and \t2_xmm are temporaries and must be distinct from each other and from
+// \src_xmm and \dst_xmm.
 .macro	_horizontal_xor	src, src_xmm, dst_xmm, t0_xmm, t1_xmm, t2_xmm
 	vextracti32x4	$1, \src, \t0_xmm
 	vextracti32x4	$2, \src, \t1_xmm
@@ -272,30 +172,51 @@
 // computation with other instructions.  This macro uses the vector register
 // GHASH_ACC as input/output; GHASHDATA[0-3] as inputs that are clobbered;
 // H_POW[4-1], GFPOLY, and BSWAP_MASK as inputs that aren't clobbered; and
-// GHASHTMP[0-2] as temporaries.  This macro handles the byte-reflection of the
-// data blocks.  The parameter registers must be preserved across steps.
+// GHASHTMP[0-2] as temporaries.  This macro handles the byte reversal of the
+// data blocks.  All of these registers must be preserved across steps.
+//
+// After byte-reversing the data blocks, the GHASH update does:
+//
+//	GHASH_ACC = dot(GHASHDATA0 + GHASH_ACC, H_POW4) +
+//		    dot(GHASHDATA1, H_POW3) + dot(GHASHDATA2, H_POW2) +
+//		    dot(GHASHDATA3, H_POW1)
 //
-// The GHASH update does: GHASH_ACC = H_POW4*(GHASHDATA0 + GHASH_ACC) +
-// H_POW3*GHASHDATA1 + H_POW2*GHASHDATA2 + H_POW1*GHASHDATA3, where the
-// operations are vectorized operations on 512-bit vectors of 128-bit blocks.
-// The vectorized terms correspond to the following non-vectorized terms:
+// where the operations are vectorized operations on 512-bit vectors of 128-bit
+// blocks.  With M_0..M_15 denoting the byte-reversed data blocks, the
+// vectorized terms correspond to the following non-vectorized terms:
 //
-//       H_POW4*(GHASHDATA0 + GHASH_ACC) => H^16*(blk0 + GHASH_ACC_XMM),
-//              H^15*(blk1 + 0), H^14*(blk2 + 0), and H^13*(blk3 + 0)
-//       H_POW3*GHASHDATA1 => H^12*blk4, H^11*blk5, H^10*blk6, and H^9*blk7
-//       H_POW2*GHASHDATA2 => H^8*blk8,  H^7*blk9,  H^6*blk10, and H^5*blk11
-//       H_POW1*GHASHDATA3 => H^4*blk12, H^3*blk13, H^2*blk14, and H^1*blk15
+//	dot(GHASHDATA0 + GHASH_ACC, H_POW4) => dot(M_0 + GHASH_ACC_XMM, H^16),
+//		dot(M_1 + 0, H^15), dot(M_2 + 0, H^14), dot(M_3 + 0, H^13)
+//	dot(GHASHDATA1, H_POW3) => dot(M_4, H^12), dot(M_5, H^11),
+//		dot(M_6, H^10), dot(M_7, H^9)
+//	dot(GHASHDATA2, H_POW2) => dot(M_8, H^8), dot(M_9, H^7),
+//		dot(M_10, H^6), dot(M_11, H^5)
+//	dot(GHASHDATA3, H_POW1) => dot(M_12, H^4), dot(M_13, H^3),
+//		dot(M_14, H^2), dot(M_15, H^1)
 //
 // More concretely, this code does:
 //   - Do vectorized "schoolbook" multiplications to compute the intermediate
 //     256-bit product of each block and its corresponding hash key power.
+//     After the byte reversal and the addition of GHASH_ACC to GHASHDATA0,
+//     the products are split into the following parts, for i = 0..3:
+//
+//	LO_i  = (H_POW{4-i})_L * (GHASHDATAi)_L
+//	MI_ia = (H_POW{4-i})_L * (GHASHDATAi)_H
+//	MI_ib = (H_POW{4-i})_H * (GHASHDATAi)_L
+//	HI_i  = (H_POW{4-i})_H * (GHASHDATAi)_H
+//
 //   - Sum (XOR) the intermediate 256-bit products across vectors.
 //   - Do a vectorized reduction of these 256-bit intermediate values to
-//     128-bits each.
+//     128 bits each.
 //   - Sum (XOR) these values and store the 128-bit result in GHASH_ACC_XMM.
 //
-// See _ghash_mul_step for the full explanation of the operations performed for
-// each individual finite field multiplication and reduction.
+// Schoolbook multiplication is used rather than Karatsuba because the
+// three-input XOR provided by vpternlogd helps schoolbook more, and because
+// storing the XOR'd halves of all 16 key powers for Karatsuba would add 128
+// bytes to struct gf128hash_key_x86.
+//
+// See gf128hash-pclmul.S for the explanation of the finite field multiplication
+// and reduction.
 .macro	_ghash_step_4x	i
 .if \i == 0
 	vpshufb		BSWAP_MASK, GHASHDATA0, GHASHDATA0
@@ -308,38 +229,38 @@
 	vpclmulqdq	$0x00, H_POW3, GHASHDATA1, GHASHTMP0	// LO_1
 	vpclmulqdq	$0x00, H_POW2, GHASHDATA2, GHASHTMP1	// LO_2
 .elseif \i == 2
-	vpxord		GHASHTMP0, GHASH_ACC, GHASH_ACC		// sum(LO_{1,0})
+	vpxord		GHASHTMP0, GHASH_ACC, GHASH_ACC		// sum(LO_{0,1})
 	vpclmulqdq	$0x00, H_POW1, GHASHDATA3, GHASHTMP2	// LO_3
-	vpternlogd	$0x96, GHASHTMP2, GHASHTMP1, GHASH_ACC	// LO = sum(LO_{3,2,1,0})
-	vpclmulqdq	$0x01, H_POW4, GHASHDATA0, GHASHTMP0	// MI_0
+	vpternlogd	$0x96, GHASHTMP2, GHASHTMP1, GHASH_ACC	// LO = sum(LO_{0..3})
+	vpclmulqdq	$0x01, H_POW4, GHASHDATA0, GHASHTMP0	// MI_0a
 .elseif \i == 3
-	vpclmulqdq	$0x01, H_POW3, GHASHDATA1, GHASHTMP1	// MI_1
-	vpclmulqdq	$0x01, H_POW2, GHASHDATA2, GHASHTMP2	// MI_2
-	vpternlogd	$0x96, GHASHTMP2, GHASHTMP1, GHASHTMP0	// sum(MI_{2,1,0})
-	vpclmulqdq	$0x01, H_POW1, GHASHDATA3, GHASHTMP1	// MI_3
+	vpclmulqdq	$0x01, H_POW3, GHASHDATA1, GHASHTMP1	// MI_1a
+	vpclmulqdq	$0x01, H_POW2, GHASHDATA2, GHASHTMP2	// MI_2a
+	vpternlogd	$0x96, GHASHTMP2, GHASHTMP1, GHASHTMP0	// sum(MI_{0..2}a)
+	vpclmulqdq	$0x01, H_POW1, GHASHDATA3, GHASHTMP1	// MI_3a
 .elseif \i == 4
-	vpclmulqdq	$0x10, H_POW4, GHASHDATA0, GHASHTMP2	// MI_4
-	vpternlogd	$0x96, GHASHTMP2, GHASHTMP1, GHASHTMP0	// sum(MI_{4,3,2,1,0})
-	vpclmulqdq	$0x10, H_POW3, GHASHDATA1, GHASHTMP1	// MI_5
-	vpclmulqdq	$0x10, H_POW2, GHASHDATA2, GHASHTMP2	// MI_6
+	vpclmulqdq	$0x10, H_POW4, GHASHDATA0, GHASHTMP2	// MI_0b
+	vpternlogd	$0x96, GHASHTMP2, GHASHTMP1, GHASHTMP0	// + MI_3a + MI_0b
+	vpclmulqdq	$0x10, H_POW3, GHASHDATA1, GHASHTMP1	// MI_1b
+	vpclmulqdq	$0x10, H_POW2, GHASHDATA2, GHASHTMP2	// MI_2b
 .elseif \i == 5
-	vpternlogd	$0x96, GHASHTMP2, GHASHTMP1, GHASHTMP0	// sum(MI_{6,5,4,3,2,1,0})
+	vpternlogd	$0x96, GHASHTMP2, GHASHTMP1, GHASHTMP0	// + MI_1b + MI_2b
 	vpclmulqdq	$0x01, GHASH_ACC, GFPOLY, GHASHTMP2	// LO_L*(x^63 + x^62 + x^57)
-	vpclmulqdq	$0x10, H_POW1, GHASHDATA3, GHASHTMP1	// MI_7
-	vpxord		GHASHTMP1, GHASHTMP0, GHASHTMP0		// MI = sum(MI_{7,6,5,4,3,2,1,0})
+	vpclmulqdq	$0x10, H_POW1, GHASHDATA3, GHASHTMP1	// MI_3b
+	vpxord		GHASHTMP1, GHASHTMP0, GHASHTMP0		// MI = sum(MI_{0..3}{a,b})
 .elseif \i == 6
-	vpshufd		$0x4e, GHASH_ACC, GHASH_ACC		// Swap halves of LO
+	vpshufd		$0x4e, GHASH_ACC, GHASH_ACC		// LO_H + LO_L * x^64
 	vpclmulqdq	$0x11, H_POW4, GHASHDATA0, GHASHDATA0	// HI_0
 	vpclmulqdq	$0x11, H_POW3, GHASHDATA1, GHASHDATA1	// HI_1
 	vpclmulqdq	$0x11, H_POW2, GHASHDATA2, GHASHDATA2	// HI_2
 .elseif \i == 7
 	vpternlogd	$0x96, GHASHTMP2, GHASH_ACC, GHASHTMP0	// Fold LO into MI
 	vpclmulqdq	$0x11, H_POW1, GHASHDATA3, GHASHDATA3	// HI_3
-	vpternlogd	$0x96, GHASHDATA2, GHASHDATA1, GHASHDATA0 // sum(HI_{2,1,0})
+	vpternlogd	$0x96, GHASHDATA2, GHASHDATA1, GHASHDATA0 // sum(HI_{0..2})
 	vpclmulqdq	$0x01, GHASHTMP0, GFPOLY, GHASHTMP1	// MI_L*(x^63 + x^62 + x^57)
 .elseif \i == 8
-	vpxord		GHASHDATA3, GHASHDATA0, GHASH_ACC	// HI = sum(HI_{3,2,1,0})
-	vpshufd		$0x4e, GHASHTMP0, GHASHTMP0		// Swap halves of MI
+	vpxord		GHASHDATA3, GHASHDATA0, GHASH_ACC	// HI = sum(HI_{0..3})
+	vpshufd		$0x4e, GHASHTMP0, GHASHTMP0		// MI_H + MI_L * x^64
 	vpternlogd	$0x96, GHASHTMP1, GHASHTMP0, GHASH_ACC	// Fold MI into HI
 .elseif \i == 9
 	_horizontal_xor	GHASH_ACC, GHASH_ACC_XMM, GHASH_ACC_XMM, \
@@ -347,8 +268,7 @@
 .endif
 .endm
 
-// Update GHASH with four vectors of data blocks.  See _ghash_step_4x for full
-// explanation.
+// Update GHASH with four vectors of data blocks.  See _ghash_step_4x.
 .macro	_ghash_4x
 .irp i, 0,1,2,3,4,5,6,7,8,9
 	_ghash_step_4x	\i
@@ -411,27 +331,25 @@
 	vmovdqu8	GHASHDATA3, 3*64(DST)
 .endm
 
-// void aes_gcm_{enc,dec}_update_vaes_avx512(u8 *dst, const u8 *src,
-//					     size_t datalen,
+// void aes_gcm_{enc,dec}_update_vaes_avx512(u8 *dst, const u8 *src, size_t len,
 //					     struct polyval_elem *ghash_acc,
 //					     const __be32 ctr32[4],
 //					     const struct aes_gcm_key *key);
 //
 // This macro generates a GCM encryption or decryption update function with the
 // above prototype (with \enc selecting which one).  The function computes the
-// next portion of the CTR keystream, XOR's it with |datalen| bytes from |src|,
-// and writes the resulting encrypted or decrypted data to |dst|.  It also
-// updates the GHASH accumulator |ghash_acc| using the next |datalen| ciphertext
-// bytes.
+// next portion of the CTR keystream, XORs it with @len bytes from @src, and
+// writes the resulting encrypted or decrypted data to @dst.  It also updates
+// the GHASH accumulator @ghash_acc using the next @len ciphertext bytes.
 //
-// |datalen| must be a multiple of 16, except on the last call where it can be
-// any length.  The caller must do any buffering needed to ensure this.  Both
+// @len must be a multiple of 16, except on the last call where it can be any
+// length.  The caller must do any buffering needed to ensure this.  Both
 // in-place and out-of-place en/decryption are supported.
 //
-// |ctr32| must give the current counter in big-endian format.  This function
-// loads the counter from |ctr32| and increments the loaded counter as needed,
-// but it does *not* store the updated counter back to |ctr32|.  The caller must
-// update |ctr32| if any more data segments follow.  Internally, only the low
+// @ctr32 must give the current counter in big-endian format.  This function
+// loads the counter from @ctr32 and increments the loaded counter as needed,
+// but it does *not* store the updated counter back to @ctr32.  The caller must
+// update @ctr32 if any more data segments follow.  Internally, only the low
 // 32-bit word of the counter is incremented, following the GCM standard.
 .macro	_aes_gcm_update	enc
 
@@ -468,7 +386,7 @@
 	.set	GHASHDATA2_XMM,	%xmm6
 	.set	GHASHDATA3,	%zmm7
 
-	// BSWAP_MASK is the shuffle mask for byte-reflecting 128-bit values
+	// BSWAP_MASK is the shuffle mask for byte-reversing 128-bit values
 	// using vpshufb, copied to all 128-bit lanes.
 	.set	BSWAP_MASK,	%zmm8
 
@@ -510,7 +428,7 @@
 	.set	GHASHTMP1,	%zmm25
 	.set	GHASHTMP2,	%zmm26
 
-	// H_POW[4-1] contain the powers of the hash key H^16...H^1.  The
+	// H_POW[4-1] contain the powers of the hash key H^16..H^1.  The
 	// descending numbering reflects the order of the key powers.
 	.set	H_POW4,		%zmm27
 	.set	H_POW3,		%zmm28
@@ -539,7 +457,7 @@
 	vbroadcasti32x4	OFFSETOF_AESROUNDKEYS(KEY), RNDKEY0
 	vbroadcasti32x4	(RNDKEYLAST_PTR), RNDKEYLAST
 
-	// Finish initializing LE_CTR by adding [0, 1, ...] to its low words.
+	// Finish initializing LE_CTR by adding [0, 1, 2, 3] to its low words.
 	vpaddd		.Lctr_pattern(%rip), LE_CTR, LE_CTR
 
 	// Load 4 into all 128-bit lanes of LE_CTR_INC.
@@ -554,10 +472,10 @@
 	jl		.Lcrypt_loop_4x_done\@
 
 	// Load powers of the hash key.
-	vmovdqu8	OFFSETOFEND_H_POWERS-4*64(KEY), H_POW4
-	vmovdqu8	OFFSETOFEND_H_POWERS-3*64(KEY), H_POW3
-	vmovdqu8	OFFSETOFEND_H_POWERS-2*64(KEY), H_POW2
-	vmovdqu8	OFFSETOFEND_H_POWERS-1*64(KEY), H_POW1
+	vmovdqu8	OFFSETOF_H_POWERS+0*64(KEY), H_POW4
+	vmovdqu8	OFFSETOF_H_POWERS+1*64(KEY), H_POW3
+	vmovdqu8	OFFSETOF_H_POWERS+2*64(KEY), H_POW2
+	vmovdqu8	OFFSETOF_H_POWERS+3*64(KEY), H_POW1
 
 	// Main loop: en/decrypt and hash 4 vectors at a time.
 	//
@@ -629,7 +547,7 @@
 	// interleaved with the GHASH update of the ciphertext blocks in
 	// GHASHDATA[0-3].
 .irp i, 9,8,7,6,5,4,3,2,1
-	_ghash_step_4x  (9 - \i)
+	_ghash_step_4x	(9 - \i)
 	_vaesenc_4x	RNDKEY_M\i
 .endr
 	_ghash_step_4x	9
@@ -656,7 +574,7 @@
 	// time.  Going one vector at a time may seem inefficient compared to
 	// having separate code paths for each possible number of vectors
 	// remaining.  However, using a loop keeps the code size down, and it
-	// performs surprising well; modern CPUs will start executing the next
+	// performs surprisingly well; modern CPUs will start executing the next
 	// iteration before the previous one finishes and also predict the
 	// number of loop iterations.  For a similar reason, we roll up the AES
 	// rounds.
@@ -669,7 +587,7 @@
 	// Instead, multiply each remaining block by its own key power, and only
 	// do a GHASH reduction at the very end.
 
-	// Make POWERS_PTR point to the key powers [H^N, H^(N-1), ...] where N
+	// Make POWERS_PTR point to the key powers [H^n, H^(n-1), ...] where n
 	// is the number of blocks that remain.
 	.set		POWERS_PTR, BE_CTR_PTR	// BE_CTR_PTR is free to be reused.
 	mov		DATALEN32, %eax
@@ -690,8 +608,8 @@
 
 .Lcrypt_loop_1x\@:
 
-	// Select the appropriate mask for this iteration: all 1's if
-	// DATALEN >= 64, otherwise DATALEN 1's.  Do this branchlessly using the
+	// Select the appropriate mask for this iteration: all 1s if
+	// DATALEN >= 64, otherwise DATALEN 1s.  Do this branchlessly using the
 	// bzhi instruction from BMI2.  (This relies on DATALEN <= 255.)
 	mov		$-1, %rax
 	bzhi		DATALEN, %rax, %rax
@@ -758,33 +676,32 @@
 // void aes_gcm_enc_final_vaes_avx512(const struct aes_gcm_key *key,
 //				      const u8 nonce[12],
 //				      const struct polyval_elem *ghash_acc,
-//				      u64 total_aadlen, u64 total_datalen,
-//				      u8 *authtag);
+//				      u64 ad_len, u64 data_len, u8 *authtag);
 // bool aes_gcm_dec_final_vaes_avx512(const struct aes_gcm_key *key,
 //				      const u8 nonce[12],
 //				      const struct polyval_elem *ghash_acc,
-//				      u64 total_aadlen, u64 total_datalen,
+//				      u64 ad_len, u64 data_len,
 //				      const u8 *authtag);
 //
 // This macro generates one of the above two functions (with \enc selecting
 // which one).  Both functions finish computing the GCM authentication tag by
 // updating GHASH with the lengths block and encrypting the GHASH accumulator.
-// |total_aadlen| and |total_datalen| must be the total length of the additional
-// authenticated data and the en/decrypted data in bytes, respectively.
+// @ad_len and @data_len must be the total length of the associated data and the
+// en/decrypted data in bytes, respectively.
 //
 // The encryption function then stores the computed authentication tag to
-// |authtag|.  The decryption function instead loads the expected authentication
-// tag (the one that was transmitted) from |authtag|, compares it to the
-// computed tag in constant time, and returns true if and only if they match.
-// In both cases the length of the tag is |key->authtag_len| bytes.
+// @authtag.  The decryption function instead loads the expected authentication
+// tag (the one that was transmitted) from @authtag, compares it to the computed
+// tag in constant time, and returns true if and only if they match.  In both
+// cases the length of the tag is @key->authtag_len bytes.
 .macro	_aes_gcm_final	enc
 
 	// Function arguments
 	.set	KEY,		%rdi
 	.set	NONCE_PTR,	%rsi
 	.set	GHASH_ACC_PTR,	%rdx
-	.set	TOTAL_AADLEN,	%rcx
-	.set	TOTAL_DATALEN,	%r8
+	.set	AD_LEN,		%rcx
+	.set	DATA_LEN,	%r8
 	.set	TAG,		%r9
 
 	// Additional local variables.
@@ -805,17 +722,18 @@
 	movl		OFFSETOF_AESKEYLEN(KEY), AESKEYLEN
 
 	// Build the lengths block and XOR it with the GHASH accumulator.
-	// Although the lengths block is defined as the AAD length followed by
-	// the en/decrypted data length, both in big-endian byte order, a byte
-	// reflection of the full block is needed because of the way we compute
-	// GHASH (see _ghash_mul_step).  By using little-endian values in the
-	// opposite order, we avoid having to reflect any bytes here.
-	vmovq		TOTAL_DATALEN, %xmm0
-	vpinsrq		$1, TOTAL_AADLEN, %xmm0, %xmm0
+	// Although the lengths block is defined as the associated data length
+	// followed by the en/decrypted data length, both in big-endian byte
+	// order, a byte reversal of the full block is needed because of the way
+	// we compute GHASH (see gf128hash-pclmul.S).  By using little-endian
+	// values in the opposite order, we avoid having to reverse any bytes
+	// here.
+	vmovq		DATA_LEN, %xmm0
+	vpinsrq		$1, AD_LEN, %xmm0, %xmm0
 	vpsllq		$3, %xmm0, %xmm0	// Bytes to bits
 	vpxor		(GHASH_ACC_PTR), %xmm0, GHASH_ACC
 
-	// Load the first hash key power (H^1), which is stored last.
+	// Load the lowest key power, H^1, which is stored last.
 	vmovdqu8	OFFSETOFEND_H_POWERS-16(KEY), H_POW1
 
 	// Prepare a mask of TAGLEN one bits.
@@ -855,7 +773,7 @@
 	_ghash_mul_step	9, H_POW1, GHASH_ACC, GHASH_ACC, GFPOLY, \
 			%xmm1, %xmm2, %xmm3
 
-	// Undo the byte reflection of the GHASH accumulator.
+	// Convert the GHASH accumulator from POLYVAL format to GHASH format.
 	vpshufb		BSWAP_MASK, GHASH_ACC, GHASH_ACC
 
 	// Do the last AES round and XOR the resulting keystream block with the
@@ -885,7 +803,7 @@
 	vptest		%xmm0, %xmm0
 	sete		%al
 .endif
-	// No need for vzeroupper here, since only used xmm registers were used.
+	// No need for vzeroupper here, since only xmm registers were used.
 	RET
 .endm
 
diff --git a/lib/crypto/x86/aes.h b/lib/crypto/x86/aes.h
index 7fe9cb2b07e42..5fd5a19f4a553 100644
--- a/lib/crypto/x86/aes.h
+++ b/lib/crypto/x86/aes.h
@@ -485,13 +485,11 @@ bool aes_gcm_dec_final_vaes_avx2(const struct aes_gcm_key *key,
 void aes_gcm_enc_final_vaes_avx512(const struct aes_gcm_key *key,
 				   const u8 nonce[12],
 				   const struct polyval_elem *ghash_acc,
-				   u64 total_aadlen, u64 total_datalen,
-				   u8 *authtag);
+				   u64 ad_len, u64 data_len, u8 *authtag);
 bool aes_gcm_dec_final_vaes_avx512(const struct aes_gcm_key *key,
 				   const u8 nonce[12],
 				   const struct polyval_elem *ghash_acc,
-				   u64 total_aadlen, u64 total_datalen,
-				   const u8 *authtag);
+				   u64 ad_len, u64 data_len, const u8 *authtag);
 
 /*
  * En/decrypt and GHASH @len bytes inside an active FPU section.  @len must be
-- 
2.56.1

