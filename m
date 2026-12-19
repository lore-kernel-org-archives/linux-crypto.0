Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704509;
	b=bTSn0GRJVFOF3J0Aqr0n/gQCbTtH6MbFj8nMvv3/ebFt1vVig05ygpL/sKFzLJa7cqZT
	 HuxEITUGuZS+jLU+K0ZSuAMFt0Mn/rOZe2EKWerdB6fsPLv5l+00opNcDbdViYgAOZsXd
	 dKQG84OU5XyYc7wpn+YEpIC7746QRlqoXzJ5TfEMnMXZ1e6Op8pF7pc4Dp381KIfEFkKh
	 SK1Dt5WJldncoSOdL2E0I3DzZRriRET70/SNFlA+34eJmNvo+eibbh/8cYTyw+Z6LWBRa
	 Vj/WpcIvnX2X59jp/9i2gt156E5/1Y/HZZg9pWif3TdRyAG0rbgcuQGhzJAtQ/W12eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704509;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-MBO-RS-ID:X-MBO-RS-META;
	bh=5OLYS0VO3qurzXADw7RRnAaUiiXOL+XQzYhixeqMFpU=;
	b=s5wYKZEtQ//EYDLmRPrZF9ye/5JwyRZteBYv8gPbnbWrJeWw/1fJ/hFhTuPGDXgkYfuP
	 qwG4AWjEAzZzpiSVehpAgwcVMrnV5MCJHwCGlobYGkQrF2tzxNOU/pvXFHlHtmwEWeBJN
	 aD71rRllfFtlpD11h6at3j9IjxvFzUv/sXjkcOXJUm5mc5g3WogVjPn2XO+8HabVg622g
	 wNOuAT81oybkrLYaGFWpHM01c90xiSOpiUO+okLFwElo4gum4o73TBBmQqQQJJxtFSC/K
	 LRiX7nqvbR3lS7xE7zvsHPOEFvhXmc94sXyAIBa/O6WbA4nJIKhowTCJiOOJLvlN4yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="nZ7OUV6/";
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E408606A32F
	for <linux-crypto@vger.kernel.org>; Sat, 19 Dec 2026 18:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E408606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=nZ7OUV6/
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jsCXM3CbxzKm6g;
	Sat, 19 Dec 2026 19:21:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797704499;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5OLYS0VO3qurzXADw7RRnAaUiiXOL+XQzYhixeqMFpU=;
	b=nZ7OUV6/kWS5Azh8vdrDFJtzxyvm2+kcun1y/4MNkOnroC74kMRRmNVLrkuwNJmLiUcqIX
	OZy5N+LUX1zV1IKr09iuD36iLVIVgCzvLVrpeTX9q/1LK9MIIcrhZ2TAPBblW6k2G4bbLG
	ixRYYXC2pGnPNKLFwALScQdd2Fs9ShL9Et+45Pg98nMlJ6sC0YTBcpEY2b8lDPvry5+/Bu
	FNC2Ey+yD1oago7th+GKRTMgxFqFv5BWMch9W88XCeJX9KjRvW/+YXtZzWA8F1PQ5hpjLZ
	LtEeLrIz0LMhSmHRjOtCdJJ9FWyGxe9dmK3OeZkf8nOM/nKJ3bN134ecvLj90Q==
From: Lukas Beckmann <lbckmnn@mailbox.org>
Date: Sat, 19 Dec 2026 19:21:18 +0100
Subject: [PATCH 2/2] lib/crypto: x86/sha1: Use DEFINE_X86_SHA1_FN for the
 AVX2 path
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-x86-sha1-fpu-chunking-v1-2-ce54b69423ab@mailbox.org>
References: <20261219-x86-sha1-fpu-chunking-v1-0-ce54b69423ab@mailbox.org>
In-Reply-To: <20261219-x86-sha1-fpu-chunking-v1-0-ce54b69423ab@mailbox.org>
To: Eric Biggers <ebiggers@kernel.org>, 
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>
Cc: linux-crypto@vger.kernel.org, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 linux-rt-devel@lists.linux.dev, x86@kernel.org, 
 Lukas Beckmann <lbckmnn@mailbox.org>
