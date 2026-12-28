Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496548;
	b=0XTmGyxYN2ni7wUxdZuSKGJDYrBq6VX0Ils70pV86VqLAKL3MZu5TOuoB8JevXTHJNwP
	 lt1l5d9lgsLU5Fp2QeuJBbFJruSsgSDDd8HzNR6xwKA3XwCQegCMP9NzVXscs3H1l+SZ1
	 C3Rs6+bDqOhwLfT/uvikCrhT5M0nuhAoy3hguQj21XeSYxAmAQllsiVb+lnkZ6GskSIDp
	 gK5hAozsNZM/FP9P88ezYQg35gOcyTZ7c2dbUJdzMTfjJXVccrSfJ6BHEMcA1wcj8BEIa
	 fmjJ5AG/zfiuk45ZidwNv9aavxfHfYKHpyL8N7N8vHs7AaCt/RFsRbEBevrkvAPvznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Al9nFHcC0hyyeqd0y0fNCps3OitMV8bdgAdRfoOeA50=;
	b=bNLy/r//SQHh0G4T0ZvemB/nGDiN/kDdFONRgvEVV4QILtC3bS17aR3gC9Srjce/vrvD
	 Vt2KTQsBf6/6wQus9+n9K6JbXtT4skegUU+HtwGezxmnX0ciJYI9Roe6uCa7JaMHE/CPA
	 E2URkDTSMUtWQ7ZV0Ixck5W1u7Z0hvFzobx/XgK1N66h043cTxFufPWUNNomcvFl+7Tv0
	 XzgJkzeu+77oM/bMGlUA/fSSilPUutb7vJsmVogcmqyAJ9hyKMyGYMj1Ay7sHBlMU/a2e
	 jSR6O0C31gZcSy4Qjc5pJPx6DD6o1/2YuVmfJmhjDCKkE4WYf5+dvDSGAbU252fg++Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h34z+cw9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8699606A6A0;
	Mon, 28 Dec 2026 22:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h34z+cw9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CA321F000E4;
	Mon, 28 Dec 2026 22:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496547;
	bh=Al9nFHcC0hyyeqd0y0fNCps3OitMV8bdgAdRfoOeA50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h34z+cw9XErZg5tUD3Wn3AwXd4ZlAh/2dZNV4uNIw90vXi0mnHcwhsG1UM6NY6KGo
	 mR86btU7DSllVYuJ5kVqkdJfTSnUfysnhD0GeErkK5XBqzI/llFqy/beP7Rv06QbSg
	 UO2+pMomVpEwJLlH2ahVrDEsCE6aT//Iv/hDXEP3e5E0y7HQNoVXVfG7q2KzSN/CzK
	 diswOYpowIwlBlCxCmfMP5eFfceD79eNRlKXrHEvsy/IXobZOIBOFPVa0nkZSfcfqA
	 /OnMxFrER7WBOn3HTzZsylXroU7+BGXqYuQqSK/TuirEFPdD0uWLHnUBQwk2p6QIYF
	 boCNJOjmOw9/A==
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
Subject: [PATCH 28/40] lib/crypto: s390/aes-cbc: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:31 -0800
Message-ID: <20261228222145.1157409-29-ebiggers@kernel.org>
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

Replace the "cbc-aes-s390" crypto_skcipher algorithm with
implementations of the AES-CBC library hooks.  This simplifies the code
and results in both the AES-CBC library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where this optimization was disabled by default.

Re-enable cts-cbc-aes-lib on s390 now that the cts template is no longer
needed to utilize the s390 optimized AES-CBC code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/s390/crypto/aes_s390.c | 93 +------------------------------------
 crypto/aes.c                |  5 +-
 lib/crypto/s390/aes.h       | 78 +++++++++++++++++++++++++++++--
 3 files changed, 79 insertions(+), 97 deletions(-)

diff --git a/arch/s390/crypto/aes_s390.c b/arch/s390/crypto/aes_s390.c
index 319d913a8c486..fe0be2cc3da9e 100644
--- a/arch/s390/crypto/aes_s390.c
+++ b/arch/s390/crypto/aes_s390.c
@@ -35,8 +35,7 @@
 static u8 *ctrblk;
 static DEFINE_SEMAPHORE(ctrblk_sem, 1);
 
-static cpacf_mask_t km_functions, kmc_functions, kmctr_functions,
-		    kma_functions;
+static cpacf_mask_t km_functions, kmctr_functions, kma_functions;
 
 struct s390_aes_ctx {
 	u8 key[AES_MAX_KEY_SIZE];
@@ -122,87 +121,6 @@ static void fallback_exit_skcipher(struct crypto_skcipher *tfm)
 	crypto_free_skcipher(sctx->fallback.skcipher);
 }
 
