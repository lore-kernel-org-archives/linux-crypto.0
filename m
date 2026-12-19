Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704503;
	b=nVJCFOxdh+6X1tTW1i9eYnKPnTsx5fkgXKwQbf5nAWseYKhczuH267g4TiYUyut5nUrB
	 gm2orv7PnrKXP7skzdilbo2M0eShqRSPWGqu5vqx38cplrN7oqD7DBeo0M4rUcrspwCqX
	 nG9iBWfsob8Zn+VP+FLpHTW/pYr1uXVU/mhCn0CgJZMz6mXLOBr5UCgJ9PgfR2uhjbAzq
	 Bg2nprJan5uhMApZYaDFgDZmHtrZdQJTtY+dzXrsJHJM2WP84/bmQVQoUpGZWM06OUJzZ
	 Vf5D6B52NYPpfKG/Q57tXA1Y1oZ1KwhJcS6E9t77AEfoZf2ptY0GtXG/Xv1WD86fHQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704503;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-MBO-RS-META:X-MBO-RS-ID;
	bh=VI8u9KevGxKUvkbr0Tr747MICj+/cqBwgnE5L/5dsvw=;
	b=c7wc4BiQ0LAToXyl8vMCLHKULQacLlMbCxPeHgC5BsLYosdsPLmu01l9w5wZgf6HNAdO
	 XQOiMktrqBJYST1gVY1OiQ5Aru0LQdsETMRw3dRGeJJUVnt0y/XE3rwvtgpZ+7XrWGnXq
	 /x8Y0l5RxDcwz5fb5S36oHVebzJFJ+APDqzebGYaRhZ20CH4/qUrX2HHoE81VnNqTZE95
	 lBIfTinCAxMWECJmybHc5+hlFKb95w2O/5irUYghPmb67t/3Qw5ESnTan8e3oOY6bHKKt
	 lilH3O8lymTJBLA77K6sZA8tWZu7tk+sf7m6abWNTBe1dh2TgkuQJ8B3tXc7McMK1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=b0mAQuIe;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DDA7606A334
	for <linux-crypto@vger.kernel.org>; Sat, 19 Dec 2026 18:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DDA7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=b0mAQuIe
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jsCXL6HTzz8sWv;
	Sat, 19 Dec 2026 19:21:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797704498;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VI8u9KevGxKUvkbr0Tr747MICj+/cqBwgnE5L/5dsvw=;
	b=b0mAQuIeyX7A7xb8Sn+J/nlloFaIiqMTh7gvDjZNNqVwiNxVmmNaZdi1dav8Om0/1NbmQs
	vi4GmDQfixYO1lu3mibxpqVLFXCT9q9bMrOGW+e0mVWJUuRX7d9e1eV9QcPtprjO1wRYFh
	hQUtsW2ZRmUlPn4I2arw5G/mHZi+oG36FY5hiPpkkALxIKCszTk16U4+CBj/G6u5ckSNL1
	xgwJlG0DPVSmsZ9yh2YL8AZdCl62FYYRznw/94DGPbrcndZ/NhDhlvg+DBrlHvKuX0HpMv
	loMgN99s0/r32HlRuTlPQzCyV3uj68sQwHhMhJ6gbSdnIDGyAEzE+6GLMWOiCw==
From: Lukas Beckmann <lbckmnn@mailbox.org>
Date: Sat, 19 Dec 2026 19:21:17 +0100
Subject: [PATCH 1/2] lib/crypto: x86/sha1: Limit FPU sections to 4 KiB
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
Message-Id: <20261219-x86-sha1-fpu-chunking-v1-1-ce54b69423ab@mailbox.org>
References: <20261219-x86-sha1-fpu-chunking-v1-0-ce54b69423ab@mailbox.org>
In-Reply-To: <20261219-x86-sha1-fpu-chunking-v1-0-ce54b69423ab@mailbox.org>
To: Eric Biggers <ebiggers@kernel.org>, 
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>
Cc: linux-crypto@vger.kernel.org, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 linux-rt-devel@lists.linux.dev, x86@kernel.org, 
 Lukas Beckmann <lbckmnn@mailbox.org>
