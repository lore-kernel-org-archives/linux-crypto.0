Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496554;
	b=jqzhU3mbtzKNXZ78aNmeuLBM8lJktG7wu+h0yBL9QFZ3SmFTe8XI+7GrVJNbAA5ChQ2B
	 Iu+nLEnDnZ5WQvx4sfIKVWugqSjrRPIY9NaViFbfIglIGK7QTk5hMOsWApyedVXvvE70W
	 stZ1eLQxK6xR8YjJoreuDuK0UdBSTm2INy9BNd56nENxdqF8PkD18MbmMpUiv08I0SiGv
	 /2e9zY9xE2cY/hfGDk4tpYk0+wizdK6PJ8984ZE6NP1a0s8q85iZREZtS3pUjQb5jsTYx
	 fJy6Fp2mrol/+yzdrzINEFF8fIFVT1EAcE0f3FM/kShh8zhbkHyiPaxOaUos0u4pW3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1kaPhml4xyD/Y+bhOuVrSceA7s439kCdKYM7nTNXmzg=;
	b=h1Z+7mhTPmBuK0ny5s6kzkqsPO67Q3xS61K9UOOGlMhKvXBukBPU1mkmXpfHQGcKbUcw
	 d+mPcOvP0I120dA0CfmyrEl0163aYidWFNg//384I8F1HYTcNlTeZg2pHvuzzvfyJuRRY
	 dmRBNZOxngdbKAFajI1qjNvcJ6obPAEAt2zbgs4uU2sNx1T/b2YWPvHEs5o9M6E6pHelu
	 PHSdx4DnXtUSDyitq8RUovLK24w528/sPXdmCBdnySnmFePsdiLFNe//mBXtTiklyezte
	 aQJ8X02bNjs01mtjd8KJ2l4OgfnvAnBRULzDq+MVRcb9ENDma8IKttlTJAaQJxoYSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ78tLCM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76165606A686;
	Mon, 28 Dec 2026 22:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZ78tLCM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26F71F000DA;
	Mon, 28 Dec 2026 22:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496554;
	bh=1kaPhml4xyD/Y+bhOuVrSceA7s439kCdKYM7nTNXmzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZ78tLCMfFO+uQCOQRLSo5YoAHvj5g+vRM1ZEWJzaLZhZKaAQp7VSntw9C9CHTIpq
	 EmfMLmrBJYauQ6pYUC2G8hCpmvc2QqzlL5dTJBPWnfT62ArifEWiGBfsPLaU1tnYxZ
	 SRzEJvkcMP7HlL/G2/ZlhfwDBUQhhzUfO8VycDQuA4Fy8Zygnzqvz/z0kfivKeVr3E
	 MInFkJMyDJAvji10idWJE6atszlQOve12fM0Ost3rkuAl7Np5lOg64dpCeA1kDHuAE
	 ER9LwgCfwL4r6U8N/GGSWegz8gW7X4i55eLu0jBlgSaM5g+yw2IlOfb6KCT5rUpfJ4
	 wWC9ZzvO/NTwg==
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
Subject: [PATCH 40/40] crypto: aes - Drop obsolete per-architecture priority adjustments
Date: Mon, 28 Dec 2026 14:21:43 -0800
Message-ID: <20261228222145.1157409-41-ebiggers@kernel.org>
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

Now that all architecture-optimized implementations of AES modes have
been migrated into lib/crypto/, there's no longer any need for *-aes-lib
algorithms to artificially lower their cra_priority on certain
architectures to prevent masking the algorithms in arch/*/crypto/.

Therefore, drop the IS_ENABLED() conditions and just use fixed
priorities like what the hash algorithms do.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/aes.c | 69 ++++++++--------------------------------------------
 1 file changed, 10 insertions(+), 59 deletions(-)

diff --git a/crypto/aes.c b/crypto/aes.c
index 5d45de5fa3389..5f61abe7bd2c1 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -631,13 +631,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "ecb(aes)",
 		.base.cra_driver_name = "ecb-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -652,13 +646,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "cbc(aes)",
 		.base.cra_driver_name = "cbc-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -675,13 +663,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_name = "cts(cbc(aes))",
 		.base.cra_driver_name = "cts-cbc-aes-lib",
 		/* 10 above cts(cbc-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
+		.base.cra_priority = 510,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -697,13 +679,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "ctr(aes)",
 		.base.cra_driver_name = "ctr-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_enckey),
 		.base.cra_module = THIS_MODULE,
@@ -720,8 +696,7 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "xctr(aes)",
 		.base.cra_driver_name = "xctr-aes-lib",
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+		.base.cra_priority = 500,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_enckey),
 		.base.cra_module = THIS_MODULE,
@@ -739,13 +714,7 @@ static struct skcipher_alg skcipher_algs[] = {
 		.base.cra_name = "xts(aes)",
 		.base.cra_driver_name = "xts-aes-lib",
 		/* 10 above xts(ecb-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
+		.base.cra_priority = 510,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_xts_key),
 		.base.cra_module = THIS_MODULE,
@@ -1216,13 +1185,7 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_name = "gcm(aes)",
 		.base.cra_driver_name = "gcm-aes-lib",
 		/* 10 above gcm_base(ctr-aes-lib,ghash-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
+		.base.cra_priority = 510,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_gcm_key),
 		.base.cra_module = THIS_MODULE,
@@ -1238,13 +1201,7 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_name = "rfc4106(gcm(aes))",
 		.base.cra_driver_name = "rfc4106-gcm-aes-lib",
 		/* 10 above rfc4106(gcm-aes-lib) */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 520 : 130,
+		.base.cra_priority = 520,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_rfc4106_key),
 		.base.cra_module = THIS_MODULE,
@@ -1263,15 +1220,9 @@ static struct aead_alg aead_algs[] = {
 		.base.cra_driver_name = "ccm-aes-lib",
 		/*
 		 * 10 above ccm_base(ctr-aes-lib,cbcmac-aes-lib), which averages
-		 * ctr-aes-lib (500 or 110) and cbcmac-aes-lib (300).
+		 * ctr-aes-lib (500) and cbcmac-aes-lib (300).
 		 */
-		.base.cra_priority = (IS_ENABLED(CONFIG_ARM) ||
-				      IS_ENABLED(CONFIG_ARM64) ||
-				      IS_ENABLED(CONFIG_PPC) ||
-				      IS_ENABLED(CONFIG_RISCV) ||
-				      IS_ENABLED(CONFIG_S390) ||
-				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,
+		.base.cra_priority = 410,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_ccm_key),
 		.base.cra_module = THIS_MODULE,
-- 
2.98.0

