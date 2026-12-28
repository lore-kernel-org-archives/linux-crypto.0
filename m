Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496552;
	b=0YxuhhXoOIq+ajO25rcnJD9blBqeZiakmtq36o02pugD1dpsZWBQ1Ce9UHE1OsVI/n5X
	 OyfMQuBv7kFpHAKK+NnMEz0Z4OdGkdbRRoFZlBMRrgMnWYLMj4O+5YgHWaiuenITM5G8o
	 2rMIGfFhWNgGZ3VyZu7zeCdKB/Yted2poyAV+2JQwH+2Kf1UsTqAim+BdGnaxEUg/If5D
	 k1y0hJ5PvgFn8qZwy1rLMZ0ZlWusjrw8oHDuqLjkcuPSzWnsH+4g5Zkc/1KuHGNR78ztv
	 7AImD2bGN3za87hH60se7XbV1Z9Sru+y5iv6hWHKObEYRuciBRJ/idU9QWBScRT2x4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=K0CLrcuqhpUTjFgslKBLM/2EgvzZhSYEsPv+rIzFdWc=;
	b=rPYOMz3+yFcH3HoPxSipSYSttHQ5P+BXUz4KQ/TgXeP971otqhCZjVcgRufCwG85HVDg
	 pYU359en/b3kr4sOfCsKoPGx8uQtn0lqBgqaxAwPe5Pr8C6reTHsHjJuRpY3wCOlTr3kA
	 j7na8BAeAp+AkazCLNzP8wJAPPiAq57Uk8Z04YaLyUgKOD6etF2EApDs2qYwmi2HwYKjy
	 bFlZIKoFtRja7SElM+TvV0MopAxA/qJsSTP9HXzBIuH0Mq3Ef8n7Q0DglcAAublFF0eNI
	 JJI8UbWbS6iOTzO6ovvJugXQCNjSfZ5DI330lUglFRU9f/rkTogmaxpv51eRKE+npDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g54Lx2My;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92708606A687;
	Mon, 28 Dec 2026 22:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g54Lx2My
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15A9C1F000D9;
	Mon, 28 Dec 2026 22:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496552;
	bh=K0CLrcuqhpUTjFgslKBLM/2EgvzZhSYEsPv+rIzFdWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g54Lx2Myz2/1QFC+95XRkm1J+a2eXOTSlHGvEJz2XKRsC2VPgTPfVEISNkAhz3gC9
	 iq0Og9fOAhDjyDKwAuEDrFhNBS8BQDTKTbtZZAOlMlRECPYSVcfxKH51tL5LBaSEIM
	 YtyOn0zwK1qJu+U5BRcumrmBUOPKH2x3qYQJR0bCY5mhQUO/la/PWAQqBXxK+rJNgy
	 T0qaIxwqKQEFatPLoL/yLIA6vtw+W1xI2S24dIsAR2FRfDtvA9oVPdGPkcB+qm3DW7
	 bmaXnnNg+5TMypC3wfiN3cxah5OCFDQUr6bVM6NTxWqnQyBBZYXGb/xGj4Z6UHAprm
	 D7iDC6ny2wGRw==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	=?UTF-8?q?Breno=20Leit=C3=A3o?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 37/40] lib/crypto: powerpc/gf128hash: Precompute Power10 GHASH key table
Date: Mon, 28 Dec 2026 14:21:40 -0800
Message-ID: <20261228222145.1157409-38-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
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

In preparation for migrating the stitched Power10 ppc64le AES-GCM code
into libaes, expand struct ghash_key::htable on ppc64le from 4 entries
to 13 and precompute H^2 through H^4 on Power10 and newer CPUs.

Because struct aes_gcm_key embeds struct ghash_key and prepares it via
ghash_preparekey(), storing the full 13-entry table in struct ghash_key
lets the Power10 AES-GCM code reuse it directly instead of recomputing
it on every request.

Populate the reduction constant and H^1 directly in C from key->h on
both little-endian and big-endian systems, and compute H^2 through H^4
with polyval_mul_generic().  This avoids VSX sections during key
preparation and allows removing gcm_init_p8() from ghashp8-ppc.pl.

Also extract vsx_begin() and vsx_end() helpers to remove duplication.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 include/crypto/gf128hash.h        | 11 +++-
 lib/crypto/powerpc/gf128hash.h    | 96 +++++++++++++++++++------------
 lib/crypto/powerpc/ghashp8-ppc.pl | 48 ----------------
 3 files changed, 69 insertions(+), 86 deletions(-)

