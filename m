Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499524;
	b=TzHE11HZsiZoPp5Y1J94KjtRdZPHcJBOnWiFkjHRy6F2VqWXw53Zzr28zOXBr2i/Njtj
	 gg4XjIQ0HgtETMIIQkiZa7qn4fJHjleSUiplnqsZR1/yDY+FpJdAyzgin9JIzUSOuOEqZ
	 Gr7N8cPTM7mGK1lk7LXWayaDU7ioJAwSWUyvpEhzMZ75VI39y4X4mXFcSTtPHl1g7FfM2
	 8gjM9lH++hdrv4oNA3jqOcUu4qIRfMea1Uu9s/JPdtZjPL+jMR/ExRA7FWSZNc/Cv/Qhw
	 YN7RJs0aVUuOgznboVx/YxZSPG5r2uVxlbZO/t8Ewrqt1JD6zyDKmd8TNF461MhCAEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pSWKWP9eS4NESntiDWH7LTyFtksmZJ6w1DpZvQiocu4=;
	b=Dne3TEctxMy9iytU1fWjHYFsk3dc/0LGQg9YoVvO2eIRRH/GdJR3xgMTOl0QHdm6IirG
	 akJswxaTfiJI6VbEcGCRP1bEV0mBsbpYXHqHUteDLttPF5YccNT2ImFYIjDoQzFfpzDcv
	 auWZdtwVecRclpZny/1zeJE0FEkHkwXteICF87WfO0AbX7JXTphzXp+vkCwoSTMXbMz2i
	 yM2xDDo+8u+EVbU8pOOfLnqxC/keKzt4FQuU544HOM4/rY+tfNhIzOeDlWetD6DMYK1Na
	 Z6M0pRWqhTy8yDRGM0ybCINX+3UCs2RWGT+QaJmjDAnmoZF5ZC8y8zY6XfUTWJnaK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHRmpT4l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F23606A332
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 09:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHRmpT4l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9953E1F01566;
	Thu, 17 Dec 2026 09:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499523;
	bh=pSWKWP9eS4NESntiDWH7LTyFtksmZJ6w1DpZvQiocu4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HHRmpT4lXD8aMewOI+gffPhKS6yuGw4kXyak7MZJdkLX/4z+NgaZ+hVN3ryZXqyfx
	 RuOiRDOtfuyDeQOs+/vBo08B95I8V6othFG6nxR3mEAPG3Zqy9T+O/1+EUOzfgrID6
	 HUM7cz9AYY6JR4oR+X56I97/Gd0qpPJiS6or1Jyn0FEs0oQHWbPm+FkIIXXEgW6X8w
	 E6rTILoth5GkZtGdZbrjUSuE9e6bfox6OIvp8umWZvQlkbRPw4dQ5oh7HiKZnIAGbi
	 EKP+GUKHWZgRkNxDkhzY+tKrMLcHPGWKkG5KfqPIa5RDLZ5TC1KgwqOT/hS0W/+2om
	 PAWehNOhJ5pjg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 2/3] lib/crypto: x86/aes-gcm: Clean up comments and names in VAES+AVX2 code
Date: Thu, 17 Dec 2026 01:24:52 -0800
Message-ID: <20261217092453.208122-3-ebiggers@kernel.org>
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
aes-gcm-vaes-avx2.S and its declarations in aes.h:

- Replace broken references to _ghash_mul_step with references to
  gf128hash-pclmul.S and gf128hash-vpclmul-avx2.S, and adopt their
  POLYVAL notation and terminology (dot(), .Lgfpoly, 2-step reduction,
  and MI_a/MI_b).

- Document operand requirements and clobbers for the GHASH macros, and
  clarify the _ghash_4x and _aesenclast_and_xor comments.

- Rename H_POW{2,1}_XORED to H_POW{43,21}_XORED to match
  gf128hash-vpclmul-avx2.S, document their permuted layout and the
  struct gf128hash_key_x86 layout, and simplify OFFSETOFEND_H_POWERS.

- Update the file comment's memory-usage note to reflect that AVX2 and
  AVX512 now share struct gf128hash_key_x86.