-static int cbc_aes_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
-			   unsigned int key_len)
-{
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-	unsigned long fc;
-
-	/* Pick the correct function code based on the key length */
-	fc = (key_len == 16) ? CPACF_KMC_AES_128 :
-	     (key_len == 24) ? CPACF_KMC_AES_192 :
-	     (key_len == 32) ? CPACF_KMC_AES_256 : 0;
-
-	/* Check if the function code is available */
-	sctx->fc = (fc && cpacf_test_func(&kmc_functions, fc)) ? fc : 0;
-	if (!sctx->fc)
-		return setkey_fallback_skcipher(tfm, in_key, key_len);
-
-	sctx->key_len = key_len;
-	memcpy(sctx->key, in_key, key_len);
-	return 0;
-}
-
-static int cbc_aes_crypt(struct skcipher_request *req, unsigned long modifier)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct s390_aes_ctx *sctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes, n;
-	int ret;
-	struct {
-		u8 iv[AES_BLOCK_SIZE];
-		u8 key[AES_MAX_KEY_SIZE];
-	} param;
-
-	if (unlikely(!sctx->fc))
-		return fallback_skcipher_crypt(sctx, req, modifier);
-
-	ret = skcipher_walk_virt(&walk, req, false);
-	if (ret)
-		return ret;
-	memcpy(param.iv, walk.iv, AES_BLOCK_SIZE);
-	memcpy(param.key, sctx->key, sctx->key_len);
-	while (!ret && ((nbytes = walk.nbytes) != 0)) {
-		/* only use complete blocks */
-		n = nbytes & ~(AES_BLOCK_SIZE - 1);
-		cpacf_kmc(sctx->fc | modifier, &param,
-			  walk.dst.virt.addr, walk.src.virt.addr, n);
-		memcpy(walk.iv, param.iv, AES_BLOCK_SIZE);
-		ret = skcipher_walk_done(&walk, nbytes - n);
-	}
-	memzero_explicit(&param, sizeof(param));
-	return ret;
-}
-
-static int cbc_aes_encrypt(struct skcipher_request *req)
-{
-	return cbc_aes_crypt(req, 0);
-}
-
-static int cbc_aes_decrypt(struct skcipher_request *req)
-{
-	return cbc_aes_crypt(req, CPACF_DECRYPT);
-}
-
-static struct skcipher_alg cbc_aes_alg = {
-	.base.cra_name		=	"cbc(aes)",
-	.base.cra_driver_name	=	"cbc-aes-s390",
-	.base.cra_priority	=	402,	/* ecb-aes-s390 + 1 */
-	.base.cra_flags		=	CRYPTO_ALG_NEED_FALLBACK,
-	.base.cra_blocksize	=	AES_BLOCK_SIZE,
-	.base.cra_ctxsize	=	sizeof(struct s390_aes_ctx),
-	.base.cra_module	=	THIS_MODULE,
-	.init			=	fallback_init_skcipher,
-	.exit			=	fallback_exit_skcipher,
-	.min_keysize		=	AES_MIN_KEY_SIZE,
-	.max_keysize		=	AES_MAX_KEY_SIZE,
-	.ivsize			=	AES_BLOCK_SIZE,
-	.setkey			=	cbc_aes_set_key,
-	.encrypt		=	cbc_aes_encrypt,
-	.decrypt		=	cbc_aes_decrypt,
-};
-
 static int xts_fallback_setkey(struct crypto_skcipher *tfm, const u8 *key,
 			       unsigned int len)
 {
@@ -928,18 +846,9 @@ static int __init aes_s390_init(void)
 
 	/* Query available functions for KM, KMC, KMCTR and KMA */
 	cpacf_query(CPACF_KM, &km_functions);
-	cpacf_query(CPACF_KMC, &kmc_functions);
 	cpacf_query(CPACF_KMCTR, &kmctr_functions);
 	cpacf_query(CPACF_KMA, &kma_functions);
 
-	if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_128) ||
-	    cpacf_test_func(&kmc_functions, CPACF_KMC_AES_192) ||
-	    cpacf_test_func(&kmc_functions, CPACF_KMC_AES_256)) {
-		ret = aes_s390_register_skcipher(&cbc_aes_alg);
-		if (ret)
-			goto out_err;
-	}
-
 	if (cpacf_test_func(&km_functions, CPACF_KM_XTS_128_FULL) ||
 	    cpacf_test_func(&km_functions, CPACF_KM_XTS_256_FULL)) {
 		ret = aes_s390_register_skcipher(&fullxts_aes_alg);
diff --git a/crypto/aes.c b/crypto/aes.c
index d2cedf5a45331..82bfab788b229 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -654,6 +654,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
@@ -674,8 +675,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	 * as the arch-optimized AES code is migrated into the library.
 	 */
 #if IS_ENABLED(CONFIG_CRYPTO_CTS) && \
-	!(IS_ENABLED(CONFIG_PPC) || \
-	  IS_ENABLED(CONFIG_S390))
+	!IS_ENABLED(CONFIG_PPC)
 	{
 		.base.cra_name = "cts(cbc(aes))",
 		.base.cra_driver_name = "cts-cbc-aes-lib",
@@ -683,6 +683,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
 				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_S390) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
diff --git a/lib/crypto/s390/aes.h b/lib/crypto/s390/aes.h
index cb1cf9817add8..4ceed66c1af62 100644
--- a/lib/crypto/s390/aes.h
+++ b/lib/crypto/s390/aes.h
@@ -10,6 +10,9 @@
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_aes128);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_aes192);
 static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_aes256);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmc_aes128);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmc_aes192);
