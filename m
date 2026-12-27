Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398377;
	b=S6jFn+X0zBJ6GK23Ld8YSk81Tl1RW8EOOFd/w3i51TKIe9C7ZkwRhVoreoGrl1u5pjUD
	 e+i1o/A2c1+ZHG0i11srNDQPJmVGhhdJpFvW6+uQcr+2lLhIsDTNc5u92h0LRVKZKNbg2
	 T2xeSxu5qZ6cXpj+1PmFbZCJDQvfNcIq2/9QBEJ55D6+JUcefOXu9DF58ikxak7EEvpMr
	 +HYfy/ZxvQuqaiTg7lzXAjcwILhaVSnbrGNpCSzZTVuu+71NcgDeum67s0G7WCn+EXziK
	 vdGoyJ0zoLLa2jdFGDHXofyhextDGjvw/SK6LBAdqg/OwmB5NVgiFf/tBZifSTN2ZLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SpVJPB3YIcG31qfLzbfgFpGGw6NcimVn4+xAkyUPSak=;
	b=P+Wkfb6YMY23PeJJ0Xdci1/2H7m272yTmwXdvs9J1GRA+BvS3I2zkNvqyUufaqG5DbJd
	 8jgZOWNLavib74lG9B1CH9lfi9bVgxJ44axucqavc7wA+4eaGIE74aodyD2cjlgy6dwmJ
	 f6/62S+4ELRvtRW9DST1dM15DYHek9WfHgR5Ber9QlRLtQoIgMCuGaYOtWwwY3TLpB88V
	 /LRB2t6hzh3AD2Y2UmcsVvcSZj9awH2NnWQBrX66AdL/Wnb10MWTkj12JebquFnEEMgn4
	 u6NYFwV2MNzrQHmVYPXzmJfwxNRf0T7ubsKRmPPFKiJDFQE0gDICS/Ifjj9I0Ujw55Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khKMendZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCAE606A31A;
	Sun, 27 Dec 2026 19:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khKMendZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E33221F000D9;
	Sun, 27 Dec 2026 19:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798398377;
	bh=SpVJPB3YIcG31qfLzbfgFpGGw6NcimVn4+xAkyUPSak=;
	h=From:To:Cc:Subject:Date;
	b=khKMendZrwzPkorKwxMjiefYX+F1WVwWSKHRlhOJ/Cg3bHjHfBJxJbIBwxOUG1mAt
	 BoR/rAavJqwmhr4ai2UOp5SqAy3VqkeKKYeu56ylD5Y7cfHPKHuTrK7fDZq2Rsgpu7
	 7KRTTi9newaUaV/v7V41yEwl2X7vkQuRMnt96I16Xt6mQ0yb65HwgNTuYDqEzFo1eJ
	 uc9bl3ROxSKq2LiIo/OKHuMscndL1onT1LhE6kOH07dusThnb4NIvztcMe+nmzMlpN
	 Dp2JLXblinuzixysIWrjoXDTXVlhN/I8vihGZTEUBGBSUktXbs9Ytrs087XTFooDap
	 dSfaJUfDuVELQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: arm/ghash-ce - Disable on big-endian kernels
Date: Sun, 27 Dec 2026 11:05:59 -0800
Message-ID: <20261227190600.38497-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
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

arch/arm/crypto/ghash-ce-core.S has two big-endian bugs:

- gcm_aes_setkey() expands the AES round keys as CPU-endian u32 words,
  whereas aes_encrypt loads them using vld1.8 rather than vld1.32.  On
  big-endian kernels this loads each round key word with its bytes
  reversed and produces wrong AES-GCM output.

- ghash_update loads the optional head block using vld1.64 rather than
  vld1.8 before unconditionally running vrev64.8 on it.  On big-endian
  kernels, the two byte-swaps cancel out and produce wrong GHASH output
  whenever a head block is passed.  This affects split AAD in AES-GCM,
  and in older kernels it also affects standalone GHASH.

For stable backports, just disable CRYPTO_GHASH_ARM_CE on big-endian
kernels so that a working implementation is used instead.  A later
commit migrating this code into lib/crypto/ will fix this to be
endian-independent.

Fixes: b575b5a1e625 ("ARM: 9286/1: crypto: Implement fused AES-CTR/GHASH version of GCM")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---

This commit is targeting libcrypto-fixes

 arch/arm/crypto/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/crypto/Kconfig b/arch/arm/crypto/Kconfig
index f884b8b2fd933..b3819016b8b45 100644
--- a/arch/arm/crypto/Kconfig
+++ b/arch/arm/crypto/Kconfig
@@ -4,7 +4,7 @@ menu "Accelerated Cryptographic Algorithms for CPU (arm)"
 
 config CRYPTO_GHASH_ARM_CE
 	tristate "AEAD cipher: AES in GCM mode (ARMv8 Crypto Extensions)"
-	depends on KERNEL_MODE_NEON
+	depends on KERNEL_MODE_NEON && !CPU_BIG_ENDIAN
 	select CRYPTO_AEAD
 	select CRYPTO_LIB_AES
 	select CRYPTO_LIB_GF128MUL

base-commit: a79bf1f88dfcc4669a7b8c8dd1dcf354deda32bc
-- 
2.98.0

