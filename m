Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496545;
	b=P/eVVRUA9LWph9AOPcqporuUTgo1xE5cJQZF91pwT7Z6l8UqrX2o8F0niX/gORSURl+l
	 +ocT/HhP//zJbp2u8TbcuZIbf04QfErml3tmALJ8gTqzKS+vC6v9WcGRNieO1FSDsdwA1
	 aviTM/X8AsnrP1FzQAvveE2yB0jTEZrgD7Bcmsb6ElgFf3yBr2kgan3rrSFrhi3IIqUzS
	 HoW3bHt9Kztapszf+3EnJ7MOJfN4wGCipOzgyxw3DMQbzh+P96LGUQ77yllW3Aj5p6m+G
	 A307tRRd4hrqKkRctUUWGBD7eA3QwnZbZ/YdMtn2mbS9qFQVS/mQY1f7GRaCwi0io0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496545;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D0Up8V2aEFQvF445bD+o3RA4nGBCs0G2OWAI0I0NJaQ=;
	b=Jq8YowxVahfxYrrqTiOVFqYr42k4pLW7FCsJ7MBF55IzJDi0/ElsAK1oAkTIefYA/Fth
	 SJ7RJEBueAqY6rO420JqFdjzYrLPkLcOr8Be8bHDN2tZWy3VIWPyUPPcLM8HQ95GZbcFy
	 /6JPl22wy6aVPBK/quozu1C1r6aP+dYPrELPmuP8odI69T2Irlj4N6yeaITV0cwHs2lPq
	 XXKhzCHTDHQVDb1rNrGeg5ZwrcRl7l12/6PANQjf27WZnjga5z2vw5JyGjOr4kcJI9opw
	 3W9pbE9tNDGitd9seWo3Wj4s6UzJfmcQb0aDkLTdVigeu/jURaH5VJuZfV+4oZqMnLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUMbJ8kS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591CB606A684;
	Mon, 28 Dec 2026 22:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUMbJ8kS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D154B1F000D9;
	Mon, 28 Dec 2026 22:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496545;
	bh=D0Up8V2aEFQvF445bD+o3RA4nGBCs0G2OWAI0I0NJaQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hUMbJ8kSJXYN2zzaJQyUq90keNmWzW0iIOU+HMa5wprEYJ5ad30N+atktIf1Qbddp
	 InIFNmem6PuGoCU++J49Bn2XoF4Ww9N7Xit6Xk/rupV2QUaAYaUgCd5X7qT0QVGsBY
	 WFzaZAILxPkCfFYqA5PZEV3Mj1LP2eAtsNLZbdBaS4TnyRb1OP4t+sE8WN0bnBXjFq
	 WAPpDOp2l/D95rM8gn7xnGmRN6Ry3kGkx49+sxtwaWE9Ly53MwJzs3JuM2/dsSgzRc
	 S91fbNGfirueR4rwao4fKEWuwaGv8g99JE+N3ZvEkaLecSVLS098ijE76RuTZZ/1A4
	 ypjsSYnxFWpMA==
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
Subject: [PATCH 23/40] lib/crypto: arm/aes-ctr: Migrate optimized code into library
Date: Mon, 28 Dec 2026 14:21:26 -0800
Message-ID: <20261228222145.1157409-24-ebiggers@kernel.org>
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

Replace the "ctr-aes-ce" and "ctr-aes-neonbs" crypto_skcipher algorithms
with an implementation of the AES-CTR library hook.  This simplifies the
code and results in both the AES-CTR library and crypto_skcipher being
optimized rather than just crypto_skcipher.  It also fixes the
longstanding issue where these optimizations were disabled by default.

Process inputs in 4 KiB chunks to limit preemption-disabled latency.
(Previously it relied on skcipher_walk's undocumented behavior of
handing back at most PAGE_SIZE per step.)  As with ECB and CBC,
bit-sliced NEON CTR uses on-demand per-CPU key conversion.  Also update
aesbs_ctr_encrypt() to write back the incremented counter after partial
final blocks, matching the library's counter convention.

Re-enable ccm-aes-lib on ARM now that the ccm template is no longer
needed to utilize the ARM optimized AES-CTR code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm/crypto/aes-ce-glue.c     |  61 -----------------
 arch/arm/crypto/aes-neonbs-glue.c |  52 --------------
 crypto/aes.c                      |   9 +--
 include/crypto/aes.h              |   4 --
 lib/crypto/arm/aes-ce-core.S      |   2 +
 lib/crypto/arm/aes-neonbs-core.S  |   4 ++
 lib/crypto/arm/aes.h              | 108 +++++++++++++++++++++++++++++-
 7 files changed, 116 insertions(+), 124 deletions(-)

