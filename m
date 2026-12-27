Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414278;
	b=43ybXfoZJlJbUi36n5hakP6tFmhyidBY7wVWk7eaXrcQtHBFqYB+Bj1WUCzhm1kq3Inr
	 z3QB5YqwvUQ3ntZHB6s7LTwfkqfkIjLb4eNhjXhK9iYBzLtwBckl7mLDeP0Ko6pjWkpG/
	 EMe2IIxFU9WN9zEeXWlk9tF8Ae+/Q1YOP7vMQu0CqFH/LQE0ayBLrtqmiqUYJ4y0qgFvP
	 TJgQGF0S0C0Bob7UFrYgZzl+9aOoVeP3MdhwzzbQSqzcfNiDEazzEfAfl5UJopj+8rrjR
	 JH0pyOciR/agUFGuueMBhnTn/94CdHn5I93kRYfLY6MrRTS+NALC/9ZQIua/MMYAe2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414278;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RMj5YSmoZlkCSK7xMxoeT0eBSc8dM7/nOT8mnAyiq1U=;
	b=sVyWaHA191r7dffqRW+emzbyg+TzAIshcGs3O29WWAQdzgfdqSgaOYJrXpncb0Gof/SH
	 Q4CtmjSbPFGtpQ84Qm3TzS9kigApYGoVeBOzb5WVQPUitT8awuPr9ISsxlQ0qpTh3rBrE
	 HSbXK64sc56Dem+RE3ZgP+b4Xi/lwzfpgeM/QYQ+MPWvirsowYt1dzfuXyF7m5jqCGkl9
	 gqBDHaR2Zy5dHZUZDQIy25Kp0g5mhmBtIuAo2mQFBuGa0Lqtyn8enPx4r6cABJHgX20wV
	 ewVaeXXZmS5ZzFqH+nN62A6eyi8z5kCQTVQEv3fr7Ype1vO7qUKXbR+kJq+SZbfsMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b="U/kU5nBV";
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F985606A31F
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 23:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F985606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=U/kU5nBV
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso2023430a91.2
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 15:31:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414276; x=1799019076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RMj5YSmoZlkCSK7xMxoeT0eBSc8dM7/nOT8mnAyiq1U=;
        b=HJ0iXv3XbLhTRzHHTHQcjmbz1Eb9/llBQ+RNPAeDjQChIwEKPdx0HtFJpYD/iVmhSi
         o7b15++Vm28wUI4xQXBh3nM3g3RTWQxgZvrkx387mn9fDTX+VTbVH/z4lMkR8qeDzARC
         SyBS0vXKZdQnP1hVLNe7Clb9SMOtQpqQqdtsv62NAwK1cxblAu9ZqZzqsQCCnjOWfdMn
         oPEs7EOsDpC6ZKvNs5Q/Ulrv11JJCxK+ajfD3Sx+5onuMoyJU6vzjFhWtFOLiOEtnCVp
         PVEBY+0u1MWXuO0OYOSg6YEj/57bR/+IDhTTqYnVhiN1GpUXqSSsTSP6dju/Wsln5tfv
         88Sg==
X-Forwarded-Encrypted: i=1; AL+hErGOeqitgSaNINxZtu7MVT5NtZSpuYrG0MN6aNjvxLIULnh70b5UX6ChJ8d8rGu2ItoFmSEPkHUmUe8yMIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIx1Gfh9HI+pYo5If/tGgRT2654MEXtDrYlRZmFKxMZNBEyBAw
	nnnTTxM/g+pPXD+NJ2C6J2jjSaA4ddFIvD1M0LEFFijbD1/uEloPLLkxI1kNvMg0pzo16Qk+8O2
	3Vg1KK+4rQ4rblsH+unGQMDh72fcI20Oo45H6IRo=
X-Gm-Gg: AZFdTZeOCaEB0Ws25JotOTuhUQoVoegLeEjPiTk+5zUaNgna83zOHS0HI12iqBNgGtf
	9KTegzom6R1qFKn3awpfIQAvgx0we9lbGoq64ll2w+meuQv/EeIdbyzxJ1WBvCs+1Gdb2DkfQFu
	slpzbxYoEJTnXo6selGIVBwzofHOenIcehNrHRCztKVJ3PZmvhepJWEb4WrGhDA85rOXnROTmOS
	HkWNRDMjG44vSjBKyvxn7uzMzm4WBETii/H87cYrnUla+dV6p4MC/eSLGh0YUrpvVbbCce/yldV
	ebbGZdpyVGH5DmoHtnywzrHqKW9f7kDNd54kTHvvDvfa5FPyQvdTN8KyzDxXVL4XxPf48zpMqOh
	wwCrDpnhPQzFE