- Standardize parameter names (len, ad_len, data_len, including in
  aes.h), terminology, and formatting (including .p2align 4), and fix a
  typo.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/x86/aes-gcm-vaes-avx2.S | 219 ++++++++++++++++-------------
 lib/crypto/x86/aes.h               |   6 +-
 2 files changed, 123 insertions(+), 102 deletions(-)

diff --git a/lib/crypto/x86/aes-gcm-vaes-avx2.S b/lib/crypto/x86/aes-gcm-vaes-avx2.S
index 2adcb36c08e37..62e2e31e9dd9d 100644
--- a/lib/crypto/x86/aes-gcm-vaes-avx2.S
+++ b/lib/crypto/x86/aes-gcm-vaes-avx2.S
@@ -47,7 +47,7 @@
 // ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
 // POSSIBILITY OF SUCH DAMAGE.
 //
-// -----------------------------------------------------------------------------
+//------------------------------------------------------------------------------
 //
 // This is similar to aes-gcm-vaes-avx512.S, but it uses AVX2 instead of AVX512.
 // This means it can only use 16 vector registers instead of 32, the maximum
@@ -61,9 +61,10 @@
 // but it improves performance by ~5% on AMD Zen 3.  Other factors weighing
 // slightly in favor of Karatsuba multiplication in this implementation are the
 // lower maximum vector length (which means there are fewer key powers, so we
-// can cache the halves of each key power XOR'd together and still use less
-// memory than the AVX512 implementation), and the unavailability of the
-// vpternlogd instruction (which helped schoolbook a bit more than Karatsuba).
+// can store the halves of each key power XOR'd together while still fitting
+// within struct gf128hash_key_x86, which is sized for AVX512's 16 key powers),
+// and the unavailability of the vpternlogd instruction (which helped schoolbook
+// a bit more than Karatsuba).
 
 #include <linux/linkage.h>
 
@@ -76,15 +77,15 @@
 	// - The first 32-byte table begins at .Lselect_high_bytes_table.
 	//   For 0 <= len <= 16, the 16-byte value at
 	//   '.Lselect_high_bytes_table + len' selects the high 'len' bytes of
-	//   another 16-byte value when AND'ed with it.
+	//   another 16-byte value when AND'd with it.
 	//
 	// - The second 32-byte table begins at .Lrshift_and_bswap_table.
 	//   For 0 <= len <= 16, the 16-byte value at
 	//   '.Lrshift_and_bswap_table + len' is a vpshufb mask that does the
 	//   following operation: right-shift by '16 - len' bytes (shifting in
-	//   zeroes), then reflect all 16 bytes.
+	//   zeroes), then reverse all 16 bytes.
 	//
-	// - The 16-byte value at .Lbswap_mask is a vpshufb mask that reflects
+	// - The 16-byte value at .Lbswap_mask is a vpshufb mask that reverses
 	//   all 16 bytes.
 .Lselect_high_bytes_table:
 	.octa	0
@@ -98,13 +99,9 @@
 .Lfifteens:
 	.octa	0x0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f
 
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
 
@@ -117,52 +114,64 @@
 .Linc_2blocks:
 	.octa	2
 
+	// Big-endian 1, for constructing J_0 = nonce || be32(1).
 .Lbe_one:
 	.long	0x01000000
 
-// Offsets in struct aes_gcm_key
+// Offsets in struct aes_gcm_key, using the 8-power permuted layout of
+// key->ghash.k: h_powers[0..7] holds H^8..H^1, and h_powers_xored[0..7] holds
+// the XORs of the two 64-bit halves of H^8, H^6, H^7, H^5, H^4, H^2, H^3, H^1
+// (in that order).
 #define OFFSETOF_AESKEYLEN	0
 #define OFFSETOF_AESROUNDKEYS	16
 #define OFFSETOF_H_POWERS_XORED	(256 + 0)
 #define OFFSETOF_H_POWERS	(256 + 128)
-#define NUM_H_POWERS		8
-#define OFFSETOFEND_H_POWERS    (OFFSETOF_H_POWERS + (NUM_H_POWERS * 16))
+#define OFFSETOFEND_H_POWERS	(256 + 256)
 #define OFFSETOF_AUTHTAG_LEN	(256 + 320)
 
 .text
 