X-Mailer: b4 0.15.2
X-MBO-RS-META: ktjt757ixfyw8xt8qn7x1zwa1rzfkq76
X-MBO-RS-ID: 2d7d54e789a26eb4329

On x86 the SHA-1 functions run in a single FPU critical section
regardless of the input size. Since FPU critical sections disable
preemption, large inputs can lead to high scheduling latency.

Process the data in chunks of at most 4KiB and allow preemption in
between chunks as it is already done for other x86 functions using FPU.

One non-preemptible section stays under 20 us (the target suggested in
[1]) as long as throughput is at least ~205 MB/s.

[1] https://lore.kernel.org/all/CAMj1kXGRNCEkTFPGM03h1N+HtOiLVMcm89UJYMZcuWjyFAp5Ag@mail.gmail.com/

Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>
---
 lib/crypto/x86/sha1.h | 39 +++++++++++++++++++++++++++------------
 1 file changed, 27 insertions(+), 12 deletions(-)

diff --git a/lib/crypto/x86/sha1.h b/lib/crypto/x86/sha1.h
index 9de5f388055e..e3b5b85d8868 100644
--- a/lib/crypto/x86/sha1.h
+++ b/lib/crypto/x86/sha1.h
@@ -15,13 +15,21 @@ DEFINE_STATIC_CALL(sha1_blocks_x86, sha1_blocks_generic);
 	static void c_fn(struct sha1_block_state *state,           \
 			 const u8 *data, size_t nblocks)           \
 	{                                                          \
-		if (likely(irq_fpu_usable())) {                    \
-			kernel_fpu_begin_mask(0);                  \
-			asm_fn(state, data, nblocks);              \
-			kernel_fpu_end();                          \
-		} else {                                           \
+		if (unlikely(!irq_fpu_usable())) {                 \
 			sha1_blocks_generic(state, data, nblocks); \
+			return;                                    \
 		}                                                  \
+		do {                                               \
+			/* Allow rescheduling every 4 KiB. */      \
+			size_t n = min_t(size_t, nblocks,          \
+					 4096 / SHA1_BLOCK_SIZE);  \
+								   \
+			kernel_fpu_begin_mask(0);                  \
+			asm_fn(state, data, n);                    \
+			kernel_fpu_end();                          \
+			data += n * SHA1_BLOCK_SIZE;               \
+			nblocks -= n;                              \
+		} while (nblocks);                                 \
 	}
 
 DEFINE_X86_SHA1_FN(sha1_blocks_ssse3, sha1_transform_ssse3);
@@ -35,17 +43,24 @@ asmlinkage void sha1_transform_avx2(struct sha1_block_state *state,
 static void sha1_blocks_avx2(struct sha1_block_state *state,
 			     const u8 *data, size_t nblocks)
 {
-	if (likely(irq_fpu_usable())) {
+	if (unlikely(!irq_fpu_usable())) {
+		sha1_blocks_generic(state, data, nblocks);
+		return;
+	}
+	do {
+		/* Allow rescheduling every 4 KiB. */
+		size_t n = min_t(size_t, nblocks, 4096 / SHA1_BLOCK_SIZE);
+
 		kernel_fpu_begin_mask(0);
 		/* Select the optimal transform based on the number of blocks */
-		if (nblocks >= SHA1_AVX2_BLOCK_OPTSIZE)
-			sha1_transform_avx2(state, data, nblocks);
+		if (n >= SHA1_AVX2_BLOCK_OPTSIZE)
+			sha1_transform_avx2(state, data, n);
 		else
-			sha1_transform_avx(state, data, nblocks);
+			sha1_transform_avx(state, data, n);
 		kernel_fpu_end();
-	} else {
-		sha1_blocks_generic(state, data, nblocks);
-	}
+		data += n * SHA1_BLOCK_SIZE;
+		nblocks -= n;
+	} while (nblocks);
 }
 
 static void sha1_blocks(struct sha1_block_state *state,

-- 
2.56.1