X-Mailer: b4 0.15.2
X-MBO-RS-ID: 283d7d731607725f5b2
X-MBO-RS-META: r8xpo9fkqketkdpsrzy4as7omud4ea3j

Move the choice between AVX2 and AVX into an inline function so
the AVX2 path can reuse the same FPU handling and chunking loop
as the other implementations. No functional change.

Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>
---
 lib/crypto/x86/sha1.h | 42 ++++++++++++++++++------------------------
 1 file changed, 18 insertions(+), 24 deletions(-)

diff --git a/lib/crypto/x86/sha1.h b/lib/crypto/x86/sha1.h
index e3b5b85d8868..ee6d27ecaec3 100644
--- a/lib/crypto/x86/sha1.h
+++ b/lib/crypto/x86/sha1.h
@@ -9,9 +9,16 @@
 
 DEFINE_STATIC_CALL(sha1_blocks_x86, sha1_blocks_generic);
 
+asmlinkage void sha1_transform_ssse3(struct sha1_block_state *state,
+				     const u8 *data, size_t nblocks);
+asmlinkage void sha1_transform_avx(struct sha1_block_state *state,
+				   const u8 *data, size_t nblocks);
+asmlinkage void sha1_ni_transform(struct sha1_block_state *state,
+				  const u8 *data, size_t nblocks);
+asmlinkage void sha1_transform_avx2(struct sha1_block_state *state,
+				    const u8 *data, size_t nblocks);
+
 #define DEFINE_X86_SHA1_FN(c_fn, asm_fn)                           \
-	asmlinkage void asm_fn(struct sha1_block_state *state,     \
-			       const u8 *data, size_t nblocks);    \
 	static void c_fn(struct sha1_block_state *state,           \
 			 const u8 *data, size_t nblocks)           \
 	{                                                          \
@@ -38,31 +45,18 @@ DEFINE_X86_SHA1_FN(sha1_blocks_ni, sha1_ni_transform);
 
 #define SHA1_AVX2_BLOCK_OPTSIZE 4 /* optimal 4*64 bytes of SHA1 blocks */
 
-asmlinkage void sha1_transform_avx2(struct sha1_block_state *state,
-				    const u8 *data, size_t nblocks);
-static void sha1_blocks_avx2(struct sha1_block_state *state,
-			     const u8 *data, size_t nblocks)
+static inline void sha1_transform_avx2_or_avx(struct sha1_block_state *state,
+					      const u8 *data, size_t nblocks)
 {
-	if (unlikely(!irq_fpu_usable())) {
-		sha1_blocks_generic(state, data, nblocks);
-		return;
-	}
-	do {
-		/* Allow rescheduling every 4 KiB. */
-		size_t n = min_t(size_t, nblocks, 4096 / SHA1_BLOCK_SIZE);
-
-		kernel_fpu_begin_mask(0);
-		/* Select the optimal transform based on the number of blocks */
-		if (n >= SHA1_AVX2_BLOCK_OPTSIZE)
-			sha1_transform_avx2(state, data, n);
-		else
-			sha1_transform_avx(state, data, n);
-		kernel_fpu_end();
-		data += n * SHA1_BLOCK_SIZE;
-		nblocks -= n;
-	} while (nblocks);
+	/* Select the optimal transform based on the number of blocks */
+	if (nblocks >= SHA1_AVX2_BLOCK_OPTSIZE)
+		sha1_transform_avx2(state, data, nblocks);
+	else
+		sha1_transform_avx(state, data, nblocks);
 }
 
+DEFINE_X86_SHA1_FN(sha1_blocks_avx2, sha1_transform_avx2_or_avx);
+
 static void sha1_blocks(struct sha1_block_state *state,
 			const u8 *data, size_t nblocks)
 {

-- 
2.56.1