-// Do one step of GHASH-multiplying the 128-bit lanes of \a by the 128-bit lanes
-// of \b and storing the reduced products in \dst.  Uses schoolbook
-// multiplication.
+// Do one step of setting each 128-bit lane of \dst to dot(lane of \a, lane of
+// \b), where dot(a, b) = a * b * x^-128 mod G(x) is POLYVAL multiplication (see
+// gf128hash-pclmul.S for how it is used to compute GHASH).  This uses
+// schoolbook multiplication and the 2-step reduction: fold LO into MI, then MI
+// into HI.  \dst may alias \a or \b.  \gfpoly must contain .Lgfpoly in each
+// lane, and \t0, \t1, and \t2 are temporary registers of the same size as \a
+// and \b; \gfpoly and \t0-\t2 must be distinct from each other and from the
+// other operands.  To complete all steps, this must be invoked with \i=0
+// through \i=9.  The division into steps allows users of this macro to
+// optionally interleave the computation with other instructions.  Users of this
+// macro must preserve the parameter registers across steps.
 .macro	_ghash_mul_step	i, a, b, dst, gfpoly, t0, t1, t2
 .if \i == 0
 	vpclmulqdq	$0x00, \a, \b, \t0	  // LO = a_L * b_L
-	vpclmulqdq	$0x01, \a, \b, \t1	  // MI_0 = a_L * b_H
+	vpclmulqdq	$0x01, \a, \b, \t1	  // MI_a = a_L * b_H
 .elseif \i == 1
-	vpclmulqdq	$0x10, \a, \b, \t2	  // MI_1 = a_H * b_L
+	vpclmulqdq	$0x10, \a, \b, \t2	  // MI_b = a_H * b_L
 .elseif \i == 2
-	vpxor		\t2, \t1, \t1		  // MI = MI_0 + MI_1
+	vpxor		\t2, \t1, \t1		  // MI = MI_a + MI_b
 .elseif \i == 3
 	vpclmulqdq	$0x01, \t0, \gfpoly, \t2  // LO_L*(x^63 + x^62 + x^57)
 .elseif \i == 4
-	vpshufd		$0x4e, \t0, \t0		  // Swap halves of LO
+	vpshufd		$0x4e, \t0, \t0		  // LO_H + LO_L * x^64
 .elseif \i == 5
-	vpxor		\t0, \t1, \t1		  // Fold LO into MI (part 1)
-	vpxor		\t2, \t1, \t1		  // Fold LO into MI (part 2)
+	vpxor		\t0, \t1, \t1		  // Fold LO into MI (1)
+	vpxor		\t2, \t1, \t1		  // Fold LO into MI (2)
 .elseif \i == 6
 	vpclmulqdq	$0x11, \a, \b, \dst	  // HI = a_H * b_H
 .elseif \i == 7
 	vpclmulqdq	$0x01, \t1, \gfpoly, \t0  // MI_L*(x^63 + x^62 + x^57)
 .elseif \i == 8
-	vpshufd		$0x4e, \t1, \t1		  // Swap halves of MI
+	vpshufd		$0x4e, \t1, \t1		  // MI_H + MI_L * x^64
 .elseif \i == 9
-	vpxor		\t1, \dst, \dst		  // Fold MI into HI (part 1)
-	vpxor		\t0, \dst, \dst		  // Fold MI into HI (part 2)
+	vpxor		\t1, \dst, \dst		  // Fold MI into HI (1)
+	vpxor		\t0, \dst, \dst		  // Fold MI into HI (2)
 .endif
 .endm
 
-// GHASH-multiply the 128-bit lanes of \a by the 128-bit lanes of \b and add the
-// *unreduced* products to \lo, \mi, and \hi.
+// Carryless-multiply the 128-bit lanes of \a by the 128-bit lanes of \b and add
+// the *unreduced* products to \lo, \mi, and \hi.  Clobbers \t0.  All operands
+// must be distinct registers.
 .macro	_ghash_mul_noreduce	a, b, lo, mi, hi, t0
 	vpclmulqdq	$0x00, \a, \b, \t0	// a_L * b_L
 	vpxor		\t0, \lo, \lo
@@ -175,7 +184,9 @@
 .endm
 
 // Reduce the unreduced products from \lo, \mi, and \hi and store the 128-bit