+static __ro_after_init DEFINE_STATIC_KEY_FALSE(have_cpacf_kmc_aes256);
 
 /*
  * When the CPU supports CPACF AES for the requested key length, we need only
@@ -102,18 +105,87 @@ static bool aes_ecb_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_ECB */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
+/* len is always a positive multiple of AES_BLOCK_SIZE here. */
+static bool aes_kmc_s390(u8 *dst, const u8 *src, size_t len,
+			 u8 iv[AES_BLOCK_SIZE], const struct aes_enckey *key,
+			 unsigned long modifier)
+{
+	struct {
+		u8 iv[AES_BLOCK_SIZE];
+		u8 key[AES_MAX_KEY_SIZE];
+	} param __aligned(8);
+	unsigned long fc;
+
+	if (key->len == AES_KEYSIZE_128) {
+		if (!static_branch_likely(&have_cpacf_kmc_aes128))
+			return false;
+		fc = CPACF_KMC_AES_128;
+	} else if (key->len == AES_KEYSIZE_192) {
+		if (!static_branch_likely(&have_cpacf_kmc_aes192))
+			return false;
+		fc = CPACF_KMC_AES_192;
+	} else {
+		if (!static_branch_likely(&have_cpacf_kmc_aes256))
+			return false;
+		fc = CPACF_KMC_AES_256;
+	}
+
+	memcpy(param.iv, iv, AES_BLOCK_SIZE);
+	memcpy(param.key, key->k.raw_key, key->len);
+	cpacf_kmc(fc | modifier, &param, dst, src, len);
+	memcpy(iv, param.iv, AES_BLOCK_SIZE);
+	memzero_explicit(&param, sizeof(param));
+	return true;
+}
+
+#define aes_cbc_encrypt_arch aes_cbc_encrypt_arch
+static bool aes_cbc_encrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_enckey *key)
+{
+	return aes_kmc_s390(dst, src, len, iv, key, 0);
+}
+
+#define aes_cbc_decrypt_arch aes_cbc_decrypt_arch
+static bool aes_cbc_decrypt_arch(u8 *dst, const u8 *src, size_t len,
+				 u8 iv[AES_BLOCK_SIZE],
+				 const struct aes_key *key)
+{
+	return aes_kmc_s390(dst, src, len, iv, (const struct aes_enckey *)key,
+			    CPACF_DECRYPT);
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CBC */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
 	if (cpu_have_feature(S390_CPU_FEATURE_MSA)) {
 		cpacf_mask_t km_functions;
+		cpacf_mask_t kmc_functions;
 
 		cpacf_query(CPACF_KM, &km_functions);
-		if (cpacf_test_func(&km_functions, CPACF_KM_AES_128))
+		cpacf_query(CPACF_KMC, &kmc_functions);
+
+		/*
+		 * Only enable mode-specific CPACF static keys when
+		 * CPACF_KM_AES_* is also supported for that key size, since
+		 * aes_preparekey_arch() stores the raw key only in that case.
+		 */
+		if (cpacf_test_func(&km_functions, CPACF_KM_AES_128)) {
 			static_branch_enable(&have_cpacf_aes128);
-		if (cpacf_test_func(&km_functions, CPACF_KM_AES_192))
+			if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_128))
+				static_branch_enable(&have_cpacf_kmc_aes128);
+		}
+		if (cpacf_test_func(&km_functions, CPACF_KM_AES_192)) {
 			static_branch_enable(&have_cpacf_aes192);
-		if (cpacf_test_func(&km_functions, CPACF_KM_AES_256))
+			if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_192))
+				static_branch_enable(&have_cpacf_kmc_aes192);
+		}
+		if (cpacf_test_func(&km_functions, CPACF_KM_AES_256)) {
 			static_branch_enable(&have_cpacf_aes256);
+			if (cpacf_test_func(&kmc_functions, CPACF_KMC_AES_256))
+				static_branch_enable(&have_cpacf_kmc_aes256);
+		}
 	}
 }
-- 
2.98.0

