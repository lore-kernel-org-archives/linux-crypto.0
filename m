Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285044;
	b=AO8QAgLNh1UEHlBeHWXstnjPK1nHSwuFRGJGeE/qhvX74LZtBxvM9lV10yD1W/wyucFQ
	 dA349Dbm5szO7/DNFbXC2DeFgkWxzKGP1ieyoFgPCdLw1ItjcIrZlrbSwfA9kAIrtH151
	 iHNtL8YARfPxPgZ8OaWoHVBD9gEKwpQNAwznQPV67QVjagJCcSXor1jjiS5kcODV7c/Qf
	 Jm6ee7PR2tx6tzWRi5tyqoE2aF9AKOQNfsi3dkRBIaYjgcxAdO89CISyZaUT7U3e2tyxY
	 +sebTuJB4gonAVJDupwbRw5UuiFpJVSwT0rofYnF3QZN03yeCbQl4v2dr5ILA6wPn2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PORuDtSQmtE7UwHNpuCkT4T+OnVsZQQAk9cY+6t9ihw=;
	b=UoVQIfU9/6oWcVfevOKke01+gwwGiVSTHV0d13qCFsPPqH2Fqj1vQmLSQw+aXOy1Yma9
	 VxwibhXzYvusBdi6I8EKVAAHHj91NvEdvo5LkTP3h41NGdsoBztherN8FGwJ4BxakHnIy
	 5mpj8wKUSuJVrpR6ljgDCSKnRXFRdz8Ex3cSTfRZZ80Y4nzKYIZagW+0RoLuU/x37yzLY
	 Ys3a3fDR9GQ081igiNCTc0/S4I8KaKg2MEpgXBF5wxBou5EEgeLmPGi0vHxI0nU7ZHxkq
	 i/BapGWyIzyH8PSCrSz9kcvoYKc5DVW+DrGu0/ibFbuqnQ0PiHgX7bnSKnWwIkMmVbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNj3jk7c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED73B606A322
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 08:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNj3jk7c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627581F000C1;
	Thu,  3 Dec 2026 08:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285043;
	bh=PORuDtSQmtE7UwHNpuCkT4T+OnVsZQQAk9cY+6t9ihw=;
	h=From:To:Cc:Subject:Date;
	b=BNj3jk7cdr+f/R/RYXyEcUCL31MYvK/MUKAr91AJYCf0xDujrKWFwAqjBVWKDY/Iv
	 6R161icZ+odnYbJfrmtR+t6f/K+L95HMHGcjpHWxic95hHpLZR/OaoK1Au1BU77Ts0
	 GRAn5F+h0yHx+2mhkpAgBPnIx3u/UwOYn7+EGwcLs06pmdwVnHPt13vEadOCxB2HU3
	 cNZkWqH+0zaMmqalJ7GgsCS2wLq2W+4/K0m+ihieX5Y5ch9IVEqOknLju2ZlxGzjD6
	 JFKE/vKABbezBw9Eeg2xb2k8Zk/hUZxldhegy6pMQLM5kAR2ZTLP8FjJ2qFinlR4oy
	 AUTH+fs+01MdQ==
From: Eric Biggers <ebiggers@kernel.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: Danny Tsen <dtsen@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 0/5] crypto: Remove crypto_simd and clean up cryptd
Date: Thu,  3 Dec 2026 00:03:28 -0800
Message-ID: <20261203080333.145409-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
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

This series removes the crypto_simd module, which is no longer used.

This makes some functionality in cryptd unused, so remove that
functionality too.

Patch 5 is an additional cleanup for cryptd.

Eric Biggers (5):
  crypto: simd - Remove unused crypto_simd module
  crypto: cryptd - Remove unused AEAD functions
  crypto: cryptd - Remove pointless reference count
  crypto: cryptd - Remove unused CRYPTO_ALG_INTERNAL support
  crypto: cryptd - Remove pointless per-instance queue pointer

 crypto/Kconfig                                |   5 -
 crypto/Makefile                               |   2 -
 crypto/cryptd.c                               | 294 ++++--------------
 crypto/simd.c                                 | 264 ----------------
 .../crypto/marvell/octeontx/otx_cptvf_algs.c  |   1 -
 .../marvell/octeontx2/otx2_cptvf_algs.c       |   1 -
 include/crypto/cryptd.h                       |  39 ---
 include/crypto/internal/simd.h                |   9 -
 8 files changed, 66 insertions(+), 549 deletions(-)
 delete mode 100644 crypto/simd.c
 delete mode 100644 include/crypto/cryptd.h


base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
-- 
2.56.1