-// reduced products in \hi.  See _ghash_mul_step for explanation of reduction.
+// reduced products in \hi.  \gfpoly must contain .Lgfpoly in each lane.
+// Clobbers \lo, \mi, and \t0.  All operands must be distinct registers.  See
+// gf128hash-pclmul.S for the explanation of the reduction.
 .macro	_ghash_reduce	lo, mi, hi, gfpoly, t0
 	vpclmulqdq	$0x01, \lo, \gfpoly, \t0
 	vpshufd		$0x4e, \lo, \lo
@@ -187,17 +198,19 @@
 	vpxor		\t0, \hi, \hi
 .endm
 
-// Do one step of the GHASH update of four vectors of data blocks.
+// Do one step of the GHASH update of four vectors (8 blocks) of data, using
+// aggregated Karatsuba multiplication and 2-step reduction (see
+// gf128hash-vpclmul-avx2.S and gf128hash-pclmul.S for details):
 //   \i: the step to do, 0 through 9
 //   \ghashdata_ptr: pointer to the data blocks (ciphertext)
 //   KEY: pointer to struct aes_gcm_key
-//   BSWAP_MASK: mask for reflecting the bytes of blocks
-//   H_POW[2-1]_XORED: cached values from KEY->ghash.k.h_powers_xored
+//   BSWAP_MASK: mask for reversing the bytes of blocks
+//   H_POW{43,21}_XORED: cached values from KEY->ghash.k.h_powers_xored
 //   TMP[0-2]: temporary registers.  TMP[1-2] must be preserved across steps.
 //   LO, MI: working state for this macro that must be preserved across steps
 //   GHASH_ACC: the GHASH accumulator (input/output)
 .macro	_ghash_step_4x	i, ghashdata_ptr
-	.set		HI, GHASH_ACC # alias
+	.set		HI, GHASH_ACC // alias
 	.set		HI_XMM, GHASH_ACC_XMM
 .if \i == 0
 	// First vector
@@ -209,7 +222,7 @@
 	vpclmulqdq	$0x11, TMP2, TMP1, HI
 	vpunpckhqdq	TMP1, TMP1, TMP0
 	vpxor		TMP1, TMP0, TMP0
-	vpclmulqdq	$0x00, H_POW2_XORED, TMP0, MI
+	vpclmulqdq	$0x00, H_POW43_XORED, TMP0, MI
 .elseif \i == 1
 .elseif \i == 2
 	// Second vector
@@ -222,7 +235,7 @@
 	vpxor		TMP0, HI, HI
 	vpunpckhqdq	TMP1, TMP1, TMP0
 	vpxor		TMP1, TMP0, TMP0
-	vpclmulqdq	$0x10, H_POW2_XORED, TMP0, TMP0
+	vpclmulqdq	$0x10, H_POW43_XORED, TMP0, TMP0
 	vpxor		TMP0, MI, MI
 .elseif \i == 3
 	// Third vector
@@ -237,7 +250,7 @@
 .elseif \i == 5
 	vpunpckhqdq	TMP1, TMP1, TMP0
 	vpxor		TMP1, TMP0, TMP0
-	vpclmulqdq	$0x00, H_POW1_XORED, TMP0, TMP0
+	vpclmulqdq	$0x00, H_POW21_XORED, TMP0, TMP0
 	vpxor		TMP0, MI, MI
 
 	// Fourth vector
@@ -251,21 +264,21 @@
 	vpxor		TMP0, HI, HI
 	vpunpckhqdq	TMP1, TMP1, TMP0
 	vpxor		TMP1, TMP0, TMP0
-	vpclmulqdq	$0x10, H_POW1_XORED, TMP0, TMP0
+	vpclmulqdq	$0x10, H_POW21_XORED, TMP0, TMP0
 	vpxor		TMP0, MI, MI
 .elseif \i == 7
-	// Finalize 'mi' following Karatsuba multiplication.
+	// Finalize MI following Karatsuba multiplication.
 	vpxor		LO, MI, MI
 	vpxor		HI, MI, MI
 
-	// Fold lo into mi.
+	// Fold LO into MI.
 	vbroadcasti128	.Lgfpoly(%rip), TMP2
 	vpclmulqdq	$0x01, LO, TMP2, TMP0
 	vpshufd		$0x4e, LO, LO
 	vpxor		LO, MI, MI
 	vpxor		TMP0, MI, MI
 .elseif \i == 8
