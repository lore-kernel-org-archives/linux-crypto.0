Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590282;
	b=SwX/QECgrQgm823XuZ95Ykko7jUa06cYDfNNxiZQQbEcPrCeehOdlxluLYPYDG8c+RjO
	 DIvXEk1ZhxQiRA0tgGCm7VWZtAVr7vS5m7czOJ65UDo0uY2ZOWYJTaoL2w1xSi/Wq6mVO
	 6ymfeQW0OdwJdaeKLQ68p/IXw0TGPFNGptKDRTmQSOuSQLxk0N6jEOmp1qdxVT16YjJxi
	 /QuIThohFVg6/fuNDCrsaAsfmT2K/V1qL6NmrN9KMzRS5OwaD5Ew7cSsvoo6mv4tDkW12
	 WTFT5SrcXgVndu6KA8x7DZQJ6B7eWboJm66IxpTsa0HdDRDgJOBHU+LMpDE3vjSYM9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RDQHdq7UjQt401U2jPTmmuHbLqqbL45KfhaHFS/2nWo=;
	b=QWxuga3LqZyrKaGupmMhCRoEZR22Cz/WXBIBansCIHgcFX65D3Pqk5t9++G9qz4LcyeO
	 bP5zTCdGvthK0QOUWBj73Td8aqEOnoVpZeN2wPaSZ6jc1ToX3ox5d0TiPmDUu2NYwkiB/
	 W8nHdlxg8kI3ua0NON8jNtnYiEUMfavdzJOT82bvItjLpABJpA7mZNcO05AYT3whiiqTJ
	 wfzl5eOLUJbwCCv18jwV5olsNCWpRM/Q0rYl3oqyJv6o1w+xXmv2/fnKyNlDwmtpcMyBe
	 owBIR5VxlDulvwsM6nfevLWxcfi8GhSGcFLP1kVJX/ZfjJGX6wZERfYpzuwlY0P3blg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOHBpihG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93738606A31F
	for <linux-crypto@vger.kernel.org>; Sun,  6 Dec 2026 20:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOHBpihG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25DC01F0092B;
	Sun,  6 Dec 2026 20:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796590282;
	bh=RDQHdq7UjQt401U2jPTmmuHbLqqbL45KfhaHFS/2nWo=;
	h=From:To:Cc:Subject:Date;
	b=LOHBpihGPdhqomzNIG6y15ua5pgaWzKaHzSVEdc0ENNwWbfux0F7lEMGtjeF2Rxr8
	 T5bqVcGDpHMuIK0vz/C5obDhyhZiWpMeuuYxPVh3S84G3MLBE6f/HfSOsVMF/zIOhz
	 M7pzlW56ZZyShuHlsW1L1j+uCro/Rg1KTCNFY4jirxnkNEthAhz7mA0phbwA8xbOIE
	 zZcLHTXQDzbgKd6KaGR2R6l9PhMmuGGSYz7C+0I7bO0JPZgVk99ccL61fsY5FoM8vh
	 dtbK+597kSvWxhPP/FMDjl1UL9pyL4ZtfhPL2H15/jyKewqOGUaGKUBwPJ/DYs3SY2
	 mgaIiLufWyclA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] lib/crypto: arc4: Use a u8 array instead of u32 array
Date: Sun,  6 Dec 2026 12:51:18 -0800
Message-ID: <20261206205118.172271-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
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

ARC4's state is logically a permutation of 256 bytes.  arc4_ctx instead
represented it as a u32 array, wasting three-quarters of the space and
making the struct too large to allocate on the stack.

It was actually implemented using a u8 array originally, then got
changed to a u32 array for performance reasons in 2012.  See
commit d366db605c8c ("crypto: arc4 - improve performance by using u32
for ctx and variables"), which claimed ~33% speedup for AMD Phenom II,
~5% for Intel Core 2, and ~7% for Intel Atom N260.

It's time to revisit that choice.  First, with ARC4 now being provided
via a simple library interface, a u8 array makes stack allocation
possible.  Second, when it's embedded in other structs, the smaller
state saves memory.  Memory is often a bottleneck on modern systems.

Third, ARC4 is a legacy cipher for which performance isn't very
important anymore.  And, as often happens, the 14-year-old benchmarks
are outdated anyway, and even in a hot cache benchmark the u8 version
appears to be faster on most CPUs:

- 6% faster on AMD Zen 5
- 1% faster on ARM Neoverse N1
- 5% faster on Intel Core i7-3770 as previously reported
  (https://lore.kernel.org/r/c52bd8972c9763c3fac685d7c6af3c46a23a1477.1619983555.git.christophe.jaillet@wanadoo.fr/)
- 24% slower on Intel Sapphire Rapids

The one negative result, 24% slower on Sapphire Rapids, could be fixed
up by optimizing arc4_crypt() to avoid store-to-load forwarding stalls.
But since this is a legacy cipher anyway, just keep it as-is.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 include/crypto/arc4.h | 2 +-
 lib/crypto/arc4.c     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/crypto/arc4.h b/include/crypto/arc4.h
index f3c22fe01704c..f1f4f6bbb772b 100644
--- a/include/crypto/arc4.h
+++ b/include/crypto/arc4.h
@@ -13,7 +13,7 @@
 #define ARC4_BLOCK_SIZE		1
 
 struct arc4_ctx {
-	u32 S[256];
+	u8 S[256];
 	u32 x, y;
 };
 
diff --git a/lib/crypto/arc4.c b/lib/crypto/arc4.c
index 4e950e1e66d08..a3a0a98020de8 100644
--- a/lib/crypto/arc4.c
+++ b/lib/crypto/arc4.c
@@ -37,7 +37,7 @@ EXPORT_SYMBOL(arc4_setkey);
 
 void arc4_crypt(struct arc4_ctx *ctx, u8 *out, const u8 *in, unsigned int len)
 {
-	u32 *const S = ctx->S;
+	u8 *const S = ctx->S;
 	u32 x, y, a, b;
 	u32 ty, ta, tb;
 

base-commit: 84a878a7122a3d341e8ec2675cf9ad2d65217c6e
-- 
2.98.0.rc0.2.g460126620f

