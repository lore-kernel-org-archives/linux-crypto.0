Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496534;
	b=fIK20m8/IL/NkguKtlrhKnv7j5oSgxoKsWlQCC/gCj/yU4a/Y6Cw1acupqzCmuLEh5O6
	 5U2ArpNPinL/QpYf9j4Zptgxl68idJ/+1aLzcMo1/Cj4gkmXpmQ//BNuWWqAJBD8v79Nf
	 gzTjIrujIIx2ZcVbOtiaDpYiP0hyZPyMQF+4GO917tsNIKpau+X1mNbXE3PWubZ+rSt03
	 YXfOSMGFyvq5coe8kOtydQk2OosHPNz+ibQ5qGfAx5I+YjZ5Fbv60JNAIq+07umCTf5jP
	 c2HXUPKIwqDUF6+kAa252jr8kQk9qu/0hN5GMuivGZ6HyfULBLWSeZQeFF2udazCxQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SaCskmUeuM+3PPMx+qGMVG5dMWe1OFwsyOQ6wv/hWFk=;
	b=YO5Ltqh+dEpLToyjRo7qcDyA6pQnHzYroTLWWVpR08q5+z5sr46kkWImIIkLsQZqGGE4
	 Rc7MgmAIg3s5JsDSunN/jF3tB++YAsE15O1aPLe4N9NEyjg0mDS43WbJ660nJMSLQo8zZ
	 /oDY20JV2vb4cWQxUdI0MLdpLc/6ijIOx4Rpll1z2nZ4RoaFVcTORZdEZA8xzTVwJijvA
	 +T5vhvqwCQ8y/tOptXgt18DdiHYYxDxDvoiQ9XmHyA4+Aitjuph4V13HlFzOaKp7PIinH
	 27GxneccUOzB1dZnVCkSzYLX8tKN5kgttEid2VvXS/s3DEgwJqFRWXeyMXxYAayd5/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NpfsYmR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9C2606A683;
	Mon, 28 Dec 2026 22:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NpfsYmR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639C71F000DB;
	Mon, 28 Dec 2026 22:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496533;
	bh=SaCskmUeuM+3PPMx+qGMVG5dMWe1OFwsyOQ6wv/hWFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NpfsYmR/umaTYRiPaNjxtmJb3wry5aZ5qaHLVZh7S4REu+kcDOmWM+0LA+WPckE8c
	 eRTKeAluqmqzykP/6KAjqRn8jV+c1ZH5ZR29fAUxdFojs5Z7iJdy/1qHJKxDEZFXNe
	 44/xzXYGN9dZcdk8+OT9chRie9ercW0+YWGVbrU+5B2f1Y4DNXhouE8EPDHRJwvd/+
	 6bnZpLTKyissLK3Ur0AFQxBBc3D9Kp5bJK4BqcReeDV5Urm1fYXsjwmO4RsADfg6Sy
	 5v3DILuUXq4yGmvtq0OgPQEaNNACKzsrzSwHcADPr8Davi/bjRee6XO7as1ACuTkxZ
	 D9VGvbIlm1s5g==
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
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 01/40] crypto: aes - Prioritize library modes over template instances
Date: Mon, 28 Dec 2026 14:21:04 -0800
Message-ID: <20261228222145.1157409-2-ebiggers@kernel.org>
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

The "*-aes-lib" crypto_skcipher and crypto_aead algorithms directly
implement various AES modes without using the corresponding template.
Currently, several of these algorithms have the same priority as the
underlying algorithms (or in some cases, even lower).  This specifically
affects: "cts", "xts", "gcm", "rfc4106", and "ccm".

This makes them tie (or lose to) the template instances if those get
instantiated too.  That's undesirable since it can make the less
efficient template instances be used instead of the proper direct
implementation of the modes.

Of course, normally the existence of the direct implementations blocks
the templates from being instantiated.  However, it's still possible for
it to happen, e.g. via a user requesting "xts(ecb-aes-lib)".

Fix this by bumping up the priorities of the direct algorithm
implementations to be above that of the underlying algorithms.

Fixes: 20df21a482aa ("crypto: aes - Add CBC and CBC-CTS support using library")
Fixes: 94efa0c9fb36 ("crypto: aes - Add XTS support using library")
Fixes: 8ca62072faa1 ("crypto: aes - Add GCM support using library")
Fixes: f70ad727d1d6 ("crypto: aes - Add CCM support using library")
Cc: stable@vger.kernel.org
Acked-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/aes.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/crypto/aes.c b/crypto/aes.c
index 2d884ff8c6945..71f4bf9f31c79 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -672,9 +672,10 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "cts(cbc(aes))",
 		.base.cra_driver_name = "cts-cbc-aes-lib",
+		/* 10 above cts(cbc-aes-lib) */
 		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_key),
 		.base.cra_module = THIS_MODULE,
@@ -726,9 +727,10 @@ static struct skcipher_alg skcipher_algs[] = {
 	{
 		.base.cra_name = "xts(aes)",
 		.base.cra_driver_name = "xts-aes-lib",
+		/* 10 above xts(ecb-aes-lib) */
 		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
 				      IS_ENABLED(CONFIG_SPARC) ||
-				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
+				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
 		.base.cra_ctxsize = sizeof(struct aes_xts_key),
 		.base.cra_module = THIS_MODULE,
@@ -1209,7 +1211,10 @@ static struct aead_alg aead_algs[] = {
 	{
 		.base.cra_name = "gcm(aes)",
 		.base.cra_driver_name = "gcm-aes-lib",
-		.base.cra_priority = IS_ENABLED(CONFIG_X86) ? 500 : 110,
+		/* 10 above gcm_base(ctr-aes-lib,ghash-lib) */
+		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_SPARC) ||
+				      IS_ENABLED(CONFIG_X86)) ? 510 : 120,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_gcm_key),
 		.base.cra_module = THIS_MODULE,
@@ -1224,7 +1229,10 @@ static struct aead_alg aead_algs[] = {
 	{
 		.base.cra_name = "rfc4106(gcm(aes))",
 		.base.cra_driver_name = "rfc4106-gcm-aes-lib",
-		.base.cra_priority = IS_ENABLED(CONFIG_X86) ? 500 : 110,
+		/* 10 above rfc4106(gcm-aes-lib) */
+		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_SPARC) ||
+				      IS_ENABLED(CONFIG_X86)) ? 520 : 130,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_rfc4106_key),
 		.base.cra_module = THIS_MODULE,
@@ -1251,7 +1259,13 @@ static struct aead_alg aead_algs[] = {
 	{
 		.base.cra_name = "ccm(aes)",
 		.base.cra_driver_name = "ccm-aes-lib",
-		.base.cra_priority = 110,
+		/*
+		 * 10 above ccm_base(ctr-aes-lib,cbcmac-aes-lib), which averages
+		 * ctr-aes-lib (500 or 110) and cbcmac-aes-lib (300).
+		 */
+		.base.cra_priority = (IS_ENABLED(CONFIG_RISCV) ||
+				      IS_ENABLED(CONFIG_SPARC) ||
+				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,
 		.base.cra_blocksize = 1,
 		.base.cra_ctxsize = sizeof(struct aes_ccm_key),
 		.base.cra_module = THIS_MODULE,
-- 
2.98.0

