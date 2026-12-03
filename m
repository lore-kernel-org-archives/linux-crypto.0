Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275915;
	b=Xbq1h1nv2ZyKBiObcaNJrScy1a3xPmPFNaGf07ZDCz10eQ8zBouV906onv7OOukB6mDg
	 LsKrAHNIquANTyF6HWfgRjD2eul/uLhKuuzgHL3exzPvxSVq3T1rrsIEoj2RUVYqP9tsJ
	 DkVjCI6JXWrqNJ7xkTPgQjLTtIlmryK+FaI8KB3ImbwH+rxIsZajYG+Eh1uq2kjXv224Y
	 8YtXIt13zJ2uNYdcjVi54Rg/mlh+3gzS6L40lOzyfrdYjOl4qfBy+NuSNY8xVflpeQVvm
	 khGE5xYbBlljCGBALaEulW/mqd2dJ2ImjwcrIuONtA1IUTOxdWZ4JWMh4t/3uze+NbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MeJ5AR1hqj/LGfvFT3/lQ8xU+4Mcy8g2u4GnXK4HdPo=;
	b=lSQ1Fd/UgtKthpkezT9CyKA8zApqrksJf9WKITzWngRJBh4rg7WeOz1JBeMe2Bxu3U4J
	 qB0gRFkzBxISMXDBysMKUfDmijoVYd1EmZE1AUnfS+Pe2CgiYHyugzG1/y527Qtj9SNAi
	 Suj9D9ivr4FTtxxNxm69MBA8boCMKZiRmbnvHhwjmzKO/xLT/9deWkXkXDv/m+nOeKpo1
	 KTIud1Kj4mTwREwdqrGvMXsOdP2ZZyJpDXLSYjqHfWt0lAU4gFWU1s43a7icII6U+Cule
	 Fhl6NhjrLm65Zv5bG19fgva8C/prZgPTTMWa/GF6fo3boL87ArOyoJG+V8+iaB/7X5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpBy+2VU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BF5606A322
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 05:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpBy+2VU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 615561F000C1;
	Thu,  3 Dec 2026 05:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275914;
	bh=MeJ5AR1hqj/LGfvFT3/lQ8xU+4Mcy8g2u4GnXK4HdPo=;
	h=From:To:Cc:Subject:Date;
	b=DpBy+2VU5u4oAWImB01VsCdVw6BVHYNkRYzAK8c4oq61v7zGc8FHzVHmsPQeejARc
	 pbdkMAfCz12vFXn/Ce5bNNu2us8LkiZPj35V2vaXnn4lGujCEOMtfHy6d9boKxrmnc
	 EWZMfhsPE9oJU8I4ax3yqPrjjg8ZDYqhGmrMkTdyrvaToAba16VliN0q9havugb+fu
	 fILEudefDw4x1+J/kR+DvjNuy0svur118XCkIcH+5H/6G1NKKRT1jOfsty/zDE4BX8
	 fd1q0rj0gTSHyuo7OEoPXkE7XLpgqobwybmAp+fqABTWR6hQGcrEavKaMAO7xsGdjR
	 C6+Wq2qxZSLTA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: x86@kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 0/2] crypto: Drop the Blowfish assembly code
Date: Wed,  2 Dec 2026 21:31:06 -0800
Message-ID: <20261203053108.67661-1-ebiggers@kernel.org>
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

This series removes the x86 assembly code (and its associated glue code)
for the obsolete Blowfish cipher.  See the first patch for details.

This applies to cryptodev/master commit e1ec0b1e859b0f

Eric Biggers (2):
  crypto: x86/blowfish - Drop the Blowfish assembly code
  crypto: blowfish - Merge blowfish_common into blowfish_generic

 arch/x86/crypto/Kconfig                  |  12 -
 arch/x86/crypto/Makefile                 |   3 -
 arch/x86/crypto/blowfish-x86_64-asm_64.S | 354 --------------------
 arch/x86/crypto/blowfish_glue.c          | 196 -----------
 crypto/Kconfig                           |   7 -
 crypto/Makefile                          |   1 -
 crypto/blowfish_common.c                 | 398 -----------------------
 crypto/blowfish_generic.c                | 360 +++++++++++++++++++-
 include/crypto/blowfish.h                |  24 --
 9 files changed, 352 insertions(+), 1003 deletions(-)
 delete mode 100644 arch/x86/crypto/blowfish-x86_64-asm_64.S
 delete mode 100644 arch/x86/crypto/blowfish_glue.c
 delete mode 100644 crypto/blowfish_common.c
 delete mode 100644 include/crypto/blowfish.h


base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
-- 
2.56.1