-	// Fold mi into hi.
+	// Fold MI into HI.
 	vpclmulqdq	$0x01, MI, TMP2, TMP0
 	vpshufd		$0x4e, MI, MI
 	vpxor		MI, HI, HI
@@ -276,8 +289,7 @@
 .endif
 .endm
 
-// Update GHASH with four vectors of data blocks.  See _ghash_step_4x for full
-// explanation.
+// Update GHASH with four vectors of data blocks.  See _ghash_step_4x.
 .macro	_ghash_4x	ghashdata_ptr
 .irp i, 0,1,2,3,4,5,6,7,8,9
 	_ghash_step_4x	\i, \ghashdata_ptr
@@ -398,9 +410,10 @@
 .endm
 
 // Finalize the keystream blocks in the given AESDATA vectors by doing the last
-// AES round, then XOR those keystream blocks with the corresponding data.
-// Reduce latency by doing the XOR before the vaesenclast, utilizing the
-// property vaesenclast(key, a) ^ b == vaesenclast(key ^ b, a).  Clobbers TMP0.
+// AES round, XOR those keystream blocks with the corresponding data from SRC,
+// and write the result to DST.  Reduce latency by doing the XOR before the
+// vaesenclast, utilizing the property vaesenclast(key, a) ^ b ==
+// vaesenclast(key ^ b, a).  Clobbers TMP0.
 .macro	_aesenclast_and_xor	vecs:vararg
 .irp i, \vecs
 	vpxor		\i*32(SRC), RNDKEYLAST, TMP0
@@ -411,27 +424,25 @@
 .endr
 .endm
 
-// void aes_gcm_{enc,dec}_update_vaes_avx2(u8 *dst, const u8 *src,
-//					   size_t datalen,
+// void aes_gcm_{enc,dec}_update_vaes_avx2(u8 *dst, const u8 *src, size_t len,
 //					   struct polyval_elem *ghash_acc,
 //					   const __be32 ctr32[4],
 //					   const struct aes_gcm_key *key);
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
 
@@ -446,6 +457,8 @@
 	.set	BE_CTR_PTR32,	%r8d
 	.set	KEY,		%r9
 
+	// Additional local variables
+
 	// %rax is used as a temporary register.  BE_CTR_PTR is also available
 	// as a temporary register after the counter is loaded.
 
@@ -456,7 +469,7 @@
 	// Pointer to the last AES round key for the chosen AES variant
 	.set	RNDKEYLAST_PTR,	%r11
 
-	// BSWAP_MASK is the shuffle mask for byte-reflecting 128-bit values
+	// BSWAP_MASK is the shuffle mask for byte-reversing 128-bit values
 	// using vpshufb, copied to all 128-bit lanes.
 	.set	BSWAP_MASK,	%ymm0
 	.set	BSWAP_MASK_XMM,	%xmm0
@@ -481,11 +494,21 @@
 	.set	MI,		%ymm6
 	.set	MI_XMM,		%xmm6
 
-	// H_POW[2-1]_XORED contain cached values from KEY->ghash.k.h_powers_xored.
-	// The descending numbering reflects the order of the key powers.
-	.set	H_POW2_XORED,	%ymm7
-	.set	H_POW2_XORED_XMM, %xmm7
-	.set	H_POW1_XORED,	%ymm8
+	// H_POW43_XORED and H_POW21_XORED contain cached values from
+	// KEY->ghash.k.h_powers_xored:
+	//
+	//	H_POW43_XORED = [(H^8)_x, (H^6)_x | (H^7)_x, (H^5)_x]
+	//	H_POW21_XORED = [(H^4)_x, (H^2)_x | (H^3)_x, (H^1)_x]
+	//
+	// where (H^k)_x = (H^k)_L + (H^k)_H, qwords are written low-to-high,
+	// and '|' separates lanes 0 and 1.  The names follow
+	// gf128hash-vpclmul-avx2.S, where H_POW4 = [H^8, H^7], H_POW3 =
+	// [H^6, H^5], H_POW2 = [H^4, H^3], and H_POW1 = [H^2, H^1] are the key
+	// power vectors.  The low qwords of each lane go with H_POW4 or H_POW2,
+	// and the high qwords with H_POW3 or H_POW1.
+	.set	H_POW43_XORED,	%ymm7
+	.set	H_POW43_XORED_XMM, %xmm7
+	.set	H_POW21_XORED,	%ymm8
 
 	// RNDKEY0 caches the zero-th round key, and RNDKEYLAST the last one.
 	.set	RNDKEY0,	%ymm9