diff --git a/arch/arm/crypto/aes-ce-glue.c b/arch/arm/crypto/aes-ce-glue.c
index 9f774a20c1180..9b2c71e84ad71 100644
--- a/arch/arm/crypto/aes-ce-glue.c
+++ b/arch/arm/crypto/aes-ce-glue.c
@@ -105,14 +105,6 @@ static int ce_aes_expandkey(struct crypto_aes_ctx *ctx, const u8 *in_key,
 	return 0;
 }
 
-static int ce_aes_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
-			 unsigned int key_len)
-{
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-
-	return ce_aes_expandkey(ctx, in_key, key_len);
-}
-
 struct crypto_aes_xts_ctx {
 	struct crypto_aes_ctx key1;
 	struct crypto_aes_ctx __aligned(8) key2;
@@ -135,44 +127,6 @@ static int xts_set_key(struct crypto_skcipher *tfm, const u8 *in_key,
 	return ret;
 }
 
-static int ctr_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct crypto_aes_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	int err, blocks;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while ((blocks = (walk.nbytes / AES_BLOCK_SIZE))) {
-		kernel_neon_begin();
-		ce_aes_ctr_encrypt(walk.dst.virt.addr, walk.src.virt.addr,
-				   ctx->key_enc, num_rounds(ctx), blocks,
-				   walk.iv);
-		kernel_neon_end();
-		err = skcipher_walk_done(&walk, walk.nbytes % AES_BLOCK_SIZE);
-	}
-	if (walk.nbytes) {
-		u8 __aligned(8) tail[AES_BLOCK_SIZE];
-		const u8 *tsrc = walk.src.virt.addr;
-		unsigned int nbytes = walk.nbytes;
-		u8 *tdst = walk.dst.virt.addr;
-
-		/*
-		 * Tell aes_ctr_encrypt() to process a tail block.
-		 */
-		blocks = -1;
-
-		kernel_neon_begin();
-		ce_aes_ctr_encrypt(tail, NULL, ctx->key_enc, num_rounds(ctx),
-				   blocks, walk.iv);
-		kernel_neon_end();
-		crypto_xor_cpy(tdst, tsrc, tail, nbytes);
-		err = skcipher_walk_done(&walk, 0);
-	}
-	return err;
-}
-
 static int xts_encrypt(struct skcipher_request *req)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -318,21 +272,6 @@ static int xts_decrypt(struct skcipher_request *req)
 }
 
 static struct skcipher_alg aes_algs[] = { {
-	.base.cra_name		= "ctr(aes)",
-	.base.cra_driver_name	= "ctr-aes-ce",
-	.base.cra_priority	= 300,
-	.base.cra_blocksize	= 1,
-	.base.cra_ctxsize	= sizeof(struct crypto_aes_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= AES_MIN_KEY_SIZE,
-	.max_keysize		= AES_MAX_KEY_SIZE,
-	.ivsize			= AES_BLOCK_SIZE,
-	.chunksize		= AES_BLOCK_SIZE,
-	.setkey			= ce_aes_setkey,
-	.encrypt		= ctr_encrypt,
-	.decrypt		= ctr_encrypt,
-}, {
 	.base.cra_name		= "xts(aes)",
 	.base.cra_driver_name	= "xts-aes-ce",
 	.base.cra_priority	= 300,
diff --git a/arch/arm/crypto/aes-neonbs-glue.c b/arch/arm/crypto/aes-neonbs-glue.c
index 40e14d9081286..a1244eabc93de 100644
--- a/arch/arm/crypto/aes-neonbs-glue.c
+++ b/arch/arm/crypto/aes-neonbs-glue.c
@@ -18,7 +18,6 @@ MODULE_DESCRIPTION("Bit sliced AES using NEON instructions");
 MODULE_LICENSE("GPL v2");
 MODULE_IMPORT_NS("CRYPTO_INTERNAL");
 
-MODULE_ALIAS_CRYPTO("ctr(aes)");
 MODULE_ALIAS_CRYPTO("xts(aes)");
 
 struct aesbs_ctx {
@@ -52,41 +51,6 @@ static int aesbs_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 	return 0;
 }
 
-static int ctr_encrypt(struct skcipher_request *req)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct aesbs_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	u8 buf[AES_BLOCK_SIZE];
-	int err;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while (walk.nbytes > 0) {
-		const u8 *src = walk.src.virt.addr;
-		u8 *dst = walk.dst.virt.addr;
-		unsigned int bytes = walk.nbytes;
-
-		if (unlikely(bytes < AES_BLOCK_SIZE))
-			src = dst = memcpy(buf + sizeof(buf) - bytes,
-					   src, bytes);
-		else if (walk.nbytes < walk.total)
-			bytes &= ~(8 * AES_BLOCK_SIZE - 1);
-
-		kernel_neon_begin();
-		aesbs_ctr_encrypt(dst, src, ctx->rk, ctx->rounds, bytes, walk.iv);
-		kernel_neon_end();
-
-		if (unlikely(bytes < AES_BLOCK_SIZE))
-			memcpy(walk.dst.virt.addr,
-			       buf + sizeof(buf) - bytes, bytes);
-
-		err = skcipher_walk_done(&walk, walk.nbytes - bytes);
-	}
-
-	return err;
-}
-
 static int aesbs_xts_setkey(struct crypto_skcipher *tfm, const u8 *in_key,
 			    unsigned int key_len)
 {
@@ -192,22 +156,6 @@ static int xts_decrypt(struct skcipher_request *req)
 }
 
 static struct skcipher_alg aes_algs[] = { {
-	.base.cra_name		= "ctr(aes)",
-	.base.cra_driver_name	= "ctr-aes-neonbs",
-	.base.cra_priority	= 250,
-	.base.cra_blocksize	= 1,
-	.base.cra_ctxsize	= sizeof(struct aesbs_ctx),
-	.base.cra_module	= THIS_MODULE,
-
-	.min_keysize		= AES_MIN_KEY_SIZE,
-	.max_keysize		= AES_MAX_KEY_SIZE,
-	.chunksize		= AES_BLOCK_SIZE,
-	.walksize		= 8 * AES_BLOCK_SIZE,
-	.ivsize			= AES_BLOCK_SIZE,
-	.setkey			= aesbs_setkey,
-	.encrypt		= ctr_encrypt,
-	.decrypt		= ctr_encrypt,
-}, {
 	.base.cra_name		= "xts(aes)",
 	.base.cra_driver_name	= "xts-aes-neonbs",
 	.base.cra_priority	= 250,
diff --git a/crypto/aes.c b/crypto/aes.c
index 7c918447df015..deb97d4c166e4 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -699,7 +699,8 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "ctr(aes)",
 		.base.cra_driver_name = "ctr-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
+				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
@@ -1264,8 +1265,7 @@ static struct aead_alg aead_algs[] = {
 	 * the arch-optimized AES code is migrated into the library.
 	 */
 #if IS_ENABLED(CONFIG_CRYPTO_CCM) && \
-	!(IS_ENABLED(CONFIG_ARM) || \
-	  IS_ENABLED(CONFIG_PPC) || \
+	!(IS_ENABLED(CONFIG_PPC) || \
 	  IS_ENABLED(CONFIG_S390))
 	{
 		.base.cra_name = "ccm(aes)",
@@ -1274,7 +1274,8 @@ static struct aead_alg aead_algs[] = {
 		 * 10 above ccm_base(ctr-aes-lib,cbcmac-aes-lib), which averages
 		 * ctr-aes-lib (500 or 110) and cbcmac-aes-lib (300).
 		 */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
+		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
+				      IS_ENABLED(CONFIG_ARM64) ||
 				      IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
 				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,
diff --git a/include/crypto/aes.h b/include/crypto/aes.h
index 642026661e081..7182946aafc00 100644
--- a/include/crypto/aes.h
+++ b/include/crypto/aes.h
@@ -198,8 +198,6 @@ static inline void aes_zeroize_ctx(struct crypto_aes_ctx *ctx)
 #if defined(CONFIG_ARM) && defined(CONFIG_KERNEL_MODE_NEON)
 asmlinkage u32 ce_aes_sub(u32 input);
 asmlinkage void ce_aes_invert(void *dst, const void *src);
-asmlinkage void ce_aes_ctr_encrypt(u8 out[], u8 const in[], u32 const rk[],
-				   int rounds, int blocks, u8 ctr[]);
 asmlinkage void ce_aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[],
 				   int rounds, int bytes, u8 iv[],
 				   u32 const rk2[], int first);
@@ -207,8 +205,6 @@ asmlinkage void ce_aes_xts_decrypt(u8 out[], u8 const in[], u32 const rk1[],
 				   int rounds, int bytes, u8 iv[],
 				   u32 const rk2[], int first);
 asmlinkage void aesbs_convert_key(u8 out[], u32 const rk[], int rounds);
-asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
-				  int rounds, int bytes, u8 ctr[]);
 asmlinkage void aesbs_xts_encrypt(u8 out[], u8 const in[], u8 const rk[],
 				  int rounds, int blocks, u8 iv[], int);
 asmlinkage void aesbs_xts_decrypt(u8 out[], u8 const in[], u8 const rk[],
diff --git a/lib/crypto/arm/aes-ce-core.S b/lib/crypto/arm/aes-ce-core.S
index 74d3d4248e0f8..06dcfa4f40b0b 100644
--- a/lib/crypto/arm/aes-ce-core.S
+++ b/lib/crypto/arm/aes-ce-core.S
@@ -398,6 +398,7 @@ ENDPROC(ce_aes_cbc_cts_decrypt)
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
 	/*
 	 * aes_ctr_encrypt(u8 out[], u8 const in[], u32 const rk[], int rounds,
 	 *		   int blocks, u8 ctr[])
@@ -492,6 +493,7 @@ ENTRY(ce_aes_ctr_encrypt)
 	.endr
 	b		.Lctrcarrydone
 ENDPROC(ce_aes_ctr_encrypt)
+#endif /* CONFIG_CRYPTO_LIB_AES_CTR */
 
 	/*
 	 * aes_xts_encrypt(u8 out[], u8 const in[], u32 const rk1[], int rounds,
diff --git a/lib/crypto/arm/aes-neonbs-core.S b/lib/crypto/arm/aes-neonbs-core.S
index 1c52e4b7b11a8..d3d7bc102897a 100644
--- a/lib/crypto/arm/aes-neonbs-core.S
+++ b/lib/crypto/arm/aes-neonbs-core.S
@@ -761,6 +761,7 @@ ENTRY(aesbs_cbc_decrypt)
 ENDPROC(aesbs_cbc_decrypt)
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
 	.macro		next_ctr, q
 	vmov		\q\()h, r9, r10
 	adds		r10, r10, #1
@@ -886,6 +887,8 @@ ENTRY(aesbs_ctr_encrypt)
 	vld1.8		{q8}, [r0]		// reload
 	vbif		q5, q8, q9
 	vst1.8		{q5}, [r0]
+	next_ctr	q0
+	vst1.8		{q0}, [r6]
 	pop		{r4-r10, pc}
 ENDPROC(aesbs_ctr_encrypt)
 
@@ -897,6 +900,7 @@ ENDPROC(aesbs_ctr_encrypt)
 	.byte		0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f
 	.byte		0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
 	.byte		0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff
+#endif /* CONFIG_CRYPTO_LIB_AES_CTR */
 
 	.macro		next_tweak, out, in, const, tmp
 	vshr.s64	\tmp, \in, #63
diff --git a/lib/crypto/arm/aes.h b/lib/crypto/arm/aes.h
index 93aa4b0e201b4..1831b3a2c3b39 100644
--- a/lib/crypto/arm/aes.h
+++ b/lib/crypto/arm/aes.h
@@ -19,13 +19,11 @@ asmlinkage void __aes_arm_decrypt(const u32 inv_rk[], int rounds,
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM_CE)
 EXPORT_SYMBOL_NS_GPL(ce_aes_sub, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_invert, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(ce_aes_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(ce_aes_xts_decrypt, "CRYPTO_INTERNAL");
 #endif
 #if IS_MODULE(CONFIG_CRYPTO_AES_ARM_BS)
 EXPORT_SYMBOL_NS_GPL(aesbs_convert_key, "CRYPTO_INTERNAL");
-EXPORT_SYMBOL_NS_GPL(aesbs_ctr_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_encrypt, "CRYPTO_INTERNAL");
 EXPORT_SYMBOL_NS_GPL(aesbs_xts_decrypt, "CRYPTO_INTERNAL");
 #endif
@@ -222,7 +220,8 @@ static void aes_decrypt_arch(const struct aes_key *key,
 
 #ifdef CONFIG_KERNEL_MODE_NEON
 #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ECB) || \
-	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC)
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CBC) || \
+	IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
 /*
  * The NEON bit-sliced format for AES keys is quite large, at 1.7 KiB per key.
  * To avoid bloating the library's AES key structure on all ARM CPUs (even ones
@@ -497,6 +496,109 @@ static bool aes_cbc_cts_decrypt_arch(u8 *dst, const u8 *src, size_t len,
 }
 #endif /* CONFIG_CRYPTO_LIB_AES_CBC */
 
+#if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_CTR)
+asmlinkage void ce_aes_ctr_encrypt(u8 out[], const u8 in[], const u32 rk[],
+				   int rounds, int blocks, u8 ctr[]);
+asmlinkage void aesbs_ctr_encrypt(u8 out[], const u8 in[], const u8 rk[],
+				  int rounds, int bytes, u8 ctr[]);
+
+static void aes_ctr_arm_ce(u8 *dst, const u8 *src, size_t len,
+			   u8 ctr[AES_BLOCK_SIZE], const struct aes_enckey *key)
+{
+	while (len > SZ_4K) {
+		scoped_ksimd()
+			ce_aes_ctr_encrypt(dst, src, key->k.rndkeys,
+					   key->nrounds, SZ_4K / AES_BLOCK_SIZE,
+					   ctr);
+		dst += SZ_4K;
+		src += SZ_4K;
+		len -= SZ_4K;
+	}
+	scoped_ksimd() {
+		if (len >= AES_BLOCK_SIZE) {
+			ce_aes_ctr_encrypt(dst, src, key->k.rndkeys,
+					   key->nrounds, len / AES_BLOCK_SIZE,
+					   ctr);
+			dst += round_down(len, AES_BLOCK_SIZE);
+			src += round_down(len, AES_BLOCK_SIZE);
+			len %= AES_BLOCK_SIZE;
+		}
+		if (len) {
+			/*
+			 * ce_aes_ctr_encrypt() stores the tail keystream block
+			 * with a :64 NEON alignment specifier.
+			 */
+			u8 keystream[AES_BLOCK_SIZE] __aligned(8);
+
+			/*
+			 * blocks < 0 tells ce_aes_ctr_encrypt() to output one
+			 * keystream block.
+			 */
+			ce_aes_ctr_encrypt(keystream, NULL, key->k.rndkeys,
+					   key->nrounds, -1, ctr);
+			crypto_xor_cpy(dst, src, keystream, len);
+			memzero_explicit(keystream, sizeof(keystream));
+		}
+	}
+}
+
+static void aes_ctr_arm_neonbs(u8 *dst, const u8 *src, size_t len,
+			       u8 ctr[AES_BLOCK_SIZE],
+			       const struct aes_enckey *key)
+{
+	do {
+		size_t bytes = min(len, SZ_4K);
+		u8 buf[AES_BLOCK_SIZE];
+		const u8 *s = src;
+		u8 *d = dst;
+
+		if (unlikely(bytes < AES_BLOCK_SIZE)) {
+			/*
+			 * Assembly expects short inputs at the end of a
+			 * 16-byte buffer.
+			 */
+			memset(buf, 0, sizeof(buf) - bytes);
+			s = d = memcpy(buf + AES_BLOCK_SIZE - bytes, src,
+				       bytes);
+		}
+
+		scoped_ksimd() {
+			u8 *bs_key = aesbs_prepare_key(key);
+
+			aesbs_ctr_encrypt(d, s, bs_key, key->nrounds, bytes,
+					  ctr);
+			aesbs_release_key(bs_key);
+		}
+
+		if (unlikely(bytes < AES_BLOCK_SIZE)) {
+			memcpy(dst, d, bytes);
+			memzero_explicit(buf, sizeof(buf));
+		}
+
+		dst += bytes;
+		src += bytes;
+		len -= bytes;
+	} while (len);
+}
+
+#define aes_ctr_arch aes_ctr_arch
+static bool aes_ctr_arch(u8 *dst, const u8 *src, size_t len,
+			 u8 ctr[AES_BLOCK_SIZE], const struct aes_enckey *key)
+{
+	if (unlikely(len == 0))
+		return true;
+
+	if (!aes_neon_usable())
+		return false;
+
+	if (static_branch_likely(&have_aes))
+		aes_ctr_arm_ce(dst, src, len, ctr, key);
+	else
+		aes_ctr_arm_neonbs(dst, src, len, ctr, key);
+	return true;
+}
+#endif /* CONFIG_CRYPTO_LIB_AES_CTR */
+
 #define aes_mod_init_arch aes_mod_init_arch
 static void aes_mod_init_arch(void)
 {
-- 
2.98.0