X-Received: by 2002:a17:90b:3911:b0:3bb:82db:b414 with SMTP id 98e67ed59e1d1-3bbbb451602mr13159926a91.21.1798414276234;
        Sun, 27 Dec 2026 15:31:16 -0800 (PST)
Received: from zx2c4.com (mail.zx2c4.com. [104.131.123.232])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b6ffc46fsm18282428a91.1.2026.12.27.15.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:31:16 -0800 (PST)
X-Relaying-Domain: zx2c4.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zx2c4.com; s=20210105;
	t=1798414272;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RMj5YSmoZlkCSK7xMxoeT0eBSc8dM7/nOT8mnAyiq1U=;
	b=U/kU5nBVw1kz/8auNyLq9JL7RyLQ3axP60zVXVV3+EBX9nOIsIRSHrYyG/UGnQPr/aNJMA
	TXpwYSqosuCmaDXvZJPMeT4KOdZmuv9afFESNIguxj7NUS4jr9c8DGDr34BZPYHpe7ZOG8
	6bPNgwTihHeInXAWPeRizYsHFgEHN8Q=
Received: 
	by mail.zx2c4.com (OpenSMTPD) with ESMTPSA id f20bdfbc (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Sun, 27 Dec 2026 23:31:11 +0000 (UTC)
From: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-crypto@vger.kernel.org
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
Subject: [PATCH crypto 0/3] crypto: x86 - faster GHASH
Date: Mon, 28 Dec 2026 00:31:01 +0100
Message-ID: <20261227233104.250660-1-Jason@zx2c4.com>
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

WireGuard uses two "cookie MACs" on the first message as an anti-DoS
mechanism.It's not really a cryptographic use case, but good
cryptographic tools come in handy here, as they sometimes do with
networking concerns.

Currently it uses BLAKE2s, which is more expensive than strictly
necessary. With WireGuard v2 reworking the set of cryptographic
primitives in general, I am considering various options for taking care
of the cookie MACs, by using the other primitives that will already be
in use.

In a brief survey of different options on different CPUs, such as
AES-PMAC, AES-CMAC, SipHash-1-3-128, and so forth, I found that the
fastest option was actually a classic hash-then-encrypt construction:

    AES128(key[0:16], GHASH(key[16:32], message))

Testing was promising on OpenSSL, but then I was surprised to see it
plummet in the kernel. Looking into things, I found two issues:

- The very nice POLYVAL AVX code wasn't being used for GHASH.
- Processing of message tails, smaller than a full block, were
  separately processed (which also affects POLYVAL).

So this series takes care of those issues, by reusing the existing
POLYVAL code, converting key formats where required, and then adds tail
processing. The series also fixes up a small cpu detection oversight
that can be taken right away, independently of the other patches.

Depending on message size, ghash() now is around 4x to 6x faster than
the previous implementation, and 1.25x to 2x faster than OpenSSL.
Considering that this series only concerns the business logic around the
existing implementation, I think that's a good testament to the
pclmul-avx code we already have.

Jason A. Donenfeld (3):
  crypto: x86 - require SSSE3 for PCLMULQDQ GHASH
  crypto: x86 - process eight GHASH blocks at a time with PCLMUL and AVX
  crypto: x86 - fold GHASH and POLYVAL tails into the last reduction

 include/crypto/gf128hash.h          |  28 ++----
 lib/crypto/gf128hash.c              |  34 +++++++
 lib/crypto/tests/ghash_kunit.c      |  26 +++++
 lib/crypto/tests/polyval_kunit.c    |  26 +++++
 lib/crypto/x86/gf128hash.h          |  95 ++++++++++++++----
 lib/crypto/x86/polyval-pclmul-avx.S | 145 ++++++++++++++++++++++------
 6 files changed, 285 insertions(+), 69 deletions(-)

-- 
2.56.1