diff --git a/include/crypto/gf128hash.h b/include/crypto/gf128hash.h
index 0af8fb57deb09..38a69519615cc 100644
--- a/include/crypto/gf128hash.h
+++ b/include/crypto/gf128hash.h
@@ -89,8 +89,15 @@ struct ghash_key {
 	struct polyval_elem h_powers[4];
 #else
 #if defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && defined(CONFIG_PPC64)
-	/** @htable: GHASH key format used by the POWER8 assembly code */
-	u64 htable[4][2];
+	/**
+	 * @htable: GHASH key table for the POWER8/Power10 assembly code.  Entry
+	 * 0 holds the reduction constant {0, 0xc200000000000000}.  Each
+	 * subsequent group of 3 entries stores a key power in POLYVAL format as
+	 * {0, lo}, {lo, hi}, and {hi, 0} in CPU-endian order, for vpmsumd.
+	 * Entries 1..3 hold H^1.  On little-endian kernels, entries 4..12 hold
+	 * H^2 through H^4 on Power10 and newer CPUs, or zeroes on older CPUs.
+	 */
+	u64 htable[IS_ENABLED(CONFIG_CPU_LITTLE_ENDIAN) ? 13 : 4][2];
 #elif defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && \
 	(defined(CONFIG_RISCV) || defined(CONFIG_S390))
 	/** @h_raw: The hash key H, in GHASH format */
diff --git a/lib/crypto/powerpc/gf128hash.h b/lib/crypto/powerpc/gf128hash.h
index 629cd325d0c78..22f5c86a6de3d 100644
--- a/lib/crypto/powerpc/gf128hash.h
+++ b/lib/crypto/powerpc/gf128hash.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * GHASH routines supporting VMX instructions on the Power 8
+ * GHASH routines supporting VMX instructions on POWER8 and later
  *
  * Copyright (C) 2015, 2019 International Business Machines Inc.
  * Copyright (C) 2014 - 2018 Linaro Ltd.
@@ -16,9 +16,36 @@
 
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_vec_crypto);
 
