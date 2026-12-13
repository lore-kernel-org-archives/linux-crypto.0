Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184802;
	b=U1vOVAqeCsg2JGhN3aho1HfmlDXxmr7onlo2EuAhk/WQFyP+dA3kdegjFfvXXQ6tveRR
	 8xD7GWfQEQoCEPRPP2pBp1QOg4P9wv7k9TYxuyYmulkGwb+r4/1CSBQxfz43Jphyr3ThL
	 NVac5E7G217GQkWeVW3jFNwkrj4zBrZiNm1eiCfysLH7GM6i2wauGKb1Jjri2QhqbHdgb
	 BBXdXCx7PzMC5kdIYmyAt2dfPKjGWZC9OtWK9DIfxUdk3Br8OSuARGyGaxZ+0bE9vVEsj
	 SSTsOhh9KKGrDVQfFpILjoMMi1yoBtBdGXFFu6Taj4SpW7FWULk7ksSWS7ZaBX5C9rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184802;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-MBO-RS-META:X-MBO-RS-ID;
	bh=YMZImM5zRn/In+MC52hN8aEis/LgbeYsHJkgX9ixyQ4=;
	b=xtgzye7DC7XTAAB3cgYR7vxaGi1FJ1fpUgsnsmXUWm5mO1lQsd5DZTflx1G+o9uzgZ+n
	 1tsYufOSI3GnYUNmnA49PQjFdkyySJDGgrQA56d4uDrpyih/GVrRajbO3WIlEKlNx/olh
	 kCl1If7xTSJni2zXIm6fPw9WCR6zRRuVb2Acw1JoVZRrYYHSdY02wkjjGQC1Qdhp1Ie6X
	 +mf22RiWNdBw/9aOzL7Z1t3UsKDtrKQtjERE8/Xe4VkaxGoNEDB5epQsXXaCoXCCghXjC
	 UKBogjsRqm5sDLiJIcqCYiCH3mL+Nvxl8+mOMghl7D988h5ns+lDEn/D8xJRzi5RTmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="rZ/PZODd";
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3A0606A680
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 18:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3A0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=rZ/PZODd
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jnWL05Jgdz8v5F;
	Sun, 13 Dec 2026 18:59:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797184792;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YMZImM5zRn/In+MC52hN8aEis/LgbeYsHJkgX9ixyQ4=;
	b=rZ/PZODdp6QXzP/UkVYkudJBYW3IH4ffeD3ImKVjB8WX07P+eBzIbLNlD9Pul809vdsaov
	gaDs4E8ZqMjTh4dt+hq/c/yMSgh3SyL5ue6eL1+5p1+Kxlzkuzq6oSTEGIVuTCN6miWJ8J
	9ITAM5/dBzy5eim1mOslJjZMmL8D73FqQLpH1g8GKrVLbvDvHHdzDZTG2AL5B1JmamrZnY
	dpAXzxfmF+5TUGhLD7z20wW0aquBeegTkN/zqBGy5e4HkcbTGttGOMklWh4l87Ep9DwXim
	qhUOKySKa4f7zr1CIICK7qXI9TvIW6D7S52BaIDkPWGmwi11HtL7lXFe9vjYlA==
From: Lukas Beckmann <lbckmnn@mailbox.org>
Date: Sun, 13 Dec 2026 18:59:22 +0100
Subject: [PATCH 1/2] lib/crypto: x86/sha256: Limit FPU sections to 4 KiB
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
Message-Id: <20261213-b4-x86-sha-fpu-chunking-v1-1-2e5de73b7e92@mailbox.org>
References: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
In-Reply-To: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
To: Eric Biggers <ebiggers@kernel.org>, 
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>
Cc: linux-crypto@vger.kernel.org, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 linux-rt-devel@lists.linux.dev, Lukas Beckmann <lbckmnn@mailbox.org>
X-Mailer: b4 0.15.2
X-MBO-RS-META: tqy96nrcg1jt3ikx91tguqaihb9yabzh
X-MBO-RS-ID: d7a1269b549d35e15e1

On x86 the sha256 functions run in a single FPU critical section
regardless of the input size. Since FPU critical sections disable
preemption, large inputs can lead to scheduling latency in the
millisecond range.

Process the data in chunks of at most 4KiB and enable preemption in
between chunks as it is already done for other x86 functions using FPU.

Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>
---
 lib/crypto/x86/sha256.h | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/crypto/x86/sha256.h b/lib/crypto/x86/sha256.h
index 6bcc4b46d59f..b1993d936969 100644
--- a/lib/crypto/x86/sha256.h
+++ b/lib/crypto/x86/sha256.h
@@ -17,13 +17,21 @@ DEFINE_STATIC_CALL(sha256_blocks_x86, sha256_blocks_generic);
 	static void c_fn(struct sha256_block_state *state, const u8 *data, \
 			 size_t nblocks)                                   \
 	{                                                                  \
-		if (likely(irq_fpu_usable())) {                            \
-			kernel_fpu_begin_mask(0);                          \
-			asm_fn(state, data, nblocks);                      \
-			kernel_fpu_end();                                  \
-		} else {                                                   \
+		if (unlikely(!irq_fpu_usable())) {                         \
 			sha256_blocks_generic(state, data, nblocks);       \
+			return;                                            \
 		}                                                          \
+		do {                                                       \
+			/* Allow rescheduling every 4 KiB. */              \
+			size_t n = min_t(size_t, nblocks,                  \
+					 4096 / SHA256_BLOCK_SIZE);        \
+									   \
+			kernel_fpu_begin_mask(0);                          \
+			asm_fn(state, data, n);                            \
+			kernel_fpu_end();                                  \
+			data += n * SHA256_BLOCK_SIZE;                     \
+			nblocks -= n;                                      \
+		} while (nblocks);                                         \
 	}
 
 DEFINE_X86_SHA256_FN(sha256_blocks_ssse3, sha256_transform_ssse3);

-- 
2.56.1