@@ -533,8 +556,8 @@
 	add		$-128, DATALEN	// 128 is 4 bytes, -128 is 1 byte
 	jl		.Lcrypt_loop_4x_done\@
 
-	vmovdqu		OFFSETOF_H_POWERS_XORED(KEY), H_POW2_XORED
-	vmovdqu		OFFSETOF_H_POWERS_XORED+32(KEY), H_POW1_XORED
+	vmovdqu		OFFSETOF_H_POWERS_XORED+0*32(KEY), H_POW43_XORED
+	vmovdqu		OFFSETOF_H_POWERS_XORED+1*32(KEY), H_POW21_XORED
 
 	// Main loop: en/decrypt and hash 4 vectors (128 bytes) at a time.
 
@@ -547,7 +570,7 @@
 	jl		.Lghash_last_ciphertext_4x\@
 .endif
 
-.align 16
+.p2align 4
 .Lcrypt_loop_4x\@:
 
 	// Start the AES encryption of the counter blocks.
@@ -570,7 +593,7 @@
 	// Finish the AES encryption of the counter blocks in AESDATA[0-3],
 	// interleaved with the GHASH update of the ciphertext blocks.
 .irp i, 9,8,7,6,5,4,3,2,1
-	_ghash_step_4x  (9 - \i), GHASHDATA_PTR
+	_ghash_step_4x	(9 - \i), GHASHDATA_PTR
 	vbroadcasti128	-\i*16(RNDKEYLAST_PTR), TMP0
 	_vaesenc	TMP0, 0,1,2,3
 .endr
@@ -607,7 +630,7 @@
 	// Instead, multiply each remaining block by its own key power, and only
 	// do a GHASH reduction at the very end.
 
-	// Make POWERS_PTR point to the key powers [H^N, H^(N-1), ...] where N
+	// Make POWERS_PTR point to the key powers [H^n, H^(n-1), ...] where n
 	// is the number of blocks that remain.
 	.set		POWERS_PTR, BE_CTR_PTR	// BE_CTR_PTR is free to be reused.
 	.set		POWERS_PTR32, BE_CTR_PTR32
@@ -617,8 +640,8 @@
 	lea		OFFSETOFEND_H_POWERS(KEY,%rax), POWERS_PTR
 
 	// Start collecting the unreduced GHASH intermediate value LO, MI, HI.
-	.set		HI, H_POW2_XORED	// H_POW2_XORED is free to be reused.
-	.set		HI_XMM, H_POW2_XORED_XMM
+	.set		HI, H_POW43_XORED	// H_POW43_XORED is free to be reused.
+	.set		HI_XMM, H_POW43_XORED_XMM
 	vpxor		LO_XMM, LO_XMM, LO_XMM
 	vpxor		MI_XMM, MI_XMM, MI_XMM
 	vpxor		HI_XMM, HI_XMM, HI_XMM
@@ -674,7 +697,7 @@
 	// Handle 17 <= DATALEN < 32.
 
 	// Load a vpshufb mask that will right-shift by '32 - DATALEN' bytes
-	// (shifting in zeroes), then reflect all 16 bytes.
+	// (shifting in zeroes), then reverse all 16 bytes.
 	lea		.Lrshift_and_bswap_table(%rip), %rax
 	vmovdqu		-16(%rax, DATALEN), TMP2_XMM
 
@@ -686,7 +709,7 @@
 	// Using overlapping loads and stores, XOR the source data with the
 	// keystream and write the destination data.  Then prepare the GHASH
 	// input data: the full ciphertext block and the zero-padded partial
-	// ciphertext block, both byte-reflected, in AESDATA0.
+	// ciphertext block, both byte-reversed, in AESDATA0.
 .if \enc
 	vpxor		-16(SRC, DATALEN), AESDATA1_XMM, AESDATA1_XMM
 	vpxor		(SRC), AESDATA0_XMM, AESDATA0_XMM
