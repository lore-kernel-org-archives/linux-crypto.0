Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067072;
	b=g/U3R2wW6Y4Ng4n6QdLW31i2YJgPOmOPfPVaEhaeFrd0oKLzfcY/3yXU4eB96XwTDLph
	 nxhHJRUXH9DUxhLdUjTTlmikVqPBNzFoCo9mUoh0I4RGGdCLNiq5m6q9VxlzRM2LJia7w
	 q31WlDHk+x8frl/wYw3x0x39iyJN5MFW676fMTA0d2sHaRsRdrXD8Lgta3MaBhBljgr+0
	 toB0l79pQOhLfpX/+FLXaN0KFvYaAm8L8txupWlxtnl9+hHQhvMdwArrPyxrxuiSSIB31
	 IZfuNtHc64z3w0mkFfFMwf6savoR7I5L6qQVq54Yy96LE6UDnnQy522p014UlmyTKWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=M02L+Cg77ne4C20y9W2fiSHYpebJOp8ok6K07SXE5uM=;
	b=U9yxe0AFGCDWeWupx2GXX489moqGj3jNEj4jubIDFt7WUZ9rBGBEWcKwATgbLjVAKr36
	 wr+ogpV1AItl/6DHpJA4dqfe5jde28o3uDsWd7/gn6ytIFY6ae63s356tUoCk48gIczcM
	 Eggn0JNT9cV3hlUEcItqhDsmEjxRp0Wk39bxpK8m/3Qm5WPDSVOHpiTrc08iY1NjCyxH7
	 NAiH61aLEQTtmjI1AcfNbJbog6OLa8ZvwDo3MvJvW4GzUvGhbyrsg+GCqlbGKV/qGgl4f
	 fYkYLIGtaIybl9vC7BrNc4lCOS8tbh5+qZ5HQqMtBeOoUZlpqFaA4r2W8jlsI6q59vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWVcC95Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA9E606A681
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 23:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWVcC95Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C4DD1F000DA;
	Wed, 23 Dec 2026 23:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067072;
	bh=M02L+Cg77ne4C20y9W2fiSHYpebJOp8ok6K07SXE5uM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BWVcC95ZS4SnSVI5eSdgphm2NqdIm/FukT08IGK67uqyOMpu21K3Loez3sM4TtMhe
	 CG3PHwKjwWh9b3ID/mgGQFJwrdZTHdBI/p0ZtK2ZxDWJLoI/GsSM2hfcWKRBrs2kvH
	 yazSkW0tlGi8kLmHchyD0te74Lgw47ZEDfmDa5I8h7T//9CaKqTbRaoTfj24MO12lR
	 g5JolTni1nNDN5M/b1Py4WKwLMzXqAgZ7pW1g7Th4OQsZIIuYyWJ19oZBZO1i6qSRe
	 bBXK/tvOJwk/xMzljkcf/XcElGqqqyPc+rjhEIPzGUeXTmIfddSy6omEMXqDHQuXUZ
	 AIF5wLqu+WouA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 4/6] crypto: skcipher - Remove dependency on CRYPTO_ECB
Date: Wed, 23 Dec 2026 15:02:16 -0800
Message-ID: <20261223230218.34649-5-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223230218.34649-1-ebiggers@kernel.org>
References: <20261223230218.34649-1-ebiggers@kernel.org>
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

lskcipher depended on "ecb" for its fallback cipher wrapper, so it
forced CRYPTO_ECB to be included in every kernel with any form of
length-preserving encryption support.

With lskcipher removed, the dependency is no longer needed.  Therefore,
revert commit 845346841b77 ("crypto: skcipher - Add dependency on ecb").

IP_QUIC had started depending on CRYPTO_ECB being implicitly pulled in.
So update it to select CRYPTO_ECB explicitly.

Also, CRYPTO_AES no longer needs to select CRYPTO_SKCIPHER
unconditionally to work around the "backwards" layering of CRYPTO_ECB vs
CRYPTO_SKCIPHER.  Update it to select CRYPTO_SKCIPHER only if an AES
mode that needs it is enabled.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/Kconfig   | 8 ++------
 crypto/aes.c     | 2 +-
 net/quic/Kconfig | 1 +
 3 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/crypto/Kconfig b/crypto/Kconfig
index 6539aa61b4d1b..be53b68ed27b3 100644
--- a/crypto/Kconfig
+++ b/crypto/Kconfig
@@ -85,7 +85,6 @@ config CRYPTO_SKCIPHER
 	tristate
 	select CRYPTO_SKCIPHER2
 	select CRYPTO_ALGAPI
-	select CRYPTO_ECB
 
 config CRYPTO_SKCIPHER2
 	tristate
@@ -364,10 +363,7 @@ config CRYPTO_AES
 	select CRYPTO_LIB_AES_XTS if CRYPTO_XTS != n
 	select CRYPTO_AEAD if CRYPTO_GCM != n || CRYPTO_CCM != n
 	select CRYPTO_HASH if CRYPTO_CMAC != n || CRYPTO_XCBC != n || CRYPTO_CCM != n
-	# CRYPTO_SKCIPHER should be selected only if a mode that needs it is
-	# enabled, but that doesn't work due to a recursive dependency caused by
-	# CRYPTO_SKCIPHER selecting CRYPTO_ECB.  So just always select it.
-	select CRYPTO_SKCIPHER
+	select CRYPTO_SKCIPHER if CRYPTO_ECB != n || CRYPTO_CBC != n || CRYPTO_CTS != n || CRYPTO_CTR != n || CRYPTO_XCTR != n || CRYPTO_XTS != n
 	help
 	  AES cipher algorithms (Rijndael)(FIPS-197, ISO/IEC 18033-3)
 
@@ -655,7 +651,7 @@ config CRYPTO_CTS
 
 config CRYPTO_ECB
 	tristate "ECB (Electronic Codebook)"
-	select CRYPTO_SKCIPHER2
+	select CRYPTO_SKCIPHER
 	select CRYPTO_MANAGER
 	help
 	  ECB (Electronic Codebook) mode (NIST SP800-38A)
diff --git a/crypto/aes.c b/crypto/aes.c
index 2d884ff8c6945..7dd380f07e9d0 100644
--- a/crypto/aes.c
+++ b/crypto/aes.c
@@ -1284,7 +1284,7 @@ static int __init crypto_aes_mod_init(void)
 						ARRAY_SIZE(skcipher_algs));
 		if (err)
 			goto err_unregister_macs;
-	}
+	} /* Else, CONFIG_CRYPTO_SKCIPHER might not be enabled. */
 
 	if (ARRAY_SIZE(aead_algs) > 0) {
 		err = crypto_register_aeads(aead_algs, ARRAY_SIZE(aead_algs));
diff --git a/net/quic/Kconfig b/net/quic/Kconfig
index 4df97f08ad674..f6df100aa23fa 100644
--- a/net/quic/Kconfig
+++ b/net/quic/Kconfig
@@ -12,6 +12,7 @@ menuconfig IP_QUIC
 	select CRYPTO_SHA256
 	select CRYPTO_SHA512
 	select CRYPTO_AES
+	select CRYPTO_ECB
 	select CRYPTO_GCM
 	select CRYPTO_CCM
 	select CRYPTO_CHACHA20POLY1305
-- 
2.98.0

