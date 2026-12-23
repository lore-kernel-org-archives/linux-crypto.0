Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004901;
	b=Rq9nmYElkRgd1TVq+5yRqQsUNMKIca23gOXblUVUH+T+fsmFqeaqqODIejPvYm6smWku
	 Re2uMAvwo/YU1O2KQu5RFGuH9IYAYgh74sOC7UDhSlDzv05JJ13435V6pr/ZXSxPs15LD
	 264UCGt/APxZT9P3Fo3HqhpGNlCRWouQSCCcUAXZLoIA3yi6+lmSFA+N6rE7GfTRS/JwW
	 d+ow/MPK+jG+b6baBoS8KjbbnPfjyuBKFInTG94jlcz1tmergSmc4qlY9ftWmLTeThmli
	 vXv/Jeqbg4luKdC7k1Jpa1GYk/cCrViwCHjuGQIt8g6+x7zBRXpHEejJdY8VKJqvR0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LxFjouVKbi7fDNMYSrOCIjRWmazKjSQI61veqLY1ss0=;
	b=j+tyh/VUuBF3jEoZcpedbMSa+2dfLzN99DFJXKEjM6P7Ji5DQ5WqYHmD7tPwJBvyU9hw
	 5yPyq965R6UB/IFXPc2/93ZqzGdxzJlD6LookzRIEX2XeAJy9tuMx2fcjIghZtG2FcZZ1
	 VeAcquwpakr4xIeh5n7R0SUQAuDGwXDWquJ3VhjWzMqjaPj8tI6izxb6sWjP6vZMutFBn
	 mLm6tAuckGDRZCVpzmBsyp/tPAVXYFaYMaR0xp1uRFZJaxLQwdeUyElaZSrAeyn0Ij/tz
	 4o5M6pnm6azo6sjjltkz0v1BdY/rrcOvxSHoNEwlCYOzVuG85dRh1HDCJUQY4AkA2pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKnx4rl4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD65606A681;
	Wed, 23 Dec 2026 05:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKnx4rl4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12C9D1F000DB;
	Wed, 23 Dec 2026 05:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004901;
	bh=LxFjouVKbi7fDNMYSrOCIjRWmazKjSQI61veqLY1ss0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nKnx4rl4llGrMn4bN+a/pk7Npv/yPbAzSvCJBFCMKYDLNDi5S2VG93Zx0ou852pP3
	 uxTBzdp+DLI+BAvpxbnarK55mPzCPtgnX9o/JnRpEe0ShwaiC1n0LHcv2+IDEZGNe4
	 BDA4WiRubz4CxqjRuqLH0VZcXdQs9gpqOhu9QMK7YCFVPVvmowuTG9UPSCekqkWEtA
	 jHI4cDfUoYaEYhyd/3j3J9NZyEf2unxAyWVOrQNQ4JhkgoeACn12n3p7jFVP6ioVuG
	 LFXZNmMDvieSkN1jzrgMxCUVVaY5G8k8qxmwJRhtVOwzQGxv1dPtd7xEALICOUfO0p
	 k6+0JLRDJOhMQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] crypto: aes - Prioritize library modes over template instances
Date: Tue, 22 Dec 2026 21:47:11 -0800
Message-ID: <20261223054711.170101-4-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223054711.170101-1-ebiggers@kernel.org>
References: <20261223054711.170101-1-ebiggers@kernel.org>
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
2.56.1

