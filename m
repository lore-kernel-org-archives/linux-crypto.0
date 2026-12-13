Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184801;
	b=otjay9k1CxfyZ7h52/DpArevj41ikCZOM4yGB1lC8KM7tGFHuCxnQvsoq6d8f+0nnWjs
	 C34qgd0rbz+tFZgbh7i0TFq59FAO75FzQg4D3EmI6pc9l80/C33mafOTiMukhuVnDxBBI
	 YzV7iq3ly3bqGE45abG0oi+RgEECLANm7w7LB7ZjGfQzQscxLshIn0rCgFdL7YKaO7srd
	 ohr8ymH05PE1N9nJe5RpaxPMMRoGgRNdOOjDuj2rgnlm5tktrRNCQzQVBqEda+TwgqO/7
	 ciCuV8wTmndC2xF5xubHXuCVD6NmKLQUol4D5S109WfDb8Pqe/6vDaLMQtbHebUaEFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184801;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-MBO-RS-ID:X-MBO-RS-META;
	bh=c7/64je/caqpeIc7UF68jlDPXuIudO/Y9PG65wInmow=;
	b=lduRTDz8g87sA/X1XGdtqyTvN8R5AL1XjOOUJSODG/alzSCVogTc66zYZCrFxPrmW6RR
	 NJYA5IfAWyt1zXpGtQblgBPXgQDKNaSmZ96iUVH8PCEFWUWfxEH127i/1MCY2OkeK0SNb
	 eWiKR88D7esSWYuOdf/Qnhf8fyryAPTrti5DMQMpgZN091O4LzrNsfohuZL369Dfgoon7
	 tYoZDX+eCxd6fMG2mGBZdiEoGaWDYPnRsS583WpCbB74ss80F+1zhday4g4gpLrS3ZLhZ
	 5l7gaQBCm+GPsZ5hPbJigZcy7fUh4NcRsgMR0fI5j73rMhOniIiFTwPaYEWKFPf+6XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SUaFget4;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06421606A331
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 18:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06421606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=SUaFget4
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jnWL0100WzKm4F;
	Sun, 13 Dec 2026 18:59:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797184792;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=c7/64je/caqpeIc7UF68jlDPXuIudO/Y9PG65wInmow=;
	b=SUaFget4CwBuj/eB+b3iWdQbhKX5HB1TwMjej9uum4y+SV3WN8T1sQT5/B84fw96ui99/Q
	OEA3yzzciXazBKZcpdQYL5C9z9OHSd9dQjU5JAKqcUfK8ixofCxfbwgOS6lol6IrS9X2yb
	MyZeHtUNtZp6/JsFFjR8wT7Sz8tWFKwfLw673jqbWMFTGcrblXUsLCNGyDmDGj0BFbWWOb
	CnHKEm7dixOp9FB2Vg4gOzL/7rNOBY79GKXmc6rtimtAclF3QE67AlR/hSUzrJybEoLDhs
	SX8J59CloYebwQa8NNNfVD72atsvxcVklPL7CtA80JIbaBYkpskGhBU2+tatFQ==
From: Lukas Beckmann <lbckmnn@mailbox.org>
Subject: [PATCH 0/2] lib/crypto: x86/sha2: Limit FPU sections to 4 KiB
Date: Sun, 13 Dec 2026 18:59:21 +0100
Message-Id: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTuJM5j6cxXjopSBjiaVdKghI
 dydqstv8d4KJlnF4NaskOWjpu9UQYcGQvRpFNS+GvjIjpgYuxMuF4cWPQ5TwRBLemka8Uxt74S
 v3lOAWk9ZBl1+5/vjbyvdU8L83cG27aD7qAt7AAAA
X-Change-ID: 20261212-b4-x86-sha-fpu-chunking-713d6e29aa1c
To: Eric Biggers <ebiggers@kernel.org>, 
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>
Cc: linux-crypto@vger.kernel.org, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 linux-rt-devel@lists.linux.dev, Lukas Beckmann <lbckmnn@mailbox.org>
X-Mailer: b4 0.15.2
X-MBO-RS-ID: 7168c4ed5086229bb52
X-MBO-RS-META: p66hxsjd74rxsxb8rn1zuk8xwict48jz

The x86 implementations of sha256 and sha512 process all blocks inside a
single FPU critical section which, for large inputs, disables preemption
for milliseconds. I have encountered this while tracing latencies on a
PREEMPT_RT system in two ways so far:
 
    - (unexpected) module load (wget caused the tls module to be loaded)
    - AppArmor profile (re)load

Searching with an LLM for additional callers which pass large data to
these functions also revealed BPF program and firmware loading.

This series limits the FPU critical section to 4 KiB, allowing
rescheduling in between chunks in the same way as gf128hash_blocks_x86(). 
The chunk size was chosen based on the rationale in 
commit 706024a52c61 ("crypto: arch/lib - limit simd usage to 4k chunks").

The patches reduce the max latency reported by cyclictest during loading
the xfs module a couple of times from 5133 us to 19 us. 

Kunit tests of SHA-256 and SHA512 are passing.

Throughput was tested on a (PREEMPT_RT) system with an Intel Atom
x7425E. Since the existing benchmark is capped at 16KiB (only 4 chunks),
the 1MiB length was added locally. The CPU frequency was fixed to 2 GHz.
In general there seems to be a slight performance decrease.

Throughput (median of 9 runs) in MB/s: 

       SHA-256 (SHA-NI)    SHA-256 (AVX2)   SHA-256 (SSSE3)
    len   before  after     before  after     before  after
     64      307    305         93     93         80     79
    128      496    495        136    136        112    112
    256      718    718        174    174        140    140
     4K     1235   1235        235    235        184    184
     1M     1297   1294        239    238        187    187

        SHA-512 (AVX2)  SHA-512 (SSSE3)
    len  before  after    before  after
     64     139    138       117    115
    128     157    156       129    129    
    256     223    223       181    180
     4K     370    370       291    291
     1M     382    381       303    303

Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>
---
Lukas Beckmann (2):
      lib/crypto: x86/sha256: Limit FPU sections to 4 KiB
      lib/crypto: x86/sha512: Limit FPU sections to 4 KiB

 lib/crypto/x86/sha256.h | 18 +++++++++++++-----
 lib/crypto/x86/sha512.h | 18 +++++++++++++-----
 2 files changed, 26 insertions(+), 10 deletions(-)
---
base-commit: 048d80634195597b6cb42f79a20bfe2c02853252
change-id: 20261212-b4-x86-sha-fpu-chunking-713d6e29aa1c

Best regards,
--  
Lukas Beckmann <lbckmnn@mailbox.org>