@@ -755,33 +778,32 @@
 // void aes_gcm_enc_final_vaes_avx2(const struct aes_gcm_key *key,
 //				    const u8 nonce[12],
 //				    const struct polyval_elem *ghash_acc,
-//				    u64 total_aadlen, u64 total_datalen,
-//				    u8 *authtag);
+//				    u64 ad_len, u64 data_len, u8 *authtag);
 // bool aes_gcm_dec_final_vaes_avx2(const struct aes_gcm_key *key,
 //				    const u8 nonce[12],
 //				    const struct polyval_elem *ghash_acc,
-//				    u64 total_aadlen, u64 total_datalen,
+//				    u64 ad_len, u64 data_len,
 //				    const u8 *authtag);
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
@@ -805,17 +827,18 @@
 	movl		OFFSETOF_AUTHTAG_LEN(KEY), TAGLEN
 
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
 	vmovdqu		OFFSETOFEND_H_POWERS-16(KEY), H_POW1
 
 	// Make %rax point to the last AES round key for the chosen AES variant.
@@ -848,7 +871,7 @@
 	_ghash_mul_step	9, H_POW1, GHASH_ACC, GHASH_ACC, GFPOLY, \
 			%xmm1, %xmm2, %xmm3
 
-	// Undo the byte reflection of the GHASH accumulator.
+	// Convert the GHASH accumulator from POLYVAL format to GHASH format.
 	vpshufb		BSWAP_MASK, GHASH_ACC, GHASH_ACC
 
 	// Do the last AES round and XOR the resulting keystream block with the
@@ -873,7 +896,7 @@
 	RET
 .Lstore_short_tag\@:
 	mov		TAGLEN, %ecx
-	_store_partial_block GHASH_ACC, TAG, %r8, %r8d
+	_store_partial_block	GHASH_ACC, TAG, %r8, %r8d
 .else
 	cmp		$16, TAGLEN
 	jne		.Lverify_short_tag\@
@@ -887,7 +910,7 @@
 .Lverify_short_tag\@:
 	vpxor		(%rax), GHASH_ACC, GHASH_ACC
 	mov		TAGLEN, %ecx
-	_load_partial_block TAG, %xmm1, %r8, %r8d
+	_load_partial_block	TAG, %xmm1, %r8, %r8d
 	vpxor		%xmm1, GHASH_ACC, GHASH_ACC
 	vaesenclast	GHASH_ACC, %xmm0, %xmm0
 	lea		.Lselect_high_bytes_table(%rip), %rax
@@ -897,7 +920,7 @@
 	vptest		%xmm1, %xmm0
 	sete		%al
 .endif
-	// No need for vzeroupper here, since only used xmm registers were used.
+	// No need for vzeroupper here, since only xmm registers were used.
 	RET
 .endm
 
diff --git a/lib/crypto/x86/aes.h b/lib/crypto/x86/aes.h
index 02fc39fe2822b..7fe9cb2b07e42 100644
--- a/lib/crypto/x86/aes.h
+++ b/lib/crypto/x86/aes.h
@@ -477,13 +477,11 @@ bool aes_gcm_dec_final_aesni_avx(const struct aes_gcm_key *key,
 void aes_gcm_enc_final_vaes_avx2(const struct aes_gcm_key *key,
 				 const u8 nonce[12],
 				 const struct polyval_elem *ghash_acc,
-				 u64 total_aadlen, u64 total_datalen,
-				 u8 *authtag);
+				 u64 ad_len, u64 data_len, u8 *authtag);
 bool aes_gcm_dec_final_vaes_avx2(const struct aes_gcm_key *key,
 				 const u8 nonce[12],
 				 const struct polyval_elem *ghash_acc,
-				 u64 total_aadlen, u64 total_datalen,
-				 const u8 *authtag);
+				 u64 ad_len, u64 data_len, const u8 *authtag);
 void aes_gcm_enc_final_vaes_avx512(const struct aes_gcm_key *key,
 				   const u8 nonce[12],
 				   const struct polyval_elem *ghash_acc,
-- 
2.56.1