-void gcm_init_p8(u64 htable[4][2], const u8 h[16]);
-void gcm_gmult_p8(u8 Xi[16], const u64 htable[4][2]);
-void gcm_ghash_p8(u8 Xi[16], const u64 htable[4][2], const u8 *in, size_t len);
+void gcm_gmult_p8(u8 Xi[16], const u64 htable[][2]);
+void gcm_ghash_p8(u8 Xi[16], const u64 htable[][2], const u8 *in, size_t len);
+
+static void vsx_begin(void)
+{
+	preempt_disable();
+	pagefault_disable();
+	enable_kernel_vsx();
+}
+
+static void vsx_end(void)
+{
+	disable_kernel_vsx();
+	pagefault_enable();
+	preempt_enable();
+}
+
+static void ghash_htable_set_entry(u64 htable[][2], size_t i,
+				   const struct polyval_elem *h_pow)
+{
+	u64 lo = le64_to_cpu(h_pow->lo);
+	u64 hi = le64_to_cpu(h_pow->hi);
+
+	htable[3 * i + 1][0] = 0;
+	htable[3 * i + 1][1] = lo;
+	htable[3 * i + 2][0] = lo;
+	htable[3 * i + 2][1] = hi;
+	htable[3 * i + 3][0] = hi;
+	htable[3 * i + 3][1] = 0;
+}
 
 #define ghash_preparekey_arch ghash_preparekey_arch
 static void ghash_preparekey_arch(struct ghash_key *key,
@@ -26,28 +53,33 @@ static void ghash_preparekey_arch(struct ghash_key *key,
 {
 	ghash_key_to_polyval(raw_key, &key->h);
 
-	if (static_branch_likely(&have_vec_crypto) && likely(may_use_simd())) {
-		preempt_disable();
-		pagefault_disable();
-		enable_kernel_vsx();
-		gcm_init_p8(key->htable, raw_key);
-		disable_kernel_vsx();
-		pagefault_enable();
-		preempt_enable();
+	/*
+	 * Populate the reduction constant and H^1 in the format expected by the
+	 * POWER8/Power10 GHASH assembly on both LE and BE systems.
+	 */
+	key->htable[0][0] = 0;
+	key->htable[0][1] = 0xc200000000000000ULL;
+	ghash_htable_set_entry(key->htable, 0, &key->h);
+
+#ifdef CONFIG_CPU_LITTLE_ENDIAN
+	/*
+	 * On Power10 and newer CPUs, also precompute H^2 through H^4 for the
+	 * stitched AES-GCM implementation.  Check CPU_FTR_ARCH_31 directly so
+	 * that the format doesn't depend on whether the initcall has run yet.
+	 */
+	if (cpu_has_feature(CPU_FTR_ARCH_31)) {
+		struct polyval_elem h_pow = key->h;
+
+		for (size_t i = 1; i < 4; i++) {
+			polyval_mul_generic(&h_pow, &key->h);
+			ghash_htable_set_entry(key->htable, i, &h_pow);
+		}
+		memzero_explicit(&h_pow, sizeof(h_pow));
 	} else {
-		/* This reproduces gcm_init_p8() on both LE and BE systems. */
-		key->htable[0][0] = 0;
-		key->htable[0][1] = 0xc200000000000000;
-
-		key->htable[1][0] = 0;
-		key->htable[1][1] = le64_to_cpu(key->h.lo);
-
-		key->htable[2][0] = le64_to_cpu(key->h.lo);
-		key->htable[2][1] = le64_to_cpu(key->h.hi);
-
-		key->htable[3][0] = le64_to_cpu(key->h.hi);
-		key->htable[3][1] = 0;
+		memset(&key->htable[4], 0,
+		       sizeof(key->htable) - 4 * sizeof(key->htable[0]));
 	}
+#endif
 }
 
 #define ghash_mul_arch ghash_mul_arch
@@ -59,13 +91,9 @@ static void ghash_mul_arch(struct polyval_elem *acc,
 
 		polyval_acc_to_ghash(acc, ghash_acc);
 
-		preempt_disable();
-		pagefault_disable();
-		enable_kernel_vsx();
+		vsx_begin();
 		gcm_gmult_p8(ghash_acc, key->htable);
-		disable_kernel_vsx();
-		pagefault_enable();
-		preempt_enable();
+		vsx_end();
 
 		ghash_acc_to_polyval(ghash_acc, acc);
 		memzero_explicit(ghash_acc, sizeof(ghash_acc));
@@ -84,14 +112,10 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 
 		polyval_acc_to_ghash(acc, ghash_acc);
 
-		preempt_disable();
-		pagefault_disable();
-		enable_kernel_vsx();
+		vsx_begin();
 		gcm_ghash_p8(ghash_acc, key->htable, data,
 			     nblocks * GHASH_BLOCK_SIZE);
-		disable_kernel_vsx();
-		pagefault_enable();
-		preempt_enable();
+		vsx_end();
 
 		ghash_acc_to_polyval(ghash_acc, acc);
 		memzero_explicit(ghash_acc, sizeof(ghash_acc));
diff --git a/lib/crypto/powerpc/ghashp8-ppc.pl b/lib/crypto/powerpc/ghashp8-ppc.pl
index 7c38eedc02ccb..de187b1ab25df 100644
--- a/lib/crypto/powerpc/ghashp8-ppc.pl
+++ b/lib/crypto/powerpc/ghashp8-ppc.pl
@@ -63,54 +63,6 @@ $code=<<___;
 
 .text
 
-.globl	.gcm_init_p8
-	lis		r0,0xfff0
-	li		r8,0x10
-	mfspr		$vrsave,256
-	li		r9,0x20
-	mtspr		256,r0
-	li		r10,0x30
-	lvx_u		$H,0,r4			# load H
-	le?xor		r7,r7,r7
-	le?addi		r7,r7,0x8		# need a vperm start with 08
-	le?lvsr		5,0,r7
-	le?vspltisb	6,0x0f
-	le?vxor		5,5,6			# set a b-endian mask
-	le?vperm	$H,$H,$H,5
-
-	vspltisb	$xC2,-16		# 0xf0
-	vspltisb	$t0,1			# one
-	vaddubm		$xC2,$xC2,$xC2		# 0xe0
-	vxor		$zero,$zero,$zero
-	vor		$xC2,$xC2,$t0		# 0xe1
-	vsldoi		$xC2,$xC2,$zero,15	# 0xe1...
-	vsldoi		$t1,$zero,$t0,1		# ...1
-	vaddubm		$xC2,$xC2,$xC2		# 0xc2...
-	vspltisb	$t2,7
-	vor		$xC2,$xC2,$t1		# 0xc2....01
-	vspltb		$t1,$H,0		# most significant byte
-	vsl		$H,$H,$t0		# H<<=1
-	vsrab		$t1,$t1,$t2		# broadcast carry bit
-	vand		$t1,$t1,$xC2
-	vxor		$H,$H,$t1		# twisted H
-
-	vsldoi		$H,$H,$H,8		# twist even more ...
-	vsldoi		$xC2,$zero,$xC2,8	# 0xc2.0
-	vsldoi		$Hl,$zero,$H,8		# ... and split
-	vsldoi		$Hh,$H,$zero,8
-
-	stvx_u		$xC2,0,r3		# save pre-computed table
-	stvx_u		$Hl,r8,r3
-	stvx_u		$H, r9,r3
-	stvx_u		$Hh,r10,r3
-
-	mtspr		256,$vrsave
-	blr
-	.long		0
-	.byte		0,12,0x14,0,0,0,2,0
-	.long		0
-.size	.gcm_init_p8,.-.gcm_init_p8
-
 .globl	.gcm_gmult_p8
 	lis		r0,0xfff8
 	li		r8,0x10
-- 
2.98.0

